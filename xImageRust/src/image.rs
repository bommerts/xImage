//! Owned, tightly packed BGRA images and bounds-checked pixel operations.
#![forbid(unsafe_code)]
use super::abi::*;
use rayon::prelude::*;
use std::sync::OnceLock;

type Pixel = [u8; 4];

pub struct XImage {
    pub width: i32,
    pub height: i32,
    pub stride: i32,
    data: Vec<Pixel>,
}

impl XImage {
    pub fn new(width: i32, height: i32) -> Option<Self> {
        let stride = width.checked_mul(4)?;
        // Some Windows paths take signed byte counts. Reject impossible layouts
        // before allocating memory or calculating offsets in those paths.
        if width <= 0 || height <= 0 {
            return None;
        }
        let count = stride.checked_mul(height)? as usize / 4;
        let mut data = Vec::new();
        data.try_reserve_exact(count).ok()?;
        data.resize(count, [0; 4]);
        Some(Self {
            width,
            height,
            stride,
            data,
        })
    }
    pub fn duplicate(&self) -> Option<Self> {
        let mut data = Vec::new();
        data.try_reserve_exact(self.data.len()).ok()?;
        data.extend_from_slice(&self.data);
        Some(Self {
            width: self.width,
            height: self.height,
            stride: self.stride,
            data,
        })
    }
    pub fn bytes(&self) -> &[u8] {
        self.data.as_flattened()
    }
    pub fn bytes_mut(&mut self) -> &mut [u8] {
        self.data.as_flattened_mut()
    }
    pub fn pixels(&self) -> &[Pixel] {
        &self.data
    }
    pub fn pixels_mut(&mut self) -> &mut [Pixel] {
        &mut self.data
    }
    pub fn row(&self, y: usize) -> &[Pixel] {
        let w = self.width as usize;
        &self.data[y * w..][..w]
    }
    pub fn row_mut(&mut self, y: usize) -> &mut [Pixel] {
        let w = self.width as usize;
        &mut self.data[y * w..][..w]
    }
    fn at(&self, x: i32, y: i32) -> Pixel {
        self.row(y.clamp(0, self.height - 1) as usize)[x.clamp(0, self.width - 1) as usize]
    }
    fn generate(w: i32, h: i32, mut f: impl FnMut(i32, i32) -> Pixel) -> Option<Self> {
        let mut out = Self::new(w, h)?;
        for (y, row) in out.data.chunks_exact_mut(w as usize).enumerate() {
            for (x, p) in row.iter_mut().enumerate() {
                *p = f(x as i32, y as i32)
            }
        }
        Some(out)
    }
    pub fn crop(&self, x: i32, y: i32, w: i32, h: i32) -> Option<Self> {
        let x = x.clamp(0, self.width - 1);
        let y = y.clamp(0, self.height - 1);
        let w = w.clamp(1, self.width - x);
        let h = h.clamp(1, self.height - y);
        let mut out = Self::new(w, h)?;
        for (i, row) in out.data.chunks_exact_mut(w as usize).enumerate() {
            row.copy_from_slice(&self.row(y as usize + i)[x as usize..][..w as usize]);
        }
        Some(out)
    }
    pub fn flip_v(&self) -> Option<Self> {
        let mut out = Self::new(self.width, self.height)?;
        for (a, b) in out
            .data
            .chunks_exact_mut(self.width as usize)
            .zip(self.data.chunks_exact(self.width as usize).rev())
        {
            a.copy_from_slice(b)
        }
        Some(out)
    }
    pub fn rotate90(&self, steps: i32) -> Option<Self> {
        match steps.rem_euclid(4) {
            1 => transform(self, Transform::Right),
            2 => transform(self, Transform::Half),
            3 => transform(self, Transform::Left),
            _ => self.duplicate(),
        }
    }
    pub fn flip_h(&self) -> Option<Self> {
        transform(self, Transform::Mirror)
    }
    pub fn histogram(&self, out: &mut XHistogram) {
        histogram(&self.data, out)
    }
}

// Bound the total number of workers even when previews and edits overlap.
// Small images and systems without worker threads use the serial paths.
static POOL: OnceLock<Option<rayon::ThreadPool>> = OnceLock::new();

fn workers(pixels: usize) -> Option<&'static rayon::ThreadPool> {
    if pixels < 128 * 1024 {
        return None;
    }
    POOL.get_or_init(|| {
        let n = std::thread::available_parallelism().ok()?.get().min(16);
        if n < 2 {
            return None;
        }
        rayon::ThreadPoolBuilder::new().num_threads(n).build().ok()
    })
    .as_ref()
}

fn pieces(pixels: usize, grain: usize) -> usize {
    workers(pixels).map_or(1, |pool| {
        (pixels / grain).clamp(1, pool.current_num_threads().min(8))
    })
}

fn parallel<T: Send, F: Fn(usize, &mut [T]) + Sync>(output: &mut [T], parts: usize, process: F) {
    if let Some(pool) = POOL.get().and_then(Option::as_ref).filter(|_| parts > 1) {
        let chunk = output.len().div_ceil(parts);
        pool.install(|| {
            output
                .par_chunks_mut(chunk)
                .enumerate()
                .for_each(|(i, slice)| process(i * chunk, slice));
        });
    } else {
        process(0, output);
    }
}

impl XImage {
    pub fn with_histogram(&self, hist: &mut XHistogram, display: impl FnOnce()) {
        if let Some(pool) = workers(self.data.len()) {
            // Only the histogram runs off the UI thread.
            pool.in_place_scope(|scope| {
                scope.spawn(move |_| self.histogram(hist));
                display();
            });
        } else {
            self.histogram(hist);
            display();
        }
    }

    pub fn has_alpha(&self) -> bool {
        fn check(pixels: &[Pixel]) -> bool {
            let mut blocks = pixels.chunks_exact(32);
            blocks.any(|block| block.iter().fold(255u8, |a, p| a & p[3]) != 255)
                || blocks.remainder().iter().any(|p| p[3] != 255)
        }
        if let Some(pool) = workers(self.data.len()) {
            pool.install(|| self.data.par_chunks(64 * 1024).any(check))
        } else {
            check(&self.data)
        }
    }

    // Reserve once and write each output pixel once, without a separate zero fill.
    fn map_pixels(&self, transform: impl Fn(Pixel) -> Pixel + Send + Sync) -> Option<Self> {
        let mut data = Vec::new();
        data.try_reserve_exact(self.data.len()).ok()?;
        if let Some(pool) = workers(self.data.len()) {
            pool.install(|| {
                self.data
                    .par_iter()
                    .copied()
                    .with_min_len(32 * 1024)
                    .map(transform)
                    .collect_into_vec(&mut data)
            });
        } else {
            data.extend(self.data.iter().copied().map(transform));
        }
        Some(Self { data, ..*self })
    }
}

#[derive(Clone, Copy)]
enum Transform {
    Mirror,
    Right,
    Half,
    Left,
}

fn transform(image: &XImage, turn: Transform) -> Option<XImage> {
    let input = image.pixels();
    let (w, h) = (image.width as usize, image.height as usize);
    if matches!(turn, Transform::Half) {
        let mut data = Vec::new();
        data.try_reserve_exact(input.len()).ok()?;
        if let Some(pool) = workers(input.len()) {
            pool.install(|| {
                input
                    .par_iter()
                    .rev()
                    .copied()
                    .with_min_len(32 * 1024)
                    .collect_into_vec(&mut data)
            });
        } else {
            data.extend(input.iter().rev().copied());
        }
        return Some(XImage { data, ..*image });
    }
    let transpose = matches!(turn, Transform::Right | Transform::Left);
    let (cols, rows) = if transpose { (h, w) } else { (w, h) };
    let mut result = XImage::new(cols as i32, rows as i32)?;
    let output = result.pixels_mut();
    let parts = workers(input.len()).map_or(1, |pool| pool.current_num_threads().min(rows));
    // Split only between whole rows. Tile transposes to keep the working set small.
    let group = rows.div_ceil(parts);
    let mut bands: Vec<_> = output.chunks_mut(group * cols).collect();
    let count = bands.len();
    parallel(&mut bands, count, |start, slices| {
        for (offset, band) in slices.iter_mut().enumerate() {
            let first = (start + offset) * group;
            let height = band.len() / cols;
            if !transpose {
                for (i, row) in band.chunks_exact_mut(w).enumerate() {
                    let y = first + i;
                    for (dest, src) in row.iter_mut().zip(input[y * w..][..w].iter().rev()) {
                        *dest = *src;
                    }
                }
                continue;
            }
            for row in (0..height).step_by(32) {
                for y in 0..h {
                    let line = &input[y * w..][..w];
                    for r in row..(row + 32).min(height) {
                        let (x, col) = if matches!(turn, Transform::Right) {
                            (first + r, h - 1 - y)
                        } else {
                            (w - 1 - first - r, y)
                        };
                        band[r * cols + col] = line[x];
                    }
                }
            }
        }
    });
    Some(result)
}
#[derive(Clone, Copy)]
struct Limits {
    low: [u8; 3],
    high: [u8; 3],
}

