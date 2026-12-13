package com.wuyou.ui;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.view.View;

/**
 * 代码绘制的矢量图标（WinDroid 式：不用 drawable 资源，Canvas 直接画）。
 *
 * 好处：图标随主题变色只需 setColor，不涉及资源 id，
 * 也不存在「改了 drawable 导致别处找不到」的风险。
 */
public class WlGlyph extends View {

    public static final int CONTAINERS = 0;
    public static final int INPUT = 1;
    public static final int SHORTCUT = 2;
    public static final int SETTINGS = 3;
    public static final int ABOUT = 4;
    public static final int PLUS = 5;

    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path path = new Path();
    private int symbol;
    private int color = Color.BLACK;

    public WlGlyph(Context context, int symbol) {
        super(context);
        this.symbol = symbol;
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeCap(Paint.Cap.ROUND);
        paint.setStrokeJoin(Paint.Join.ROUND);
    }

    public void setSymbol(int symbol) {
        this.symbol = symbol;
        invalidate();
    }

    public void setColor(int color) {
        this.color = color;
        invalidate();
    }

    @Override
    protected void onDraw(Canvas canvas) {
        final int w = getWidth();
        final int h = getHeight();
        if (w <= 0 || h <= 0) {
            return;
        }
        final float size = Math.min(w, h);
        final float cx = w / 2f;
        final float cy = h / 2f;
        final float r = size * 0.30f;

        paint.setColor(color);
        paint.setStrokeWidth(Math.max(1.6f, size * 0.085f));
        paint.setStyle(Paint.Style.STROKE);
        path.reset();

        switch (symbol) {
            case CONTAINERS: {
                // 两个叠放的方块（容器）
                final float half = r * 0.78f;
                final RectF back = new RectF(cx - half - r * 0.22f, cy - half - r * 0.22f,
                        cx + half - r * 0.22f, cy + half - r * 0.22f);
                final RectF front = new RectF(cx - half + r * 0.22f, cy - half + r * 0.22f,
                        cx + half + r * 0.22f, cy + half + r * 0.22f);
                canvas.drawRoundRect(back, size * 0.10f, size * 0.10f, paint);
                paint.setStyle(Paint.Style.FILL);
                paint.setAlpha(200);
                canvas.drawRoundRect(front, size * 0.10f, size * 0.10f, paint);
                paint.setAlpha(255);
                break;
            }
            case INPUT: {
                // 方向键十字（输入控制）
                canvas.drawCircle(cx, cy, r * 0.34f, paint);
                path.moveTo(cx, cy - r);
                path.lineTo(cx, cy + r);
                path.moveTo(cx - r, cy);
                path.lineTo(cx + r, cy);
                canvas.drawPath(path, paint);
                break;
            }
            case SHORTCUT: {
                // 星形（快捷方式）
                final int points = 5;
                final float outer = r * 1.15f;
                final float inner = outer * 0.45f;
                path.reset();
                for (int i = 0; i < points * 2; i++) {
                    final float rad = (i % 2 == 0) ? outer : inner;
                    final double ang = -Math.PI / 2 + i * Math.PI / points;
                    final float x = cx + (float) (Math.cos(ang) * rad);
                    final float y = cy + (float) (Math.sin(ang) * rad);
                    if (i == 0) {
                        path.moveTo(x, y);
                    } else {
                        path.lineTo(x, y);
                    }
                }
                path.close();
                canvas.drawPath(path, paint);
                break;
            }
            case SETTINGS: {
                // 齿轮简化为圆 + 六根齿
                canvas.drawCircle(cx, cy, r * 0.55f, paint);
                final float inner = r * 0.72f;
                final float outer = r * 1.05f;
                for (int i = 0; i < 6; i++) {
                    final double ang = i * Math.PI / 3;
                    path.reset();
                    path.moveTo(cx + (float) (Math.cos(ang) * inner), cy + (float) (Math.sin(ang) * inner));
                    path.lineTo(cx + (float) (Math.cos(ang) * outer), cy + (float) (Math.sin(ang) * outer));
                    canvas.drawPath(path, paint);
                }
                break;
            }
            case PLUS: {
                // 加号（新建容器）
                final float arm = r * 0.95f;
                final float thick = Math.max(2.0f, size * 0.11f);
                paint.setStyle(Paint.Style.FILL);
                canvas.drawRoundRect(new RectF(cx - arm, cy - thick / 2f,
                                cx + arm, cy + thick / 2f),
                        thick / 2f, thick / 2f, paint);
                canvas.drawRoundRect(new RectF(cx - thick / 2f, cy - arm,
                                cx + thick / 2f, cy + arm),
                        thick / 2f, thick / 2f, paint);
                break;
            }
            case ABOUT:
            default: {
                // 圆圈 + i
                canvas.drawCircle(cx, cy, r, paint);
                paint.setStyle(Paint.Style.FILL);
                canvas.drawCircle(cx, cy - r * 0.42f, paint.getStrokeWidth() * 0.85f, paint);
                canvas.drawRoundRect(new RectF(cx - paint.getStrokeWidth() * 0.85f,
                                cy - r * 0.06f,
                                cx + paint.getStrokeWidth() * 0.85f,
                                cy + r * 0.52f),
                        paint.getStrokeWidth(), paint.getStrokeWidth(), paint);
                break;
            }
        }
    }
}