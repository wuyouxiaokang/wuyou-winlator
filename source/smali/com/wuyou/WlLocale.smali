.class public final Lcom/wuyou/WlLocale;
.super Ljava/lang/Object;
.source "WlLocale.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static force(Lcom/winlator/core/EnvVars;)V
    .registers 3

    if-nez p0, :cond_3

    return-void

    :cond_3
    const-string v0, "zh_CN.UTF-8"

    const-string v1, "LC_ALL"

    invoke-virtual {p0, v1, v0}, Lcom/winlator/core/EnvVars;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/winlator/core/EnvVars;

    const-string v1, "LANG"

    invoke-virtual {p0, v1, v0}, Lcom/winlator/core/EnvVars;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/winlator/core/EnvVars;

    const-string v1, "LANGUAGE"

    const-string v0, "zh_CN"

    invoke-virtual {p0, v1, v0}, Lcom/winlator/core/EnvVars;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/winlator/core/EnvVars;

    return-void
.end method
