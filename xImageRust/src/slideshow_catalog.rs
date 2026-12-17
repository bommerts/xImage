use super::*;
pub static mut g_transitions: [XSlideshowTransition; 156] = [
    XSlideshowTransition {
        id: 1i32,
        name: (windows_sys::w!("Crossfade") as *mut u16),
        category: (windows_sys::w!("Fade") as *mut u16),
        kind: 0i32,
        angle_deg: 0i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 2i32,
        name: (windows_sys::w!("Smooth Dissolve") as *mut u16),
        category: (windows_sys::w!("Fade") as *mut u16),
        kind: 0i32,
        angle_deg: 0i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 3i32,
        name: (windows_sys::w!("Fade Through Black") as *mut u16),
        category: (windows_sys::w!("Fade") as *mut u16),
        kind: 0i32,
        angle_deg: 0i32,
        segments: 3i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 4i32,
        name: (windows_sys::w!("Fade Through White") as *mut u16),
        category: (windows_sys::w!("Fade") as *mut u16),
        kind: 0i32,
        angle_deg: 0i32,
        segments: 4i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 5i32,
        name: (windows_sys::w!("Fade Through Dark Gray") as *mut u16),
        category: (windows_sys::w!("Fade") as *mut u16),
        kind: 0i32,
        angle_deg: 0i32,
        segments: 5i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 6i32,
        name: (windows_sys::w!("Soft Flash Fade") as *mut u16),
        category: (windows_sys::w!("Fade") as *mut u16),
        kind: 0i32,
        angle_deg: 0i32,
        segments: 6i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 7i32,
        name: (windows_sys::w!("Fade & Zoom In") as *mut u16),
        category: (windows_sys::w!("Fade") as *mut u16),
        kind: 3i32,
        angle_deg: 0i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 8i32,
        name: (windows_sys::w!("Fade & Zoom Out") as *mut u16),
        category: (windows_sys::w!("Fade") as *mut u16),
        kind: 3i32,
        angle_deg: 0i32,
        segments: 1i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 9i32,
        name: (windows_sys::w!("Fade & Pan Left") as *mut u16),
        category: (windows_sys::w!("Fade") as *mut u16),
        kind: 2i32,
        angle_deg: 180i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 10i32,
        name: (windows_sys::w!("Fade & Pan Right") as *mut u16),
        category: (windows_sys::w!("Fade") as *mut u16),
        kind: 2i32,
        angle_deg: 0i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 11i32,
        name: (windows_sys::w!("Hard Wipe Right") as *mut u16),
        category: (windows_sys::w!("Wipe") as *mut u16),
        kind: 1i32,
        angle_deg: 0i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 12i32,
        name: (windows_sys::w!("Hard Wipe Down-Right") as *mut u16),
        category: (windows_sys::w!("Wipe") as *mut u16),
        kind: 1i32,
        angle_deg: 45i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 13i32,
        name: (windows_sys::w!("Hard Wipe Down") as *mut u16),
        category: (windows_sys::w!("Wipe") as *mut u16),
        kind: 1i32,
        angle_deg: 90i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 14i32,
        name: (windows_sys::w!("Hard Wipe Down-Left") as *mut u16),
        category: (windows_sys::w!("Wipe") as *mut u16),
        kind: 1i32,
        angle_deg: 135i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 15i32,
        name: (windows_sys::w!("Hard Wipe Left") as *mut u16),
        category: (windows_sys::w!("Wipe") as *mut u16),
        kind: 1i32,
        angle_deg: 180i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 16i32,
        name: (windows_sys::w!("Hard Wipe Up-Left") as *mut u16),
        category: (windows_sys::w!("Wipe") as *mut u16),
        kind: 1i32,
        angle_deg: 225i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 17i32,
        name: (windows_sys::w!("Hard Wipe Up") as *mut u16),
        category: (windows_sys::w!("Wipe") as *mut u16),
        kind: 1i32,
        angle_deg: 270i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 18i32,
        name: (windows_sys::w!("Hard Wipe Up-Right") as *mut u16),
        category: (windows_sys::w!("Wipe") as *mut u16),
        kind: 1i32,
        angle_deg: 315i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 19i32,
        name: (windows_sys::w!("Soft Wipe Right") as *mut u16),
        category: (windows_sys::w!("Wipe") as *mut u16),
        kind: 1i32,
        angle_deg: 0i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 20i32,
        name: (windows_sys::w!("Soft Wipe Down-Right") as *mut u16),
        category: (windows_sys::w!("Wipe") as *mut u16),
        kind: 1i32,
        angle_deg: 45i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 21i32,
        name: (windows_sys::w!("Soft Wipe Down") as *mut u16),
        category: (windows_sys::w!("Wipe") as *mut u16),
        kind: 1i32,
        angle_deg: 90i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 22i32,
        name: (windows_sys::w!("Soft Wipe Down-Left") as *mut u16),
        category: (windows_sys::w!("Wipe") as *mut u16),
        kind: 1i32,
        angle_deg: 135i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 23i32,
        name: (windows_sys::w!("Soft Wipe Left") as *mut u16),
        category: (windows_sys::w!("Wipe") as *mut u16),
        kind: 1i32,
        angle_deg: 180i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 24i32,
        name: (windows_sys::w!("Soft Wipe Up-Left") as *mut u16),
        category: (windows_sys::w!("Wipe") as *mut u16),
        kind: 1i32,
        angle_deg: 225i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 25i32,
        name: (windows_sys::w!("Soft Wipe Up") as *mut u16),
        category: (windows_sys::w!("Wipe") as *mut u16),
        kind: 1i32,
        angle_deg: 270i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 26i32,
        name: (windows_sys::w!("Soft Wipe Up-Right") as *mut u16),
        category: (windows_sys::w!("Wipe") as *mut u16),
        kind: 1i32,
        angle_deg: 315i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 27i32,
        name: (windows_sys::w!("Double Band Wipe Right") as *mut u16),
        category: (windows_sys::w!("Wipe") as *mut u16),
        kind: 1i32,
        angle_deg: 0i32,
        segments: 4i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 28i32,
        name: (windows_sys::w!("Double Band Wipe Down-Right") as *mut u16),
        category: (windows_sys::w!("Wipe") as *mut u16),
        kind: 1i32,
        angle_deg: 45i32,
        segments: 4i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 29i32,
        name: (windows_sys::w!("Double Band Wipe Down") as *mut u16),
        category: (windows_sys::w!("Wipe") as *mut u16),
        kind: 1i32,
        angle_deg: 90i32,
        segments: 4i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 30i32,
        name: (windows_sys::w!("Double Band Wipe Down-Left") as *mut u16),
        category: (windows_sys::w!("Wipe") as *mut u16),
        kind: 1i32,
        angle_deg: 135i32,
        segments: 4i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 31i32,
        name: (windows_sys::w!("Double Band Wipe Left") as *mut u16),
        category: (windows_sys::w!("Wipe") as *mut u16),
        kind: 1i32,
        angle_deg: 180i32,
        segments: 4i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 32i32,
        name: (windows_sys::w!("Double Band Wipe Up-Left") as *mut u16),
        category: (windows_sys::w!("Wipe") as *mut u16),
        kind: 1i32,
        angle_deg: 225i32,
        segments: 4i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 33i32,
        name: (windows_sys::w!("Double Band Wipe Up") as *mut u16),
        category: (windows_sys::w!("Wipe") as *mut u16),
        kind: 1i32,
        angle_deg: 270i32,
        segments: 4i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 34i32,
        name: (windows_sys::w!("Double Band Wipe Up-Right") as *mut u16),
        category: (windows_sys::w!("Wipe") as *mut u16),
        kind: 1i32,
        angle_deg: 315i32,
        segments: 4i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 35i32,
        name: (windows_sys::w!("Slide In Right") as *mut u16),
        category: (windows_sys::w!("Slide") as *mut u16),
        kind: 2i32,
        angle_deg: 0i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 36i32,
        name: (windows_sys::w!("Slide In Down-Right") as *mut u16),
        category: (windows_sys::w!("Slide") as *mut u16),
        kind: 2i32,
        angle_deg: 45i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 37i32,
        name: (windows_sys::w!("Slide In Down") as *mut u16),
        category: (windows_sys::w!("Slide") as *mut u16),
        kind: 2i32,
        angle_deg: 90i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 38i32,
        name: (windows_sys::w!("Slide In Down-Left") as *mut u16),
        category: (windows_sys::w!("Slide") as *mut u16),
        kind: 2i32,
        angle_deg: 135i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 39i32,
        name: (windows_sys::w!("Slide In Left") as *mut u16),
        category: (windows_sys::w!("Slide") as *mut u16),
        kind: 2i32,
        angle_deg: 180i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 40i32,
        name: (windows_sys::w!("Slide In Up-Left") as *mut u16),
        category: (windows_sys::w!("Slide") as *mut u16),
        kind: 2i32,
        angle_deg: 225i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 41i32,
        name: (windows_sys::w!("Slide In Up") as *mut u16),
        category: (windows_sys::w!("Slide") as *mut u16),
        kind: 2i32,
        angle_deg: 270i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 42i32,
        name: (windows_sys::w!("Slide In Up-Right") as *mut u16),
        category: (windows_sys::w!("Slide") as *mut u16),
        kind: 2i32,
        angle_deg: 315i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 43i32,
        name: (windows_sys::w!("Push Right") as *mut u16),
        category: (windows_sys::w!("Push") as *mut u16),
        kind: 2i32,
        angle_deg: 0i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 44i32,
        name: (windows_sys::w!("Push Down-Right") as *mut u16),
        category: (windows_sys::w!("Push") as *mut u16),
        kind: 2i32,
        angle_deg: 45i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 45i32,
        name: (windows_sys::w!("Push Down") as *mut u16),
        category: (windows_sys::w!("Push") as *mut u16),
        kind: 2i32,
        angle_deg: 90i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 46i32,
        name: (windows_sys::w!("Push Down-Left") as *mut u16),
        category: (windows_sys::w!("Push") as *mut u16),
        kind: 2i32,
        angle_deg: 135i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 47i32,
        name: (windows_sys::w!("Push Left") as *mut u16),
        category: (windows_sys::w!("Push") as *mut u16),
        kind: 2i32,
        angle_deg: 180i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 48i32,
        name: (windows_sys::w!("Push Up-Left") as *mut u16),
        category: (windows_sys::w!("Push") as *mut u16),
        kind: 2i32,
        angle_deg: 225i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 49i32,
        name: (windows_sys::w!("Push Up") as *mut u16),
        category: (windows_sys::w!("Push") as *mut u16),
        kind: 2i32,
        angle_deg: 270i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 50i32,
        name: (windows_sys::w!("Push Up-Right") as *mut u16),
        category: (windows_sys::w!("Push") as *mut u16),
        kind: 2i32,
        angle_deg: 315i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 51i32,
        name: (windows_sys::w!("Cover Right") as *mut u16),
        category: (windows_sys::w!("Cover") as *mut u16),
        kind: 2i32,
        angle_deg: 0i32,
        segments: 3i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 52i32,
        name: (windows_sys::w!("Cover Down-Right") as *mut u16),
        category: (windows_sys::w!("Cover") as *mut u16),
        kind: 2i32,
        angle_deg: 45i32,
        segments: 3i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 53i32,
        name: (windows_sys::w!("Cover Down") as *mut u16),
        category: (windows_sys::w!("Cover") as *mut u16),
        kind: 2i32,
        angle_deg: 90i32,
        segments: 3i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 54i32,
        name: (windows_sys::w!("Cover Down-Left") as *mut u16),
        category: (windows_sys::w!("Cover") as *mut u16),
        kind: 2i32,
        angle_deg: 135i32,
        segments: 3i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 55i32,
        name: (windows_sys::w!("Cover Left") as *mut u16),
        category: (windows_sys::w!("Cover") as *mut u16),
        kind: 2i32,
        angle_deg: 180i32,
        segments: 3i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 56i32,
        name: (windows_sys::w!("Cover Up-Left") as *mut u16),
        category: (windows_sys::w!("Cover") as *mut u16),
        kind: 2i32,
        angle_deg: 225i32,
        segments: 3i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 57i32,
        name: (windows_sys::w!("Cover Up") as *mut u16),
        category: (windows_sys::w!("Cover") as *mut u16),
        kind: 2i32,
        angle_deg: 270i32,
        segments: 3i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 58i32,
        name: (windows_sys::w!("Cover Up-Right") as *mut u16),
        category: (windows_sys::w!("Cover") as *mut u16),
        kind: 2i32,
        angle_deg: 315i32,
        segments: 3i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 59i32,
        name: (windows_sys::w!("Uncover Right") as *mut u16),
        category: (windows_sys::w!("Uncover") as *mut u16),
        kind: 2i32,
        angle_deg: 0i32,
        segments: 4i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 60i32,
        name: (windows_sys::w!("Uncover Down-Right") as *mut u16),
        category: (windows_sys::w!("Uncover") as *mut u16),
        kind: 2i32,
        angle_deg: 45i32,
        segments: 4i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 61i32,
        name: (windows_sys::w!("Uncover Down") as *mut u16),
        category: (windows_sys::w!("Uncover") as *mut u16),
        kind: 2i32,
        angle_deg: 90i32,
        segments: 4i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 62i32,
        name: (windows_sys::w!("Uncover Down-Left") as *mut u16),
        category: (windows_sys::w!("Uncover") as *mut u16),
        kind: 2i32,
        angle_deg: 135i32,
        segments: 4i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 63i32,
        name: (windows_sys::w!("Uncover Left") as *mut u16),
        category: (windows_sys::w!("Uncover") as *mut u16),
        kind: 2i32,
        angle_deg: 180i32,
        segments: 4i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 64i32,
        name: (windows_sys::w!("Uncover Up-Left") as *mut u16),
        category: (windows_sys::w!("Uncover") as *mut u16),
        kind: 2i32,
        angle_deg: 225i32,
        segments: 4i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 65i32,
        name: (windows_sys::w!("Uncover Up") as *mut u16),
        category: (windows_sys::w!("Uncover") as *mut u16),
        kind: 2i32,
        angle_deg: 270i32,
        segments: 4i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 66i32,
        name: (windows_sys::w!("Uncover Up-Right") as *mut u16),
        category: (windows_sys::w!("Uncover") as *mut u16),
        kind: 2i32,
        angle_deg: 315i32,
        segments: 4i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 67i32,
        name: (windows_sys::w!("Zoom In Center") as *mut u16),
        category: (windows_sys::w!("Zoom") as *mut u16),
        kind: 3i32,
        angle_deg: 0i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 68i32,
        name: (windows_sys::w!("Zoom Out Center") as *mut u16),
        category: (windows_sys::w!("Zoom") as *mut u16),
        kind: 3i32,
        angle_deg: 0i32,
        segments: 1i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 69i32,
        name: (windows_sys::w!("Zoom In Top-Left") as *mut u16),
        category: (windows_sys::w!("Zoom") as *mut u16),
        kind: 3i32,
        angle_deg: 315i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 70i32,
        name: (windows_sys::w!("Zoom In Top-Right") as *mut u16),
        category: (windows_sys::w!("Zoom") as *mut u16),
        kind: 3i32,
        angle_deg: 45i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 71i32,
        name: (windows_sys::w!("Zoom In Bottom-Left") as *mut u16),
        category: (windows_sys::w!("Zoom") as *mut u16),
        kind: 3i32,
        angle_deg: 225i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 72i32,
        name: (windows_sys::w!("Zoom In Bottom-Right") as *mut u16),
        category: (windows_sys::w!("Zoom") as *mut u16),
        kind: 3i32,
        angle_deg: 135i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 73i32,
        name: (windows_sys::w!("Zoom Out Top-Left") as *mut u16),
        category: (windows_sys::w!("Zoom") as *mut u16),
        kind: 3i32,
        angle_deg: 315i32,
        segments: 2i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 74i32,
        name: (windows_sys::w!("Zoom Out Top-Right") as *mut u16),
        category: (windows_sys::w!("Zoom") as *mut u16),
        kind: 3i32,
        angle_deg: 45i32,
        segments: 2i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 75i32,
        name: (windows_sys::w!("Zoom Out Bottom-Left") as *mut u16),
        category: (windows_sys::w!("Zoom") as *mut u16),
        kind: 3i32,
        angle_deg: 225i32,
        segments: 2i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 76i32,
        name: (windows_sys::w!("Zoom Out Bottom-Right") as *mut u16),
        category: (windows_sys::w!("Zoom") as *mut u16),
        kind: 3i32,
        angle_deg: 135i32,
        segments: 2i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 77i32,
        name: (windows_sys::w!("Horizontal Stretch In") as *mut u16),
        category: (windows_sys::w!("Zoom") as *mut u16),
        kind: 3i32,
        angle_deg: 0i32,
        segments: 3i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 78i32,
        name: (windows_sys::w!("Vertical Stretch In") as *mut u16),
        category: (windows_sys::w!("Zoom") as *mut u16),
        kind: 3i32,
        angle_deg: 90i32,
        segments: 3i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 79i32,
        name: (windows_sys::w!("Horizontal Squeeze Out") as *mut u16),
        category: (windows_sys::w!("Zoom") as *mut u16),
        kind: 3i32,
        angle_deg: 0i32,
        segments: 3i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 80i32,
        name: (windows_sys::w!("Vertical Squeeze Out") as *mut u16),
        category: (windows_sys::w!("Zoom") as *mut u16),
        kind: 3i32,
        angle_deg: 90i32,
        segments: 3i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 81i32,
        name: (windows_sys::w!("Elastic Pop In") as *mut u16),
        category: (windows_sys::w!("Zoom") as *mut u16),
        kind: 3i32,
        angle_deg: 0i32,
        segments: 4i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 82i32,
        name: (windows_sys::w!("Ken Burns Cross-Zoom") as *mut u16),
        category: (windows_sys::w!("Zoom") as *mut u16),
        kind: 3i32,
        angle_deg: 0i32,
        segments: 5i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 83i32,
        name: (windows_sys::w!("Horizontal Blinds (4)") as *mut u16),
        category: (windows_sys::w!("Blinds") as *mut u16),
        kind: 4i32,
        angle_deg: 90i32,
        segments: 4i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 84i32,
        name: (windows_sys::w!("Horizontal Blinds (6)") as *mut u16),
        category: (windows_sys::w!("Blinds") as *mut u16),
        kind: 4i32,
        angle_deg: 90i32,
        segments: 6i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 85i32,
        name: (windows_sys::w!("Horizontal Blinds (8)") as *mut u16),
        category: (windows_sys::w!("Blinds") as *mut u16),
        kind: 4i32,
        angle_deg: 90i32,
        segments: 8i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 86i32,
        name: (windows_sys::w!("Horizontal Blinds (12)") as *mut u16),
        category: (windows_sys::w!("Blinds") as *mut u16),
        kind: 4i32,
        angle_deg: 90i32,
        segments: 12i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 87i32,
        name: (windows_sys::w!("Vertical Blinds (4)") as *mut u16),
        category: (windows_sys::w!("Blinds") as *mut u16),
        kind: 4i32,
        angle_deg: 0i32,
        segments: 4i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 88i32,
        name: (windows_sys::w!("Vertical Blinds (6)") as *mut u16),
        category: (windows_sys::w!("Blinds") as *mut u16),
        kind: 4i32,
        angle_deg: 0i32,
        segments: 6i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 89i32,
        name: (windows_sys::w!("Vertical Blinds (8)") as *mut u16),
        category: (windows_sys::w!("Blinds") as *mut u16),
        kind: 4i32,
        angle_deg: 0i32,
        segments: 8i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 90i32,
        name: (windows_sys::w!("Vertical Blinds (12)") as *mut u16),
        category: (windows_sys::w!("Blinds") as *mut u16),
        kind: 4i32,
        angle_deg: 0i32,
        segments: 12i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 91i32,
        name: (windows_sys::w!("Rev Horizontal Blinds (4)") as *mut u16),
        category: (windows_sys::w!("Blinds") as *mut u16),
        kind: 4i32,
        angle_deg: 270i32,
        segments: 4i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 92i32,
        name: (windows_sys::w!("Rev Horizontal Blinds (6)") as *mut u16),
        category: (windows_sys::w!("Blinds") as *mut u16),
        kind: 4i32,
        angle_deg: 270i32,
        segments: 6i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 93i32,
        name: (windows_sys::w!("Rev Horizontal Blinds (8)") as *mut u16),
        category: (windows_sys::w!("Blinds") as *mut u16),
        kind: 4i32,
        angle_deg: 270i32,
        segments: 8i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 94i32,
        name: (windows_sys::w!("Rev Horizontal Blinds (12)") as *mut u16),
        category: (windows_sys::w!("Blinds") as *mut u16),
        kind: 4i32,
        angle_deg: 270i32,
        segments: 12i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 95i32,
        name: (windows_sys::w!("Rev Vertical Blinds (4)") as *mut u16),
        category: (windows_sys::w!("Blinds") as *mut u16),
        kind: 4i32,
        angle_deg: 180i32,
        segments: 4i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 96i32,
        name: (windows_sys::w!("Rev Vertical Blinds (6)") as *mut u16),
        category: (windows_sys::w!("Blinds") as *mut u16),
        kind: 4i32,
        angle_deg: 180i32,
        segments: 6i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 97i32,
        name: (windows_sys::w!("Rev Vertical Blinds (8)") as *mut u16),
        category: (windows_sys::w!("Blinds") as *mut u16),
        kind: 4i32,
        angle_deg: 180i32,
        segments: 8i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 98i32,
        name: (windows_sys::w!("Rev Vertical Blinds (12)") as *mut u16),
        category: (windows_sys::w!("Blinds") as *mut u16),
        kind: 4i32,
        angle_deg: 180i32,
        segments: 12i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 99i32,
        name: (windows_sys::w!("Circle Iris Open") as *mut u16),
        category: (windows_sys::w!("Iris") as *mut u16),
        kind: 5i32,
        angle_deg: 0i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 100i32,
        name: (windows_sys::w!("Ellipse Iris Open") as *mut u16),
        category: (windows_sys::w!("Iris") as *mut u16),
        kind: 5i32,
        angle_deg: 0i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 101i32,
        name: (windows_sys::w!("Box Iris Open") as *mut u16),
        category: (windows_sys::w!("Iris") as *mut u16),
        kind: 5i32,
        angle_deg: 0i32,
        segments: 3i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 102i32,
        name: (windows_sys::w!("Diamond Iris Open") as *mut u16),
        category: (windows_sys::w!("Iris") as *mut u16),
        kind: 5i32,
        angle_deg: 0i32,
        segments: 4i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 103i32,
        name: (windows_sys::w!("Cross Iris Open") as *mut u16),
        category: (windows_sys::w!("Iris") as *mut u16),
        kind: 5i32,
        angle_deg: 0i32,
        segments: 5i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 104i32,
        name: (windows_sys::w!("Star Iris Open") as *mut u16),
        category: (windows_sys::w!("Iris") as *mut u16),
        kind: 5i32,
        angle_deg: 0i32,
        segments: 6i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 105i32,
        name: (windows_sys::w!("Rounded Box Open") as *mut u16),
        category: (windows_sys::w!("Iris") as *mut u16),
        kind: 5i32,
        angle_deg: 0i32,
        segments: 7i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 106i32,
        name: (windows_sys::w!("Octagon Iris Open") as *mut u16),
        category: (windows_sys::w!("Iris") as *mut u16),
        kind: 5i32,
        angle_deg: 0i32,
        segments: 8i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 107i32,
        name: (windows_sys::w!("Triangle Up Open") as *mut u16),
        category: (windows_sys::w!("Iris") as *mut u16),
        kind: 5i32,
        angle_deg: 0i32,
        segments: 9i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 108i32,
        name: (windows_sys::w!("Triangle Down Open") as *mut u16),
        category: (windows_sys::w!("Iris") as *mut u16),
        kind: 5i32,
        angle_deg: 0i32,
        segments: 10i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 109i32,
        name: (windows_sys::w!("Circle Iris Close") as *mut u16),
        category: (windows_sys::w!("Iris") as *mut u16),
        kind: 5i32,
        angle_deg: 0i32,
        segments: 1i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 110i32,
        name: (windows_sys::w!("Ellipse Iris Close") as *mut u16),
        category: (windows_sys::w!("Iris") as *mut u16),
        kind: 5i32,
        angle_deg: 0i32,
        segments: 2i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 111i32,
        name: (windows_sys::w!("Box Iris Close") as *mut u16),
        category: (windows_sys::w!("Iris") as *mut u16),
        kind: 5i32,
        angle_deg: 0i32,
        segments: 3i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 112i32,
        name: (windows_sys::w!("Diamond Iris Close") as *mut u16),
        category: (windows_sys::w!("Iris") as *mut u16),
        kind: 5i32,
        angle_deg: 0i32,
        segments: 4i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 113i32,
        name: (windows_sys::w!("Cross Iris Close") as *mut u16),
        category: (windows_sys::w!("Iris") as *mut u16),
        kind: 5i32,
        angle_deg: 0i32,
        segments: 5i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 114i32,
        name: (windows_sys::w!("Star Iris Close") as *mut u16),
        category: (windows_sys::w!("Iris") as *mut u16),
        kind: 5i32,
        angle_deg: 0i32,
        segments: 6i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 115i32,
        name: (windows_sys::w!("Rounded Box Close") as *mut u16),
        category: (windows_sys::w!("Iris") as *mut u16),
        kind: 5i32,
        angle_deg: 0i32,
        segments: 7i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 116i32,
        name: (windows_sys::w!("Octagon Iris Close") as *mut u16),
        category: (windows_sys::w!("Iris") as *mut u16),
        kind: 5i32,
        angle_deg: 0i32,
        segments: 8i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 117i32,
        name: (windows_sys::w!("Triangle Up Close") as *mut u16),
        category: (windows_sys::w!("Iris") as *mut u16),
        kind: 5i32,
        angle_deg: 0i32,
        segments: 9i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 118i32,
        name: (windows_sys::w!("Triangle Down Close") as *mut u16),
        category: (windows_sys::w!("Iris") as *mut u16),
        kind: 5i32,
        angle_deg: 0i32,
        segments: 10i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 119i32,
        name: (windows_sys::w!("Horizontal Split Out") as *mut u16),
        category: (windows_sys::w!("Split") as *mut u16),
        kind: 6i32,
        angle_deg: 90i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 120i32,
        name: (windows_sys::w!("Horizontal Split In") as *mut u16),
        category: (windows_sys::w!("Split") as *mut u16),
        kind: 6i32,
        angle_deg: 90i32,
        segments: 2i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 121i32,
        name: (windows_sys::w!("Vertical Split Out") as *mut u16),
        category: (windows_sys::w!("Split") as *mut u16),
        kind: 6i32,
        angle_deg: 0i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 122i32,
        name: (windows_sys::w!("Vertical Split In") as *mut u16),
        category: (windows_sys::w!("Split") as *mut u16),
        kind: 6i32,
        angle_deg: 0i32,
        segments: 2i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 123i32,
        name: (windows_sys::w!("Barn Doors Open Horiz") as *mut u16),
        category: (windows_sys::w!("Split") as *mut u16),
        kind: 6i32,
        angle_deg: 0i32,
        segments: 3i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 124i32,
        name: (windows_sys::w!("Barn Doors Close Horiz") as *mut u16),
        category: (windows_sys::w!("Split") as *mut u16),
        kind: 6i32,
        angle_deg: 0i32,
        segments: 3i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 125i32,
        name: (windows_sys::w!("Barn Doors Open Vert") as *mut u16),
        category: (windows_sys::w!("Split") as *mut u16),
        kind: 6i32,
        angle_deg: 90i32,
        segments: 3i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 126i32,
        name: (windows_sys::w!("Barn Doors Close Vert") as *mut u16),
        category: (windows_sys::w!("Split") as *mut u16),
        kind: 6i32,
        angle_deg: 90i32,
        segments: 3i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 127i32,
        name: (windows_sys::w!("Curtain Open Left-Right") as *mut u16),
        category: (windows_sys::w!("Split") as *mut u16),
        kind: 6i32,
        angle_deg: 0i32,
        segments: 4i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 128i32,
        name: (windows_sys::w!("Curtain Close Left-Right") as *mut u16),
        category: (windows_sys::w!("Split") as *mut u16),
        kind: 6i32,
        angle_deg: 0i32,
        segments: 4i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 129i32,
        name: (windows_sys::w!("Curtain Open Top-Bottom") as *mut u16),
        category: (windows_sys::w!("Split") as *mut u16),
        kind: 6i32,
        angle_deg: 90i32,
        segments: 4i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 130i32,
        name: (windows_sys::w!("Curtain Close Top-Bottom") as *mut u16),
        category: (windows_sys::w!("Split") as *mut u16),
        kind: 6i32,
        angle_deg: 90i32,
        segments: 4i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 131i32,
        name: (windows_sys::w!("Quad Split Open") as *mut u16),
        category: (windows_sys::w!("Split") as *mut u16),
        kind: 6i32,
        angle_deg: 45i32,
        segments: 4i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 132i32,
        name: (windows_sys::w!("Quad Split Close") as *mut u16),
        category: (windows_sys::w!("Split") as *mut u16),
        kind: 6i32,
        angle_deg: 45i32,
        segments: 4i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 133i32,
        name: (windows_sys::w!("Diagonal Split NE-SW") as *mut u16),
        category: (windows_sys::w!("Split") as *mut u16),
        kind: 6i32,
        angle_deg: 45i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 134i32,
        name: (windows_sys::w!("Diagonal Split NW-SE") as *mut u16),
        category: (windows_sys::w!("Split") as *mut u16),
        kind: 6i32,
        angle_deg: 135i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 135i32,
        name: (windows_sys::w!("Checkerboard 4x4") as *mut u16),
        category: (windows_sys::w!("Mosaic") as *mut u16),
        kind: 7i32,
        angle_deg: 0i32,
        segments: 4i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 136i32,
        name: (windows_sys::w!("Checkerboard 6x6") as *mut u16),
        category: (windows_sys::w!("Mosaic") as *mut u16),
        kind: 7i32,
        angle_deg: 0i32,
        segments: 6i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 137i32,
        name: (windows_sys::w!("Checkerboard 8x8") as *mut u16),
        category: (windows_sys::w!("Mosaic") as *mut u16),
        kind: 7i32,
        angle_deg: 0i32,
        segments: 8i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 138i32,
        name: (windows_sys::w!("Checkerboard 12x12") as *mut u16),
        category: (windows_sys::w!("Mosaic") as *mut u16),
        kind: 7i32,
        angle_deg: 0i32,
        segments: 12i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 139i32,
        name: (windows_sys::w!("Diagonal Tiles 4x4") as *mut u16),
        category: (windows_sys::w!("Mosaic") as *mut u16),
        kind: 7i32,
        angle_deg: 45i32,
        segments: 4i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 140i32,
        name: (windows_sys::w!("Diagonal Tiles 8x8") as *mut u16),
        category: (windows_sys::w!("Mosaic") as *mut u16),
        kind: 7i32,
        angle_deg: 45i32,
        segments: 8i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 141i32,
        name: (windows_sys::w!("Horizontal Comb 6") as *mut u16),
        category: (windows_sys::w!("Mosaic") as *mut u16),
        kind: 7i32,
        angle_deg: 0i32,
        segments: 6i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 142i32,
        name: (windows_sys::w!("Vertical Comb 6") as *mut u16),
        category: (windows_sys::w!("Mosaic") as *mut u16),
        kind: 7i32,
        angle_deg: 90i32,
        segments: 6i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 143i32,
        name: (windows_sys::w!("Random Horizontal Bars") as *mut u16),
        category: (windows_sys::w!("Mosaic") as *mut u16),
        kind: 7i32,
        angle_deg: 0i32,
        segments: 16i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 144i32,
        name: (windows_sys::w!("Random Vertical Bars") as *mut u16),
        category: (windows_sys::w!("Mosaic") as *mut u16),
        kind: 7i32,
        angle_deg: 90i32,
        segments: 16i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 145i32,
        name: (windows_sys::w!("Clock Sweep CW") as *mut u16),
        category: (windows_sys::w!("Radial") as *mut u16),
        kind: 8i32,
        angle_deg: 0i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 146i32,
        name: (windows_sys::w!("Clock Sweep CCW") as *mut u16),
        category: (windows_sys::w!("Radial") as *mut u16),
        kind: 8i32,
        angle_deg: 0i32,
        segments: 1i32,
        reverse: true,
    },
    XSlideshowTransition {
        id: 147i32,
        name: (windows_sys::w!("Double Wedge Sweep") as *mut u16),
        category: (windows_sys::w!("Radial") as *mut u16),
        kind: 8i32,
        angle_deg: 0i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 148i32,
        name: (windows_sys::w!("Quad Wheel Sweep") as *mut u16),
        category: (windows_sys::w!("Radial") as *mut u16),
        kind: 8i32,
        angle_deg: 0i32,
        segments: 4i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 149i32,
        name: (windows_sys::w!("Eight-Spoke Wheel") as *mut u16),
        category: (windows_sys::w!("Radial") as *mut u16),
        kind: 8i32,
        angle_deg: 0i32,
        segments: 8i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 150i32,
        name: (windows_sys::w!("Fan Open Top") as *mut u16),
        category: (windows_sys::w!("Radial") as *mut u16),
        kind: 8i32,
        angle_deg: 270i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 151i32,
        name: (windows_sys::w!("Spin In CW 90") as *mut u16),
        category: (windows_sys::w!("Rotate") as *mut u16),
        kind: 9i32,
        angle_deg: 90i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 152i32,
        name: (windows_sys::w!("Spin In CCW 90") as *mut u16),
        category: (windows_sys::w!("Rotate") as *mut u16),
        kind: 9i32,
        angle_deg: (-90i32),
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 153i32,
        name: (windows_sys::w!("Spin In 180") as *mut u16),
        category: (windows_sys::w!("Rotate") as *mut u16),
        kind: 9i32,
        angle_deg: 180i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 154i32,
        name: (windows_sys::w!("Spin In 360") as *mut u16),
        category: (windows_sys::w!("Rotate") as *mut u16),
        kind: 9i32,
        angle_deg: 360i32,
        segments: 1i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 155i32,
        name: (windows_sys::w!("Flip Horizontal") as *mut u16),
        category: (windows_sys::w!("Rotate") as *mut u16),
        kind: 9i32,
        angle_deg: 0i32,
        segments: 2i32,
        reverse: false,
    },
    XSlideshowTransition {
        id: 156i32,
        name: (windows_sys::w!("Flip Vertical") as *mut u16),
        category: (windows_sys::w!("Rotate") as *mut u16),
        kind: 9i32,
        angle_deg: 90i32,
        segments: 2i32,
        reverse: false,
    },
];

