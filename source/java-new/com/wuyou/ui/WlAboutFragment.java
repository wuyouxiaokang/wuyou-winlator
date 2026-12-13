package com.wuyou.ui;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;

import androidx.fragment.app.Fragment;

/**
 * 关于页 Fragment —— 让「关于」成为一个真正的独立页面（而不是弹窗）。
 *
 * 通过 MainActivity.showFragment() 装进 FLFragmentContainer，
 * 与其它页面共用同一套切换/返回逻辑。
 *
 * 安全性：
 *   · 只重写 onCreateView，其余生命周期保持父类默认行为
 *   · getContext() 为空时返回一个空白 View，不抛异常
 *   · 创建过程包在 try/catch 里，最坏情况显示空白页而不是崩溃
 */
public class WlAboutFragment extends Fragment {

    @Override
    public View onCreateView(LayoutInflater inflater, ViewGroup container,
                             Bundle savedInstanceState) {
        try {
            if (getContext() != null) {
                return WlAboutScreen.create(getContext());
            }
        } catch (Throwable ignored) {
            // 兜底：走下面的空白视图
        }
        return new View(getContext());
    }
}