impl Limits {
    const EMPTY: Self = Self {
        low: [255; 3],
        high: [0; 3],
    };
    fn extend(&mut self, low: &[u8], high: &[u8]) {
        for i in 0..3 {
            self.low[i] = self.low[i].min(low[i]);
            self.high[i] = self.high[i].max(high[i]);
        }
    }
}

fn color_table(input: &[Pixel], parts: usize, contrast: bool) -> [[u8; 256]; 3] {
    let mut ranges = [Limits::EMPTY; 8];
    let count = input.len().div_ceil(parts);
    parallel(&mut ranges[..parts], parts, |start, slots| {
        for (i, range) in slots.iter_mut().enumerate() {
            let from = (start + i) * count;
            for pixel in &input[from..(from + count).min(input.len())] {
                range.extend(pixel, pixel);
            }
        }
    });
    let mut limits = Limits::EMPTY;
    for range in &ranges[..parts] {
        limits.extend(&range.low, &range.high);
    }
    if contrast {
        limits.low = [*limits.low.iter().min().unwrap(); 3];
        limits.high = [*limits.high.iter().max().unwrap(); 3];
    }
    std::array::from_fn(|c| {
        let low = f64::from(limits.low[c]);
        let span = f64::from(limits.high[c]) - low;
        std::array::from_fn(|v| {
            if span == 0.0 {
                v as u8
            } else {
                round_channel((v as f64 - low) * 255.0 / span)
            }
        })
    })
}

fn round_channel(x: f64) -> u8 {
    (x + 0.5) as u8
}

pub fn color_effect(image: &XImage, fx: i32) -> Option<XImage> {
    match fx {
        COLOR_FX_GRAYSCALE => image.map_pixels(|[b, g, r, a]| {
            let v = round_channel(0.299 * r as f64 + 0.587 * g as f64 + 0.114 * b as f64);
            [v, v, v, a]
        }),
        COLOR_FX_SEPIA => image.map_pixels(|[b, g, r, a]| {
            let (r, g, b) = (r as f64, g as f64, b as f64);
            [
                round_channel(0.272 * r + 0.534 * g + 0.131 * b),
                round_channel(0.349 * r + 0.686 * g + 0.168 * b),
                round_channel(0.393 * r + 0.769 * g + 0.189 * b),
                a,
            ]
        }),
        COLOR_FX_NEGATIVE => image.map_pixels(|[b, g, r, a]| [255 - b, 255 - g, 255 - r, a]),
        COLOR_FX_AUTO_COLOR | COLOR_FX_AUTO_CONTRAST => {
            let input = image.pixels();
            let t = color_table(
                input,
                pieces(input.len(), 256 * 1024),
                fx == COLOR_FX_AUTO_CONTRAST,
            );
            image.map_pixels(|[b, g, r, a]| {
                [t[0][b as usize], t[1][g as usize], t[2][r as usize], a]
            })
        }
        _ => image.duplicate(),
    }
}
// Each worker has a 2 MiB bitset. Union the sets before counting so a
// color present in many tiles is only counted once. Retain at most one set
// of eight scratch buffers. Concurrent requests use temporary storage.
fn histogram(input: &[Pixel], out: &mut XHistogram) {
    let mut n = pieces(input.len(), 512 * 1024);
    let words = (1usize << 24) / 64;
    static SCRATCH: std::sync::Mutex<Vec<u64>> = std::sync::Mutex::new(Vec::new());
    let mut shared = SCRATCH.try_lock().ok();
    let mut local = Vec::new();
    let seen = shared.as_deref_mut().unwrap_or(&mut local);
    if seen
        .try_reserve_exact((n * words).saturating_sub(seen.len()))
        .is_err()
    {
        n = 1;
    }
    let track = seen.capacity() >= n * words || seen.try_reserve_exact(words).is_ok();
    if track && seen.len() < n * words {
        seen.resize(n * words, 0);
    }
    let seen = if track {
        &mut seen[..n * words]
    } else {
        &mut []
    };
    let empty = XHistogram {
        red: [0; 256],
        green: [0; 256],
        blue: [0; 256],
        lum: [0; 256],
        max_count: 0,
        unique_colors: 0,
        total_pixels: 0,
        mean_lum: 0.0,
    };
    let mut bins = vec![empty; n];
    let span = input.len().div_ceil(n);
    let mut jobs: Vec<_> = bins
        .iter_mut()
        .zip(
            seen.chunks_mut(words)
                .map(Some)
                .chain(std::iter::repeat_with(|| None)),
        )
        .collect();
    parallel(&mut jobs, n, |first, chunk| {
        for (i, (h, colors)) in chunk.iter_mut().enumerate() {
            if let Some(bits) = colors {
                bits.fill(0);
            }
            let start = (first + i) * span;
            for &[b, g, r, _] in &input[start..(start + span).min(input.len())] {
                let (b, g, r) = (b as usize, g as usize, r as usize);
                h.blue[b] += 1;
                h.green[g] += 1;
                h.red[r] += 1;
                h.lum[(77 * r + 150 * g + 29 * b + 128) >> 8] += 1;
                if let Some(bits) = colors {
                    let key = (r << 16) | (g << 8) | b;
                    let word = &mut bits[key >> 6];
                    let bit = 1u64 << (key & 63);
                    if n == 1 && *word & bit == 0 {
                        h.unique_colors += 1;
                    }
                    *word |= bit;
                }
            }
        }
    });
    *out = bins[0];
    for h in &bins[1..] {
        for v in 0..256 {
            out.red[v] += h.red[v];
            out.green[v] += h.green[v];
            out.blue[v] += h.blue[v];
            out.lum[v] += h.lum[v];
        }
    }
    if n > 1 {
        let (union, rest) = seen.split_at_mut(words);
        for piece in rest.chunks_exact(words) {
            for (a, b) in union.iter_mut().zip(piece) {
                *a |= *b;
            }
        }
        out.unique_colors = union.iter().map(|v| v.count_ones() as i32).sum();
    }
    out.total_pixels = input.len() as i64;
    out.max_count = out
        .red
        .iter()
        .chain(&out.green)
        .chain(&out.blue)
        .chain(&out.lum)
        .copied()
        .max()
        .unwrap_or(1)
        .max(1);
    let sum: i64 = out
        .lum
        .iter()
        .enumerate()
        .map(|(lum, count)| lum as i64 * i64::from(*count))
        .sum();
    out.mean_lum = sum as f64 / input.len().max(1) as f64;
}

fn sinc(x: f64) -> f64 {
    if x.abs() < 1e-9 {
        return 1.;
    }
    let v = std::f64::consts::PI * x;
    v.sin() / v
}

fn cubic(x: f64, b: f64, c: f64) -> f64 {
    if x < 1. {
        ((12. - 9. * b - 6. * c) * x * x * x + (-18. + 12. * b + 6. * c) * x * x + (6. - 2. * b))
            / 6.
    } else if x < 2. {
        ((-b - 6. * c) * x * x * x
            + (6. * b + 30. * c) * x * x
            + (-12. * b - 48. * c) * x
            + (8. * b + 24. * c))
            / 6.
    } else {
        0.
    }
}

fn filter(alg: i32, x: f64) -> f64 {
    let x = x.abs();
    match alg {
        0 if x < 3. => sinc(x) * sinc(x / 3.),
        1 if x < 2. => sinc(x) * sinc(x / 2.),
        2 => cubic(x, 1. / 3., 1. / 3.),
        3 => cubic(x, 0., 0.5),
        4 => cubic(x, 0., 0.75),
        5 => cubic(x, 1., 0.),
        6 if x < 1. => 1. - x,
        7 if x < 1. => 2. * x * x * x - 3. * x * x + 1.,
        8 if x < 0.5 => 0.75 - x * x,
        8 if x < 1.5 => 0.5 * (x - 1.5) * (x - 1.5),
        9 if x <= 0.5 => 1.,
        _ => 0.,
    }
}

