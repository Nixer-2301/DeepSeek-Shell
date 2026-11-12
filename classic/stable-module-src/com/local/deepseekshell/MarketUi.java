package com.local.deepseekshell;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.ColorFilter;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.view.Gravity;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.TextView;

/** The same neutral surfaces, generous rounding and blue accent as Shell prompt settings. */
final class MarketUi {
  static final int BACKGROUND = Color.rgb(245, 246, 248), SURFACE = Color.WHITE;
  static final int TEXT = Color.rgb(35, 39, 47), MUTED = Color.rgb(105, 111, 123);
  static final int ACCENT = Color.rgb(49, 95, 239),
      SOFT = Color.rgb(236, 241, 255),
      BORDER = Color.rgb(226, 229, 236);

  static int dp(Context c, int value) {
    return Math.round(value * c.getResources().getDisplayMetrics().density);
  }

  static GradientDrawable shape(Context c, int color, int radius) {
    GradientDrawable bg = new GradientDrawable();
    bg.setColor(color);
    bg.setCornerRadius(dp(c, radius));
    return bg;
  }

  static void clickable(View v, int color, int radius) {
    v.setBackground(
        new RippleDrawable(
            ColorStateList.valueOf(0x18315fef),
            shape(v.getContext(), color, radius),
            shape(v.getContext(), Color.WHITE, radius)));
    v.setClickable(true);
    v.setFocusable(true);
  }

  static TextView text(Context c, String value, float size, int color) {
    TextView view = new TextView(c);
    view.setText(value);
    view.setTextSize(size);
    view.setTextColor(color);
    view.setIncludeFontPadding(false);
    view.setLineSpacing(dp(c, 2), 1f);
    return view;
  }

  static TextView action(Context c, String label, boolean primary) {
    TextView v = text(c, label, 14, primary ? Color.WHITE : ACCENT);
    v.setGravity(Gravity.CENTER);
    v.setTypeface(null, Typeface.BOLD);
    v.setMinHeight(dp(c, 48));
    v.setPadding(dp(c, 12), dp(c, 10), dp(c, 12), dp(c, 10));
    clickable(v, primary ? ACCENT : SOFT, 16);
    return v;
  }

  /** Compact pill for segmented tabs, filters and secondary inline actions. */
  static TextView chip(Context c, String label, int minHeight) {
    TextView v = text(c, label, 13, ACCENT);
    v.setGravity(Gravity.CENTER);
    v.setSingleLine(true);
    v.setMinHeight(dp(c, minHeight));
    v.setPadding(dp(c, 14), dp(c, 6), dp(c, 14), dp(c, 6));
    clickable(v, SOFT, minHeight / 2);
    return v;
  }

  /** Font-independent icons with a consistent 48dp touch target and centered 24dp artwork. */
  static ImageButton icon(Context c, String kind, String description) {
    ImageButton view = new ImageButton(c);
    view.setMinimumWidth(dp(c, 48));
    view.setMinimumHeight(dp(c, 48));
    view.setPadding(dp(c, 12), dp(c, 12), dp(c, 12), dp(c, 12));
    view.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
    view.setImageDrawable(new Icon(c, kind));
    view.setContentDescription(description);
    clickable(view, SOFT, "refresh".equals(kind) ? 24 : 16);
    return view;
  }

