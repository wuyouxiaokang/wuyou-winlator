package com.wuyou.ui;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Typeface;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Spinner;
import android.widget.TextView;

import com.winlator.widget.SeekBar;

/**
 * 输入控制页 —— 程序化构建 + WinDroid 式「分块卡片」结构。
 *
 * 结构（每块都是独立卡片：白底 + 1dp 描边 + 19dp 圆角）：
 *   ① 配置档案   下拉框 + 增/改/复制/删
 *   ② 光标       速度滑杆
 *   ③ 覆盖层     不透明度滑杆 + 禁用鼠标输入
 *   ④ 档案导入导出
 *   ⑤ 外接控制器  列表 / 空状态
 *   —— 控件编辑器入口
 *
 * 沿用原 XML 全部 id，InputControlsFragment 业务逻辑零改动。
 *
 * ⚠ 自定义 SeekBar 注意：decimalFormat 只在 setStep() 里初始化，
 *   代码建 View（attrs=null）时构造函数不会自动调用，漏了会在 onDraw NPE。
 *   所以每个 SeekBar 都必须显式 setStep。
 */
public final class WlInputControlsScreen {

    // ---- id（与 public.xml 一致）----
    private static final int ID_PROFILE = 0x7f0900cf;
    private static final int ID_ADD = 0x7f090009;
    private static final int ID_EDIT = 0x7f090014;
    private static final int ID_DUP = 0x7f090012;
    private static final int ID_REMOVE = 0x7f090028;
    private static final int ID_CURSOR = 0x7f0900a8;
    private static final int ID_OPACITY = 0x7f0900ad;
    private static final int ID_DISABLE_MOUSE = 0x7f090036;
    private static final int ID_IMPORT = 0x7f09001c;
    private static final int ID_EXPORT = 0x7f090017;
    private static final int ID_EDITOR = 0x7f09000f;
    private static final int ID_LL_CONTROLLERS = 0x7f090073;
    private static final int ID_EMPTY = 0x7f0900eb;

    // ---- string ----
    private static final int STR_PROFILE = 0x7f100156;
    private static final int STR_CURSOR_SPEED = 0x7f100064;
    private static final int STR_OPACITY = 0x7f100141;
    private static final int STR_DISABLE_MOUSE = 0x7f100077;
    private static final int STR_IMPORT = 0x7f1000d0;
    private static final int STR_EXPORT = 0x7f1000ab;
    private static final int STR_EDITOR = 0x7f10005c;
    private static final int STR_EXT_CONTROLLERS = 0x7f1000af;
    private static final int STR_NO_ITEMS = 0x7f100131;

    // ---- drawable ----
    private static final int DR_ADD = 0x7f080098;
    private static final int DR_EDIT = 0x7f0800a1;
    private static final int DR_DUP = 0x7f0800a0;
    private static final int DR_REMOVE = 0x7f0800ca;
    private static final int DR_CIRCLE = 0x7f08012f;

    private WlInputControlsScreen() {
    }

