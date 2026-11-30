package com.netbase.app;

import android.content.ContentResolver;
import android.content.ContentUris;
import android.content.ContentValues;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.MediaStore;

import androidx.annotation.NonNull;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.FileInputStream;
import java.io.InputStream;
import java.io.OutputStream;

import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugin.common.MethodChannel;

public class MainActivity extends FlutterActivity {
    private static final String CHANNEL = "com.netbase.app/file_export";

    @Override
    public void configureFlutterEngine(@NonNull FlutterEngine flutterEngine) {
        super.configureFlutterEngine(flutterEngine);

        new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), CHANNEL)
                .setMethodCallHandler((call, result) -> {
                    try {
                        if ("readLatestXlsxFromDownloads".equals(call.method)) {
                            result.success(readLatestXlsxFromDownloads());
                            return;
                        }

                        if (!"saveXlsxToDownloads".equals(call.method)) {
                            result.notImplemented();
                            return;
                        }

                        String fileName = call.argument("fileName");
                        byte[] bytes = call.argument("bytes");
                        if (fileName == null || fileName.trim().isEmpty()) {
                            result.error("invalid_file_name", "File name is required", null);
                            return;
                        }
                        if (bytes == null || bytes.length == 0) {
                            result.error("empty_file", "File content is empty", null);
                            return;
                        }

                        result.success(saveXlsxToDownloads(fileName, bytes));
                    } catch (Exception error) {
                        result.error("save_failed", error.getMessage(), null);
                    }
                });
    }

    private String saveXlsxToDownloads(String fileName, byte[] bytes) throws Exception {
        String mimeType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
        String displayPath = Environment.DIRECTORY_DOWNLOADS + File.separator + "NetBase" + File.separator + fileName;

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            ContentResolver resolver = getContentResolver();
            ContentValues values = new ContentValues();
            values.put(MediaStore.MediaColumns.DISPLAY_NAME, fileName);
            values.put(MediaStore.MediaColumns.MIME_TYPE, mimeType);
            values.put(
                    MediaStore.MediaColumns.RELATIVE_PATH,
                    Environment.DIRECTORY_DOWNLOADS + File.separator + "NetBase"
            );

            Uri uri = resolver.insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, values);
            if (uri == null) {
                throw new IllegalStateException("Could not create file in Downloads/NetBase");
            }

            try (OutputStream stream = resolver.openOutputStream(uri)) {
                if (stream == null) {
                    throw new IllegalStateException("Could not open output stream");
                }
                stream.write(bytes);
                stream.flush();
            }
            return displayPath;
        }

        File directory = new File(
                Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS),
                "NetBase"
        );
        if (!directory.exists() && !directory.mkdirs()) {
            throw new IllegalStateException("Could not create Downloads/NetBase directory");
        }

        File file = new File(directory, fileName);
        try (FileOutputStream stream = new FileOutputStream(file)) {
            stream.write(bytes);
            stream.flush();
        }
        return file.getAbsolutePath();
    }

    private byte[] readLatestXlsxFromDownloads() throws Exception {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            ContentResolver resolver = getContentResolver();
            String relativePath = Environment.DIRECTORY_DOWNLOADS + File.separator + "NetBase" + File.separator;
            String[] projection = new String[] {
                    MediaStore.MediaColumns._ID,
                    MediaStore.MediaColumns.DISPLAY_NAME,
                    MediaStore.MediaColumns.RELATIVE_PATH,
                    MediaStore.MediaColumns.DATE_MODIFIED
            };
            String selection = MediaStore.MediaColumns.RELATIVE_PATH + "=? AND " +
                    MediaStore.MediaColumns.DISPLAY_NAME + " LIKE ?";
            String[] selectionArgs = new String[] { relativePath, "%.xlsx" };
            String sortOrder = MediaStore.MediaColumns.DATE_MODIFIED + " DESC";

            try (Cursor cursor = resolver.query(
                    MediaStore.Downloads.EXTERNAL_CONTENT_URI,
                    projection,
                    selection,
                    selectionArgs,
                    sortOrder
            )) {
                if (cursor == null || !cursor.moveToFirst()) {
                    throw new IllegalStateException("No XLSX file found in Downloads/NetBase");
                }

                int idColumn = cursor.getColumnIndexOrThrow(MediaStore.MediaColumns._ID);
                long id = cursor.getLong(idColumn);
                Uri fileUri = ContentUris.withAppendedId(
                        MediaStore.Downloads.EXTERNAL_CONTENT_URI,
                        id
                );
                try (InputStream stream = resolver.openInputStream(fileUri)) {
                    if (stream == null) {
                        throw new IllegalStateException("Could not open local XLSX file");
                    }
                    return readAllBytes(stream);
                }
            }
        }

        File directory = new File(
                Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS),
                "NetBase"
        );
        File[] files = directory.listFiles((dir, name) -> name.toLowerCase().endsWith(".xlsx"));
        if (files == null || files.length == 0) {
            throw new IllegalStateException("No XLSX file found in Downloads/NetBase");
        }

        File latest = files[0];
        for (File file : files) {
            if (file.lastModified() > latest.lastModified()) {
                latest = file;
            }
        }

        try (InputStream stream = new FileInputStream(latest)) {
            return readAllBytes(stream);
        }
    }

    private byte[] readAllBytes(InputStream stream) throws Exception {
        ByteArrayOutputStream buffer = new ByteArrayOutputStream();
        byte[] data = new byte[8192];
        int count;
        while ((count = stream.read(data)) != -1) {
            buffer.write(data, 0, count);
        }
        return buffer.toByteArray();
    }
}