  private static final class Icon extends Drawable {
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final String kind;
    private final int size;
    Icon(Context c, String kind) {
      this.kind = kind;
      size = dp(c, 24);
      paint.setColor(ACCENT);
      paint.setStyle(Paint.Style.STROKE);
      paint.setStrokeWidth(2.2f);
      paint.setStrokeCap(Paint.Cap.ROUND);
      paint.setStrokeJoin(Paint.Join.ROUND);
    }
    @Override public void draw(Canvas canvas) {
      int saved = canvas.save();
      canvas.translate(getBounds().left, getBounds().top);
      canvas.scale(getBounds().width() / 24f, getBounds().height() / 24f);
      Path path = new Path();
      if ("back".equals(kind)) {
        path.moveTo(10, 6); path.lineTo(4, 12); path.lineTo(10, 18);
        path.moveTo(4, 12); path.lineTo(20, 12);
      } else if ("forward".equals(kind)) {
        path.moveTo(9, 6); path.lineTo(15, 12); path.lineTo(9, 18);
      } else if ("search".equals(kind)) {
        path.addCircle(10.5f, 10.5f, 6.5f, Path.Direction.CW);
        path.moveTo(15.5f, 15.5f); path.lineTo(20, 20);
      } else if ("clear".equals(kind)) {
        path.moveTo(8, 8); path.lineTo(16, 16);
        path.moveTo(16, 8); path.lineTo(8, 16);
      } else if ("download".equals(kind)) {
        path.moveTo(12,3);path.lineTo(12,15);path.moveTo(7,10);path.lineTo(12,15);path.lineTo(17,10);
        path.moveTo(4,16);path.lineTo(4,21);path.lineTo(20,21);path.lineTo(20,16);
      } else if ("refresh".equals(kind)) {
        // Each curved shaft ends at its arrowhead; no detached arc or font glyph.
        path.moveTo(3, 11); path.cubicTo(3, 6.58f, 7.03f, 3, 12, 3);
        path.cubicTo(15, 3, 17.75f, 4.5f, 21, 8);
        path.moveTo(21, 3); path.lineTo(21, 8); path.lineTo(16, 8);
        path.moveTo(21, 13); path.cubicTo(21, 17.42f, 16.97f, 21, 12, 21);
        path.cubicTo(9, 21, 6.25f, 19.5f, 3, 16);
        path.moveTo(3, 21); path.lineTo(3, 16); path.lineTo(8, 16);
      } else if ("vector".equals(kind)) {
        path.addCircle(5,6,2,Path.Direction.CW);path.addCircle(19,6,2,Path.Direction.CW);path.addCircle(12,19,2,Path.Direction.CW);
        path.moveTo(7,6);path.lineTo(17,6);path.moveTo(6,8);path.lineTo(11,17);path.moveTo(18,8);path.lineTo(13,17);
      } else if ("space".equals(kind)) {
        path.moveTo(12,3);path.lineTo(14,10);path.lineTo(21,12);path.lineTo(14,14);path.lineTo(12,21);path.lineTo(10,14);path.lineTo(3,12);path.lineTo(10,10);path.close();
      } else if ("more".equals(kind)) {
        path.addCircle(5,12,.8f,Path.Direction.CW);path.addCircle(12,12,.8f,Path.Direction.CW);path.addCircle(19,12,.8f,Path.Direction.CW);
      } else if ("settings".equals(kind)) {
        path.moveTo(4,6);path.lineTo(20,6);path.moveTo(4,12);path.lineTo(20,12);path.moveTo(4,18);path.lineTo(20,18);
        path.addCircle(9,6,2,Path.Direction.CW);path.addCircle(15,12,2,Path.Direction.CW);path.addCircle(9,18,2,Path.Direction.CW);
      }
      canvas.drawPath(path, paint);
      canvas.restoreToCount(saved);
    }
    @Override public int getIntrinsicWidth() { return size; }
    @Override public int getIntrinsicHeight() { return size; }
    @Override public void setAlpha(int alpha) { paint.setAlpha(alpha); invalidateSelf(); }
    @Override public void setTintList(ColorStateList tint) {
      paint.setColor(tint == null ? ACCENT : tint.getColorForState(getState(), tint.getDefaultColor()));
      invalidateSelf();
    }
    @Override public void setColorFilter(ColorFilter filter) { paint.setColorFilter(filter); invalidateSelf(); }
    @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
  }

  static LinearLayout row(Context c, String title, String subtitle, float size) {
    LinearLayout row = new LinearLayout(c);
    row.setGravity(Gravity.CENTER_VERTICAL);
    row.setPadding(dp(c, 16), dp(c, 12), dp(c, 16), dp(c, 12));
    clickable(row, Color.rgb(247, 248, 250), 18);
    LinearLayout labels = new LinearLayout(c);
    labels.setOrientation(LinearLayout.VERTICAL);
    TextView name = text(c, title, size, TEXT);
    name.setTypeface(null, Typeface.BOLD);
    labels.addView(name);
    TextView detail = text(c, subtitle, Math.max(11, size - 3), MUTED);
    detail.setPadding(0, dp(c, 5), 0, 0);
    labels.addView(detail);
    row.addView(labels, new LinearLayout.LayoutParams(0, -2, 1));
    TextView arrow = text(c, "›", 24, MUTED);
    arrow.setGravity(Gravity.CENTER);
    row.addView(arrow, new LinearLayout.LayoutParams(dp(c, 24), -2));
    return row;
  }

  /** Quick-menu entry: same white surface and inline arrow as its sibling rows. */
  static LinearLayout quickRow(Context c, String title, String subtitle, float size) {
    LinearLayout row = vertical(c);
    row.setGravity(Gravity.CENTER_VERTICAL);
    row.setPadding(dp(c,14), dp(c,8), dp(c,14), dp(c,8));
    clickable(row, Color.WHITE, 14);
    LinearLayout heading = new LinearLayout(c);
    heading.setGravity(Gravity.CENTER_VERTICAL);
    TextView label = text(c,title,size,TEXT);
    label.setTypeface(null,Typeface.BOLD);
    heading.addView(label,new LinearLayout.LayoutParams(-2,-2));
    ImageView arrow = new ImageView(c);
    arrow.setImageDrawable(new Icon(c,"forward"));
    arrow.setImageTintList(ColorStateList.valueOf(TEXT));
    arrow.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
    LinearLayout.LayoutParams icon = new LinearLayout.LayoutParams(dp(c,12),dp(c,18));
    icon.leftMargin = dp(c,6);
    heading.addView(arrow,icon);
    row.addView(heading);
    TextView detail = text(c,subtitle,Math.max(11,size-3),MUTED);
    LinearLayout.LayoutParams below = new LinearLayout.LayoutParams(-2,-2);
    below.topMargin = dp(c,4);
    row.addView(detail,below);
    return row;
  }

  static LinearLayout vertical(Context c) {
    LinearLayout v = new LinearLayout(c);
    v.setOrientation(LinearLayout.VERTICAL);
    return v;
  }

  static LinearLayout.LayoutParams spaced(Context c, int height, int top) {
    LinearLayout.LayoutParams p =
        new LinearLayout.LayoutParams(-1, height < 0 ? height : dp(c, height));
    p.topMargin = dp(c, top);
    return p;
  }
}
