.class public final Lcom/wuyou/WlAbout;
.super Ljava/lang/Object;
.source "WlAbout.java"


# static fields
.field public static final CONTACT_EMAIL:Ljava/lang/String; = "3266636647@qq.com"

.field private static final PREF_KEY:Ljava/lang/String; = "wl_about_shown_v1"

.field private static final PREF_NAME:Ljava/lang/String; = "wl_about"

.field public static final REPO_URL:Ljava/lang/String; = "https://github.com/wuyouxiaokang/wuyou-winlator"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addHeading(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .registers 5

    .line 185
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 186
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 187
    const/4 p2, 0x2

    const/high16 v1, 0x41900000    # 18.0f

    invoke-virtual {v0, p2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 188
    const-string p2, "#1E96BE"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 189
    const/high16 p2, 0x41600000    # 14.0f

    invoke-static {p0, p2}, Lcom/wuyou/WlAbout;->dp(Landroid/content/Context;F)I

    move-result p2

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {p0, v1}, Lcom/wuyou/WlAbout;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p2, v1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 190
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 191
    return-void
.end method

.method private static addSection(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 194
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 195
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 196
    const/4 p2, 0x2

    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {v0, p2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 197
    const-string v1, "#16202E"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 198
    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Lcom/wuyou/WlAbout;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {p0, v2}, Lcom/wuyou/WlAbout;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 199
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 201
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 202
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 203
    const/high16 p3, 0x41580000    # 13.5f

    invoke-virtual {v0, p2, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 204
    const-string p2, "#5A6B7C"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 205
    const/high16 p2, 0x40400000    # 3.0f

    invoke-static {p0, p2}, Lcom/wuyou/WlAbout;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {v0, p0, p2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 206
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 207
    return-void
.end method

.method private static buildSecondaryText(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    .line 80
    invoke-static {p0}, Lcom/wuyou/WlAbout;->logsPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 83
    const-string v1, "\u57fa\u4e8e\u5f00\u6e90\u9879\u76ee Winlator \u8fdb\u884c\u4e8c\u6539\uff0c\u4e8c\u6539\u5185\u5bb9\uff1a<br><br>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    const-string v1, "1. \u4e2d\u6587\u9002\u914d\uff08\u7b80\u4f53 / \u7e41\u4f53\uff09<br>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    const-string v1, "2. UI \u52a8\u753b\u7cbe\u5316<br>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    const-string v1, "3. \u865a\u62df\u952e\u76d8\u652f\u6301\uff08\u9f20\u6807\u8fdb\u5165\u8f93\u5165\u6846\u65f6\u53ef\u8c03\u51fa\uff09<br><br>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    const-string v1, "<b>\u3010\u865a\u62df\u952e\u76d8\u3011</b><br><br>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    const-string v1, "1. \u9f20\u6807\u79fb\u5230\u8f93\u5165\u6846\uff08\u5149\u6807\u53d8\u7ad6\u7ebf\uff09\u65f6\u4f1a\u5f39\u51fa\u8be2\u95ee\uff0c\u786e\u8ba4\u540e\u8c03\u51fa\u952e\u76d8\u3002<br>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    const-string v1, "2. \u4e5f\u53ef\u4ee5\u968f\u65f6\u70b9\u53f3\u4e0a\u89d2\u83dc\u5355 \u2192 \u952e\u76d8\uff0c\u624b\u52a8\u8c03\u51fa\u3002<br>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    const-string v1, "3. \u952e\u76d8\u5f39\u51fa\u540e\uff0c\u8f93\u5165\u7684\u6587\u5b57\u4f1a\u8f6c\u53d1\u5230\u5bb9\u5668\u7a97\u53e3\u3002<br><br>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    const-string v1, "<b>\u3010\u6ce8\u610f\u3011</b><br><br>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    const-string v1, "1. \u4e0d\u8981\u8fde\u7eed\u591a\u6b21\u70b9\u51fb\u4e00\u4e2a\u6216\u591a\u4e2a APP\uff0c\u5426\u5219\u4f1a\u5bfc\u81f4\u5bb9\u5668\u5361\u6b7b\u5d29\u6e83\u95ea\u9000\u3002<br><br>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    const-string v1, "2. \u865a\u62df\u673a\u73af\u5883\u5728\u90e8\u5206\u6e38\u620f\u5382\u5546\u7684\u68c0\u6d4b\u4e0b\u53ef\u80fd\u4f1a\u5bfc\u81f4\u73af\u5883\u5f02\u5e38\u5c01\u53f7\uff0c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    const-string v1, "\u56e0\u4e2a\u4eba\u539f\u56e0\u5c01\u53f7\u6211\u4eec\u6982\u4e0d\u8d1f\u8d23\u3002<br><br>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    const-string v1, "3. \u5982\u679c\u684c\u9762\u5feb\u6377\u65b9\u5f0f\u65e0\u6cd5\u6253\u5f00\u6d4f\u89c8\u5668\u7b49 APP\uff0c\u53ef\u5728\u5bb9\u5668\u684c\u9762\u7684\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    const-string v1, "\u8d77\u70b9 \u2192 Programs \u4e2d\u6253\u5f00\u3002<br><br>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    const-string v1, "<b>\u3010\u65e5\u5fd7\u4f4d\u7f6e\u3011</b><br><br>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 101
    const-string v1, "\u5d29\u6e83\u65e5\u5fd7\uff1a<br>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "/wuyou-crash.txt"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "<br><br>"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    const-string p0, "\u952e\u76d8\u8bca\u65ad\uff1a<br>/storage/emulated/0/Download/wuyou_send.txt<br>"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    const-string p0, "/storage/emulated/0/Download/wuyou_inject.txt<br><br>"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    const-string p0, "<b>\u3010\u53cd\u9988\u3011</b><br><br>"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    const-string p0, "\u90ae\u7bb1\uff1a<a href=\"mailto:"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "3266636647@qq.com"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "\">"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 107
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "</a><br><br>"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    const-string p0, "<b>\u3010\u5f00\u6e90\u4fe1\u606f\u3011</b><br><br>"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    const-string p0, "\u4e0a\u6e38\u9879\u76ee\uff1a<a href=\"https://www.winlator.org/\">winlator.org</a><br>"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    const-string p0, "\u4e0a\u6e38\u4ed3\u5e93\uff1a<a href=\"https://github.com/brunodev85/winlator\">"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 112
    const-string v3, "github.com/brunodev85/winlator</a><br>"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    const-string p0, "\u65e0\u5fe7 AI \u5b9e\u9a8c\u5ba4\u5b98\u7f51\uff1a<a href=\"https://wuyouai.gemigo.app/\">"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 114
    const-string v3, "wuyouai.gemigo.app</a><br><br>"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    const-string p0, "\u672c\u9879\u76ee\u5f00\u6e90\u4ed3\u5e93\uff1a<br><a href=\""

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, "https://github.com/wuyouxiaokang/wuyou-winlator"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 116
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    const-string p0, "\u4e0a\u6e38\u91c7\u7528 LGPL 2.1 \u534f\u8bae\uff0c\u672c\u9879\u76ee\u540c\u6837\u5f00\u6e90\uff0c"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    const-string p0, "\u4e25\u683c\u9075\u5b88\u5f00\u6e90\u534f\u8bae\u8981\u6c42\uff0c\u66f4\u6539\u4ee3\u7801\u4f1a\u5f00\u6e90\u3002"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static dp(Landroid/content/Context;F)I
    .registers 2

    .line 210
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static findMessageView(Landroid/app/Dialog;)Landroid/widget/TextView;
    .registers 5

    .line 225
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "message"

    const-string v2, "id"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 227
    if-eqz v0, :cond_20

    .line 228
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 229
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_20

    check-cast p0, Landroid/widget/TextView;
    :try_end_1e
    .catchall {:try_start_0 .. :try_end_1e} :catchall_1f

    return-object p0

    .line 232
    :catchall_1f
    move-exception p0

    :cond_20
    nop

    .line 233
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$show$0(Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 64
    invoke-static {p0}, Lcom/wuyou/WlAbout;->showTutorial(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$show$1(Landroid/app/Dialog;Landroid/content/DialogInterface;)V
    .registers 2

    .line 69
    :try_start_0
    invoke-static {p0}, Lcom/wuyou/WlAbout;->findMessageView(Landroid/app/Dialog;)Landroid/widget/TextView;

    move-result-object p0

    .line 70
    if-eqz p0, :cond_f

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_e

    goto :goto_f

    .line 72
    :catchall_e
    move-exception p0

    :cond_f
    :goto_f
    nop

    .line 73
    return-void
.end method

.method static synthetic lambda$showTutorial$2(Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 176
    invoke-static {p0}, Lcom/wuyou/WlAbout;->show(Landroid/app/Activity;)V

    return-void
.end method

.method private static logsPath(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    .line 215
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 216
    if-eqz p0, :cond_d

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_c

    return-object p0

    .line 218
    :catchall_c
    move-exception p0

    :cond_d
    nop

    .line 219
    const-string p0, "/sdcard/Android/data/com.wuyou.wl/files"

    return-object p0
.end method

.method public static maybeShow(Landroid/app/Activity;)V
    .registers 4

    .line 39
    if-nez p0, :cond_3

    return-void

    .line 42
    :cond_3
    :try_start_3
    const-string v0, "wl_about"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_24

    .line 46
    nop

    .line 47
    const-string v2, "wl_about_shown_v1"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_14

    return-void

    .line 49
    :cond_14
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 50
    invoke-static {p0}, Lcom/wuyou/WlAbout;->show(Landroid/app/Activity;)V

    .line 51
    return-void

    .line 44
    :catchall_24
    move-exception p0

    .line 45
    return-void
.end method

.method public static show(Landroid/app/Activity;)V
    .registers 4

    .line 56
    if-nez p0, :cond_3

    return-void

    .line 58
    :cond_3
    :try_start_3
    invoke-static {p0}, Lcom/wuyou/WlAbout;->buildSecondaryText(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 60
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 61
    const-string v2, "\u65e0\u5fe7 Windows \u865a\u62df\u673a"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 62
    const/4 v2, 0x0

    invoke-static {v0, v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;I)Landroid/text/Spanned;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 63
    const-string v0, "\u6211\u5df2\u77e5\u6653"

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 64
    const-string v0, "\u4f7f\u7528\u6559\u7a0b"

    new-instance v2, Lcom/wuyou/WlAbout$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/wuyou/WlAbout$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 66
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 67
    new-instance v0, Lcom/wuyou/WlAbout$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/wuyou/WlAbout$$ExternalSyntheticLambda1;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 74
    invoke-virtual {p0}, Landroid/app/Dialog;->show()V
    :try_end_38
    .catchall {:try_start_3 .. :try_end_38} :catchall_39

    goto :goto_3a

    .line 76
    :catchall_39
    move-exception p0

    :goto_3a
    nop

    .line 77
    return-void
.end method

.method public static showTutorial(Landroid/app/Activity;)V
    .registers 6

    .line 126
    if-nez p0, :cond_3

    return-void

    .line 128
    :cond_3
    :try_start_3
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 129
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {p0, v1}, Lcom/wuyou/WlAbout;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {p0, v3}, Lcom/wuyou/WlAbout;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v1}, Lcom/wuyou/WlAbout;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {p0, v4}, Lcom/wuyou/WlAbout;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 131
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 132
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 133
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    const-string v2, "\u4f7f\u7528\u6559\u7a0b"

    invoke-static {p0, v1, v2}, Lcom/wuyou/WlAbout;->addHeading(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 138
    const-string v2, "1. \u9996\u6b21\u542f\u52a8"

    const-string v3, "\u8fdb\u5165\u540e\u9700\u8981\u5148\u521b\u5efa\u5bb9\u5668\u3002\u70b9\u53f3\u4e0a\u89d2\u300c\uff0b\u300d\uff0c\u9009\u62e9\u5206\u8fa8\u7387\u540e\u7b49\u5f85\u7cfb\u7edf\u6587\u4ef6\u5b89\u88c5\u5b8c\u6210\u3002\n\u9996\u6b21\u5b89\u88c5\u8017\u65f6\u8f83\u957f\uff08\u89c6\u8bbe\u5907\u6027\u80fd 3~10 \u5206\u949f\uff09\uff0c\u8bf7\u4fdd\u6301\u5c4f\u5e55\u5e38\u4eae\u3002"

    invoke-static {p0, v1, v2, v3}, Lcom/wuyou/WlAbout;->addSection(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    const-string v2, "2. \u5b89\u88c5\u8f6f\u4ef6"

    const-string v3, "\u628a .exe \u5b89\u88c5\u5305\u653e\u5230\u624b\u673a\u5b58\u50a8\uff0c\u5728\u5bb9\u5668\u5185\u7528\u6587\u4ef6\u7ba1\u7406\u5668\u6253\u5f00\u5373\u53ef\u5b89\u88c5\u3002\n\u4e5f\u53ef\u4ece\u300c\u8d77\u70b9 \u2192 Programs\u300d\u6253\u5f00\u5185\u7f6e\u5de5\u5177\u3002"

    invoke-static {p0, v1, v2, v3}, Lcom/wuyou/WlAbout;->addSection(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    const-string v2, "3. \u8c03\u51fa\u865a\u62df\u952e\u76d8"

    const-string v3, "\u65b9\u5f0f\u4e00\uff1a\u9f20\u6807\u79fb\u5230\u8f93\u5165\u6846\uff08\u5149\u6807\u53d8\u6210\u7ad6\u7ebf\uff09\u540e\u4f1a\u5f39\u7a97\u8be2\u95ee\uff0c\u786e\u8ba4\u5373\u53ef\u3002\n\u65b9\u5f0f\u4e8c\uff1a\u70b9\u53f3\u4e0a\u89d2\u83dc\u5355 \u2192 \u952e\u76d8\uff0c\u624b\u52a8\u8c03\u51fa\u3002\n\u65b9\u5f0f\u4e09\uff1a\u70b9\u5c4f\u5e55\u53f3\u4e0b\u89d2\u7684\u60ac\u6d6e\u7403\u56fe\u6807\u3002\n\n\u5982\u679c\u952e\u76d8\u5173\u95ed\u540e\u4ecd\u5728\u8f93\u5165\uff0c\u8bf7\u518d\u70b9\u4e00\u6b21\u83dc\u5355 \u2192 \u952e\u76d8 \u91cd\u65b0\u6253\u5f00\u518d\u5173\u95ed\u3002"

    invoke-static {p0, v1, v2, v3}, Lcom/wuyou/WlAbout;->addSection(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    const-string v2, "4. \u64cd\u4f5c\u4e0e\u624b\u611f"

    const-string v3, "\u5355\u51fb = \u9f20\u6807\u5de6\u952e\uff0c\u53cc\u6307\u8f7b\u70b9 = \u9f20\u6807\u53f3\u952e\uff0c\u56db\u6307\u8f7b\u70b9 = \u6253\u5f00\u83dc\u5355\u3002\n\u53ef\u5728\u300c\u8f93\u5165\u64cd\u63a7\u300d\u91cc\u8c03\u6574\u865a\u62df\u6309\u952e\u5e03\u5c40\u4e0e\u900f\u660e\u5ea6\u3002"

    invoke-static {p0, v1, v2, v3}, Lcom/wuyou/WlAbout;->addSection(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 156
    const-string v2, "5. \u6027\u80fd\u4f18\u5316"

    const-string v3, "\u5bb9\u5668\u5206\u8fa8\u7387\u5efa\u8bae 1280x720\uff1bBox64 \u9884\u8bbe\u9009 Performance\uff1b\n\u56fe\u5f62\u9a71\u52a8\u4f18\u5148\u9009 Turnip\uff08\u4ec5 Adreno GPU \u652f\u6301\uff09\uff0cMali \u8bbe\u5907\u7528 VirGL\u3002"

    invoke-static {p0, v1, v2, v3}, Lcom/wuyou/WlAbout;->addSection(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    const-string v2, "\u5df2\u77e5\u95ee\u9898"

    invoke-static {p0, v1, v2}, Lcom/wuyou/WlAbout;->addHeading(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 162
    const-string v2, "\u865a\u62df\u952e\u76d8\u8f93\u5165\u53ef\u80fd\u4e0d\u5b8c\u6574"

    const-string v3, "\u5f53\u524d\u7248\u672c\u7684\u952e\u76d8\u6587\u5b57\u6ce8\u5165\u4ecd\u5728\u5b8c\u5584\u4e2d\uff0c\u53ef\u80fd\u51fa\u73b0\uff1a\n\u00b7 \u53ea\u8f93\u5165\u4e86\u7b2c\u4e00\u4e2a\u5b57\n\u00b7 \u6587\u5b57\u8fdb\u5165\u4e86\u9519\u8bef\u7a97\u53e3\uff08\u4f8b\u5982\u6587\u4ef6\u7ba1\u7406\u5668\uff09\n\u00b7 \u5173\u95ed\u952e\u76d8\u540e\u4ecd\u5728\u7ee7\u7eed\u8f93\u5165\n\n\u4e34\u65f6\u529e\u6cd5\uff1a\u5148\u70b9\u51fb\u76ee\u6807\u7a97\u53e3\u5185\u90e8\u8ba9\u7126\u70b9\u5207\u6362\u8fc7\u53bb\uff0c\u518d\u8c03\u51fa\u952e\u76d8\u8f93\u5165\u3002"

    invoke-static {p0, v1, v2, v3}, Lcom/wuyou/WlAbout;->addSection(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    const-string v2, "\u5176\u4ed6\u8bf4\u660e"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u672c\u673a\u65e5\u5fd7\u4fdd\u5b58\u5728\uff1a\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 170
    invoke-static {p0}, Lcom/wuyou/WlAbout;->logsPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n\n\u53cd\u9988\u8bf7\u53d1\u90ae\u4ef6\u81f3 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "3266636647@qq.com"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\uff0c\u5e76\u9644\u4e0a\u65e5\u5fd7\u6587\u4ef6\u3002"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 169
    invoke-static {p0, v1, v2, v3}, Lcom/wuyou/WlAbout;->addSection(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 174
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 175
    const-string v0, "\u5f00\u59cb\u4f7f\u7528"

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 176
    const-string v0, "\u8fd4\u56de"

    new-instance v2, Lcom/wuyou/WlAbout$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/wuyou/WlAbout$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 177
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_b1
    .catchall {:try_start_3 .. :try_end_b1} :catchall_b2

    goto :goto_b3

    .line 179
    :catchall_b2
    move-exception p0

    :goto_b3
    nop

    .line 180
    return-void
.end method
