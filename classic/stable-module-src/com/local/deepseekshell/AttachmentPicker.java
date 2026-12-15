package com.local.deepseekshell;

import android.app.Activity;
import android.content.ContentResolver;
import android.content.ClipData;
import android.content.Intent;
import android.content.res.AssetFileDescriptor;
import android.database.Cursor;
import android.net.Uri;
import android.webkit.WebChromeClient;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.util.LinkedHashSet;

/** Opens a document provider, with a broad file-provider fallback for OEM devices. */
public final class AttachmentPicker {
    private AttachmentPicker() {}

    public static void start(Activity activity, boolean multiple, int requestCode) {
        launch(activity, multiple, requestCode, new String[0]);
    }

    public static void start(Activity activity, WebChromeClient.FileChooserParams params, int requestCode) {
        launch(activity, params.getMode() == WebChromeClient.FileChooserParams.MODE_OPEN_MULTIPLE,
                requestCode, params.getAcceptTypes());
    }

    private static void launch(Activity activity, boolean multiple, int requestCode, String[] accepted) {
        ChooserFallback.launch(action ->
                activity.startActivityForResult(intent(action, multiple, accepted), requestCode));
    }

    private static Intent intent(String action, boolean multiple, String[] accepted) {
        Intent intent = new Intent(action);
        intent.addCategory(Intent.CATEGORY_OPENABLE);
        intent.setType("*/*");
        intent.putExtra(Intent.EXTRA_ALLOW_MULTIPLE, multiple);
        intent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
        if (ChooserFallback.OPEN_DOCUMENT.equals(action))
            intent.addFlags(Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION);
        LinkedHashSet<String> types = new LinkedHashSet<>();
        if (accepted != null) for (String value : accepted) {
            if (value == null) continue;
            for (String item : value.split(",")) {
                String type = item.trim().toLowerCase(java.util.Locale.ROOT);
                // An extension or wildcard mixed with MIME filters must not hide valid files.
                if (!type.matches("[a-z0-9.+-]+/[a-z0-9.+*-]+")) return intent;
                types.add(type);
            }
        }
        if (types.size() == 1) intent.setType(types.iterator().next());
        else if (!types.isEmpty()) intent.putExtra(Intent.EXTRA_MIME_TYPES, types.toArray(new String[0]));
        return intent;
    }

    /** Some OEM gallery providers allow opening a URI but reject metadata queries. */
    public static Cursor safeQuery(ContentResolver resolver, Uri uri, String[] projection,
                                   String selection, String[] selectionArgs, String sortOrder) {
        try {
            return resolver.query(uri, projection, selection, selectionArgs, sortOrder);
        } catch (RuntimeException unsupportedMetadata) {
            return null;
        }
    }

    /** Virtual image documents may require a typed stream instead of openInputStream. */
    public static InputStream openStream(ContentResolver resolver, Uri uri) throws IOException {
        IOException firstFailure = null;
        try {
            InputStream stream = resolver.openInputStream(uri);
            if (stream != null) return stream;
        } catch (FileNotFoundException failure) {
            firstFailure = failure;
        }
        try {
            AssetFileDescriptor descriptor = resolver.openTypedAssetFileDescriptor(uri, "image/*", null);
            if (descriptor != null) return descriptor.createInputStream();
        } catch (FileNotFoundException failure) {
            if (firstFailure == null) firstFailure = failure;
        }
        if (firstFailure != null) throw firstFailure;
        throw new FileNotFoundException("所选附件无法读取，请尝试从系统文件管理器选择");
    }

    /** FileChooserParams does not handle every OEM gallery's EXTRA_STREAM result. */
    public static Uri[] parseResult(Activity activity, int resultCode, Intent data) {
        if (resultCode != Activity.RESULT_OK || data == null) return null;
        LinkedHashSet<Uri> selected = new LinkedHashSet<>();
        ClipData clips = data.getClipData();
        if (clips != null) for (int index = 0; index < clips.getItemCount(); index++) {
            Uri uri = clips.getItemAt(index).getUri();
            if (uri != null) selected.add(uri);
        }
        if (selected.isEmpty() && data.getData() != null) selected.add(data.getData());
        if (selected.isEmpty()) {
            try {
                android.os.Bundle extras = data.getExtras();
                Object stream = extras == null ? null : extras.get(Intent.EXTRA_STREAM);
                if (stream instanceof Uri) selected.add((Uri) stream);
                else if (stream instanceof Iterable<?>) {
                    for (Object item : (Iterable<?>) stream) if (item instanceof Uri) selected.add((Uri) item);
                } else if (stream instanceof Object[]) {
                    for (Object item : (Object[]) stream) if (item instanceof Uri) selected.add((Uri) item);
                }
            } catch (RuntimeException malformedResult) {
                return null;
            }
        }
        return selected.isEmpty() ? null : selected.toArray(new Uri[0]);
    }

}