pub unsafe extern "C" fn xslide_get_transition_count() -> i32 {
    return (6240u64 / 40u64) as i32;
}

pub unsafe extern "C" fn xslide_get_transition(mut index: i32) -> *mut XSlideshowTransition {
    let cnt: i32 = xslide_get_transition_count();
    if (index < 0i32) || (index >= cnt) {
        index = 0i32;
    }
    return (std::ptr::addr_of_mut!(g_transitions[index as usize]));
}

pub unsafe extern "C" fn slide_mix(a: u32, b: u32, t: f64) -> u32 {
    if t <= (0i32 as f64) {
        return a;
    }
    if t >= (1i32 as f64) {
        return b;
    }
    let k: u32 = (t * (256i32 as f64)) as u32;
    let j: u32 = (256u32).wrapping_sub(k);
    let rb: u32 = (((a & 16711935u32) * j) + ((b & 16711935u32) * k)) >> 8i32;
    let g: u32 = (((a & 65280u32) * j) + ((b & 65280u32) * k)) >> 8i32;
    return ((rb & 16711935u32) | (g & 65280u32)) | 4278190080u32;
}

pub unsafe extern "C" fn slide_sample(
    frame: *mut u32,
    w: i32,
    h: i32,
    x: f64,
    y: f64,
    outside: u32,
) -> u32 {
    if (((x < (0i32 as f64)) || (x >= (1i32 as f64))) || (y < (0i32 as f64)))
        || (y >= (1i32 as f64))
    {
        return outside;
    }
    return *(frame).offset(
        ((((y * (h as f64)) as u64) * (w as u64)) + (((x * (w as f64)) as i32) as u64)) as isize,
    );
}