fn weighted(weights: &[f64], sum: f64, mut sample: impl FnMut(i32) -> Pixel) -> Pixel {
    let mut values = [0.; 4];
    for (i, &weight) in weights.iter().enumerate() {
        let pixel = sample(i as i32);
        for c in 0..4 {
            values[c] += f64::from(pixel[c]) * weight;
        }
    }
    values.map(|v| round_channel(v / sum))
}

impl XImage {
    pub fn resize(&self, w: i32, h: i32, alg: i32) -> Option<Self> {
        if w <= 0 || h <= 0 || !(0..RESAMPLE_COUNT).contains(&alg) {
            return None;
        }
        if (w, h) == (self.width, self.height) {
            return self.duplicate();
        }
        if alg == RESAMPLE_NEAREST {
            return Self::generate(w, h, |x, y| {
                self.at(
                    ((x as f64 + 0.5) * self.width as f64 / w as f64) as i32,
                    ((y as f64 + 0.5) * self.height as f64 / h as f64) as i32,
                )
            });
        }
        let support = match alg {
            0 => 3.,
            1..=5 => 2.,
            6 | 7 => 1.,
            8 => 1.5,
            _ => 0.5,
        };
        let mut out = Self::new(w, h)?;
        let mut tmp = Self::new(w, self.height)?;
        let mut weights = Vec::new();
        // Reuse one fallible weight buffer across both separable passes.
        resample_pass(self, &mut tmp, true, alg, support, &mut weights)?;
        resample_pass(&tmp, &mut out, false, alg, support, &mut weights)?;
        Some(out)
    }
    pub fn rotate(&self, degrees: f64, bg: u32) -> Option<Self> {
        if !degrees.is_finite() {
            return None;
        }
        let rad = degrees * std::f64::consts::PI / 180.;
        let (c, s) = (rad.cos(), rad.sin());
        let (w, h) = (self.width as f64, self.height as f64);
        let nw = ((w * c).abs() + (h * s).abs()).ceil() as i32;
        let nh = ((w * s).abs() + (h * c).abs()).ceil() as i32;
        Self::generate(nw, nh, |x, y| {
            let dx = x as f64 - nw as f64 * 0.5;
            let dy = y as f64 - nh as f64 * 0.5;
            let sx = dx * c + dy * s + w * 0.5;
            let sy = -dx * s + dy * c + h * 0.5;
            if sx < 0. || sy < 0. || sx >= w - 1. || sy >= h - 1. {
                return background(bg);
            }
            let (i, j) = (sx as usize, sy as usize);
            let (fx, fy) = (sx.fract(), sy.fract());
            let (a, b) = (self.row(j), self.row(j + 1));
            std::array::from_fn(|k| {
                let interp =
                    |row: &[Pixel]| row[i][k] as f64 * (1. - fx) + row[i + 1][k] as f64 * fx;
                round_channel(interp(a) * (1. - fy) + interp(b) * fy)
            })
        })
    }
    pub fn blur(&self, radius: i32) -> Option<Self> {
        if radius < 1 {
            return self.duplicate();
        }
        let r = radius.min(20);
        let sigma = r as f64 * 0.5;
        let mut buffer = [0.; 41];
        let kernel = &mut buffer[..(2 * r + 1) as usize];
        for (v, k) in kernel.iter_mut().zip(-r..=r) {
            *v = (-(k * k) as f64 / (2. * sigma * sigma)).exp();
        }
        let sum = kernel.iter().sum::<f64>();
        for v in kernel.iter_mut() {
            *v /= sum;
        }
        let tmp = Self::generate(self.width, self.height, |x, y| {
            weighted(kernel, 1., |i| self.at(x + i - r, y))
        })?;
        Self::generate(self.width, self.height, |x, y| {
            weighted(kernel, 1., |i| tmp.at(x, y + i - r))
        })
    }
    pub fn sharpen(&self, amount: f64) -> Option<Self> {
        let mut out = self.blur(2)?;
        for (p, q) in out.data.iter_mut().zip(&self.data) {
            for i in 0..3 {
                p[i] = round_channel(q[i] as f64 + (q[i] as f64 - p[i] as f64) * amount);
            }
            p[3] = q[3];
        }
        Some(out)
    }
    pub fn downscale(&self, w: i32, h: i32) -> Option<Self> {
        if w <= 0 || h <= 0 {
            return None;
        }
        if (w, h) == (self.width, self.height) {
            return self.duplicate();
        }
        let dx = ((self.width as u64) << 16) / w as u64;
        let dy = ((self.height as u64) << 16) / h as u64;
        let mut result = Self::new(w, h)?;
        let render = |(y, row): (usize, &mut [Pixel])| {
            let sy = (dy / 2 + y as u64 * dy).saturating_sub(32768);
            let j = (sy >> 16) as usize;
            let fy = (sy >> 8) as u32 & 255;
            let top = self.row(j.min(self.height as usize - 1));
            let bottom = self.row((j + 1).min(self.height as usize - 1));
            let last = top.len() - 1;
            let origin = (dx / 2).saturating_sub(32768);
            for (x, dest) in row.iter_mut().enumerate() {
                let sx = origin + x as u64 * dx;
                let i = ((sx >> 16) as usize).min(last);
                let next = (i + 1).min(last);
                let fx = (sx >> 8) as u32 & 255;
                let pixels = [top[i], top[next], bottom[i], bottom[next]];
                let mut weights = [
                    (256 - fx) * (256 - fy),
                    fx * (256 - fy),
                    (256 - fx) * fy,
                    fx * fy,
                ];
                let opaque = pixels.iter().all(|p| p[3] == 255);
                if !opaque {
                    for (weight, p) in weights.iter_mut().zip(pixels) {
                        *weight *= p[3] as u32;
                    }
                }
                let sum = if opaque {
                    65536
                } else {
                    weights.iter().sum::<u32>()
                };
                let alpha = if opaque {
                    255
                } else {
                    ((sum + 32768) >> 16) as u8
                };
                if alpha == 0 {
                    *dest = [0; 4];
                    continue;
                }
                let mut out = [0, 0, 0, alpha];
                for c in 0..3 {
                    let v = (0..4)
                        .map(|k| pixels[k][c] as u32 * weights[k])
                        .sum::<u32>();
                    out[c] = if opaque {
                        ((v + 32768) >> 16) as u8
                    } else {
                        ((v + sum / 2) / sum) as u8
                    };
                }
                *dest = out;
            }
        };
        if let Some(pool) = workers(result.data.len()) {
            pool.install(|| {
                result
                    .data
                    .par_chunks_exact_mut(w as usize)
                    .with_min_len(8)
                    .enumerate()
                    .for_each(render)
            });
        } else {
            result
                .data
                .chunks_exact_mut(w as usize)
                .enumerate()
                .for_each(render);
        }
        Some(result)
    }
}

fn resample_pass(
    src: &XImage,
    dst: &mut XImage,
    horizontal: bool,
    alg: i32,
    support: f64,
    weights: &mut Vec<f64>,
) -> Option<()> {
    let (old, new, lines) = if horizontal {
        (src.width, dst.width, src.height)
    } else {
        (src.height, dst.height, src.width)
    };
    let ratio = old as f64 / new as f64;
    let scale = ratio.max(1.);
    let radius = support * scale;
    for i in 0..new {
        let center = (i as f64 + 0.5) * ratio - 0.5;
        let left = (center - radius).floor() as i64;
        let right = (center + radius).ceil() as i64;
        let taps = i32::try_from(right - left + 1).ok()?;
        weights.clear();
        weights.try_reserve_exact(taps as usize).ok()?;
        for j in left..=right {
            weights.push(filter(alg, (center - j as f64) / scale));
        }
        let mut sum = weights.iter().sum::<f64>();
        if sum.abs() < 1e-9 {
            sum = 1.;
        }
        for line in 0..lines {
            let pixel = weighted(weights, sum, |k| {
                let idx = (left + k as i64).clamp(0, old as i64 - 1) as usize;
                if horizontal {
                    src.row(line as usize)[idx]
                } else {
                    src.row(idx)[line as usize]
                }
            });
            if horizontal {
                dst.row_mut(line as usize)[i as usize] = pixel
            } else {
                dst.row_mut(i as usize)[line as usize] = pixel
            }
        }
    }
    Some(())
}
fn background(color: u32) -> Pixel {
    [(color >> 16) as u8, (color >> 8) as u8, color as u8, 255]
}

