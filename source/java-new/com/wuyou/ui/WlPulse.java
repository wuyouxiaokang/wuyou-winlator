package com.wuyou.ui;

import android.app.Activity;
import android.os.Debug;
import android.os.Handler;
import android.os.Looper;

/**
 * 运行期心跳 + 内存采样（诊断用）。
 *
 * 目的：容器运行中闪退时，区分两类原因：
 *   · 内存不足被系统杀（LMK）→ 心跳里内存会一路涨到很高然后突然中断
 *   · 原生渲染崩溃            → 心跳里内存平稳，然后突然中断
 *
 * 实现：主线程每 3 秒写一行，包含 Java 堆与 native 堆占用。
 * 所有异常都吞掉；stop() 会移除回调，避免泄漏。
 */
public final class WlPulse {

    private static final long INTERVAL_MS = 3000L;

    private static Handler handler;
    private static Runnable tick;
    private static volatile boolean running;

    private WlPulse() {
    }

    public static void start(final Activity activity) {
        try {
            stop();
            handler = new Handler(Looper.getMainLooper());
            running = true;
            tick = new Runnable() {
                private int count;

                @Override
                public void run() {
                    if (!running) {
                        return;
                    }
                    count++;
                    try {
                        final Runtime rt = Runtime.getRuntime();
                        final long javaUsed = (rt.totalMemory() - rt.freeMemory()) / 1048576L;
                        final long javaMax = rt.maxMemory() / 1048576L;
                        final long nativeUsed = Debug.getNativeHeapAllocatedSize() / 1048576L;
                        WlTrace.mark("HB#" + count + " java=" + javaUsed + "/" + javaMax
                                + "MB native=" + nativeUsed + "MB");
                    } catch (Throwable ignored) {
                        // 采样失败也继续心跳
                    }
                    // 顺便把 XServer/Wine 的运行日志落盘（写到 Documents/Winlator/logs.txt）
                    // 这样即使进程被原生崩溃带走，也能看到崩溃前的最后输出。
                    try {
                        final Class<?> logView = Class.forName("com.winlator.widget.LogView");
                        final java.lang.reflect.Method export = logView.getMethod("exportToFile");
                        export.invoke(null);
                    } catch (Throwable ignored) {
                        // 日志导出失败不影响心跳
                    }

                    try {
                        if (running && handler != null) {
                            handler.postDelayed(this, INTERVAL_MS);
                        }
                    } catch (Throwable ignored) {
                        // 忽略
                    }
                }
            };
            handler.post(tick);
        } catch (Throwable ignored) {
            // 静默
        }
    }

    public static void stop() {
        running = false;
        try {
            if (handler != null && tick != null) {
                handler.removeCallbacks(tick);
            }
        } catch (Throwable ignored) {
            // 忽略
        }
        handler = null;
        tick = null;
    }
}