pub unsafe extern "C" fn slide_noise(mut seed: u32) -> f64 {
    seed = (seed ^ (seed >> 16i32)).wrapping_mul(2146121005u32);
    seed = (seed ^ (seed >> 15i32)).wrapping_mul(2221713035u32);
    return ((seed ^ (seed >> 16i32)) as f64) / 4294967296.0f64;
}

pub unsafe extern "C" fn iris_distance(shape: i32, u: f64, v: f64, aspect: f64) -> f64 {
    let x: f64 = fabs(u);
    let y: f64 = fabs(v);
    let hi: f64 = if x > y { x } else { y };
    let lo: f64 = if x < y { x } else { y };
    {
        match shape {
            1 => {
                return sqrt(
                    ((((x * x) * aspect) * aspect) + (y * y)) / ((aspect * aspect) + (1i32 as f64)),
                );
            }
            2 => {
                return sqrt(((x * x) + (y * y)) * 0.5f64);
            }
            3 => {
                return hi;
            }
            4 => {
                return (x + y) * 0.5f64;
            }
            5 => {
                return lo;
            }
            6 => {
                return (hi + (1.7f64 * lo)) / 2.7f64;
            }
            7 => {
                return sqrt(sqrt(((((x * x) * x) * x) + (((y * y) * y) * y)) * 0.5f64));
            }
            8 => {
                return (hi + (0.414214f64 * lo)) / 1.414214f64;
            }
            9 | 10 => {
                let z: f64 = if shape == 9i32 { v } else { -v };
                return if z > (((2i32 as f64) * x) - z) {
                    z / (3i32 as f64)
                } else {
                    (((2i32 as f64) * x) - z) / (3i32 as f64)
                };
            }
            _ => {
                return hi;
            }
        }
    }
}