    public static View create(Context context) {
        if (context == null) {
            throw new IllegalArgumentException("context == null");
        }

        final int accent = WlUi.color(context, WlUi.ATTR_ACCENT, 0xff151515);
        final int textPrimary = WlUi.color(context, WlUi.ATTR_PRIMARY_TEXT, 0xff1a1a1a);
        final int textSecondary = WlUi.color(context, WlUi.ATTR_SECONDARY_TEXT, 0xff585858);

        final ScrollView scroll = new ScrollView(context);
        scroll.setLayoutParams(new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        final LinearLayout root = new LinearLayout(context);
        root.setOrientation(LinearLayout.VERTICAL);
        final int pad = WlUi.dp(context, 14f);
        root.setPadding(pad, WlUi.dp(context, 12f), pad, WlUi.dp(context, 20f));
        scroll.addView(root, new ScrollView.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        // ① 配置档案
        final LinearLayout cardProfile = card(context);
        root.addView(cardProfile, cardParams(context));
        cardProfile.addView(caption(context, STR_PROFILE, textSecondary));

        final LinearLayout profileRow = new LinearLayout(context);
        profileRow.setOrientation(LinearLayout.HORIZONTAL);
        profileRow.setGravity(Gravity.CENTER_VERTICAL);
        cardProfile.addView(profileRow, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        final Spinner profile = new Spinner(context);
        profile.setId(ID_PROFILE);
        profileRow.addView(profile, new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        profileRow.addView(circleButton(context, ID_ADD, DR_ADD, accent), circleParams(context, true));
        profileRow.addView(circleButton(context, ID_EDIT, DR_EDIT, accent), circleParams(context, true));
        profileRow.addView(circleButton(context, ID_DUP, DR_DUP, accent), circleParams(context, true));
        profileRow.addView(circleButton(context, ID_REMOVE, DR_REMOVE, accent), circleParams(context, false));

        // ② 光标速度
        final LinearLayout cardCursor = card(context);
        root.addView(cardCursor, cardParams(context));
        cardCursor.addView(caption(context, STR_CURSOR_SPEED, textSecondary));
        final SeekBar cursorSpeed = new SeekBar(context, null);
        cursorSpeed.setId(ID_CURSOR);
        cursorSpeed.setMinValue(10f);
        cursorSpeed.setMaxValue(250f);
        cursorSpeed.setStep(1f);   // 必须：初始化 decimalFormat
        cursorSpeed.setSuffix("%");
        cardCursor.addView(cursorSpeed, fillWidth());

        // ③ 覆盖层
        final LinearLayout cardOverlay = card(context);
        root.addView(cardOverlay, cardParams(context));
        cardOverlay.addView(caption(context, STR_OPACITY, textSecondary));
        final SeekBar opacity = new SeekBar(context, null);
        opacity.setId(ID_OPACITY);
        opacity.setMinValue(10f);
        opacity.setMaxValue(100f);
        opacity.setStep(5f);       // 必须：初始化 decimalFormat
        opacity.setSuffix("%");
        cardOverlay.addView(opacity, fillWidth());

        final CheckBox disableMouse = new CheckBox(context);
        disableMouse.setId(ID_DISABLE_MOUSE);
        disableMouse.setText(STR_DISABLE_MOUSE);
        disableMouse.setTextColor(textPrimary);
        LinearLayout.LayoutParams dmLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        dmLp.topMargin = WlUi.dp(context, 10f);
        cardOverlay.addView(disableMouse, dmLp);

        // ④ 导入导出
        final LinearLayout cardIO = card(context);
        root.addView(cardIO, cardParams(context));
        final LinearLayout ioRow = new LinearLayout(context);
        ioRow.setOrientation(LinearLayout.HORIZONTAL);
        cardIO.addView(ioRow, fillWidth());
        ioRow.addView(neutralButton(context, ID_IMPORT, STR_IMPORT, textPrimary), weightParams());
        LinearLayout.LayoutParams gap = weightParams();
        ioRow.addView(new View(context), gap);
        ioRow.addView(neutralButton(context, ID_EXPORT, STR_EXPORT, textPrimary), weightParams());

        // ⑤ 外接控制器
        final LinearLayout cardExt = card(context);
        root.addView(cardExt, cardParams(context));
        cardExt.addView(caption(context, STR_EXT_CONTROLLERS, textSecondary));

        final LinearLayout controllers = new LinearLayout(context);
        controllers.setId(ID_LL_CONTROLLERS);
        controllers.setOrientation(LinearLayout.VERTICAL);
        cardExt.addView(controllers, fillWidth());

        final TextView empty = new TextView(context);
        empty.setId(ID_EMPTY);
        empty.setText(STR_NO_ITEMS);
        empty.setGravity(Gravity.CENTER);
        empty.setTextColor(textSecondary);
        empty.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f);
        empty.setVisibility(View.GONE);
        cardExt.addView(empty, fillWidth());

        // 控件编辑器入口
        final Button editor = new Button(context);
        editor.setId(ID_EDITOR);
        editor.setText(STR_EDITOR);
        editor.setTextColor(0xffffffff);
        editor.setAllCaps(false);
        editor.setBackgroundTintList(ColorStateList.valueOf(accent));
        LinearLayout.LayoutParams editorLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        editorLp.topMargin = WlUi.dp(context, 4f);
        root.addView(editor, editorLp);

        return scroll;
    }

    // ---------------- helpers ----------------

    /** 一张卡片：白底 + 1dp 描边 + 19dp 圆角 + 16dp 内边距（WinDroid surface 风格） */
    private static LinearLayout card(Context context) {
        final LinearLayout box = new LinearLayout(context);
        box.setOrientation(LinearLayout.VERTICAL);
        final android.graphics.drawable.GradientDrawable bg =
                new android.graphics.drawable.GradientDrawable();
        bg.setColor(WlUi.color(context, WlUi.ATTR_SECONDARY_SURFACE, 0xffffffff));
        bg.setCornerRadius(WlUi.dp(context, 19f));
        bg.setStroke(Math.max(1, WlUi.dp(context, 1f)),
                WlUi.color(context, WlUi.ATTR_PRIMARY_VARIANT, 0xffdedede));
        box.setBackground(bg);
        box.setPadding(WlUi.dp(context, 16f), WlUi.dp(context, 14f),
                WlUi.dp(context, 16f), WlUi.dp(context, 14f));
        return box;
    }

    private static LinearLayout.LayoutParams cardParams(Context context) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = WlUi.dp(context, 10f);
        return lp;
    }

    private static TextView caption(Context context, int textRes, int color) {
        final TextView tv = new TextView(context);
        tv.setText(textRes);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f);
        tv.setTypeface(Typeface.DEFAULT_BOLD);
        tv.setTextColor(color);
        tv.setLetterSpacing(0.06f);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = WlUi.dp(context, 8f);
        tv.setLayoutParams(lp);
        return tv;
    }

    private static ImageButton circleButton(Context context, int id, int srcRes, int tint) {
        final ImageButton button = new ImageButton(context);
        button.setId(id);
        button.setImageResource(srcRes);
        button.setImageTintList(ColorStateList.valueOf(tint));
        button.setBackground(WlUi.drawable(context, DR_CIRCLE));
        button.setPadding(WlUi.dp(context, 8f), WlUi.dp(context, 8f),
                WlUi.dp(context, 8f), WlUi.dp(context, 8f));
        button.setScaleType(ImageView.ScaleType.FIT_CENTER);
        return button;
    }

    private static LinearLayout.LayoutParams circleParams(Context context, boolean rightMargin) {
        final int size = WlUi.dp(context, 38f);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(size, size);
        lp.leftMargin = WlUi.dp(context, 3f);
        if (rightMargin) {
            lp.rightMargin = WlUi.dp(context, 3f);
        }
        return lp;
    }

    private static Button neutralButton(Context context, int id, int textRes, int textColor) {
        final Button button = new Button(context);
        button.setId(id);
        button.setText(textRes);
        button.setTextColor(textColor);
        button.setAllCaps(false);
        return button;
    }

    private static LinearLayout.LayoutParams weightParams() {
        return new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
    }

    private static LinearLayout.LayoutParams fillWidth() {
        return new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
    }
}