package com.local.deepseekshell;

import android.app.Activity;
import android.content.ClipData;
import android.content.Intent;
import android.net.Uri;
import java.util.ArrayList;
import java.util.Arrays;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class) @Config(manifest=Config.NONE,sdk=28)
public class AttachmentPickerTest {
    @Test public void acceptsMultiStreamResultsAndIgnoresDuplicates() {
        Uri one=Uri.parse("content://fixture/1"),two=Uri.parse("content://fixture/2");
        Intent data=new Intent().putParcelableArrayListExtra(Intent.EXTRA_STREAM,new ArrayList<>(Arrays.asList(one,two,one)));
        assertArrayEquals(new Uri[]{one,two},AttachmentPicker.parseResult(null,Activity.RESULT_OK,data));
        assertNull(AttachmentPicker.parseResult(null,Activity.RESULT_CANCELED,data));
        data.setClipData(ClipData.newRawUri("fixture",two));
        assertArrayEquals(new Uri[]{two},AttachmentPicker.parseResult(null,Activity.RESULT_OK,data));
    }
    @Test public void acceptsSingleStreamAndPrefersDataUri() {
        Uri one=Uri.parse("content://fixture/1"),two=Uri.parse("content://fixture/2");
        Intent data=new Intent().putExtra(Intent.EXTRA_STREAM,one);
        assertArrayEquals(new Uri[]{one},AttachmentPicker.parseResult(null,Activity.RESULT_OK,data));
        data.setData(two);
        assertArrayEquals(new Uri[]{two},AttachmentPicker.parseResult(null,Activity.RESULT_OK,data));
        assertNull(AttachmentPicker.parseResult(null,Activity.RESULT_OK,new Intent()));
    }
    @Test public void filtersOnlyCompleteMimeLists() throws Exception {
        java.lang.reflect.Method create=AttachmentPicker.class.getDeclaredMethod("intent",String.class,boolean.class,String[].class);
        create.setAccessible(true);
        Intent single=(Intent)create.invoke(null,Intent.ACTION_OPEN_DOCUMENT,true,new String[]{" IMAGE/PNG, image/png "});
        assertEquals("image/png",single.getType());
        Intent mixed=(Intent)create.invoke(null,Intent.ACTION_GET_CONTENT,false,new String[]{"image/*", ".pdf"});
        assertEquals("*/*",mixed.getType());assertFalse(mixed.hasExtra(Intent.EXTRA_MIME_TYPES));
        Intent filtered=(Intent)create.invoke(null,Intent.ACTION_OPEN_DOCUMENT,true,new String[]{"image/*,application/pdf"});
        assertArrayEquals(new String[]{"image/*","application/pdf"},filtered.getStringArrayExtra(Intent.EXTRA_MIME_TYPES));
    }
}
