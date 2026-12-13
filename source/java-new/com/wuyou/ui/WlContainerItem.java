package com.wuyou.ui;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Typeface;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

/**
 * 容器列表项（程序化构建，WinDroid 式）。
 *
 * 为什么用代码建：
 *   本工程是「XML 布局 + 代码 findViewById 强转」结构，改布局类型
 *   容易与代码里的强转不一致，导致运行时 ClassCastException 闪退。
 *   用代码建 View，类型由编译器保证。
 *
 * 关键：这里创建的控件仍使用与原 XML 完全相同的 id，
 * 所以 ContainersAdapter 的 ViewHolder（findViewById）和
 * onBindViewHolder 逻辑一行都不用改。
 *
 * 原 XML 需要的 id：
 *   ImageView   0x7f090068   图标
 *   TVTitle     0x7f0900f4   标题
 *   TVSubtitle  0x7f0900f3   副标题
 *   BTRun       0x7f09002c   运行按钮
 *   BTMenu      0x7f09001f   菜单按钮
 *   TVRunLabel  0x7f0902d2   RUN 标签
 */
public final class WlContainerItem {

    private static final int ID_ICON = 0x7f090068;
    private static final int ID_TITLE = 0x7f0900f4;
    private static final int ID_SUBTITLE = 0x7f0900f3;
    private static final int ID_RUN = 0x7f09002c;
    private static final int ID_MENU = 0x7f09001f;
    private static final int ID_RUN_LABEL = 0x7f0902d2;

    private static final int DR_CARD = 0x7f080130;        // wl_row_background
    private static final int DR_CIRCLE = 0x7f08012f;      // wl_round_button
    private static final int DR_CHIP = 0x7f080121;        // wl_chip_background
    private static final int DR_MENU_ICON = 0x7f0800af;   // icon_list_item_menu
    private static final int DR_RUN_ICON = 0x7f0800cd;    // icon_run

    private static final int STR_RUN = 0x7f100164;        // string/run

    private WlContainerItem() {
    }