fn adjust_hsl([b, g, r]: [f64; 3], o: &XColorOpts) -> [f64; 3] {
    let (r, g, b) = (r / 255., g / 255., b / 255.);
    let max = r.max(g).max(b);
    let min = r.min(g).min(b);
    let delta = max - min;
    let l = (max + min) * 0.5;
    let (h, s) = if delta < 1e-6 {
        (0., 0.)
    } else {
        let h = if max == r {
            ((g - b) / delta + if g < b { 6. } else { 0. }) % 6.
        } else if max == g {
            (b - r) / delta + 2.
        } else {
            (r - g) / delta + 4.
        };
        (
            h / 6.,
            if l > 0.5 {
                delta / (2. - max - min)
            } else {
                delta / (max + min)
            },
        )
    };
    let h = (h + o.hue / 360. + 1.) % 1.;
    let s = (s * (1. + o.saturation / 100.)).clamp(0., 1.);
    let l = (l + o.lightness / 200.).clamp(0., 1.);
    if s < 1e-6 {
        return [l * 255.; 3];
    }
    let q = if l < 0.5 { l * (1. + s) } else { l + s - l * s };
    let p = 2. * l - q;
    [h - 1. / 3., h, h + 1. / 3.].map(|mut t| {
        if t < 0. {
            t += 1.
        } else if t > 1. {
            t -= 1.
        }
        let v = if t < 1. / 6. {
            p + (q - p) * 6. * t
        } else if t < 0.5 {
            q
        } else if t < 2. / 3. {
            p + (q - p) * (2. / 3. - t) * 6.
        } else {
            p
        };
        v * 255.
    })
}
impl XImage {
    fn adjust(&self, f: impl Fn([u8; 3]) -> [u8; 3]) -> Option<Self> {
        let mut out = self.duplicate()?;
        for p in &mut out.data {
            let [b, g, r, a] = *p;
            let [b, g, r] = f([b, g, r]);
            *p = [b, g, r, a];
        }
        Some(out)
    }
    pub fn lighting(&self, o: &XLightingOpts) -> Option<Self> {
        let cf = (1. + o.contrast / 100. * 0.8).powi(2);
        let sf = 1. + o.saturation / 100.;
        let lut: [u8; 256] = std::array::from_fn(|i| {
            let mut v = i as f64 / 255.;
            v += o.shadows / 100. * 0.45 * (1. - v).powf(2.2);
            v += o.highlights / 100. * 0.45 * v.powf(2.2);
            round_channel(((v - 0.5) * cf + 0.5) * 255.)
        });
        self.adjust(|p| {
            let rgb = p.map(|v| lut[v as usize]);
            if (sf - 1.).abs() <= 0.001 {
                return rgb;
            }
            let [b, g, r] = rgb.map(f64::from);
            let lum = 0.299 * r + 0.587 * g + 0.114 * b;
            rgb.map(|v| round_channel(lum + (v as f64 - lum) * sf))
        })
    }
    pub fn colors(&self, o: &XColorOpts) -> Option<Self> {
        let cf = ((100. + o.contrast) / 100.).powi(2);
        let gamma = 1. / o.gamma.clamp(0.1, 5.);
        let shift = [o.blue, o.green, o.red].map(|v| v * 2.55);
        let hsl = [o.hue, o.saturation, o.lightness]
            .iter()
            .any(|v| v.abs() > 0.01);
        self.adjust(|p| {
            let mut rgb = p.map(f64::from);
            if hsl {
                rgb = adjust_hsl(rgb, o)
            }
            std::array::from_fn(|i| {
                let v = round_channel((rgb[i] + o.brightness * 2.55 - 128.) * cf + 128. + shift[i]);
                if (o.gamma - 1.).abs() > 0.01 {
                    round_channel((v as f64 / 255.).powf(gamma) * 255.)
                } else {
                    v
                }
            })
        })
    }
    pub fn levels(&self, o: &XLevelsOpts) -> Option<Self> {
        let low = o.in_black.clamp(0, 254);
        let high = o.in_white.clamp(low + 1, 255);
        let black = o.out_black.clamp(0, 255);
        let white = o.out_white.clamp(0, 255);
        let lut: [u8; 256] = std::array::from_fn(|i| {
            let t = ((i as i32 - low) as f64 / (high - low) as f64).clamp(0., 1.);
            round_channel(black as f64 + t.powf(1. / o.mid_gamma.max(0.1)) * (white - black) as f64)
        });
        self.adjust(|p| {
            std::array::from_fn(|i| {
                if o.channel == 0 || o.channel == 3 - i as i32 {
                    lut[p[i] as usize]
                } else {
                    p[i]
                }
            })
        })
    }
    pub fn curves(&self, o: &XCurvesOpts) -> Option<Self> {
        let xs = [0., 64., 128., 192., 255.];
        let slopes: [f64; 4] = std::array::from_fn(|i| (o.y[i + 1] - o.y[i]) / (xs[i + 1] - xs[i]));
        let mut m = [slopes[0], 0., 0., 0., slopes[3]];
        for i in 1..4 {
            if slopes[i - 1] * slopes[i] > 0. {
                m[i] = (slopes[i - 1] + slopes[i]) * 0.5;
            }
        }
        let lut: [u8; 256] = std::array::from_fn(|x| {
            let i = x / 64;
            let h = xs[i + 1] - xs[i];
            let t = (x as f64 - xs[i]) / h;
            let t2 = t * t;
            let t3 = t2 * t;
            round_channel(
                (2. * t3 - 3. * t2 + 1.) * o.y[i]
                    + (t3 - 2. * t2 + t) * h * m[i]
                    + (-2. * t3 + 3. * t2) * o.y[i + 1]
                    + (t3 - t2) * h * m[i + 1],
            )
        });
        self.adjust(|p| p.map(|v| lut[v as usize]))
    }
    pub fn effect(&self, o: &XSpecialFxOpts) -> Option<Self> {
        let (w, h) = (self.width, self.height);
        let param = o.param1;
        match o.type_ {
            SPECIAL_FX_DROPSHADOW | SPECIAL_FX_FRAMING => {
                let blur = param.clamp(2, 20);
                let offset = match (o.param2 / 4).clamp(-25, 25) {
                    0 => 10,
                    v => v,
                };
                let outer = param.saturating_mul(2).clamp(4, 60);
                let shadow = o.type_ == SPECIAL_FX_DROPSHADOW;
                let pad = if shadow {
                    2 * blur + offset.abs() + 8
                } else {
                    outer + (param / 2).clamp(2, 16)
                };
                let (nw, nh) = (w + 2 * pad, h + 2 * pad);
                let mut out = Self::generate(nw, nh, |x, y| {
                    if shadow {
                        let start = pad + offset;
                        if (start..start + w).contains(&x) && (start..start + h).contains(&y) {
                            [35, 35, 35, 255]
                        } else {
                            background(o.bg_color)
                        }
                    } else if (outer..nw - outer).contains(&x) && (outer..nh - outer).contains(&y) {
                        [210, 230, 240, 255]
                    } else {
                        [38, 38, 42, 255]
                    }
                })?;
                if shadow {
                    out = out.blur(blur)?;
                }
                for y in 0..h as usize {
                    out.row_mut(y + pad as usize)[pad as usize..][..w as usize]
                        .copy_from_slice(self.row(y));
                }
                Some(out)
            }
            SPECIAL_FX_BUMPMAP => {
                let depth = param.clamp(1, 15) as f64 * 0.35;
                let lum =
                    |[b, g, r, _]: Pixel| 0.299 * r as f64 + 0.587 * g as f64 + 0.114 * b as f64;
                Self::generate(w, h, |x, y| {
                    let v = round_channel(
                        128. + (lum(self.at(x + 1, y + 1)) - lum(self.at(x - 1, y - 1))) * depth,
                    );
                    [v, v, v, 255]
                })
            }
            SPECIAL_FX_SKETCH => {
                let mut gray = color_effect(self, COLOR_FX_GRAYSCALE)?;
                let blur =
                    color_effect(&gray, COLOR_FX_NEGATIVE)?.blur((param / 2).clamp(2, 12))?;
                for (p, q) in gray.data.iter_mut().zip(blur.data) {
                    let v = if q[0] == 255 {
                        255
                    } else {
                        round_channel(p[0] as f64 * 255. / (255. - q[0] as f64))
                    };
                    p[..3].fill(v);
                }
                Some(gray)
            }
            SPECIAL_FX_OILPAINT => {
                let r = (param / 4).clamp(1, 5);
                Self::generate(w, h, |x, y| {
                    let mut bins = [[0u32; 4]; 20];
                    for j in y - r..=y + r {
                        for i in x - r..=x + r {
                            let [b, g, r, _] = self.at(i, j).map(u32::from);
                            let bin = &mut bins[((r + g + b) * 20 / 768) as usize];
                            bin[0] += b;
                            bin[1] += g;
                            bin[2] += r;
                            bin[3] += 1;
                        }
                    }
                    let [b, g, r, n] = *bins.iter().rev().max_by_key(|v| v[3]).unwrap();
                    [(b / n) as u8, (g / n) as u8, (r / n) as u8, 255]
                })
            }
            SPECIAL_FX_LENS => {
                let (cx, cy) = (w as f64 * 0.5, h as f64 * 0.5);
                let scale = cx.min(cy);
                let strength = (o.param2 as f64 / 100.).clamp(-1., 1.);
                let exponent = if strength >= 0. {
                    1. + strength * 1.5
                } else {
                    1. / (1. - strength * 1.5)
                };
                Self::generate(w, h, |x, y| {
                    let (dx, dy) = ((x as f64 - cx) / scale, (y as f64 - cy) / scale);
                    let r = (dx * dx + dy * dy).sqrt();
                    if r > 1e-4 && r < 1. {
                        let f = r.powf(exponent) / r;
                        self.at(
                            (cx + dx * f * scale + 0.5) as i32,
                            (cy + dy * f * scale + 0.5) as i32,
                        )
                    } else {
                        self.at(x, y)
                    }
                })
            }
            _ => self.duplicate(),
        }
    }
    pub fn retouch(&self, s: &XRetouchStroke) -> Option<Self> {
        let mut out = self.duplicate()?;
        let radius = s.radius.max(2) as i64;
        let mut delta = [0.; 3];
        let mut samples = 0.;
        let hard = s.hardness.clamp(0.05, 0.99);
        let opacity = s.opacity.clamp(0.05, 1.);
        // Intersect both brush regions with the image before reading either.
        let offsets = |src: i32, dst: i32, len: i32| {
            let first = (-radius - 3).max(-i64::from(src.min(dst)));
            let last = (radius + 3).min(len as i64 - 1 - src.max(dst) as i64);
            first..=last
        };
        let xs = offsets(s.src_x, s.dst_x, self.width);
        let ys = offsets(s.src_y, s.dst_y, self.height);
        for healing in [true, false] {
            if healing && !s.is_healing {
                continue;
            }
            for dy in ys.clone() {
                for dx in xs.clone() {
                    let dist = ((dx as f64).powi(2) + (dy as f64).powi(2)).sqrt();
                    let ratio = dist / radius as f64;
                    if healing {
                        if dist < radius as f64 * 0.8 || dist > (radius + 3) as f64 {
                            continue;
                        }
                    } else if ratio > 1. {
                        continue;
                    }
                    let x = (s.dst_x as i64 + dx) as usize;
                    let y = (s.dst_y as i64 + dy) as usize;
                    let target = self.row(y)[x];
                    let source =
                        self.row((s.src_y as i64 + dy) as usize)[(s.src_x as i64 + dx) as usize];
                    if healing {
                        for c in 0..3 {
                            delta[c] += target[c] as f64 - source[c] as f64;
                        }
                        samples += 1.;
                    } else {
                        let a = opacity
                            * if ratio <= hard {
                                1.
                            } else {
                                ((ratio - hard) / (1. - hard) * std::f64::consts::FRAC_PI_2).cos()
                            };
                        let p = &mut out.row_mut(y)[x];
                        for c in 0..3 {
                            p[c] = round_channel(
                                target[c] as f64 * (1. - a) + (source[c] as f64 + delta[c]) * a,
                            );
                        }
                    }
                }
            }
            if healing && samples > 0. {
                delta = delta.map(|v| v / samples)
            }
        }
        Some(out)
    }
    pub fn redeye(&self, x: i32, y: i32, w: i32, h: i32) -> Option<Self> {
        let mut out = self.duplicate()?;
        let (rx, ry) = ((w as f64 * 0.5).max(2.), (h as f64 * 0.5).max(2.));
        for j in y.max(0)..=y.saturating_add(h).min(self.height - 1) {
            let dy = (j as f64 - (y as f64 + ry)) / ry;
            for i in x.max(0)..=x.saturating_add(w).min(self.width - 1) {
                let dx = (i as f64 - (x as f64 + rx)) / rx;
                let d = dx * dx + dy * dy;
                if d > 1. {
                    continue;
                }
                let p = &mut out.row_mut(j as usize)[i as usize];
                let [b, g, r, _] = p.map(f64::from);
                if r > 230. && g > 215. && b > 215. {
                    continue;
                }
                let gb = (g + b) * 0.5;
                let ratio = r / gb.max(1.);
                if ratio > 1.45 && r > 60. {
                    let strength = ((ratio - 1.45) * 1.4).clamp(0.25, 1.) * (1. - d * d);
                    for (v, a) in p
                        .iter_mut()
                        .zip([strength * 0.35, strength * 0.35, strength])
                    {
                        *v = round_channel(*v as f64 * (1. - a) + gb * 0.70 * a);
                    }
                }
            }
        }
        Some(out)
    }
}

