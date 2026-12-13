package com.wuyou.ui;

import android.os.Environment;

import java.io.File;
import java.io.FileOutputStream;
import java.io.OutputStreamWriter;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/**
 * 极轻量的启动追踪（面包屑）。
 *
 * 用途：容器启动崩溃时，Java 崩溃处理器可能写不出日志
 * （分区存储限制或原生崩溃），用这个在关键节点追加一行文本，
 * 用来判断「走到哪一步就没了」。
 *
 * 写入位置（哪个能写就写哪个）：
 *   1. /sdcard/Download/wuyou-trace.txt
 *   2. 应用私有外部目录 files/wuyou-trace.txt
 *
 * 所有异常都吞掉，绝不影响主流程。
 */
public final class WlTrace {

    private static final String NAME = "wuyou-trace.txt";
    private static final Object LOCK = new Object();

    private WlTrace() {
    }

    public static void mark(String tag) {
        final String line;
        try {
            line = new SimpleDateFormat("HH:mm:ss.SSS", Locale.US).format(new Date())
                    + "  " + tag + "\n";
        } catch (Throwable t) {
            return;
        }
        synchronized (LOCK) {
            // 1) Download（最方便查看）
            try {
                final File dir = Environment.getExternalStoragePublicDirectory(
                        Environment.DIRECTORY_DOWNLOADS);
                if (dir != null && (dir.exists() || dir.mkdirs())) {
                    append(new File(dir, NAME), line);
                }
            } catch (Throwable ignored) {
                // 忽略
            }
        }
    }

    private static void append(File file, String line) {
        FileOutputStream fos = null;
        OutputStreamWriter w = null;
        try {
            fos = new FileOutputStream(file, true);
            w = new OutputStreamWriter(fos, "UTF-8");
            w.write(line);
            w.flush();
        } catch (Throwable ignored) {
            // 忽略
        } finally {
            try {
                if (w != null) {
                    w.close();
                }
            } catch (Throwable ignored) {
                // 忽略
            }
            try {
                if (fos != null) {
                    fos.close();
                }
            } catch (Throwable ignored) {
                // 忽略
            }
        }
    }
}