package com.wuyou.ui;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.util.TypedValue;

/**
 * 程序化 UI 的公共工具（WinDroid 式代码建界面用）。
 *
 * 只依赖 android.jar 里的 API，不引 androidx，避免桩类与真实类不一致的风险。
 */
public final class WlUi {

    /** 主题属性 id（与 public.xml 一致） */
    public static final int ATTR_ACCENT = 0x7f0400c1;
    public static final int ATTR_PRIMARY_SURFACE = 0x7f0400d0;
    public static final int ATTR_PRIMARY_TEXT = 0x7f0400d1;
    public static final int ATTR_SECONDARY_TEXT = 0x7f0400d5;
    public static final int ATTR_PRIMARY_VARIANT = 0x7f0400d2;
    public static final int ATTR_SECONDARY_SURFACE = 0x7f0400d4;
    public static final int ATTR_SECONDARY_VARIANT = 0x7f0400d6;

    private WlUi() {
    }

    public static int dp(Context context, float value) {
        return (int) (TypedValue.applyDimension(
                TypedValue.COMPLEX_UNIT_DIP, value, context.getResources().getDisplayMetrics()) + 0.5f);
    }

    /** 按当前主题解析颜色属性，亮/暗主题自动跟随。 */
    public static int color(Context context, int attr, int fallback) {
        final TypedValue tv = new TypedValue();
        if (!context.getTheme().resolveAttribute(attr, tv, true)) {
            return fallback;
        }
        if (tv.type >= TypedValue.TYPE_FIRST_COLOR_INT && tv.type <= TypedValue.TYPE_LAST_COLOR_INT) {
            return tv.data;
        }
        if (tv.resourceId != 0) {
            return context.getColor(tv.resourceId);
        }
        return fallback;
    }


    /** 从 Context 里拆出 Activity（Fragment 的 context 通常是 ContextThemeWrapper） */
    public static android.app.Activity findActivity(android.content.Context context) {
        android.content.Context c = context;
        for (int i = 0; i < 8 && c != null; i++) {
            if (c instanceof android.app.Activity) {
                return (android.app.Activity) c;
            }
            if (c instanceof android.content.ContextWrapper) {
                c = ((android.content.ContextWrapper) c).getBaseContext();
            } else {
                break;
            }
        }
        return null;
    }

    /**
     * 触发「新建容器」——复用 App 原有流程：
     * 从工具栏菜单取到 menu_item_add，再交给 Activity.onOptionsItemSelected 派发，
     * 这样最终仍走 ContainersFragment 的原逻辑（RootFS 校验 + 打开详情页）。
     * 任何一步失败都静默，不会崩。
     */
    public static void performAddContainer(android.content.Context context) {
        try {
            final android.app.Activity activity = findActivity(context);
            if (activity == null) {
                return;
            }
            final android.view.View toolbar = activity.findViewById(0x7f0900fb);
            if (toolbar == null) {
                return;
            }
            final Object menu = toolbar.getClass().getMethod("getMenu").invoke(toolbar);
            if (menu == null) {
                return;
            }
            final Object item = menu.getClass()
                    .getMethod("findItem", int.class).invoke(menu, 0x7f0901d7);
            if (item == null) {
                return;
            }
            // 关键：必须走 onMenuItemSelected(featureId, item)。
            // FragmentActivity 在这个方法里才会调用
            // FragmentController.dispatchOptionsItemSelected()，
            // 把事件派发给当前 Fragment。直接调 onOptionsItemSelected
            // 会在 Activity 层就返回 false，点击看起来「没有反应」。
            final Class<?> menuItemClass = Class.forName("android.view.MenuItem");
            try {
                final java.lang.reflect.Method dispatch = activity.getClass()
                        .getMethod("onMenuItemSelected", int.class, menuItemClass);
                final Object handled = dispatch.invoke(activity, 0, item);
                if (Boolean.TRUE.equals(handled)) {
                    return;
                }
            } catch (Throwable ignored) {
                // 继续尝试下面的兜底
            }
            // 兜底：部分定制 Activity 可能覆写了 onOptionsItemSelected
            final java.lang.reflect.Method direct = activity.getClass()
                    .getMethod("onOptionsItemSelected", menuItemClass);
            direct.invoke(activity, item);
        } catch (Throwable ignored) {
            // 静默
        }
    }

    /** Context.getDrawable 是 API 21+，minSdk 26 可用，无需 ContextCompat。 */
    public static Drawable drawable(Context context, int resId) {
        return context.getDrawable(resId);
    }
}