// Stream one packet or scan line at a time. A truncated packet must never
// leave a partially decoded image in the editor.
pub fn decode_tga(mut reader: impl std::io::Read) -> Option<XImage> {
    let mut hdr = [0; 18];
    reader.read_exact(&mut hdr).ok()?;
    if hdr[1] != 0 || !matches!(hdr[2], 2 | 10) || !matches!(hdr[16], 24 | 32) {
        return None;
    }
    let w = u16::from_le_bytes([hdr[12], hdr[13]]) as usize;
    let h = u16::from_le_bytes([hdr[14], hdr[15]]) as usize;
    reader.read_exact(&mut [0; 255][..hdr[0] as usize]).ok()?;
    let mut img = XImage::new(w as i32, h as i32)?;
    let bytes = (hdr[16] / 8) as usize;
    let mut pos = 0;
    while pos < w * h {
        let mut packet = [0];
        if hdr[2] == 10 {
            reader.read_exact(&mut packet).ok()?;
        }
        let count = (packet[0] & 127) as usize + 1;
        if count > w * h - pos {
            return None;
        }
        let mut pixel = [0, 0, 0, 255];
        for i in 0..count {
            if i == 0 || packet[0] & 128 == 0 {
                reader.read_exact(&mut pixel[..bytes]).ok()?;
            }
            let y = if hdr[17] & 32 != 0 {
                pos / w
            } else {
                h - 1 - pos / w
            };
            let x = if hdr[17] & 16 != 0 {
                w - 1 - pos % w
            } else {
                pos % w
            };
            img.row_mut(y)[x] = pixel;
            pos += 1;
        }
    }
    Some(img)
}

pub fn decode_pcx(mut reader: impl std::io::Read) -> Option<XImage> {
    let mut hdr = [0; 128];
    reader.read_exact(&mut hdr).ok()?;
    if hdr[0] != 10 || hdr[2] > 1 || hdr[3] != 8 || hdr[65] != 3 {
        return None;
    }
    let word = |i: usize| i32::from(u16::from_le_bytes([hdr[i], hdr[i + 1]]));
    let (w, h, bpl) = (word(8) - word(4) + 1, word(10) - word(6) + 1, word(66));
    if bpl < w {
        return None;
    }
    let mut img = XImage::new(w, h)?;
    let bpl = bpl as usize;
    let mut scan = vec![0; 3 * bpl];
    for row in img.data.chunks_exact_mut(w as usize) {
        let mut pos = 0;
        while pos < scan.len() {
            let mut value = [0];
            reader.read_exact(&mut value).ok()?;
            let count = if hdr[2] == 1 && value[0] & 192 == 192 {
                let n = (value[0] & 63) as usize;
                if n == 0 {
                    return None;
                }
                reader.read_exact(&mut value).ok()?;
                n
            } else {
                1
            };
            scan.get_mut(pos..pos + count)?.fill(value[0]);
            pos += count;
        }
        for (x, p) in row.iter_mut().enumerate() {
            *p = [scan[2 * bpl + x], scan[bpl + x], scan[x], 255];
        }
    }
    Some(img)
}

