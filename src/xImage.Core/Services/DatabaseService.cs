using System.IO;
using Microsoft.Data.Sqlite;

namespace xImage.Core.Services;

public sealed record FileMetadataRecord(bool IsTagged, int Rating, int CustomOrder);
public sealed record CachedThumbnailRecord(byte[] JpegBytes, int ImageWidth, int ImageHeight);

public sealed class DatabaseService : IDisposable
{
    private readonly string _connectionString;
    private readonly object _lock = new();

    public string DatabasePath { get; }

    public DatabaseService(string databasePath)
    {
        DatabasePath = databasePath;
        var dir = Path.GetDirectoryName(databasePath);
        if (!string.IsNullOrWhiteSpace(dir))
        {
            Directory.CreateDirectory(dir);
        }

        _connectionString = new SqliteConnectionStringBuilder
        {
            DataSource = databasePath,
            Mode = SqliteOpenMode.ReadWriteCreate,
            Cache = SqliteCacheMode.Shared
        }.ToString();

        InitializeSchema();
    }

    private void InitializeSchema()
    {
        lock (_lock)
        {
            using var conn = new SqliteConnection(_connectionString);
            conn.Open();
            using var cmd = conn.CreateCommand();
            cmd.CommandText = """
                PRAGMA journal_mode = WAL;
                CREATE TABLE IF NOT EXISTS file_meta (
                    file_path TEXT PRIMARY KEY COLLATE NOCASE,
                    is_tagged INTEGER NOT NULL DEFAULT 0,
                    rating INTEGER NOT NULL DEFAULT 0,
                    custom_order INTEGER NOT NULL DEFAULT 0,
                    updated_utc TEXT NOT NULL
                );
                CREATE TABLE IF NOT EXISTS thumbnail_cache (
                    file_path TEXT PRIMARY KEY COLLATE NOCASE,
                    modified_ticks INTEGER NOT NULL,
                    file_size INTEGER NOT NULL,
                    thumb_size INTEGER NOT NULL,
                    image_width INTEGER NOT NULL,
                    image_height INTEGER NOT NULL,
                    jpeg_bytes BLOB NOT NULL
                );
                """;
            cmd.ExecuteNonQuery();
        }
    }

    public FileMetadataRecord GetFileMeta(string filePath)
    {
        lock (_lock)
        {
            using var conn = new SqliteConnection(_connectionString);
            conn.Open();
            using var cmd = conn.CreateCommand();
            cmd.CommandText = "SELECT is_tagged, rating, custom_order FROM file_meta WHERE file_path = $p;";
            cmd.Parameters.AddWithValue("$p", filePath);
            using var reader = cmd.ExecuteReader();
            if (reader.Read())
            {
                return new FileMetadataRecord(
                    reader.GetInt32(0) != 0,
                    reader.GetInt32(1),
                    reader.GetInt32(2));
            }
            return new FileMetadataRecord(false, 0, 0);
        }
    }

    public Dictionary<string, FileMetadataRecord> GetFolderMeta(string folderPath)
    {
        var result = new Dictionary<string, FileMetadataRecord>(StringComparer.OrdinalIgnoreCase);
        var prefix = folderPath.TrimEnd(Path.DirectorySeparatorChar, Path.AltDirectorySeparatorChar) + Path.DirectorySeparatorChar;
        lock (_lock)
        {
            using var conn = new SqliteConnection(_connectionString);
            conn.Open();
            using var cmd = conn.CreateCommand();
            cmd.CommandText = "SELECT file_path, is_tagged, rating, custom_order FROM file_meta WHERE file_path LIKE $prefix;";
            cmd.Parameters.AddWithValue("$prefix", prefix + "%");
            using var reader = cmd.ExecuteReader();
            while (reader.Read())
            {
                result[reader.GetString(0)] = new FileMetadataRecord(
                    reader.GetInt32(1) != 0,
                    reader.GetInt32(2),
                    reader.GetInt32(3));
            }
        }
        return result;
    }

    public void SetTagged(string filePath, bool isTagged)
    {
        var current = GetFileMeta(filePath);
        UpsertFileMeta(filePath, isTagged, current.Rating, current.CustomOrder);
    }

    public void SetRating(string filePath, int rating)
    {
        var current = GetFileMeta(filePath);
        UpsertFileMeta(filePath, current.IsTagged, Math.Clamp(rating, 0, 5), current.CustomOrder);
    }

    public void SetCustomOrder(string filePath, int order)
    {
        var current = GetFileMeta(filePath);
        UpsertFileMeta(filePath, current.IsTagged, current.Rating, order);
    }