pub unsafe extern "C" fn xslide_render(
    tr: *mut XSlideshowTransition,
    a: *mut u32,
    b: *mut u32,
    dst: *mut u32,
    w: i32,
    h: i32,
    t: f64,
) {
    if ((((((tr).is_null()) || ((a).is_null())) || ((b).is_null())) || ((dst).is_null()))
        || (w <= 0i32))
        || (h <= 0i32)
    {
        return;
    }
    if (t <= (0i32 as f64)) || (t >= (1i32 as f64)) {
        memcpy(
            (dst) as *mut c_void,
            (if t <= (0i32 as f64) { a } else { b }) as *mut c_void,
            (((w as u64) * (h as u64)) * 4u64) as usize,
        );
        return;
    }
    let tau: f64 = 6.283185307179586f64;
    let aspect: f64 = (w as f64) / (h as f64);
    let id: i32 = (*tr).id;
    let n: i32 = (*tr).segments;
    let rev: bool = (*tr).reverse;
    let angle: f64 = (((((*tr).angle_deg) as f64) * tau) / (360i32 as f64))
        * (if (*tr).kind == 9i32 {
            (1i32 as f64) - t
        } else {
            1i32 as f64
        });
    let cs: f64 = cos(angle);
    let sn: f64 = sin(angle);
    let dx: f64 = round(cs);
    let dy: f64 = round(sn);
    let scale: f64 = if id == 81i32 {
        (1i32 as f64) - ((((1i32 as f64) - t) * ((1i32 as f64) - t)) * cos(tau * t))
    } else {
        if (rev as i32) != 0 {
            (1i32 as f64) - t
        } else {
            t
        }
    };
    let flip: f64 = fabs(cos((tau * t) / (2i32 as f64)));
    {
        let mut j: i32 = 0i32;
        while j < h {
            {
                let y: f64 = ((j as f64) + 0.5f64) / (h as f64);
                let v: f64 = ((2i32 as f64) * y) - (1i32 as f64);
                {
                    let mut i: i32 = 0i32;
                    while i < w {
                        'step2: {
                            let x: f64 = ((i as f64) + 0.5f64) / (w as f64);
                            let u: f64 = ((2i32 as f64) * x) - (1i32 as f64);
                            let k: u64 = ((j as u64) * (w as u64)) + (i as u64);
                            let mut old: u32 = *(a).offset((k) as isize);
                            let mut next: u32 = *(b).offset((k) as isize);
                            let mut d: f64 = x;
                            if (id <= 10i32) || (id == 82i32) {
                                if id == 2i32 {
                                    (*(dst).offset((k) as isize)) = slide_mix(
                                        old,
                                        next,
                                        ((6i32 as f64) * t)
                                            - ((5i32 as f64) * slide_noise(k as u32)),
                                    );
                                    break 'step2;
                                }
                                if (id >= 3i32) && (id <= 5i32) {
                                    let color: u32 = (if id == 3i32 {
                                        0i32
                                    } else {
                                        if id == 4i32 {
                                            16777215i32
                                        } else {
                                            4210752i32
                                        }
                                    }) as u32;
                                    (*(dst).offset((k) as isize)) = if t < 0.5f64 {
                                        slide_mix(old, color, (2i32 as f64) * t)
                                    } else {
                                        slide_mix(color, next, ((2i32 as f64) * t) - (1i32 as f64))
                                    };
                                    break 'step2;
                                }
                                if ((id == 7i32) || (id == 8i32)) || (id == 82i32) {
                                    let z: f64 = if id == 7i32 {
                                        0.7f64 + (0.3f64 * t)
                                    } else {
                                        1.3f64 - (0.3f64 * t)
                                    };
                                    next = slide_sample(
                                        b,
                                        w,
                                        h,
                                        0.5f64 + (u / ((2i32 as f64) * z)),
                                        0.5f64 + (v / ((2i32 as f64) * z)),
                                        0u32,
                                    );
                                    if id == 82i32 {
                                        old = slide_sample(
                                            a,
                                            w,
                                            h,
                                            0.5f64 + (u / ((2i32 as f64) + (0.8f64 * t))),
                                            0.5f64 + (v / ((2i32 as f64) + (0.8f64 * t))),
                                            0u32,
                                        );
                                    }
                                } else {
                                    if (id == 9i32) || (id == 10i32) {
                                        old = slide_sample(
                                            a,
                                            w,
                                            h,
                                            x - ((0.25f64 * dx) * t),
                                            y,
                                            0u32,
                                        );
                                        next = slide_sample(
                                            b,
                                            w,
                                            h,
                                            x + ((0.25f64 * dx) * ((1i32 as f64) - t)),
                                            y,
                                            0u32,
                                        );
                                    }
                                }
                                (*(dst).offset((k) as isize)) = slide_mix(old, next, t);
                                if id == 6i32 {
                                    (*(dst).offset((k) as isize)) = slide_mix(
                                        *(dst).offset((k) as isize),
                                        16777215u32,
                                        ((3i32 as f64) * t) * ((1i32 as f64) - t),
                                    );
                                }
                                break 'step2;
                            }
                            'switch3: {
                                match (*tr).kind {
                                    1 => {
                                        d = 0.5f64
                                            + ((0.5f64 * ((cs * u) + (sn * v)))
                                                / (fabs(cs) + fabs(sn)));
                                        if n == 2i32 {
                                            (*(dst).offset((k) as isize)) = slide_mix(
                                                old,
                                                next,
                                                ((7i32 as f64) * t) - ((6i32 as f64) * d),
                                            );
                                            break 'step2;
                                        }
                                        if n == 4i32 {
                                            d = ((2i32 as f64) * d) - floor((2i32 as f64) * d);
                                        }
                                        break 'switch3;
                                    }
                                    2 => {
                                        if n == 4i32 {
                                            (*(dst).offset((k) as isize)) = slide_sample(
                                                a,
                                                w,
                                                h,
                                                x - (dx * t),
                                                y - (dy * t),
                                                next,
                                            );
                                        } else {
                                            if n == 1i32 {
                                                old = slide_mix(old, 0u32, t);
                                            }
                                            if n == 2i32 {
                                                old = slide_sample(
                                                    a,
                                                    w,
                                                    h,
                                                    x - (dx * t),
                                                    y - (dy * t),
                                                    0u32,
                                                );
                                            }
                                            (*(dst).offset((k) as isize)) = slide_sample(
                                                b,
                                                w,
                                                h,
                                                x + (dx * ((1i32 as f64) - t)),
                                                y + (dy * ((1i32 as f64) - t)),
                                                old,
                                            );
                                        }
                                        break 'step2;
                                    }
                                    3 => {
                                        let cx: f64 = if n == 2i32 {
                                            ((id - 69i32) % 2i32) as f64
                                        } else {
                                            0.5f64
                                        };
                                        let cy: f64 = if n == 2i32 {
                                            (((id - 69i32) / 2i32) % 2i32) as f64
                                        } else {
                                            0.5f64
                                        };
                                        let sx: f64 = if (n == 3i32) && (dy != 0.0) {
                                            x
                                        } else {
                                            cx + ((x - cx) / scale)
                                        };
                                        let sy: f64 = if (n == 3i32) && (dx != 0.0) {
                                            y
                                        } else {
                                            cy + ((y - cy) / scale)
                                        };
                                        (*(dst).offset((k) as isize)) = slide_sample(
                                            if (rev as i32) != 0 { a } else { b },
                                            w,
                                            h,
                                            sx,
                                            sy,
                                            if (rev as i32) != 0 { next } else { old },
                                        );
                                        break 'step2;
                                    }
                                    4 => {
                                        d = (if dy != 0.0 { y } else { x }) * (n as f64);
                                        d -= floor(d);
                                        break 'switch3;
                                    }
                                    5 => {
                                        d = iris_distance(n, u, v, aspect);
                                        break 'switch3;
                                    }
                                    6 => {
                                        if id >= 133i32 {
                                            d = fabs(u + (if id == 133i32 { v } else { -v }))
                                                * 0.5f64;
                                        } else {
                                            if id >= 131i32 {
                                                let gap: f64 = if (rev as i32) != 0 {
                                                    (1i32 as f64) - t
                                                } else {
                                                    t
                                                };
                                                let sx: f64 = x
                                                    + ((if u < (0i32 as f64) {
                                                        gap
                                                    } else {
                                                        -gap
                                                    }) * 0.5f64);
                                                let sy: f64 = y
                                                    + ((if v < (0i32 as f64) {
                                                        gap
                                                    } else {
                                                        -gap
                                                    }) * 0.5f64);
                                                (*(dst).offset((k) as isize)) =
                                                    if (fabs(u) < gap) || (fabs(v) < gap) {
                                                        if (rev as i32) != 0 {
                                                            old
                                                        } else {
                                                            next
                                                        }
                                                    } else {
                                                        slide_sample(
                                                            if (rev as i32) != 0 { b } else { a },
                                                            w,
                                                            h,
                                                            sx,
                                                            sy,
                                                            0u32,
                                                        )
                                                    };
                                                break 'step2;
                                            } else {
                                                if n == 2i32 {
                                                    d = fabs(if dx != 0.0 { u } else { v });
                                                } else {
                                                    let z: f64 = if dx != 0.0 { u } else { v };
                                                    let gap: f64 = if (rev as i32) != 0 {
                                                        (1i32 as f64) - t
                                                    } else {
                                                        t
                                                    };
                                                    let q: f64 = (fabs(z) - gap)
                                                        / (if n == 4i32 {
                                                            (1i32 as f64) - gap
                                                        } else {
                                                            1i32 as f64
                                                        });
                                                    let pos: f64 = 0.5f64
                                                        + ((if z < (0i32 as f64) {
                                                            -q
                                                        } else {
                                                            q
                                                        }) * 0.5f64);
                                                    (*(dst).offset((k) as isize)) = if q
                                                        < (0i32 as f64)
                                                    {
                                                        if (rev as i32) != 0 {
                                                            old
                                                        } else {
                                                            next
                                                        }
                                                    } else {
                                                        slide_sample(
                                                            if (rev as i32) != 0 { b } else { a },
                                                            w,
                                                            h,
                                                            if dx != 0.0 { pos } else { x },
                                                            if dx != 0.0 { y } else { pos },
                                                            0u32,
                                                        )
                                                    };
                                                    break 'step2;
                                                }
                                            }
                                        }
                                        break 'switch3;
                                    }
                                    7 => {
                                        let col: i32 = (x * (n as f64)) as i32;
                                        let row: i32 = (y * (n as f64)) as i32;
                                        if id <= 138i32 {
                                            d = (((((row + col) & 1i32) as f64)
                                                + (x * (n as f64)))
                                                - (col as f64))
                                                * 0.5f64;
                                        } else {
                                            if id <= 140i32 {
                                                d = (((row + col) as f64)
                                                    + (((((x * (n as f64)) - (col as f64))
                                                        + (y * (n as f64)))
                                                        - (row as f64))
                                                        * 0.5f64))
                                                    / (((2i32 * n) - 1i32) as f64);
                                            } else {
                                                if id <= 142i32 {
                                                    let pos: f64 = if dx != 0.0 { x } else { y };
                                                    d = if ((if dx != 0.0 { row } else { col })
                                                        & 1i32)
                                                        != 0
                                                    {
                                                        pos
                                                    } else {
                                                        (1i32 as f64) - pos
                                                    };
                                                } else {
                                                    d = slide_noise(
                                                        (if dx != 0.0 { row } else { col }) as u32,
                                                    );
                                                }
                                            }
                                        }
                                        break 'switch3;
                                    }
                                    8 => {
                                        d = atan2(u * aspect, -v) / tau;
                                        if id == 150i32 {
                                            d = fabs(d) * (2i32 as f64);
                                        } else {
                                            d *= n as f64;
                                            d -= floor(d);
                                        }
                                        break 'switch3;
                                    }
                                    9 => {
                                        if n == 1i32 {
                                            let sx: f64 = ((cs * u) - ((sn * v) / aspect))
                                                / ((2i32 as f64) * t);
                                            let sy: f64 = (((sn * u) * aspect) + (cs * v))
                                                / ((2i32 as f64) * t);
                                            (*(dst).offset((k) as isize)) = slide_sample(
                                                b,
                                                w,
                                                h,
                                                0.5f64 + sx,
                                                0.5f64 + sy,
                                                old,
                                            );
                                        } else {
                                            if flip < 0.0001f64 {
                                                (*(dst).offset((k) as isize)) = 0u32;
                                            } else {
                                                let sx: f64 = if (*tr).angle_deg != 0 {
                                                    x
                                                } else {
                                                    0.5f64 + (u / ((2i32 as f64) * flip))
                                                };
                                                let sy: f64 = if (*tr).angle_deg != 0 {
                                                    0.5f64 + (v / ((2i32 as f64) * flip))
                                                } else {
                                                    y
                                                };
                                                (*(dst).offset((k) as isize)) = slide_sample(
                                                    if t < 0.5f64 { a } else { b },
                                                    w,
                                                    h,
                                                    sx,
                                                    sy,
                                                    0u32,
                                                );
                                            }
                                        }
                                        break 'step2;
                                    }
                                    _ => {}
                                }
                            }
                            (*(dst).offset((k) as isize)) = if (if (rev as i32) != 0 {
                                (1i32 as f64) - d
                            } else {
                                d
                            }) < t
                            {
                                next
                            } else {
                                old
                            };
                        }
                        i += 1;
                    }
                }
            }
            j += 1;
        }
    }
}
