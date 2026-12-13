package com.wuyou.ui;

import android.content.Context;
import android.graphics.Typeface;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

/**
 * 侧栏头部（抽屉顶部品牌区）—— 程序化构建。
 *
 * 原 main_menu_header.xml 没有任何 id，纯视觉，
 * 所以改成代码构建后完全不影响任何业务代码。
 *
 * 原 XML 参数（严格照抄）：
 *   根：LinearLayout vertical, gravity=bottom, 背景 wl_nav_header_background
 *       paddingLeft/Right=20dp, paddingBottom=22dp, height=184dp
 *   图标：56dp
 *   应用名：19sp 粗体, colorPrimaryText, marginTop=14dp, letterSpacing=-0.01
 *   标语：10.5sp 粗体, colorAccent, marginTop=3dp, letterSpacing=0.12
 */
public final class WlNavHeader {

    private static final int STR_APP_NAME = 0x7f100024;
    private static final int STR_TAGLINE = 0x7f1001b8;
    private static final int MIPMAP_ICON = 0x7f0e0000;
    private static final int DR_HEADER_BG = 0x7f080127;   // wl_nav_header_background

    private WlNavHeader() {
    }

    public static View create(Context context) {
        if (context == null) {
            throw new IllegalArgumentException("context == null");
        }

        final int textPrimary = WlUi.color(context, WlUi.ATTR_PRIMARY_TEXT, 0xff1a1a1a);
        final int accent = WlUi.color(context, WlUi.ATTR_ACCENT, 0xff151515);

        final LinearLayout root = new LinearLayout(context);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setGravity(Gravity.BOTTOM);
        root.setBackground(WlUi.drawable(context, DR_HEADER_BG));
        root.setPadding(WlUi.dp(context, 20f), 0, WlUi.dp(context, 20f), WlUi.dp(context, 22f));
        root.setLayoutParams(new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, WlUi.dp(context, 184f)));

        // 应用图标 56dp
        final FrameLayout iconWrap = new FrameLayout(context);
        final int iconSize = WlUi.dp(context, 56f);
        root.addView(iconWrap, new LinearLayout.LayoutParams(iconSize, iconSize));

        final ImageView icon = new ImageView(context);
        icon.setImageResource(MIPMAP_ICON);
        iconWrap.addView(icon, new FrameLayout.LayoutParams(iconSize, iconSize));

        // 应用名
        final TextView name = new TextView(context);
        name.setText(STR_APP_NAME);
        name.setTextSize(TypedValue.COMPLEX_UNIT_SP, 19f);
        name.setTypeface(Typeface.DEFAULT_BOLD);
        name.setTextColor(textPrimary);
        name.setLetterSpacing(-0.01f);
        LinearLayout.LayoutParams nameLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        nameLp.topMargin = WlUi.dp(context, 14f);
        root.addView(name, nameLp);

        // 标语
        final TextView tagline = new TextView(context);
        tagline.setText(STR_TAGLINE);
        tagline.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
        tagline.setTypeface(Typeface.DEFAULT_BOLD);
        tagline.setTextColor(accent);
        tagline.setLetterSpacing(0.12f);
        LinearLayout.LayoutParams tagLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        tagLp.topMargin = WlUi.dp(context, 3f);
        root.addView(tagline, tagLp);

        return root;
    }
}
