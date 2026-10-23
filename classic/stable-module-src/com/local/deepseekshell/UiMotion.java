package com.local.deepseekshell;

import android.animation.*;
import android.app.*;
import android.graphics.Rect;
import android.os.Build;
import android.view.*;
import android.view.animation.DecelerateInterpolator;

/** One restrained motion language: fade + 6dp drift; never scale page content or stagger rows. */
final class UiMotion {
    static final long ENTER_MS=200,EXIT_MS=160,RESIZE_MS=240;
    private UiMotion(){}
    static boolean enabled(){return ValueAnimator.areAnimatorsEnabled();}
    static void noSystemTransition(Activity owner){owner.overridePendingTransition(0,0);if(Build.VERSION.SDK_INT>=34){owner.overrideActivityTransition(Activity.OVERRIDE_TRANSITION_OPEN,0,0);owner.overrideActivityTransition(Activity.OVERRIDE_TRANSITION_CLOSE,0,0);}}
    static void enterPage(Activity owner,View view){if(ShellPage.isPage(owner))ShellPage.activity(owner);noSystemTransition(owner);enter(view);}
    static void enter(View view){view.animate().cancel();view.setScaleX(1);view.setScaleY(1);if(!enabled()){view.setAlpha(1);view.setTranslationY(0);return;}view.setAlpha(0);view.setTranslationY(MarketUi.dp(view.getContext(),6));view.animate().withEndAction(null).setStartDelay(0).alpha(1).translationY(0).setDuration(ENTER_MS).setInterpolator(new DecelerateInterpolator(1.5f)).start();}
    static void exit(View view,Runnable end){view.animate().cancel();view.setScaleX(1);view.setScaleY(1);if(!enabled()){view.setAlpha(0);view.setTranslationY(0);end.run();return;}view.animate().withEndAction(end).setStartDelay(0).alpha(0).translationY(MarketUi.dp(view.getContext(),6)).setDuration(EXIT_MS).setInterpolator(new DecelerateInterpolator(1.5f)).start();}
    static void press(View view,boolean down){view.animate().cancel();view.setScaleX(1);view.setScaleY(1);if(!enabled()){view.setAlpha(1);return;}view.animate().withEndAction(null).setStartDelay(0).alpha(down?.72f:1).setDuration(down?70:100).start();}
    static void dialog(Dialog dialog){Window w=dialog.getWindow();if(w==null)return;ShellTheme.dialog(dialog);w.setWindowAnimations(0);enter(w.getDecorView());}

    /** Resizes real window bounds, so text is not stretched. Reversal starts at the current size. */
    static final class DialogBounds {
        final Dialog dialog;final Activity owner;ValueAnimator animator;boolean closed;
        DialogBounds(Dialog d,Activity a){dialog=d;owner=a;}
        void size(boolean full,boolean animate){
            Window window=dialog.getWindow();if(window==null||closed)return;Rect frame=new Rect();owner.getWindow().getDecorView().getWindowVisibleDisplayFrame(frame);
            int screenW=frame.width()>0?frame.width():owner.getResources().getDisplayMetrics().widthPixels;
            int screenH=frame.height()>0?frame.height():owner.getResources().getDisplayMetrics().heightPixels;
            int width=full?screenW:Math.min(screenW,owner.getResources().getDisplayMetrics().widthPixels-MarketUi.dp(owner,20));
            int height=full?screenH:Math.min(screenH,(int)(owner.getResources().getDisplayMetrics().heightPixels*.77f));
            resize(Math.max(1,width),Math.max(1,height),animate);
        }
        void resize(int width,int height,boolean animate){
            Window window=dialog.getWindow();if(window==null||closed)return;cancel();WindowManager.LayoutParams attrs=window.getAttributes();View decor=window.getDecorView();
            final int startW=attrs.width>0?attrs.width:Math.max(1,decor.getWidth()),startH=attrs.height>0?attrs.height:Math.max(1,decor.getHeight());
            if(!animate||!enabled()||!dialog.isShowing()||(startW==width&&startH==height)){window.setLayout(width,height);return;}
            ValueAnimator next=ValueAnimator.ofFloat(0,1);animator=next;next.setDuration(RESIZE_MS);next.setInterpolator(new DecelerateInterpolator(1.5f));
            next.addUpdateListener(a->{if(animator!=next)return;if(closed||!dialog.isShowing()||owner.isFinishing()){cancel();return;}float f=(float)a.getAnimatedValue();int w=Math.round(startW+(width-startW)*f),h=Math.round(startH+(height-startH)*f);WindowManager.LayoutParams current=window.getAttributes();if(current.width!=w||current.height!=h)window.setLayout(w,h);});
            next.addListener(new AnimatorListenerAdapter(){@Override public void onAnimationEnd(Animator a){if(animator==next){animator=null;if(!closed&&dialog.isShowing())window.setLayout(width,height);}}});next.start();
        }
        void cancel(){ValueAnimator old=animator;animator=null;if(old!=null)old.cancel();}
        void close(){closed=true;cancel();}
    }
}
