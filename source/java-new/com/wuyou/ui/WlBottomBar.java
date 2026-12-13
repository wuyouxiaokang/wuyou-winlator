package com.wuyou.ui;

import android.app.Activity;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Typeface;
import android.graphics.drawable.RippleDrawable;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.lang.reflect.Method;

/**
 * 底部导航栏（WinDroid 式结构改造）。
 *
 * 设计思路参照 WinDroid：
 *   1. 导航从「侧滑抽屉」改成「底部标签栏」
 *   2. 标签完全由代码构建（图标 Canvas 自绘 + 文字），不依赖布局 XML
 *   3. 页面切换复用原有业务逻辑：通过反射调用 MainActivity 的
 *      onNavigationItemSelected(MenuItem)，菜单项从仍存在的 NavigationView 里取
 *
 * 为什么这样不会崩：
 *   · 不删除任何原有视图（DrawerLayout / NavigationView 仍在，只是不再作为主入口）
 *   · 不新增资源 id，标签是纯代码对象，代码自己持有引用
 *   · 不碰 Fragment 生命周期，切换仍走原来的 showFragment
 *   · 任何一步失败（反射拿不到方法）都只是「点了没反应」，不会抛异常
 */
public final class WlBottomBar extends LinearLayout {

    /** 菜单项 id（与 res/menu/main_menu.xml 一致） */
    private static final int MENU_CONTAINERS = 0x7f0901da;
    private static final int MENU_INPUT = 0x7f0901e6;
    private static final int MENU_SHORTCUTS = 0x7f0901f5;
    private static final int MENU_SETTINGS = 0x7f0901f4;
    private static final int MENU_ABOUT = 0x7f0901d5;

    private static final int NAV_VIEW_ID = 0x7f090097;

    private static final int[] MENU_IDS = {
            MENU_CONTAINERS, MENU_INPUT, MENU_SHORTCUTS, MENU_SETTINGS, MENU_ABOUT
    };
    private static final int[] STR_IDS = {
            0x7f100059, // containers
            0x7f1000d2, // input_controls
            0x7f10016e, // shortcuts
            0x7f10016c, // settings
            0x7f10001d, // about
    };
    private static final int[] SYMBOLS = {
            WlGlyph.CONTAINERS, WlGlyph.INPUT, WlGlyph.SHORTCUT, WlGlyph.SETTINGS, WlGlyph.ABOUT
    };

    private final Activity activity;
    private final LinearLayout[] tabs = new LinearLayout[MENU_IDS.length];
    private final WlGlyph[] glyphs = new WlGlyph[MENU_IDS.length];
    private final TextView[] labels = new TextView[MENU_IDS.length];

    private WlBottomBar(Activity activity) {
        super(activity);
        this.activity = activity;
        setOrientation(HORIZONTAL);
        setGravity(Gravity.CENTER_VERTICAL);
        setBackgroundColor(WlUi.color(activity, WlUi.ATTR_SECONDARY_SURFACE, 0xffffffff));

        final int barHeight = WlUi.dp(activity, 58f);
        setLayoutParams(new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, barHeight, Gravity.BOTTOM));
        setPadding(0, WlUi.dp(activity, 4f), 0, WlUi.dp(activity, 4f));