    public void UpsertFileMeta(string filePath, bool isTagged, int rating, int customOrder)
    {
        lock (_lock)
        {
            using var conn = new SqliteConnection(_connectionString);
            conn.Open();
            using var cmd = conn.CreateCommand();
            cmd.CommandText = """
                INSERT INTO file_meta (file_path, is_tagged, rating, custom_order, updated_utc)
                VALUES ($p, $t, $r, $o, $u)
                ON CONFLICT(file_path) DO UPDATE SET
                    is_tagged = excluded.is_tagged,
                    rating = excluded.rating,
                    custom_order = excluded.custom_order,
                    updated_utc = excluded.updated_utc;
                """;
            cmd.Parameters.AddWithValue("$p", filePath);
            cmd.Parameters.AddWithValue("$t", isTagged ? 1 : 0);
            cmd.Parameters.AddWithValue("$r", Math.Clamp(rating, 0, 5));
            cmd.Parameters.AddWithValue("$o", customOrder);
            cmd.Parameters.AddWithValue("$u", DateTime.UtcNow.ToString("O"));
            cmd.ExecuteNonQuery();
        }
    }

    public void RenameFileEntry(string oldPath, string newPath)
    {
        lock (_lock)
        {
            using var conn = new SqliteConnection(_connectionString);
            conn.Open();
            using var cmd = conn.CreateCommand();
            cmd.CommandText = """
                UPDATE OR REPLACE file_meta SET file_path = $new WHERE file_path = $old;
                UPDATE OR REPLACE thumbnail_cache SET file_path = $new WHERE file_path = $old;
                """;
            cmd.Parameters.AddWithValue("$old", oldPath);
            cmd.Parameters.AddWithValue("$new", newPath);
            cmd.ExecuteNonQuery();
        }
    }

    public CachedThumbnailRecord? GetCachedThumbnail(string filePath, long modifiedTicks, long fileSize, int thumbSize)
    {
        lock (_lock)
        {
            using var conn = new SqliteConnection(_connectionString);
            conn.Open();
            using var cmd = conn.CreateCommand();
            cmd.CommandText = """
                SELECT jpeg_bytes, image_width, image_height
                FROM thumbnail_cache
                WHERE file_path = $p AND modified_ticks = $m AND file_size = $s AND thumb_size = $ts;
                """;
            cmd.Parameters.AddWithValue("$p", filePath);
            cmd.Parameters.AddWithValue("$m", modifiedTicks);
            cmd.Parameters.AddWithValue("$s", fileSize);
            cmd.Parameters.AddWithValue("$ts", thumbSize);
            using var reader = cmd.ExecuteReader();
            if (reader.Read())
            {
                return new CachedThumbnailRecord(
                    (byte[])reader["jpeg_bytes"],
                    reader.GetInt32(1),
                    reader.GetInt32(2));
            }
            return null;
        }
    }

    public void SaveCachedThumbnail(string filePath, long modifiedTicks, long fileSize, int thumbSize, int imageWidth, int imageHeight, byte[] jpegBytes)
    {
        lock (_lock)
        {
            using var conn = new SqliteConnection(_connectionString);
            conn.Open();
            using var cmd = conn.CreateCommand();
            cmd.CommandText = """
                INSERT INTO thumbnail_cache (file_path, modified_ticks, file_size, thumb_size, image_width, image_height, jpeg_bytes)
                VALUES ($p, $m, $s, $ts, $w, $h, $b)
                ON CONFLICT(file_path) DO UPDATE SET
                    modified_ticks = excluded.modified_ticks,
                    file_size = excluded.file_size,
                    thumb_size = excluded.thumb_size,
                    image_width = excluded.image_width,
                    image_height = excluded.image_height,
                    jpeg_bytes = excluded.jpeg_bytes;
                """;
            cmd.Parameters.AddWithValue("$p", filePath);
            cmd.Parameters.AddWithValue("$m", modifiedTicks);
            cmd.Parameters.AddWithValue("$s", fileSize);
            cmd.Parameters.AddWithValue("$ts", thumbSize);
            cmd.Parameters.AddWithValue("$w", imageWidth);
            cmd.Parameters.AddWithValue("$h", imageHeight);
            cmd.Parameters.AddWithValue("$b", jpegBytes);
            cmd.ExecuteNonQuery();
        }
    }

    public void ClearThumbnailCache()
    {
        lock (_lock)
        {
            using var conn = new SqliteConnection(_connectionString);
            conn.Open();
            using var cmd = conn.CreateCommand();
            cmd.CommandText = "DELETE FROM thumbnail_cache; VACUUM;";
            cmd.ExecuteNonQuery();
        }
    }

    public void Dispose()
    {
        SqliteConnection.ClearAllPools();
    }
}
