package com.pilipala.marcomovie.lite;

import android.app.Activity;
import android.app.AlertDialog;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Handler;
import android.os.Looper;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.util.Collections;
import java.util.Map;
import java.util.WeakHashMap;

/** First-party support prompt for the 尤湖沿影视 distribution. */
public final class SupportPrompt {
    private static final Map<Activity, Boolean> SHOWN =
            Collections.synchronizedMap(new WeakHashMap<Activity, Boolean>());

    private SupportPrompt() {}

    public static void showOnce(final Activity activity) {
        if (activity == null || activity.isFinishing()) return;
        synchronized (SHOWN) {
            if (SHOWN.containsKey(activity)) return;
            SHOWN.put(activity, Boolean.TRUE);
        }
        new Handler(Looper.getMainLooper()).postDelayed(() -> {
            if (activity.isFinishing()) return;
            final int pad = dp(activity, 18);
            LinearLayout content = new LinearLayout(activity);
            content.setOrientation(LinearLayout.VERTICAL);
            content.setPadding(pad, dp(activity, 8), pad, pad);

            TextView intro = new TextView(activity);
            intro.setText("如果这款播放器给您带来了方便，欢迎扫码支持尤湖沿影视持续维护与更新。每一份支持，都是我们继续完善软件的动力。");
            intro.setTextSize(14);
            intro.setTextColor(0xff4b5563);
            intro.setLineSpacing(dp(activity, 3), 1f);
            content.addView(intro, new LinearLayout.LayoutParams(-1, -2));

            ImageView qr = new ImageView(activity);
            qr.setScaleType(ImageView.ScaleType.FIT_CENTER);
            qr.setAdjustViewBounds(true);
            LinearLayout.LayoutParams imageParams =
                    new LinearLayout.LayoutParams(-1, dp(activity, 260));
            imageParams.topMargin = dp(activity, 12);
            imageParams.bottomMargin = dp(activity, 8);
            content.addView(qr, imageParams);

            TextView foot = new TextView(activity);
            foot.setText("长按或截图保存二维码，也可在主网站查看支持方式。\n感谢您支持尤湖沿影视！");
            foot.setTextSize(12);
            foot.setTextColor(0xff6b7280);
            foot.setGravity(android.view.Gravity.CENTER);
            content.addView(foot, new LinearLayout.LayoutParams(-1, -2));

            ScrollView scroll = new ScrollView(activity);
            scroll.setFillViewport(true);
            scroll.addView(content);
            AlertDialog dialog = new AlertDialog.Builder(activity)
                    .setTitle("支持尤湖沿影视")
                    .setView(scroll)
                    .setPositiveButton("我已支持", (d, w) -> d.dismiss())
                    .setNegativeButton("稍后再说", (d, w) -> d.dismiss())
                    .create();
            dialog.setOnShowListener(d -> {
                int id = activity.getResources().getIdentifier(
                        "yuhuyan_reward", "drawable", activity.getPackageName());
                if (id != 0) {
                    Bitmap bitmap = BitmapFactory.decodeResource(activity.getResources(), id);
                    if (bitmap != null) qr.setImageBitmap(bitmap);
                }
                dialog.getButton(AlertDialog.BUTTON_POSITIVE).setTextColor(0xff2563eb);
                dialog.getButton(AlertDialog.BUTTON_NEGATIVE).setTextColor(0xff64748b);
            });
            dialog.show();
            dialog.getWindow().setLayout(
                    Math.min(activity.getResources().getDisplayMetrics().widthPixels - dp(activity, 32),
                            dp(activity, 440)),
                    ViewGroup.LayoutParams.WRAP_CONTENT);
        }, 2200L);
    }

    private static int dp(Activity activity, int value) {
        return Math.round(value * activity.getResources().getDisplayMetrics().density);
    }
}
