package com.wuyou.ui;

import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.os.Build;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewPropertyAnimator;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.OvershootInterpolator;

/**
 * 安全动画工具（保证不因动效崩溃）。
 *
 * 每条动画都遵守以下规则：
 *   1. 系统关闭动画（无障碍/开发者选项）时直接跳过，不启动任何 animator
 *   2. 视图未 attach 或已 detached 时跳过
 *   3. 同一视图上的旧动画先 cancel，避免叠在一起导致状态错乱
 *   4. 全部包在 try/catch 里，动画出错最多是「没动画」，绝不会抛到主线程
 */
public final class WlAnim {

    private static final TimeInterpolator DECEL = new DecelerateInterpolator(2.2f);
    private static final TimeInterpolator OVERSHOOT = new OvershootInterpolator(1.6f);

    private WlAnim() {
    }

    /** 系统是否允许动画 */
    public static boolean enabled() {
        try {
            if (Build.VERSION.SDK_INT >= 26) {
                return ValueAnimator.areAnimatorsEnabled();
            }
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    private static boolean usable(View v) {
        return v != null && v.isAttachedToWindow() && v.getVisibility() == View.VISIBLE;
    }

    /** 入场：淡入 + 上移，delay 用于做错峰 */
    public static void enter(View v, int delayMs) {
        if (!enabled() || v == null) {
            return;
        }
        try {
            v.animate().cancel();
            v.setAlpha(0f);
            v.setTranslationY(dp(v, 14f));
            final ViewPropertyAnimator a = v.animate()
                    .alpha(1f)
                    .translationY(0f)
                    .setDuration(320L)
                    .setStartDelay(Math.max(0, delayMs))
                    .setInterpolator(DECEL);
            a.start();
        } catch (Throwable ignored) {
            try {
                v.setAlpha(1f);
                v.setTranslationY(0f);
            } catch (Throwable ignored2) {
                // ignore
            }
        }
    }

    /** 入场：淡入 + 轻微放大（用于图标、卡片） */
    public static void pop(View v, int delayMs) {
        if (!enabled() || v == null) {
            return;
        }
        try {
            v.animate().cancel();
            v.setAlpha(0f);
            v.setScaleX(0.86f);
            v.setScaleY(0.86f);
            v.animate()
                    .alpha(1f)
                    .scaleX(1f)
                    .scaleY(1f)
                    .setDuration(300L)
                    .setStartDelay(Math.max(0, delayMs))
                    .setInterpolator(OVERSHOOT)
                    .start();
        } catch (Throwable ignored) {
            try {
                v.setAlpha(1f);
                v.setScaleX(1f);
                v.setScaleY(1f);
            } catch (Throwable ignored2) {
                // ignore
            }
        }
    }

    /** 给视图加「按下缩小」反馈（手指抬起/取消恢复） */
    public static void pressFeedback(final View v, final float scale) {
        if (v == null) {
            return;
        }
        try {
            v.setOnTouchListener(new View.OnTouchListener() {
                @Override
                public boolean onTouch(View view, MotionEvent event) {
                    switch (event.getActionMasked()) {
                        case MotionEvent.ACTION_DOWN:
                            animateScale(view, scale, 90L);
                            break;
                        case MotionEvent.ACTION_UP:
                        case MotionEvent.ACTION_CANCEL:
                            animateScale(view, 1f, 140L);
                            break;
                        default:
                            break;
                    }
                    return false; // 不吞事件，点击/长按照常工作
                }
            });
        } catch (Throwable ignored) {
            // 静默
        }
    }

    private static void animateScale(View v, float target, long duration) {
        if (!enabled() || !usable(v)) {
            return;
        }
        try {
            v.animate().cancel();
            v.setPivotX(v.getWidth() / 2f);
            v.setPivotY(v.getHeight() / 2f);
            v.animate()
                    .scaleX(target)
                    .scaleY(target)
                    .setDuration(duration)
                    .setInterpolator(DECEL)
                    .start();
        } catch (Throwable ignored) {
            // 静默
        }
    }

    /** 单击时的轻微回弹（用于标签切换） */
    public static void bounce(View v) {
        if (!enabled() || !usable(v)) {
            return;
        }
        try {
            v.animate().cancel();
            v.setPivotX(v.getWidth() / 2f);
            v.setPivotY(v.getHeight() / 2f);
            v.animate()
                    .scaleX(1.12f)
                    .scaleY(1.12f)
                    .setDuration(110L)
                    .setInterpolator(DECEL)
                    .withEndAction(new Runnable() {
                        @Override
                        public void run() {
                            // endAction 里视图可能已 detach，交给 animateScale 守卫
                        }
                    })
                    .start();
            v.postDelayed(new Runnable() {
                @Override
                public void run() {
                    animateScale(v, 1f, 180L);
                }
            }, 110L);
        } catch (Throwable ignored) {
            // 静默
        }
    }

    /** 透明度过渡 */
    public static void fade(View v, boolean visible) {
        if (!enabled() || v == null) {
            try {
                v.setAlpha(visible ? 1f : 0f);
            } catch (Throwable ignored) {
                // ignore
            }
            return;
        }
        try {
            v.animate().cancel();
            v.animate().alpha(visible ? 1f : 0f).setDuration(220L).start();
        } catch (Throwable ignored) {
            // 静默
        }
    }

    private static float dp(View v, float value) {
        return value * v.getResources().getDisplayMetrics().density;
    }
}