pub fn montage(
    o: &XMontageOpts,
    count: usize,
    mut load: impl FnMut(usize) -> Option<Box<XImage>>,
) -> Option<XImage> {
    let w = if o.canvas_w < 320 { 1280 } else { o.canvas_w };
    let h = if o.canvas_h < 240 { 720 } else { o.canvas_h };
    let mut canvas = XImage::new(w, h)?;
    canvas.data.fill(background(o.bg_color));
    if count == 0 {
        return Some(canvas);
    }
    let cols = (count as f64 * (w as f64 / h as f64)).sqrt().ceil().max(1.) as usize;
    let cw = w as f64 / cols as f64;
    let ch = h as f64 / count.div_ceil(cols) as f64;
    let mut seed = if o.seed == 0 { 42 } else { o.seed };
    let fw = if o.frame_width > 0 { o.frame_width } else { 10 };
    let pad = fw.checked_mul(2)?;
    for i in 0..count {
        let Some(src) = load(i) else { continue };
        let scale = (cw * 0.8 / src.width as f64).min(ch * 0.8 / src.height as f64);
        let dw = ((src.width as f64 * scale) as i32).max(16);
        let dh = ((src.height as f64 * scale) as i32).max(16);
        let Some(resized) = src.resize(dw, dh, RESAMPLE_LANCZOS2) else {
            continue;
        };
        drop(src);
        let mut placed = XImage::new(dw.checked_add(pad)?, dh.checked_add(pad)?)?;
        placed.data.fill(background(o.frame_color));
        for y in 0..dh as usize {
            placed.row_mut(y + fw as usize)[fw as usize..][..dw as usize]
                .copy_from_slice(resized.row(y));
        }
        drop(resized);
        if o.random_tilt {
            seed = seed.wrapping_mul(1664525).wrapping_add(1013904223);
            let angle = ((seed % 1000) as f64 / 500. - 1.) * 11.;
            if let Some(mut tilted) = placed.rotate(angle, 0x030201) {
                for p in &mut tilted.data {
                    if p[..3] == [3, 2, 1] {
                        p[3] = 0;
                    }
                }
                placed = tilted;
            }
        }
        let cx = (((i % cols) as f64 + 0.5) * cw) as i32 - placed.width / 2;
        let cy = (((i / cols) as f64 + 0.5) * ch) as i32 - placed.height / 2;
        for shadow in [true, false] {
            if shadow && !o.drop_shadow {
                continue;
            }
            let (left, top) = if shadow { (cx + 7, cy + 8) } else { (cx, cy) };
            for y in (-top).max(0)..placed.height.min(h - top) {
                let row = canvas.row_mut((y + top) as usize);
                for x in (-left).max(0)..placed.width.min(w - left) {
                    let p = placed.row(y as usize)[x as usize];
                    if p[3] < 128 {
                        continue;
                    }
                    let out = &mut row[(x + left) as usize];
                    if shadow {
                        for v in &mut out[..3] {
                            *v = (*v as f64 * 0.55) as u8;
                        }
                    } else {
                        *out = p;
                    }
                }
            }
        }
    }
    Some(canvas)
}

fn premultiplied(sums: [u64; 4], weight: u64) -> Pixel {
    if weight == 0 {
        return [0; 4];
    }
    let denom = weight * 255;
    sums.map(|v| ((v + denom / 2) / denom) as u8)
}
fn accumulate(sums: &mut [u64; 4], p: Pixel, weight: u64) {
    let a = weight * u64::from(p[3]);
    for c in 0..3 {
        sums[c] += a * u64::from(p[c]);
    }
    sums[3] += a * 255;
}

impl XImage {
    pub fn draw_alpha(
        &self,
        dst: &mut [Pixel],
        width: usize,
        origin: [i64; 2],
        source: [i32; 4],
        size: [i32; 2],
        smooth: bool,
        printer: bool,
    ) {
        let [sx, sy, sw, sh] = source;
        let [dw, dh] = size;
        let (dx, dy) = (sw as f64 / dw as f64, sh as f64 / dh as f64);
        let exact = sw == dw
            && sh == dh
            && sx >= 0
            && sy >= 0
            && sx <= self.width - sw
            && sy <= self.height - sh;
        for (y, row) in dst.chunks_exact_mut(width).enumerate() {
            let y = (origin[1] + y as i64) as f64;
            for (x, p) in row.iter_mut().enumerate() {
                let x = (origin[0] + x as i64) as f64;
                let mut sums = [0; 4];
                let mut weight = 1;
                if exact || !smooth {
                    let i = (sx as f64 + (x + 0.5) * dx) as i32;
                    let j = (sy as f64 + (y + 0.5) * dy) as i32;
                    if (0..self.width).contains(&i) && (0..self.height).contains(&j) {
                        accumulate(&mut sums, self.at(i, j), 1);
                    }
                } else if dx >= 1.8 || dy >= 1.8 {
                    let left = sx as f64 + x * dx;
                    let top = sy as f64 + y * dy;
                    let xs = (left as i32).max(0)..((left + dx).ceil() as i32).min(self.width);
                    let ys = (top as i32).max(0)..((top + dy).ceil() as i32).min(self.height);
                    weight = 0;
                    if !xs.is_empty() {
                        for j in ys {
                            for &pixel in &self.row(j as usize)[xs.start as usize..xs.end as usize]
                            {
                                accumulate(&mut sums, pixel, 1);
                                weight += 1;
                            }
                        }
                    }
                } else {
                    let taps = |v: f64| {
                        let floor = v.floor();
                        let k = floor as i64;
                        let fraction = ((v - floor) * 256. + 0.5) as u64;
                        [(k, 256 - fraction), (k.saturating_add(1), fraction)]
                    };
                    weight = 65536;
                    for (j, wy) in taps(sy as f64 + (y + 0.5) * dy - 0.5) {
                        for (i, wx) in taps(sx as f64 + (x + 0.5) * dx - 0.5) {
                            if (-1..=self.width as i64).contains(&i)
                                && (-1..=self.height as i64).contains(&j)
                            {
                                accumulate(&mut sums, self.at(i as i32, j as i32), wx * wy);
                            }
                        }
                    }
                }
                *p = premultiplied(sums, weight);
                if printer {
                    let inv = 255 - p[3];
                    for c in &mut p[..3] {
                        *c = c.saturating_add(inv)
                    }
                    p[3] = 255;
                }
            }
        }
    }
    pub fn clipboard_dib(&self, dst: &mut [u8], stride: usize) {
        for (row, src) in dst
            .chunks_exact_mut(stride)
            .zip(self.data.chunks_exact(self.width as usize).rev())
        {
            row.fill(0);
            for (out, p) in row.chunks_exact_mut(3).zip(src) {
                let a = p[3] as u32;
                for c in 0..3 {
                    out[c] = ((p[c] as u32 * a + 255 * (255 - a) + 127) / 255) as u8;
                }
            }
        }
    }
}