    public static View create(Context context) {
        if (context == null) {
            throw new IllegalArgumentException("context == null");
        }

        final int accent = WlUi.color(context, WlUi.ATTR_ACCENT, 0xff151515);
        final int textPrimary = WlUi.color(context, WlUi.ATTR_PRIMARY_TEXT, 0xff1a1a1a);
        final int textSecondary = WlUi.color(context, WlUi.ATTR_SECONDARY_TEXT, 0xff585858);

        // 外层包装：用 padding 制造卡片间距，避免依赖 RecyclerView 对 MarginLayoutParams 的处理
        final FrameLayout wrapper = new FrameLayout(context);
        wrapper.setLayoutParams(new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        wrapper.setPadding(WlUi.dp(context, 14f), WlUi.dp(context, 5f),
                WlUi.dp(context, 14f), WlUi.dp(context, 5f));

        // ---------- 卡片本体 ----------
        final LinearLayout card = new LinearLayout(context);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(WlUi.drawable(context, DR_CARD));
        wrapper.addView(card, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        // ---------- 第一行：图标 + 标题/副标题 + 菜单 ----------
        final LinearLayout row1 = new LinearLayout(context);
        row1.setOrientation(LinearLayout.HORIZONTAL);
        row1.setGravity(Gravity.CENTER_VERTICAL);
        row1.setPadding(WlUi.dp(context, 16f), WlUi.dp(context, 14f),
                WlUi.dp(context, 12f), WlUi.dp(context, 10f));
        card.addView(row1, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        // 圆形图标底 + 图标
        final FrameLayout iconWrap = new FrameLayout(context);
        final int iconSize = WlUi.dp(context, 44f);
        LinearLayout.LayoutParams iconWrapLp = new LinearLayout.LayoutParams(iconSize, iconSize);
        row1.addView(iconWrap, iconWrapLp);

        final View circle = new View(context);
        circle.setBackground(WlUi.drawable(context, DR_CIRCLE));
        iconWrap.addView(circle, new FrameLayout.LayoutParams(iconSize, iconSize));

        final ImageView icon = new ImageView(context);
        icon.setId(ID_ICON);
        icon.setImageTintList(ColorStateList.valueOf(accent));
        final int iconInner = WlUi.dp(context, 22f);
        final FrameLayout.LayoutParams iconLp =
                new FrameLayout.LayoutParams(iconInner, iconInner, Gravity.CENTER);
        iconWrap.addView(icon, iconLp);

        // 标题 / 副标题
        final LinearLayout textColumn = new LinearLayout(context);
        textColumn.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams textColLp = new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        textColLp.leftMargin = WlUi.dp(context, 13f);
        row1.addView(textColumn, textColLp);

        final TextView title = new TextView(context);
        title.setId(ID_TITLE);
        title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        title.setTextColor(textPrimary);
        title.setMaxLines(1);
        title.setEllipsize(TextUtils.TruncateAt.END);
        textColumn.addView(title, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        final TextView subtitle = new TextView(context);
        subtitle.setId(ID_SUBTITLE);
        subtitle.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
        subtitle.setTextColor(textSecondary);
        subtitle.setMaxLines(1);
        subtitle.setEllipsize(TextUtils.TruncateAt.END);
        LinearLayout.LayoutParams subLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        subLp.topMargin = WlUi.dp(context, 3f);
        textColumn.addView(subtitle, subLp);

        // 菜单按钮
        final ImageView menuButton = buildActionButton(context, ID_MENU, DR_MENU_ICON, accent);
        row1.addView(menuButton, buildActionParams(context));

        // ---------- 第二行：RUN 标签 + 运行按钮 ----------
        final LinearLayout row2 = new LinearLayout(context);
        row2.setOrientation(LinearLayout.HORIZONTAL);
        row2.setGravity(Gravity.CENTER_VERTICAL | Gravity.END);
        row2.setPadding(0, 0, WlUi.dp(context, 12f), WlUi.dp(context, 12f));
        card.addView(row2, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        final TextView runLabel = new TextView(context);
        runLabel.setId(ID_RUN_LABEL);
        runLabel.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f);
        runLabel.setTypeface(Typeface.DEFAULT_BOLD);
        runLabel.setTextColor(accent);
        runLabel.setText(STR_RUN);
        runLabel.setLetterSpacing(0.05f);
        runLabel.setBackground(WlUi.drawable(context, DR_CHIP));
        runLabel.setPadding(WlUi.dp(context, 9f), WlUi.dp(context, 3f),
                WlUi.dp(context, 9f), WlUi.dp(context, 3f));
        LinearLayout.LayoutParams runLabelLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        runLabelLp.rightMargin = WlUi.dp(context, 6f);
        row2.addView(runLabel, runLabelLp);

        final ImageView runButton = buildActionButton(context, ID_RUN, DR_RUN_ICON, accent);
        row2.addView(runButton, buildActionParams(context));

        // 整卡按下缩放反馈（不吞事件，点击/长按照常）
        // 刻意不对条目做透明度入场动画：RecyclerView 会复用条目，
        // 动画中途被回收会导致 alpha 停在 0，出现「隐形条目」。
        WlAnim.pressFeedback(card, 0.975f);

        return wrapper;
    }

    /** 38dp 圆形操作按钮（对应原 ListMenuButton 样式）。 */
    private static ImageView buildActionButton(Context context, int id, int srcRes, int tint) {
        final ImageView button = new ImageView(context);
        button.setId(id);
        button.setImageResource(srcRes);
        button.setImageTintList(ColorStateList.valueOf(tint));
        button.setPadding(WlUi.dp(context, 8f), WlUi.dp(context, 8f),
                WlUi.dp(context, 8f), WlUi.dp(context, 8f));
        button.setBackground(WlUi.drawable(context, DR_CIRCLE));
        button.setScaleType(ImageView.ScaleType.FIT_CENTER);
        return button;
    }

    private static LinearLayout.LayoutParams buildActionParams(Context context) {
        final int size = WlUi.dp(context, 38f);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(size, size);
        lp.leftMargin = WlUi.dp(context, 3f);
        lp.rightMargin = WlUi.dp(context, 3f);
        return lp;
    }
}
