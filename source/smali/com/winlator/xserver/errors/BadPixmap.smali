.class public Lcom/winlator/xserver/errors/BadPixmap;
.super Lcom/winlator/xserver/errors/XRequestError;
.source "BadPixmap.java"


# direct methods
.method public constructor <init>(I)V
    .registers 3
    .param p1, "id"    # I

    .line 5
    const/4 v0, 0x4

    invoke-direct {p0, v0, p1}, Lcom/winlator/xserver/errors/XRequestError;-><init>(II)V

    .line 6
    return-void
.end method