fn exif(
    data: &[u8],
    base: usize,
    out: &mut JpegHeaderInfo,
    mut meta: Option<&mut XMetadata>,
) -> Option<()> {
    let le = match data.get(..2)? {
        b"II" => true,
        b"MM" => false,
        _ => return None,
    };
    let word = |pos: usize| -> Option<u16> {
        let b = data.get(pos..pos + 2)?.try_into().ok()?;
        Some(if le {
            u16::from_le_bytes(b)
        } else {
            u16::from_be_bytes(b)
        })
    };
    let long = |pos: usize| -> Option<usize> {
        let b = data.get(pos..pos + 4)?.try_into().ok()?;
        Some(
            (if le {
                u32::from_le_bytes(b)
            } else {
                u32::from_be_bytes(b)
            }) as usize,
        )
    };

    // Only follow IFD0, its thumbnail directory and one EXIF subdirectory.
    // A corrupt file can point a directory back at itself.
    let root = long(4)?;
    let mut thumbnail = 0;
    let mut detail = 0;
    let (mut offset, mut length) = (0, 0);
    for index in 0..3 {
        let directory = match index {
            0 => root,
            1 => thumbnail,
            _ => detail,
        };
        if directory == 0 {
            continue;
        }
        let Some(n) = word(directory) else { continue };
        let start = directory + 2;
        let end = start + usize::from(n) * 12;
        if end > data.len() {
            continue;
        }
        if index == 0 {
            thumbnail = long(end).unwrap_or(0)
        }
        for entry in (start..end).step_by(12) {
            let tag = word(entry)?;
            let ty = word(entry + 2)?;
            let count = long(entry + 4)?;
            let offset_field = long(entry + 8)?;
            let unit = match ty {
                1 | 2 | 7 => 1,
                3 => 2,
                4 | 9 => 4,
                5 | 10 => 8,
                _ => continue,
            };
            let size = count.checked_mul(unit)?;
            let pos = if size > 4 { offset_field } else { entry + 8 };
            let Some(value) = data.get(pos..pos.checked_add(size)?) else {
                continue;
            };
            if value.is_empty() {
                continue;
            }
            let number = match ty {
                3 => word(pos)? as usize,
                4 => long(pos)?,
                _ => 0,
            };
            if index == 1 {
                match tag {
                    0x112 => out.thumb_orient = number as i32,
                    0x201 => offset = number,
                    0x202 => length = number,
                    _ => (),
                }
                continue;
            }
            if tag == 0x112 && ty == 3 && index == 0 {
                out.orient = number as i32;
            }
            let Some(fields) = meta.as_deref_mut() else {
                continue;
            };
            match tag {
                0x8769 if index == 0 && ty == 4 && count == 1 && number != root => detail = number,
                0x10f => copy_text(&mut fields.camera_make, value),
                0x110 => copy_text(&mut fields.camera_model, value),
                0x112 if ty == 3 => fields.orientation = number as i32,
                0x9003 | 0x132 if fields.date_taken[0] == 0 => {
                    copy_text(&mut fields.date_taken, value)
                }
                0x8827 if ty == 3 => copy_text(&mut fields.iso, number.to_string().as_bytes()),
                0x829a | 0x829d | 0x920a if ty == 5 => {
                    let (num, den) = (long(pos)?, long(pos + 4)?);
                    if den == 0 {
                        continue;
                    }
                    let v = num as f64 / den as f64;
                    match tag {
                        0x829a if num > 0 && num < den => copy_text(
                            &mut fields.exposure,
                            format!("1/{} s", den / num).as_bytes(),
                        ),
                        0x829a => copy_text(&mut fields.exposure, format!("{v:.2} s").as_bytes()),
                        0x829d => copy_text(&mut fields.fnumber, format!("f/{v:.1}").as_bytes()),
                        _ => copy_text(&mut fields.focal_length, format!("{v:.0} mm").as_bytes()),
                    }
                }
                _ => (),
            }
        }
    }
    if offset > 0
        && length > 64
        && data
            .get(offset..offset.checked_add(length)?)?
            .starts_with(&[255, 216])
    {
        out.thumb_off = (base + offset) as u64;
        out.thumb_len = length as u64;
    }
    Some(())
}

fn copy_text(dst: &mut [u16], bytes: &[u8]) {
    let first = bytes.split(|&b| b == 0).next().unwrap_or_default();
    let text = String::from_utf8_lossy(first);
    let mut n = 0;
    for ch in text.trim_end_matches([' ', '\r', '\n']).chars() {
        if n + ch.len_utf16() >= dst.len() {
            break;
        }
        n += ch.encode_utf16(&mut dst[n..]).len();
    }
    dst[n] = 0;
}

