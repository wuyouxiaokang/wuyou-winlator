package com.wuyou.ui;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.text.Html;
import android.text.method.LinkMovementMethod;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

/**
 * 关于页 —— 独立页面（不再是弹窗），程序化构建 + 入场动效。
 *
 * 结构（分块卡片，与 WinDroid 一致的 surface 风格）：
 *   ① 品牌区：应用图标 + 应用名 + 版本号胶囊 + 标语
 *   ② 项目主页：winlator.org 可点击链接
 *   ③ 开源与第三方：组件清单（Wine / Box64 / Mesa / DXVK / VKD3D / CNC DDraw / GLIBC patches）
 *   ④ 页脚：本构建说明
 *
 * 所有数据都是公开信息，版本号从 PackageManager 实时读取。
 */
public final class WlAboutScreen {

    private static final int STR_APP_NAME = 0x7f100024;
    private static final int STR_VERSION_LABEL = 0x7f1001a1;
    private static final int STR_CREDITS = 0x7f100061;
    private static final int STR_TAGLINE = 0x7f1001b8;
    private static final int MIPMAP_ICON = 0x7f0e0000;

    /** 开源组件（名称 + 链接），来自原 AboutDialog 的致谢内容 */
    private static final String[][] COMPONENTS = {
            {"Wine", "https://www.winehq.org"},
            {"Box86 / Box64", "https://github.com/ptitSeb"},
            {"Mesa (Turnip / Zink / VirGL)", "https://www.mesa3d.org"},
            {"DXVK", "https://github.com/doitsujin/dxvk"},
            {"VKD3D", "https://gitlab.winehq.org/wine/vkd3d"},
            {"CNC DDraw", "https://github.com/FunkyFr3sh/cnc-ddraw"},
            {"GLIBC Patches", "https://github.com/termux-pacman/glibc-packages"},
            {"Winlator", "https://www.winlator.org"},
    };

    private WlAboutScreen() {
    }

    public static View create(Context context) {
        if (context == null) {
            throw new IllegalArgumentException("context == null");
        }

        final int surface = WlUi.color(context, WlUi.ATTR_PRIMARY_SURFACE, 0xfff6f6f6);
        final int textPrimary = WlUi.color(context, WlUi.ATTR_PRIMARY_TEXT, 0xff1a1a1a);
        final int textSecondary = WlUi.color(context, WlUi.ATTR_SECONDARY_TEXT, 0xff585858);
        final int accent = WlUi.color(context, WlUi.ATTR_ACCENT, 0xff151515);

        final ScrollView scroll = new ScrollView(context);
        scroll.setLayoutParams(new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        scroll.setBackgroundColor(surface);

        final LinearLayout root = new LinearLayout(context);
        root.setOrientation(LinearLayout.VERTICAL);
        final int pad = WlUi.dp(context, 20f);
        root.setPadding(pad, WlUi.dp(context, 26f), pad, WlUi.dp(context, 28f));
        scroll.addView(root, new ScrollView.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        // ---------- ① 品牌区 ----------
        final FrameLayout iconWrap = new FrameLayout(context);
        final int iconSize = WlUi.dp(context, 72f);
        LinearLayout.LayoutParams iconLp = new LinearLayout.LayoutParams(iconSize, iconSize);
        root.addView(iconWrap, iconLp);

        final ImageView icon = new ImageView(context);
        icon.setImageResource(MIPMAP_ICON);
        icon.setScaleType(ImageView.ScaleType.FIT_CENTER);
        iconWrap.addView(icon, new FrameLayout.LayoutParams(iconSize, iconSize));

        final TextView name = new TextView(context);
        name.setText(STR_APP_NAME);
        name.setTextSize(TypedValue.COMPLEX_UNIT_SP, 30f);
        name.setTypeface(Typeface.DEFAULT_BOLD);
        name.setTextColor(textPrimary);
        name.setLetterSpacing(-0.03f);
        name.setIncludeFontPadding(false);
        LinearLayout.LayoutParams nameLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        nameLp.topMargin = WlUi.dp(context, 18f);
        root.addView(name, nameLp);

        // 版本号胶囊
        final TextView version = new TextView(context);
        version.setText(versionText(context, STR_VERSION_LABEL));
        version.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f);
        version.setTypeface(Typeface.DEFAULT_BOLD);
        version.setTextColor(accent);
        version.setLetterSpacing(0.04f);
        final GradientDrawable chip = new GradientDrawable();
        chip.setColor(WlUi.color(context, WlUi.ATTR_SECONDARY_VARIANT, 0xffefefef));
        chip.setCornerRadius(WlUi.dp(context, 999f));
        version.setBackground(chip);
        version.setPadding(WlUi.dp(context, 11f), WlUi.dp(context, 4f),
                WlUi.dp(context, 11f), WlUi.dp(context, 4f));
        LinearLayout.LayoutParams verLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        verLp.topMargin = WlUi.dp(context, 10f);
        root.addView(version, verLp);

        final TextView tagline = new TextView(context);
        tagline.setText(STR_TAGLINE);
        tagline.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
        tagline.setTextColor(textSecondary);
        tagline.setLetterSpacing(0.06f);
        LinearLayout.LayoutParams tagLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        tagLp.topMargin = WlUi.dp(context, 8f);
        root.addView(tagline, tagLp);

        // ---------- ② 项目主页 ----------
        final LinearLayout homeCard = card(context);
        LinearLayout.LayoutParams homeLp = cardParams(context);
        homeLp.topMargin = WlUi.dp(context, 24f);
        root.addView(homeCard, homeLp);
        homeCard.addView(caption(context, context.getString(STR_CREDITS), textSecondary), captionParams(context));

        final TextView webpage = new TextView(context);
        webpage.setText(Html.fromHtml(
                "<a href=\"https://www.winlator.org\">www.winlator.org</a>"));
        webpage.setMovementMethod(LinkMovementMethod.getInstance());
        webpage.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f);
        webpage.setLinkTextColor(accent);
        webpage.setTextColor(accent);
        homeCard.addView(webpage, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        // ---------- ②-b 项目与作者 ----------
        final LinearLayout linksCard = card(context);
        root.addView(linksCard, cardParams(context));
        linksCard.addView(caption(context, "项目与作者", textSecondary), captionParams(context));

        linksCard.addView(componentRow(context, "本应用 GitHub 仓库",
                "https://github.com/wuyouxiaokang/wuyou-winlator",
                textPrimary, textSecondary, accent));
        linksCard.addView(componentRow(context, "作者其他项目",
                "https://wuyouai.gemigo.app/",
                textPrimary, textSecondary, accent));

        // ---------- ③ 开源组件 ----------
        final LinearLayout creditsCard = card(context);
        root.addView(creditsCard, cardParams(context));
        creditsCard.addView(caption(context, context.getString(0x7f100061) + " · Components",
                textSecondary), captionParams(context));

        for (int i = 0; i < COMPONENTS.length; i++) {
            creditsCard.addView(componentRow(context, COMPONENTS[i][0], COMPONENTS[i][1],
                    textPrimary, textSecondary, accent));
        }

        // ---------- ④ 页脚 ----------
        final TextView footer = new TextView(context);
        footer.setText("Modified build · com.wuyou.wl");
        footer.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f);
        footer.setTextColor(textSecondary);
        footer.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams footLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        footLp.topMargin = WlUi.dp(context, 22f);
        root.addView(footer, footLp);

        // ---------- 入场动效 ----------
        scroll.post(new Runnable() {
            @Override
            public void run() {
                WlAnim.pop(iconWrap, 0);
                WlAnim.enter(name, 70);
                WlAnim.enter(version, 120);
                WlAnim.enter(tagline, 160);
                WlAnim.enter(homeCard, 220);
                WlAnim.enter(linksCard, 250);
                WlAnim.enter(creditsCard, 280);
            }
        });

        return scroll;
    }

