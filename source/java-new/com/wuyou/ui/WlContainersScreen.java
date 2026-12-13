package com.wuyou.ui;

import android.content.Context;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

import androidx.recyclerview.widget.RecyclerView;

/**
 * 容器列表页 —— 程序化构建（WinDroid 式），带入场与交互动效。
 *
 * 视觉结构（与旧版完全不同）：
 *   顶部品牌区：强调色短竖条 + 大号标题（32sp） + 说明文字
 *   中间细分割线
 *   主体：RecyclerView（id 不变，业务逻辑零改动）
 *   空状态：图标 + 文案，居中
 *
 * 动效：
 *   · 标题、说明、列表依次淡入上移（错峰 0/60/120ms）
 *   · 空状态出现时做弹性缩放
 *   一切动画都走 WlAnim，系统关动画或视图未 attach 时自动跳过。
 */
public final class WlContainersScreen {

    /** 与 public.xml 保持一致 */
    private static final int ID_RECYCLER = 0x7f0900a2;
    private static final int ID_EMPTY = 0x7f0900eb;

    private static final int STR_TITLE = 0x7f1001c4;
    private static final int STR_HINT = 0x7f1001c3;
    private static final int STR_EMPTY = 0x7f100131;
    private static final int DRAWABLE_EMPTY_ICON = 0x7f08009c;

    private WlContainersScreen() {
    }

    public static FrameLayout create(Context context) {
        if (context == null) {
            throw new IllegalArgumentException("context == null");
        }

        final int surface = WlUi.color(context, WlUi.ATTR_PRIMARY_SURFACE, 0xfff6f6f6);
        final int textPrimary = WlUi.color(context, WlUi.ATTR_PRIMARY_TEXT, 0xff1a1a1a);
        final int textSecondary = WlUi.color(context, WlUi.ATTR_SECONDARY_TEXT, 0xff585858);
        final int accent = WlUi.color(context, WlUi.ATTR_ACCENT, 0xff151515);

        final FrameLayout root = new FrameLayout(context);
        root.setLayoutParams(new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        root.setBackgroundColor(surface);

        final LinearLayout column = new LinearLayout(context);
        column.setOrientation(LinearLayout.VERTICAL);
        root.addView(column, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        // ---------- 顶部品牌区 ----------
        final LinearLayout header = new LinearLayout(context);
        header.setOrientation(LinearLayout.VERTICAL);
        header.setPadding(WlUi.dp(context, 22f), WlUi.dp(context, 24f),
                WlUi.dp(context, 22f), WlUi.dp(context, 14f));
        column.addView(header, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        // 强调色短竖条（装饰）
        final View accentBar = new View(context);
        final GradientDrawable barBg = new GradientDrawable();
        barBg.setColor(accent);
        barBg.setCornerRadius(WlUi.dp(context, 2f));
        accentBar.setBackground(barBg);
        LinearLayout.LayoutParams barLp = new LinearLayout.LayoutParams(
                WlUi.dp(context, 26f), WlUi.dp(context, 3.5f));
        barLp.bottomMargin = WlUi.dp(context, 12f);
        header.addView(accentBar, barLp);

        final TextView title = new TextView(context);
        title.setText(STR_TITLE);
        title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 32f);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        title.setTextColor(textPrimary);
        title.setLetterSpacing(-0.03f);
        title.setIncludeFontPadding(false);
        header.addView(title, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        final TextView hint = new TextView(context);
        hint.setText(STR_HINT);
        hint.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f);
        hint.setTextColor(textSecondary);
        hint.setLineSpacing(WlUi.dp(context, 3f), 1f);
        LinearLayout.LayoutParams hintLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        hintLp.topMargin = WlUi.dp(context, 8f);
        header.addView(hint, hintLp);

        // 细分割线
        final View divider = new View(context);
        divider.setBackgroundColor(WlUi.color(context, WlUi.ATTR_PRIMARY_VARIANT, 0xffdedede));
        LinearLayout.LayoutParams divLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, WlUi.dp(context, 1f)));
        divLp.leftMargin = WlUi.dp(context, 22f);
        divLp.rightMargin = WlUi.dp(context, 22f);
        column.addView(divider, divLp);

        // ---------- 主体 ----------
        final FrameLayout content = new FrameLayout(context);
        column.addView(content, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        final RecyclerView list = new RecyclerView(context, null);
        list.setId(ID_RECYCLER);
        list.setClipToPadding(false);
        list.setPadding(WlUi.dp(context, 4f), WlUi.dp(context, 8f),
                WlUi.dp(context, 4f), WlUi.dp(context, 16f));
        content.addView(list, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        final TextView empty = new TextView(context);
        empty.setId(ID_EMPTY);
        empty.setText(STR_EMPTY);
        empty.setGravity(Gravity.CENTER);
        empty.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.5f);
        empty.setTextColor(textSecondary);
        empty.setLineSpacing(WlUi.dp(context, 3f), 1f);
        empty.setPadding(WlUi.dp(context, 40f), 0, WlUi.dp(context, 40f), 0);
        empty.setCompoundDrawablePadding(WlUi.dp(context, 18f));
        empty.setCompoundDrawablesWithIntrinsicBounds(0, DRAWABLE_EMPTY_ICON, 0, 0);
        empty.setVisibility(View.GONE);
        content.addView(empty, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        // ---------- 右下角悬浮「新建容器」按钮（位置固定，不随列表状态变化） ----------
        final FrameLayout fab = new FrameLayout(context);
        final int fabSize = WlUi.dp(context, 56f);
        final GradientDrawable fabBg = new GradientDrawable();
        fabBg.setShape(GradientDrawable.OVAL);
        fabBg.setColor(WlUi.color(context, WlUi.ATTR_SECONDARY_SURFACE, 0xffffffff));
        fabBg.setStroke(Math.max(1, WlUi.dp(context, 1f)),
                WlUi.color(context, WlUi.ATTR_PRIMARY_VARIANT, 0xffdedede));
        fab.setBackground(fabBg);
        fab.setClickable(true);
        fab.setFocusable(true);
        fab.setContentDescription("New Container");

        final WlGlyph plus = new WlGlyph(context, WlGlyph.PLUS);
        plus.setColor(0xff000000);   // 图标固定黑色
        final int plusSize = WlUi.dp(context, 24f);
        fab.addView(plus, new FrameLayout.LayoutParams(
                plusSize, plusSize, Gravity.CENTER));

        final FrameLayout.LayoutParams fabLp = new FrameLayout.LayoutParams(
                fabSize, fabSize, Gravity.BOTTOM | Gravity.END);
        fabLp.rightMargin = WlUi.dp(context, 18f);
        // Fragment 容器已为底部导航栏让出 58dp，这里只需常规 16dp 间距
        fabLp.bottomMargin = WlUi.dp(context, 16f);
        root.addView(fab, fabLp);

        fab.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                WlUi.performAddContainer(v.getContext());
            }
        });
        WlAnim.pressFeedback(fab, 0.92f);

        // ---------- 入场动效（错峰） ----------
        root.post(new Runnable() {
            @Override
            public void run() {
                WlAnim.enter(accentBar, 0);
                WlAnim.enter(title, 50);
                WlAnim.enter(hint, 110);
                WlAnim.enter(list, 170);
                WlAnim.pop(fab, 260);
            }
        });

        return root;
    }
}