        for (int i = 0; i < MENU_IDS.length; i++) {
            addTab(i);
        }
    }

    private void addTab(final int index) {
        final Context ctx = getContext();
        final LinearLayout tab = new LinearLayout(ctx);
        tab.setOrientation(VERTICAL);
        tab.setGravity(Gravity.CENTER);
        tab.setClickable(true);
        tab.setFocusable(true);
        final LinearLayout.LayoutParams lp =
                new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f);
        tab.setLayoutParams(lp);

        final WlGlyph glyph = new WlGlyph(ctx, SYMBOLS[index]);
        final int glyphSize = WlUi.dp(ctx, 22f);
        tab.addView(glyph, new LinearLayout.LayoutParams(glyphSize, glyphSize));

        final TextView label = new TextView(ctx);
        label.setText(STR_IDS[index]);
        label.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10f);
        label.setTypeface(Typeface.DEFAULT_BOLD);
        label.setGravity(Gravity.CENTER);
        label.setIncludeFontPadding(false);
        LinearLayout.LayoutParams labelLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        labelLp.topMargin = WlUi.dp(ctx, 2f);
        tab.addView(label, labelLp);

        tab.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                select(index);
            }
        });

        tabs[index] = tab;
        glyphs[index] = glyph;
        labels[index] = label;
        addView(tab);
    }

    private void select(int index) {
        applySelection(index);
        WlAnim.bounce(tabs[index]);
        invokePage(MENU_IDS[index]);
        animatePageIn();
    }

    /** 页面切换后，让内容区做一次淡入 + 轻微上移（安全：拿不到视图就跳过） */
    private void animatePageIn() {
        try {
            final View host = activity.findViewById(0x7f09005e);
            if (!(host instanceof ViewGroup)) {
                return;
            }
            final ViewGroup group = (ViewGroup) host;
            group.postDelayed(new Runnable() {
                @Override
                public void run() {
                    if (group.getChildCount() == 0) {
                        return;
                    }
                    WlAnim.enter(group.getChildAt(0), 0);
                }
            }, 70L);
        } catch (Throwable ignored) {
            // 静默
        }
    }

    /** 只改视觉，不触发业务 */
    private void applySelection(int selected) {
        final int accent = WlUi.color(getContext(), WlUi.ATTR_PRIMARY_TEXT, 0xff1a1a1a);
        final int dim = WlUi.color(getContext(), WlUi.ATTR_SECONDARY_TEXT, 0xff585858);
        final int tile = WlUi.color(getContext(), WlUi.ATTR_SECONDARY_VARIANT, 0xffefefef);

        for (int i = 0; i < tabs.length; i++) {
            final boolean active = (i == selected);
            final int color = active ? accent : dim;
            glyphs[i].setColor(color);
            labels[i].setTextColor(color);
            tabs[i].setSelected(active);
            if (active) {
                final android.graphics.drawable.GradientDrawable bg =
                        new android.graphics.drawable.GradientDrawable();
                bg.setColor(tile);
                bg.setCornerRadius(WlUi.dp(getContext(), 12f));
                tabs[i].setBackground(new RippleDrawable(
                        ColorStateList.valueOf(0x33151515), bg, null));
            } else {
                tabs[i].setBackground(null);
                try {
                    tabs[i].setScaleX(1f);
                    tabs[i].setScaleY(1f);
                } catch (Throwable ignored) {
                    // 静默
                }
            }
        }
    }

    /** 反射调用原有导航逻辑，失败静默（绝不让 UI 崩） */
    private void invokePage(int menuId) {
        try {
            final View nav = activity.findViewById(NAV_VIEW_ID);
            if (nav == null) {
                return;
            }
            final Method getMenu = nav.getClass().getMethod("getMenu");
            final Object menu = getMenu.invoke(nav);
            final Method findItem = menu.getClass().getMethod("findItem", int.class);
            final Object item = findItem.invoke(menu, menuId);
            if (item == null) {
                return;
            }
            final Method handler = activity.getClass()
                    .getMethod("onNavigationItemSelected",
                            Class.forName("android.view.MenuItem"));
            handler.invoke(activity, item);
        } catch (Throwable ignored) {
            // 任何异常都不影响界面
        }
    }

    /** 从 NavigationView 的选中项同步高亮（页面可能由别处切换） */
    private void syncFromNavView() {
        try {
            final View nav = activity.findViewById(NAV_VIEW_ID);
            if (nav == null) {
                return;
            }
            final Method getMenu = nav.getClass().getMethod("getMenu");
            final Object menu = getMenu.invoke(nav);
            for (int i = 0; i < MENU_IDS.length; i++) {
                final Method findItem = menu.getClass().getMethod("findItem", int.class);
                final Object item = findItem.invoke(menu, MENU_IDS[i]);
                if (item == null) {
                    continue;
                }
                final Method isChecked = item.getClass().getMethod("isChecked");
                if (Boolean.TRUE.equals(isChecked.invoke(item))) {
                    applySelection(i);
                    return;
                }
            }
        } catch (Throwable ignored) {
            // 静默
        }
    }

    @Override
    protected void onLayout(boolean changed, int l, int t, int r, int b) {
        super.onLayout(changed, l, t, r, b);
        if (changed) {
            syncFromNavView();
        }
    }

    // ---------------- 安装 ----------------

    /**
     * 把底部导航栏挂到 Activity 上（在 setContentView 之后调用）。
     * 只做三件事：加视图、给内容区让出高度、隐藏抽屉汉堡按钮。
     */
    public static void install(Activity activity) {
        if (activity == null) {
            return;
        }
        try {
            final View contentView = activity.findViewById(android.R.id.content);
            if (!(contentView instanceof ViewGroup)) {
                return;
            }
            final ViewGroup content = (ViewGroup) contentView;
            if (content.findViewWithTag("wl_bottom_bar") != null) {
                return; // 已安装
            }
            final WlBottomBar bar = new WlBottomBar(activity);
            bar.setTag("wl_bottom_bar");

            final int barHeight = WlUi.dp(activity, 58f);
            content.addView(bar, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, barHeight, Gravity.BOTTOM));

            // 让出底部空间：优先给 Fragment 容器加底边距（不改变页面内部布局），
            // 拿不到时退回给根视图加 padding。否则页面底部按钮会被导航栏盖住。
            final View host = activity.findViewById(0x7f09005e);
            boolean spaced = false;
            if (host != null) {
                final ViewGroup.LayoutParams lp = host.getLayoutParams();
                if (lp instanceof ViewGroup.MarginLayoutParams) {
                    final ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) lp;
                    mlp.bottomMargin = mlp.bottomMargin + barHeight;
                    host.setLayoutParams(mlp);
                    spaced = true;
                }
            }
            if (!spaced) {
                final View child = content.getChildAt(0);
                if (child != null && child != bar) {
                    child.setPadding(child.getPaddingLeft(), child.getPaddingTop(),
                            child.getPaddingRight(), child.getPaddingBottom() + barHeight);
                }
            }

            // 注意：install() 在 setSupportActionBar() 之前被调用，
            // ActionBar 此时还不存在，所以把这两步推迟到下一帧。
            bar.post(new Runnable() {
                @Override
                public void run() {
                    hideDrawerToggle(activity);
                    lockDrawerClosed(activity);
                    bar.syncFromNavView();
                }
            });
        } catch (Throwable ignored) {
            // 安装失败也不影响原界面
        }
    }

    /** 锁定抽屉为关闭状态：导航已改到底部，避免左边缘滑出重复菜单 */
    private static void lockDrawerClosed(Activity activity) {
        try {
            final View drawer = activity.findViewById(0x7f090051);
            if (drawer == null) {
                return;
            }
            final Method lock = drawer.getClass().getMethod("setDrawerLockMode", int.class);
            lock.invoke(drawer, 1); // DrawerLayout.LOCK_MODE_LOCKED_CLOSED
        } catch (Throwable ignored) {
            // 静默
        }
    }

    /** 隐藏 ActionBar 的抽屉汉堡按钮（导航已改到底部） */
    private static void hideDrawerToggle(Activity activity) {
        try {
            final Method getBar = activity.getClass().getMethod("getSupportActionBar");
            final Object actionBar = getBar.invoke(activity);
            if (actionBar == null) {
                return;
            }
            final Method disable = actionBar.getClass()
                    .getMethod("setDisplayHomeAsUpEnabled", boolean.class);
            disable.invoke(actionBar, false);
        } catch (Throwable ignored) {
            // 静默
        }
    }
}