    // ---------------- helpers ----------------

    private static String versionText(Context context, int labelRes) {
        String label = "";
        try {
            label = context.getString(labelRes);
        } catch (Throwable ignored) {
            // 忽略
        }
        String name = "";
        String code = "";
        try {
            final PackageInfo info = context.getPackageManager()
                    .getPackageInfo(context.getPackageName(), 0);
            name = info.versionName == null ? "" : info.versionName;
            code = String.valueOf(info.versionCode);
        } catch (Throwable ignored) {
            // 忽略
        }
        final StringBuilder sb = new StringBuilder();
        if (label.length() > 0) {
            sb.append(label).append(' ');
        }
        sb.append(name);
        if (code.length() > 0) {
            sb.append(" (").append(code).append(')');
        }
        return sb.toString().trim();
    }

    private static LinearLayout componentRow(Context context, String title, String url,
                                             int textPrimary, int textSecondary, int accent) {
        final LinearLayout row = new LinearLayout(context);
        row.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = WlUi.dp(context, 9f);
        row.setLayoutParams(lp);

        final TextView t = new TextView(context);
        t.setText(title);
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.5f);
        t.setTextColor(textPrimary);
        row.addView(t, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        final TextView u = new TextView(context);
        u.setText(Html.fromHtml("<a href=\"" + url + "\">" + url + "</a>"));
        u.setMovementMethod(LinkMovementMethod.getInstance());
        u.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f);
        u.setTextColor(textSecondary);
        u.setLinkTextColor(accent);
        LinearLayout.LayoutParams ulp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        ulp.topMargin = WlUi.dp(context, 1f);
        row.addView(u, ulp);

        return row;
    }

    private static LinearLayout card(Context context) {
        final LinearLayout box = new LinearLayout(context);
        box.setOrientation(LinearLayout.VERTICAL);
        final GradientDrawable bg = new GradientDrawable();
        bg.setColor(WlUi.color(context, WlUi.ATTR_SECONDARY_SURFACE, 0xffffffff));
        bg.setCornerRadius(WlUi.dp(context, 19f));
        bg.setStroke(Math.max(1, WlUi.dp(context, 1f)),
                WlUi.color(context, WlUi.ATTR_PRIMARY_VARIANT, 0xffdedede));
        box.setBackground(bg);
        box.setPadding(WlUi.dp(context, 16f), WlUi.dp(context, 14f),
                WlUi.dp(context, 16f), WlUi.dp(context, 16f));
        return box;
    }

    private static LinearLayout.LayoutParams cardParams(Context context) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = WlUi.dp(context, 10f);
        return lp;
    }

    private static TextView caption(Context context, String text, int color) {
        final TextView tv = new TextView(context);
        tv.setText(text);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f);
        tv.setTypeface(Typeface.DEFAULT_BOLD);
        tv.setTextColor(color);
        tv.setLetterSpacing(0.06f);
        return tv;
    }

    private static LinearLayout.LayoutParams captionParams(Context context) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = WlUi.dp(context, 8f);
        return lp;
    }
}