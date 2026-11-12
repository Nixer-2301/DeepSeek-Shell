package com.local.deepseekshell;

import android.app.Activity;
import android.graphics.Typeface;
import android.text.SpannableStringBuilder;
import android.text.Spanned;
import android.text.style.RelativeSizeSpan;
import android.text.style.StyleSpan;
import android.widget.TextView;
import android.widget.Toast;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Native Markdown presentation for the bundled About documents. */
final class AboutDocuments {
    private static final Pattern HEADING = Pattern.compile("^(#{1,6})\\s+(.+)$");
    private static final Pattern BOLD = Pattern.compile("\\*\\*(.+?)\\*\\*");
    private AboutDocuments() {}

    static void show(Activity owner, String title, String asset) {
        try (InputStream input = owner.getAssets().open("about/" + asset);
             ByteArrayOutputStream output = new ByteArrayOutputStream()) {
            byte[] buffer = new byte[4096]; int count;
            while ((count = input.read(buffer)) != -1) {
                if (output.size() + count > 262144) throw new java.io.IOException("文档过大");
                output.write(buffer, 0, count);
            }
            TextView body = MarketUi.text(owner, "", 15, MarketUi.TEXT);
            int padding = MarketUi.dp(owner, 20);
            body.setPadding(padding, padding, padding, padding);
            body.setText(markdown(new String(output.toByteArray(), StandardCharsets.UTF_8)));
            body.setTextIsSelectable(true);
            ShellPage.show(owner, title, body);
        } catch (java.io.IOException error) {
            Toast.makeText(owner, "无法读取" + title, Toast.LENGTH_SHORT).show();
        }
    }

    static CharSequence markdown(String source) {
        SpannableStringBuilder result = new SpannableStringBuilder();
        for (String line : source.replace("\r\n", "\n").split("\n", -1)) {
            Matcher heading = HEADING.matcher(line);
            int level = heading.matches() ? heading.group(1).length() : 0;
            String text = level > 0 ? heading.group(2) : line.replaceFirst("^\\s*[-*+]\\s+", "• ");
            int start = result.length(), offset = 0;
            Matcher bold = BOLD.matcher(text);
            while (bold.find()) {
                result.append(text, offset, bold.start());
                int boldStart = result.length();
                result.append(bold.group(1));
                result.setSpan(new StyleSpan(Typeface.BOLD), boldStart, result.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                offset = bold.end();
            }
            result.append(text, offset, text.length());
            if (level > 0) {
                result.setSpan(new StyleSpan(Typeface.BOLD), start, result.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                result.setSpan(new RelativeSizeSpan(level == 1 ? 1.6f : level == 2 ? 1.25f : 1.1f), start, result.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
            }
            result.append('\n');
        }
        return result;
    }
}
