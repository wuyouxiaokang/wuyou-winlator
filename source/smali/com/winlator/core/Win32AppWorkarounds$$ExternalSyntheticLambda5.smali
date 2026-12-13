.class public final synthetic Lcom/winlator/core/Win32AppWorkarounds$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/winlator/core/Win32AppWorkarounds$ScreenSizeWorkaround;


# instance fields
.field public final synthetic f$0:Lcom/winlator/xserver/ScreenInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/xserver/ScreenInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/core/Win32AppWorkarounds$$ExternalSyntheticLambda5;->f$0:Lcom/winlator/xserver/ScreenInfo;

    return-void
.end method


# virtual methods
.method public final getValue()Ljava/lang/String;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/winlator/core/Win32AppWorkarounds$$ExternalSyntheticLambda5;->f$0:Lcom/winlator/xserver/ScreenInfo;

    invoke-static {v0}, Lcom/winlator/core/Win32AppWorkarounds;->$r8$lambda$9dr1Ck91q3-6pxwJMiv3FvT7diY(Lcom/winlator/xserver/ScreenInfo;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
