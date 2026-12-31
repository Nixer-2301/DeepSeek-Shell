package com.local.deepseekshell;

import android.content.Intent;
import org.robolectric.shadows.ShadowLooper;
import android.view.View;
import android.widget.ProgressBar;
import android.widget.TextView;
import com.local.deepseekshell.MigrationArchiveWriter.Step;
import java.io.File;
import java.util.concurrent.TimeUnit;
import org.junit.After;
import org.junit.Before;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.shadow.api.Shadow;
import org.robolectric.shadows.ShadowActivity;
import org.robolectric.annotation.Config;
import org.robolectric.android.controller.ActivityController;
import org.robolectric.util.ReflectionHelpers;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class) @Config(manifest=Config.NONE,sdk=28)
public class MigrationProgressUiTest {
    private MigrationArchiveWriter.Progress job;
    private ActivityController<MigrationExportActivity> controller;

    @Before public void startWithPausedWorker() throws Exception {
        // Feed real progress callbacks without touching device data or waiting on real IO.
        Class<?> type=Class.forName(MigrationExportActivity.class.getName()+"$Export");
        job=(MigrationArchiveWriter.Progress) ReflectionHelpers.callConstructor(type);
        ReflectionHelpers.setStaticField(MigrationExportActivity.class,"active",job);
        controller=Robolectric.buildActivity(MigrationExportActivity.class).setup();
    }
    @After public void cleanup() {
        if(controller!=null) controller.pause().stop().destroy();
        ReflectionHelpers.setStaticField(MigrationExportActivity.class,"active",null);
    }
    private String label(String name) {
        TextView view=ReflectionHelpers.getField(controller.get(),name);
        return view.getText().toString();
    }
    private void tick() { ShadowLooper.idleMainLooper(200, TimeUnit.MILLISECONDS); }

    @Test public void showsRealStageCountsAndTimeWhileTheSameFileIsBusy() {
        ProgressBar bar=ReflectionHelpers.getField(controller.get(),"bar");
        assertTrue(bar.isIndeterminate());
        job.update(Step.FILES,"正在读取聊天分页",23,40);
        tick();
        assertEquals("步骤 1 / 5",label("stage"));
        assertEquals("正在读取聊天分页",label("detail"));
        assertTrue(label("amount").contains("23 / 40 个文件"));
        assertEquals(575,bar.getProgress());
        String before=label("clock");
        ShadowLooper.idleMainLooper(2, TimeUnit.SECONDS);
        assertNotEquals(before,label("clock"));
        assertEquals(575,bar.getProgress());
        job.update(Step.ZIP,"打包",1048576,4194304);
        tick();
        assertEquals("步骤 4 / 5",label("stage"));
        assertTrue(label("amount").contains("1.0 / 4.0 MB"));
        assertEquals(250,bar.getProgress());
        job.update(Step.VERIFY,"保存",0,0);
        tick();
        assertTrue(bar.isIndeterminate());
        assertNull(Shadow.<ShadowActivity>extract(controller.get()).getNextStartedActivity());
    }

    @Test public void resumesSameJobAndOpensBrowserOnlyOnceAfterSuccess() {
        job.update(Step.CHATS,"合并对话",2,5);
        controller.recreate();
        tick();
        assertEquals("步骤 2 / 5",label("stage"));
        assertSame(job,ReflectionHelpers.getStaticField(MigrationExportActivity.class,"active"));
        controller.pause();
        ReflectionHelpers.setField(job,"archive",new File("/fixture/backup.zip"));
        tick();
        assertNull(Shadow.<ShadowActivity>extract(controller.get()).getNextStartedActivity());
        controller.resume();
        tick();
        Intent intent=Shadow.<ShadowActivity>extract(controller.get()).getNextStartedActivity();
        assertEquals(Intent.ACTION_VIEW,intent.getAction());
        assertEquals("https://shell.nixer.top/?stable_download=1",intent.getDataString());
        controller.pause().resume();
        tick();
        assertNull(Shadow.<ShadowActivity>extract(controller.get()).getNextStartedActivity());
        assertTrue(label("status").contains(new File("/fixture/backup.zip").getAbsolutePath()));
    }

    @Test public void failureStopsTrackerAndDoesNotOpenBrowser() {
        job.update(Step.VERIFY,"校验",1,2);
        ReflectionHelpers.setField(job,"failure","ZIP 校验失败");
        tick();
        assertTrue(label("status").contains("校验并保存"));
        assertEquals("重试导出",label("action"));
        View tracker=ReflectionHelpers.getField(controller.get(),"tracker");
        assertEquals(View.GONE,tracker.getVisibility());
        assertNull(Shadow.<ShadowActivity>extract(controller.get()).getNextStartedActivity());
    }
}
