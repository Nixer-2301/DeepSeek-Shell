package com.local.deepseekshell;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import android.provider.OpenableColumns;
import java.io.File;
import java.io.FileNotFoundException;

/** Non-exported, read-only grants for verified APKs; no access to app/user data. */
public final class ApkUpdateProvider extends ContentProvider {
    @Override public boolean onCreate() { return true; }
    private File resolve(Uri uri) throws FileNotFoundException {
        String path = uri.getPath();
        if (getContext() == null || !"content".equals(uri.getScheme())
                || !(getContext().getPackageName() + ".apkupdate").equals(uri.getAuthority())
                || uri.getQuery() != null || uri.getFragment() != null
                || path == null || !path.matches("/[0-9a-f]{64}\\.apk"))
            throw new FileNotFoundException("无效的安装包路径");
        File root = new File(getContext().getCacheDir(), "apk-updates");
        File file = new File(root, path.substring(1));
        try {
            if (!file.getCanonicalFile().getParentFile().equals(root.getCanonicalFile()) || !file.isFile())
                throw new FileNotFoundException("安装包不存在");
        } catch (java.io.IOException error) { throw new FileNotFoundException("无法读取安装包"); }
        return file;
    }
    @Override public ParcelFileDescriptor openFile(Uri uri, String mode) throws FileNotFoundException {
        if (!"r".equals(mode)) throw new FileNotFoundException("安装包仅允许读取");
        return ParcelFileDescriptor.open(resolve(uri), ParcelFileDescriptor.MODE_READ_ONLY);
    }
    @Override public Cursor query(Uri uri, String[] projection, String selection, String[] args, String sort) {
        try {
            File file = resolve(uri);
            String[] columns = projection == null ? new String[]{OpenableColumns.DISPLAY_NAME, OpenableColumns.SIZE} : projection;
            MatrixCursor cursor = new MatrixCursor(columns, 1);
            Object[] row = new Object[columns.length];
            for (int i = 0; i < columns.length; i++) {
                if (OpenableColumns.DISPLAY_NAME.equals(columns[i])) row[i] = "DeepSeek-Shell-Free-update.apk";
                if (OpenableColumns.SIZE.equals(columns[i])) row[i] = file.length();
            }
            cursor.addRow(row); return cursor;
        } catch (FileNotFoundException error) { return null; }
    }
    @Override public String getType(Uri uri) { return "application/vnd.android.package-archive"; }
    @Override public Uri insert(Uri uri, ContentValues values) { throw new UnsupportedOperationException("read-only"); }
    @Override public int update(Uri uri, ContentValues values, String where, String[] args) { throw new UnsupportedOperationException("read-only"); }
    @Override public int delete(Uri uri, String where, String[] args) { throw new UnsupportedOperationException("read-only"); }
}