pub fn jpeg_info(data: &[u8]) -> JpegHeaderInfo {
    inspect_jpeg(data, None).0
}
pub fn inspect_jpeg<'a>(
    data: &'a [u8],
    mut meta: Option<&mut XMetadata>,
) -> (JpegHeaderInfo, Option<&'a [u8]>) {
    let mut comment = None;
    let mut info = JpegHeaderInfo {
        orient: 1,
        ..Default::default()
    };
    if !data.starts_with(&[255, 216]) {
        return (info, None);
    }
    let mut pos = 2;
    while data.get(pos) == Some(&255) {
        while data.get(pos) == Some(&255) {
            pos += 1;
        }
        let Some(&marker) = data.get(pos) else { break };
        pos += 1;
        if matches!(marker, 0xda | 0xd9) {
            break;
        }
        if (0xd0..=0xd7).contains(&marker) {
            continue;
        }
        let Some(len) = data.get(pos..pos + 2) else {
            break;
        };
        let len = u16::from_be_bytes([len[0], len[1]]) as usize;
        if len < 2 {
            break;
        }
        let Some(segment) = data.get(pos..pos + len) else {
            break;
        };
        if marker == 0xe1 && segment.get(2..8) == Some(b"Exif\0\0") {
            let _ = exif(&segment[8..], pos + 8, &mut info, meta.as_deref_mut());
        } else if marker == 0xfe && comment.is_none() {
            comment = Some(&segment[2..]);
        } else if matches!(marker,0xc0..=0xc3 | 0xc5..=0xc7 | 0xc9..=0xcb | 0xcd..=0xcf) && len >= 7
        {
            info.orig_h = u16::from_be_bytes([segment[3], segment[4]]) as i32;
            info.orig_w = u16::from_be_bytes([segment[5], segment[6]]) as i32;
            info.has_sof = info.orig_w > 0 && info.orig_h > 0;
            if meta.is_none() && comment.is_some() {
                break;
            }
        }
        pos += len;
    }
    (info, comment)
}
pub fn dimensions(ext: &str, mut file: impl std::io::Read) -> Option<(i32, i32)> {
    let mut hdr = [0; 26];
    let size = match ext {
        "jpg" | "jpeg" | "jpe" | "jfif" => {
            let mut buf = Vec::new();
            std::io::Read::read_to_end(&mut file.take(65536), &mut buf).ok()?;
            let info = jpeg_info(&buf);
            return info.has_sof.then_some((info.orig_w, info.orig_h));
        }
        "png" => 24,
        "bmp" | "dib" | "psd" | "psb" => 26,
        "tga" => 18,
        _ => return None,
    };
    file.read_exact(&mut hdr[..size]).ok()?;
    let (w, h) = match ext {
        "png" if &hdr[..4] == b"\x89PNG" && &hdr[12..16] == b"IHDR" => (
            i32::from_be_bytes(hdr[16..20].try_into().ok()?),
            i32::from_be_bytes(hdr[20..24].try_into().ok()?),
        ),
        "bmp" | "dib" if &hdr[..2] == b"BM" => (
            i32::from_le_bytes(hdr[18..22].try_into().ok()?),
            i32::from_le_bytes(hdr[22..26].try_into().ok()?).checked_abs()?,
        ),
        "psd" | "psb"
            if &hdr[..4] == b"8BPS" && matches!(u16::from_be_bytes([hdr[4], hdr[5]]), 1 | 2) =>
        {
            (
                i32::from_be_bytes(hdr[18..22].try_into().ok()?),
                i32::from_be_bytes(hdr[14..18].try_into().ok()?),
            )
        }
        "tga" => (
            u16::from_le_bytes([hdr[12], hdr[13]]) as i32,
            u16::from_le_bytes([hdr[14], hdr[15]]) as i32,
        ),
        _ => return None,
    };
    (w > 0 && h > 0).then_some((w, h))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn parallel_edits_preserve_pixels_and_reset_histograms() {
        let mut original = XImage::new(1031, 1023).unwrap();
        for (i, p) in original.pixels_mut().iter_mut().enumerate() {
            let v = i as u8;
            *p = [v, 255 - v, v, 255];
        }
        assert!(!original.has_alpha());
        original.pixels_mut().last_mut().unwrap()[3] = 254;
        assert!(original.has_alpha());
        let inverted = color_effect(&original, COLOR_FX_NEGATIVE).unwrap();
        for (&[b, g, r, a], &dest) in original.pixels().iter().zip(inverted.pixels()) {
            assert_eq!(dest, [255 - b, 255 - g, 255 - r, a]);
        }
        for steps in 1..=3 {
            let rotated = original.rotate90(steps).unwrap();
            assert_eq!(
                rotated.rotate90(-steps).unwrap().pixels(),
                original.pixels()
            );
        }
        let mut hist = XHistogram {
            red: [0; 256],
            green: [0; 256],
            blue: [0; 256],
            lum: [0; 256],
            max_count: 0,
            unique_colors: 0,
            total_pixels: 0,
            mean_lum: 0.0,
        };
        let caller = std::thread::current().id();
        original.with_histogram(&mut hist, || {
            assert_eq!(std::thread::current().id(), caller);
            let preview = original.downscale(517, 511).unwrap();
            assert_eq!(preview.pixels().len(), 517 * 511);
        });
        assert_eq!(hist.unique_colors, 256);
        assert_eq!(hist.total_pixels, 1031 * 1023);
        original.pixels_mut().fill([12, 34, 56, 255]);
        original.histogram(&mut hist);
        assert_eq!(hist.unique_colors, 1);
        assert_eq!(hist.red[56], 1031 * 1023);
        assert!(original
            .downscale(517, 511)
            .unwrap()
            .pixels()
            .iter()
            .all(|&p| p == [12, 34, 56, 255]));
    }

    #[test]
    fn preview_rounds_transparent_and_opaque_samples() {
        let mut img = XImage::new(4, 1).unwrap();
        img.pixels_mut().copy_from_slice(&[
            [0, 0, 0, 255],
            [255, 3, 1, 255],
            [100, 50, 70, 0],
            [4, 3, 2, 128],
        ]);
        assert_eq!(
            img.downscale(2, 1).unwrap().pixels(),
            &[[128, 2, 1, 255], [4, 3, 2, 64]]
        );
        assert_eq!(
            img.downscale(8, 2).unwrap().pixels().last(),
            Some(&[4, 3, 2, 128])
        );
    }

    #[test]
    fn edit_reference_pixels() {
        // Captured before replacing the pointer loops. Include varying alpha and
        // non-square dimensions so row order, rounding and channel changes show up.
        let mut p = XImage::new(19, 13).unwrap();
        for (i, b) in p.bytes_mut().iter_mut().enumerate() {
            *b = (i * 37 + i / 7 * 3) as u8;
        }
        let mut results = Vec::new();
        for alg in 0..RESAMPLE_COUNT {
            results.push(p.resize(11, 17, alg));
        }
        for type_ in 0..SPECIAL_FX_COUNT {
            results.push(p.effect(&XSpecialFxOpts {
                type_,
                param1: 9,
                param2: -37,
                bg_color: 0x13485c,
                fg_color: 0,
            }));
        }
        for is_healing in [false, true] {
            results.push(p.retouch(&XRetouchStroke {
                src_x: 4,
                src_y: 4,
                dst_x: 9,
                dst_y: 8,
                radius: 5,
                hardness: 0.6,
                opacity: 0.7,
                is_healing,
            }));
        }
        results.extend([
            p.rotate(33.0, 0xaacc33),
            p.blur(5),
            p.sharpen(1.7),
            p.redeye(1, 2, 12, 10),
            p.flip_v(),
            p.crop(-1, 5, 10, 99),
            p.downscale(9, 7),
            p.lighting(&XLightingOpts {
                shadows: 25.,
                highlights: -14.,
                contrast: 7.,
                saturation: 23.,
            }),
            p.colors(&XColorOpts {
                brightness: 10.,
                contrast: -8.,
                gamma: 1.1,
                hue: 48.,
                saturation: 14.,
                lightness: -11.,
                red: 1.,
                green: -4.,
                blue: 8.,
            }),
            p.levels(&XLevelsOpts {
                in_black: 13,
                in_white: 230,
                mid_gamma: 0.7,
                out_black: 5,
                out_white: 241,
                channel: 2,
            }),
            p.curves(&XCurvesOpts {
                y: [15., 40., 177., 161., 237.],
            }),
        ]);
        let expected: [u64; 30] = [
            1112953851108187245,
            10658153177939117004,
            6161280872649043082,
            9829278602449096644,
            15480687800374783259,
            8821062511903940471,
            13201413308763935640,
            3971052532253068430,
            1617454838300294733,
            3344185848736661585,
            14660109405204955961,
            5718075878437882038,
            15644167932322396747,
            5539964032530723498,
            12015065071058310203,
            9451626682981276108,
            8258751630927535259,
            3090234221756054160,
            17441967559649507431,
            14142006552738388406,
            13011239207536115451,
            11593580812693463423,
            3208262390268545238,
            10597833185469771131,
            3338035246783322501,
            14422851737168314287,
            9265414407128219064,
            1952088917739323103,
            8677556867583521547,
            1914967230565905379,
        ];
        assert_eq!(results.len(), expected.len());
        for (i, (result, want)) in results.into_iter().zip(expected).enumerate() {
            let sum = result
                .unwrap()
                .bytes()
                .iter()
                .fold(0u64, |v, &b| v.wrapping_mul(31).wrapping_add(b as u64));
            assert_eq!(sum, want, "edit {i}");
        }
    }
    #[test]
    fn layout_and_edges() {
        for (w, h) in [(0, 0), (-1, 1), (1, -1), (i32::MAX, 1), (65536, 65536)] {
            assert!(XImage::new(w, h).is_none())
        }
        let mut im = XImage::new(1, 1).unwrap();
        im.data[0] = [10, 20, 30, 80];
        assert_eq!(im.crop(i32::MAX, -1, i32::MIN, 1).unwrap().data, im.data);
        assert!(im.resize(10, 5, -1).is_none());
        assert!(im.rotate(f64::NAN, 0).is_none());
        assert_eq!(im.blur(i32::MAX).unwrap().data, im.data);
        let strip = XImage::generate(70000, 1, |x, _| [u8::from(x >= 35000), 0, 0, 255]).unwrap();
        assert_eq!(
            strip.downscale(2, 1).unwrap().data,
            [[0, 0, 0, 255], [1, 0, 0, 255]]
        );
    }
    #[test]
    fn reject_incomplete_packets() {
        let mut tga = [0u8; 22];
        tga[2] = 10;
        tga[12] = 2;
        tga[14] = 1;
        tga[16] = 24;
        tga[18..].copy_from_slice(&[129, 7, 8, 9]);
        for n in 0..tga.len() {
            assert!(decode_tga(&tga[..n]).is_none());
        }
        assert_eq!(decode_tga(&tga[..]).unwrap().data, [[7, 8, 9, 255]; 2]);
        tga[18] = 130;
        assert!(decode_tga(&tga[..]).is_none());
        let mut pcx = [0u8; 134];
        pcx[0] = 10;
        pcx[2] = 1;
        pcx[3] = 8;
        pcx[8] = 1;
        pcx[65] = 3;
        pcx[66] = 2;
        pcx[128..].copy_from_slice(&[194, 1, 194, 2, 194, 3]);
        assert_eq!(decode_pcx(&pcx[..]).unwrap().data, [[3, 2, 1, 255]; 2]);
        assert!(decode_pcx(&pcx[..133]).is_none());
        pcx[132] = 195;
        assert!(decode_pcx(&pcx[..]).is_none());
    }
    #[test]
    fn exif_offsets_stay_inside_segment() {
        let mut file = vec![
            255, 216, 255, 225, 0, 16, 69, 120, 105, 102, 0, 0, 73, 73, 42, 0, 255, 255, 255, 255,
        ];
        file.extend([255, 192, 0, 7, 8, 0, 13, 0, 19]);
        for n in 0..file.len() {
            assert!(!jpeg_info(&file[..n]).has_sof);
        }
        let info = jpeg_info(&file);
        assert_eq!(
            (info.orig_w, info.orig_h, info.orient, info.thumb_len),
            (19, 13, 1, 0)
        );
    }
    #[test]
    fn alpha_scaling_and_bottom_up_clipboard() {
        let mut im = XImage::new(1, 2).unwrap();
        im.data
            .copy_from_slice(&[[20, 40, 60, 255], [100, 0, 255, 0]]);
        let mut pixels = [[255; 4]; 2];
        im.draw_alpha(&mut pixels, 1, [0, 0], [0, 0, 1, 2], [1, 2], false, false);
        assert_eq!(pixels, [[20, 40, 60, 255], [0; 4]]);
        im.draw_alpha(
            &mut pixels[..1],
            1,
            [0, 0],
            [0, 0, 1, 2],
            [1, 1],
            true,
            false,
        );
        assert_eq!(pixels[0], [10, 20, 30, 128]);
        im.draw_alpha(&mut pixels, 1, [0, 0], [0, 0, 1, 2], [1, 2], true, true);
        assert_eq!(pixels[1], [255; 4]);
        let mut dib = [4; 8];
        im.clipboard_dib(&mut dib, 4);
        assert_eq!(dib, [255, 255, 255, 0, 20, 40, 60, 0]);
    }
}
