package com.local.deepseekshell;

import android.content.Context;
import android.graphics.*;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.view.*;
import java.util.*;

/** Flat stars/text in a rotatable 3-D projection. No remote resources, WebView or continuous render loop. */
final class MemorySpaceView extends View {
    final MemorySpaceModel model;final Paint paint=new Paint(3);final float density;final List<Hit> hits=new ArrayList<>();
    boolean words=true;int selected=-1;float yaw=.28f,pitch=-.16f,zoom=1,panX,panY,downX,downY,lastX,lastY;boolean moved,scaled;
    java.util.function.Consumer<Integer> onSelect;final ScaleGestureDetector scale;
    private final Map<Integer,StaticLayout> wordLayouts=new HashMap<>();private int wordWidth;private float wordSize;
    static final class Hit {int index;float x,y,z;RectF rect;Hit(int i,float x,float y,float z,RectF r){index=i;this.x=x;this.y=y;this.z=z;rect=r;}}
    MemorySpaceView(Context c,MemorySpaceModel data){super(c);model=data;density=getResources().getDisplayMetrics().density;setContentDescription("记忆空间，可拖动旋转、双指缩放；可读列表提供完整无障碍入口");setFocusable(true);setClickable(true);
        scale=new ScaleGestureDetector(c,new ScaleGestureDetector.SimpleOnScaleGestureListener(){@Override public boolean onScale(ScaleGestureDetector d){zoom=Math.max(.5f,Math.min(5,zoom*d.getScaleFactor()));scaled=true;invalidate();return true;}});
    }
    void mode(boolean text){words=text;selected=-1;reset();}
    void reset(){yaw=.28f;pitch=-.16f;zoom=1;panX=panY=0;invalidate();}
    @Override protected void onDraw(Canvas c){super.onDraw(c);c.drawColor(0xff101723);hits.clear();float w=getWidth(),h=getHeight(),radius=Math.min(w,h)*.33f*zoom;
        // Only marks backed by actual memory entries are drawn; no decorative fake stars.
        List<Hit> projected=new ArrayList<>();
        for(int i=0;i<model.nodes.size();i++){MemorySpaceModel.Node n=model.nodes.get(i);float x=(float)(n.x*Math.cos(yaw)-n.z*Math.sin(yaw)),z=(float)(n.x*Math.sin(yaw)+n.z*Math.cos(yaw));float y=(float)(n.y*Math.cos(pitch)-z*Math.sin(pitch));z=(float)(n.y*Math.sin(pitch)+z*Math.cos(pitch));float perspective=3.8f/(3.8f+z);float sx=w/2+panX+x*radius*perspective,sy=h/2+panY+y*radius*perspective;
            // Mild display-only spreading avoids perfectly coincident labels for duplicate embeddings.
            float spread=density*Math.min(32,4*(float)Math.sqrt(model.nodes.size()))*(float)Math.sqrt(zoom);
            sx+=(float)Math.cos(i*2.39996)*spread;sy+=(float)Math.sin(i*2.39996)*spread;
            projected.add(new Hit(i,sx,sy,z,null));
        }
        // Star marks retain mild overlap relief. Words remain on their projected anchors:
        // no per-frame collision solver, compression, or disappearance as the camera rotates.
        if(!words){
        float[] baseX=new float[projected.size()],baseY=new float[projected.size()];for(int i=0;i<projected.size();i++){baseX[i]=projected.get(i).x;baseY[i]=projected.get(i).y;}
        float separation=density*13;
        for(int pass=0;pass<12;pass++){for(int i=0;i<projected.size();i++){Hit a=projected.get(i);for(int j=i+1;j<projected.size();j++){Hit b=projected.get(j);float dx=b.x-a.x,dy=b.y-a.y,d=(float)Math.hypot(dx,dy);if(d<separation){if(d<.01f){dx=1;dy=0;d=1;}float push=(separation-d)*.25f/d;a.x-=dx*push;a.y-=dy*push;b.x+=dx*push;b.y+=dy*push;}}a.x+=(baseX[i]-a.x)*.025f;a.y+=(baseY[i]-a.y)*.025f;}}
        }
        if(selected>=0){paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(density);for(MemorySpaceModel.Edge edge:model.edges)if(edge.from==selected||edge.to==selected){Hit a=projected.get(edge.from),b=projected.get(edge.to);paint.setColor(0x889db9ef);c.drawLine(a.x,a.y,b.x,b.y,paint);}}
        projected.sort((a,b)->Float.compare(b.z,a.z));
        for(Hit p:projected){MemorySpaceModel.Node n=model.nodes.get(p.index);boolean chosen=p.index==selected;int color=n.indexed?MemorySpaceModel.COLORS[n.cluster%5]:0xff87919f;float size=density*(model.degree(p.index)>2?4.6f:model.degree(p.index)>0?3.5f:2.7f);if(!words&&(p.x< -100||p.x>w+100||p.y< -100||p.y>h+100))continue;
            paint.setStyle(Paint.Style.FILL);paint.setColor(color);paint.setAlpha(n.indexed?230:120);
            if(words){StaticLayout label=wordLayout(p.index);float left=p.x-label.getWidth()/2f,top=p.y-label.getHeight()/2f;RectF rect=new RectF(left-4*density,top-3*density,left+label.getWidth()+4*density,top+label.getHeight()+3*density);if(!RectF.intersects(rect,new RectF(0,0,w,h)))continue;
                if(chosen){paint.setColor(0xff263754);paint.setAlpha(210);c.drawRoundRect(rect,density*6,density*6,paint);}
                label.getPaint().setColor(chosen?0xffedf4ff:n.indexed?0xffcbd8ee:0xff8591a3);int save=c.save();c.translate(left,top);label.draw(c);c.restoreToCount(save);p.rect=rect;}
            else{paint.setAlpha(22);c.drawCircle(p.x,p.y,size*3.5f,paint);paint.setAlpha(230);if(n.ai){Path star=new Path();star.moveTo(p.x,p.y-size*1.7f);star.lineTo(p.x+size*.5f,p.y-size*.5f);star.lineTo(p.x+size*1.7f,p.y);star.lineTo(p.x+size*.5f,p.y+size*.5f);star.lineTo(p.x,p.y+size*1.7f);star.lineTo(p.x-size*.5f,p.y+size*.5f);star.lineTo(p.x-size*1.7f,p.y);star.lineTo(p.x-size*.5f,p.y-size*.5f);star.close();c.drawPath(star,paint);}else{paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(density*1.3f);c.drawCircle(p.x,p.y,size,paint);paint.setStyle(Paint.Style.FILL);}p.rect=new RectF(p.x-density*16,p.y-density*16,p.x+density*16,p.y+density*16);if(chosen||zoom>2){paint.setColor(0xffdee8f9);paint.setTextSize(12*getResources().getDisplayMetrics().scaledDensity);c.drawText(n.label,p.x+size+5*density,p.y-6*density,paint);}}
            if(chosen){paint.setStyle(Paint.Style.STROKE);paint.setColor(0xffe1ebff);paint.setStrokeWidth(density);c.drawCircle(p.x,p.y,(words?18:12)*density,paint);paint.setStyle(Paint.Style.FILL);}hits.add(p);
        }
        paint.setAlpha(255);paint.setTextSize(11*getResources().getDisplayMetrics().scaledDensity);paint.setColor(0xff8d9caf);c.drawText(model.nodes.isEmpty()?"还没有记忆，先保存一条吧":"拖动旋转 · 双指缩放 · 点击查看",16*density,h-18*density,paint);
    }
    float wordTextSize(){return 9*getResources().getDisplayMetrics().scaledDensity;}
    private StaticLayout wordLayout(int index){int width=Math.max(1,(int)Math.min(148*density,getWidth()*.44f));float size=wordTextSize();if(width!=wordWidth||size!=wordSize){wordLayouts.clear();wordWidth=width;wordSize=size;}
        StaticLayout cached=wordLayouts.get(index);if(cached!=null)return cached;String text=model.nodes.get(index).wordText;TextPaint textPaint=new TextPaint(Paint.ANTI_ALIAS_FLAG|Paint.SUBPIXEL_TEXT_FLAG);textPaint.setTextSize(size);textPaint.setTypeface(Typeface.DEFAULT);
        int natural=Math.max(1,(int)Math.ceil(Layout.getDesiredWidth(text,textPaint)));int wrap=Math.min(width,natural);
        StaticLayout layout=StaticLayout.Builder.obtain(text,0,text.length(),textPaint,wrap).setAlignment(Layout.Alignment.ALIGN_CENTER).setIncludePad(false).setLineSpacing(0,1.12f).setBreakStrategy(Layout.BREAK_STRATEGY_SIMPLE).setHyphenationFrequency(Layout.HYPHENATION_FREQUENCY_NONE).build();wordLayouts.put(index,layout);return layout;
    }
    @Override public boolean onTouchEvent(MotionEvent e){scale.onTouchEvent(e);float x=e.getX(),y=e.getY();switch(e.getActionMasked()){
        case MotionEvent.ACTION_DOWN:downX=lastX=x;downY=lastY=y;moved=scaled=false;intercept(true);return true;
        case MotionEvent.ACTION_POINTER_DOWN:scaled=true;return true;
        case MotionEvent.ACTION_MOVE:if(e.getPointerCount()==1&&!scale.isInProgress()&&!scaled){float dx=x-lastX,dy=y-lastY;if(Math.hypot(x-downX,y-downY)>8*density)moved=true;yaw+=dx*.006f;pitch=Math.max(-1.2f,Math.min(1.2f,pitch+dy*.006f));invalidate();}lastX=x;lastY=y;return true;
        case MotionEvent.ACTION_UP:if(!moved&&!scaled){Hit best=null;double distance=Double.MAX_VALUE;for(Hit hit:hits)if(hit.rect!=null&&hit.rect.contains(x,y)){double d=Math.hypot(hit.x-x,hit.y-y);if(d<distance){distance=d;best=hit;}}if(best!=null){selected=best.index;invalidate();if(onSelect!=null)onSelect.accept(selected);}performClick();}intercept(false);return true;
        case MotionEvent.ACTION_CANCEL:intercept(false);return true;
    }return true;}
    @Override public boolean performClick(){super.performClick();return true;}
    private void intercept(boolean value){if(getParent()!=null)getParent().requestDisallowInterceptTouchEvent(value);}
}
