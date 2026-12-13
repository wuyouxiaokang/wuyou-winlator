.class public Lcom/winlator/widget/TouchpadView;
.super Landroid/view/View;
.source "TouchpadView.java"

# interfaces
.implements Landroid/view/View$OnCapturedPointerListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/winlator/widget/TouchpadView$Finger;
    }
.end annotation


# static fields
.field public static wlTouchDirect:Z

.field public static wlTouchpad:Lcom/winlator/widget/TouchpadView;


# instance fields
.field private fingerPointerButtonLeft:Lcom/winlator/widget/TouchpadView$Finger;

.field private fingerPointerButtonRight:Lcom/winlator/widget/TouchpadView$Finger;

.field private final fingers:[Lcom/winlator/widget/TouchpadView$Finger;

.field private fourFingersTapCallback:Ljava/lang/Runnable;

.field private mouseMoveFinger:Lcom/winlator/widget/TouchpadView$Finger;

.field private moveCursorToTouchpoint:Z

.field private numFingers:B

.field private pointerButtonLeftEnabled:Z

.field private pointerButtonRightEnabled:Z

.field private scrollAccumY:F

.field private scrolling:Z

.field private sensitivity:F

.field private threeFingersTapCallback:Ljava/lang/Runnable;

.field private twoFingersTapCallback:Ljava/lang/Runnable;

.field private final xServer:Lcom/winlator/xserver/XServer;

.field private final xform:[F


# direct methods
.method public static synthetic $r8$lambda$9ccwxMmUQJ0jV0j62l-6RyF3BCo(Lcom/winlator/widget/TouchpadView;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/winlator/widget/TouchpadView;->lambda$releasePointerButtonRight$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$SvCOs_k45KP_T_FmCap1hhgRurw(Lcom/winlator/widget/TouchpadView;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/winlator/widget/TouchpadView;->lambda$releasePointerButtonLeft$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$tSn8p2VSC3dS0jrEHMlxvJKlmeM(Lcom/winlator/widget/TouchpadView;Landroid/view/View;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/winlator/widget/TouchpadView;->lambda$new$0(Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/winlator/xserver/XServer;Z)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "xServer"    # Lcom/winlator/xserver/XServer;
    .param p3, "capturePointerOnExternalMouse"    # Z

    .line 45
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 29
    const/4 v0, 0x4

    new-array v0, v0, [Lcom/winlator/widget/TouchpadView$Finger;

    iput-object v0, p0, Lcom/winlator/widget/TouchpadView;->fingers:[Lcom/winlator/widget/TouchpadView$Finger;

    .line 30
    const/4 v0, 0x0

    iput-byte v0, p0, Lcom/winlator/widget/TouchpadView;->numFingers:B

    .line 31
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/winlator/widget/TouchpadView;->sensitivity:F

    .line 32
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/winlator/widget/TouchpadView;->mouseMoveFinger:Lcom/winlator/widget/TouchpadView$Finger;

    .line 33
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/winlator/widget/TouchpadView;->pointerButtonLeftEnabled:Z

    .line 34
    iput-boolean v1, p0, Lcom/winlator/widget/TouchpadView;->pointerButtonRightEnabled:Z

    .line 35
    iput-boolean v0, p0, Lcom/winlator/widget/TouchpadView;->moveCursorToTouchpoint:Z

    .line 38
    const/4 v2, 0x0

    iput v2, p0, Lcom/winlator/widget/TouchpadView;->scrollAccumY:F

    .line 39
    iput-boolean v0, p0, Lcom/winlator/widget/TouchpadView;->scrolling:Z

    .line 42
    invoke-static {}, Lcom/winlator/math/XForm;->getInstance()[F

    move-result-object v2

    iput-object v2, p0, Lcom/winlator/widget/TouchpadView;->xform:[F

    .line 46
    iput-object p2, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    sput-object p0, Lcom/winlator/widget/TouchpadView;->wlTouchpad:Lcom/winlator/widget/TouchpadView;

    .line 47
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 48
    invoke-static {}, Lcom/winlator/widget/TouchpadView;->createTransparentBackground()Landroid/graphics/drawable/StateListDrawable;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 49
    invoke-virtual {p0, v1}, Landroid/view/View;->setClickable(Z)V

    .line 50
    invoke-virtual {p0, v1}, Landroid/view/View;->setFocusable(Z)V

    .line 51
    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 52
    invoke-static {}, Lcom/winlator/core/AppUtils;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/winlator/core/AppUtils;->getScreenHeight()I

    move-result v1

    iget-object v2, p2, Lcom/winlator/xserver/XServer;->screenInfo:Lcom/winlator/xserver/ScreenInfo;

    iget-short v2, v2, Lcom/winlator/xserver/ScreenInfo;->width:S

    iget-object v3, p2, Lcom/winlator/xserver/XServer;->screenInfo:Lcom/winlator/xserver/ScreenInfo;

    iget-short v3, v3, Lcom/winlator/xserver/ScreenInfo;->height:S

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/winlator/widget/TouchpadView;->updateXform(IIII)V

    .line 54
    if-eqz p3, :cond_61

    .line 55
    invoke-virtual {p0, p0}, Landroid/view/View;->setOnCapturedPointerListener(Landroid/view/View$OnCapturedPointerListener;)V

    .line 56
    new-instance v0, Lcom/winlator/widget/TouchpadView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/winlator/widget/TouchpadView$$ExternalSyntheticLambda0;-><init>(Lcom/winlator/widget/TouchpadView;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 58
    :cond_61
    return-void
.end method

.method static synthetic access$000(Lcom/winlator/widget/TouchpadView;)[F
    .registers 2
    .param p0, "x0"    # Lcom/winlator/widget/TouchpadView;

    .line 22
    iget-object v0, p0, Lcom/winlator/widget/TouchpadView;->xform:[F

    return-object v0
.end method

.method static synthetic access$100(Lcom/winlator/widget/TouchpadView;)F
    .registers 2
    .param p0, "x0"    # Lcom/winlator/widget/TouchpadView;

    .line 22
    iget v0, p0, Lcom/winlator/widget/TouchpadView;->sensitivity:F

    return v0
.end method

.method private static createTransparentBackground()Landroid/graphics/drawable/StateListDrawable;
    .registers 5

    .line 61
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 62
    .local v0, "stateListDrawable":Landroid/graphics/drawable/StateListDrawable;
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 63
    .local v1, "focusedDrawable":Landroid/graphics/drawable/ColorDrawable;
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v3, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 65
    .local v3, "defaultDrawable":Landroid/graphics/drawable/ColorDrawable;
    const v4, 0x101009c

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {v0, v4, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 66
    new-array v2, v2, [I

    invoke-virtual {v0, v2, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 67
    return-object v0
.end method

.method private findSecondFinger(Lcom/winlator/widget/TouchpadView$Finger;)Lcom/winlator/widget/TouchpadView$Finger;
    .registers 4
    .param p1, "finger"    # Lcom/winlator/widget/TouchpadView$Finger;

    .line 286
    const/4 v0, 0x0

    .local v0, "i":B
    :goto_1
    const/4 v1, 0x4

    if-ge v0, v1, :cond_19

    .line 287
    iget-object v1, p0, Lcom/winlator/widget/TouchpadView;->fingers:[Lcom/winlator/widget/TouchpadView$Finger;

    aget-object v1, v1, v0

    if-eqz v1, :cond_15

    iget-object v1, p0, Lcom/winlator/widget/TouchpadView;->fingers:[Lcom/winlator/widget/TouchpadView$Finger;

    aget-object v1, v1, v0

    if-eq v1, p1, :cond_15

    iget-object v1, p0, Lcom/winlator/widget/TouchpadView;->fingers:[Lcom/winlator/widget/TouchpadView$Finger;

    aget-object v1, v1, v0

    return-object v1

    .line 286
    :cond_15
    add-int/lit8 v1, v0, 0x1

    int-to-byte v0, v1

    goto :goto_1

    :cond_19
    nop

    .line 289
    .end local v0    # "i":B
    const/4 v0, 0x0

    return-object v0
.end method

.method private handleFingerMove(Lcom/winlator/widget/TouchpadView$Finger;)V
    .registers 13
    .param p1, "finger1"    # Lcom/winlator/widget/TouchpadView$Finger;

    .line 220
    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 221
    :cond_7
    const/4 v0, 0x0

    .line 223
    .local v0, "skipPointerMove":Z
    iget-byte v1, p0, Lcom/winlator/widget/TouchpadView;->numFingers:B

    const/4 v2, 0x2

    if-ne v1, v2, :cond_12

    invoke-direct {p0, p1}, Lcom/winlator/widget/TouchpadView;->findSecondFinger(Lcom/winlator/widget/TouchpadView$Finger;)Lcom/winlator/widget/TouchpadView$Finger;

    move-result-object v1

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    .line 224
    .local v1, "finger2":Lcom/winlator/widget/TouchpadView$Finger;
    :goto_13
    const/4 v3, 0x1

    if-eqz v1, :cond_bb

    .line 225
    iget-object v4, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v4, v4, Lcom/winlator/xserver/XServer;->screenInfo:Lcom/winlator/xserver/ScreenInfo;

    iget-short v4, v4, Lcom/winlator/xserver/ScreenInfo;->width:S

    iget-object v5, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v5, v5, Lcom/winlator/xserver/XServer;->screenInfo:Lcom/winlator/xserver/ScreenInfo;

    iget-short v5, v5, Lcom/winlator/xserver/ScreenInfo;->height:S

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float/2addr v5, v4

    .line 226
    .local v5, "resolutionScale":F
    # getter for: Lcom/winlator/widget/TouchpadView$Finger;->x:I
    invoke-static {p1}, Lcom/winlator/widget/TouchpadView$Finger;->access$300(Lcom/winlator/widget/TouchpadView$Finger;)I

    move-result v4

    # getter for: Lcom/winlator/widget/TouchpadView$Finger;->x:I
    invoke-static {v1}, Lcom/winlator/widget/TouchpadView$Finger;->access$300(Lcom/winlator/widget/TouchpadView$Finger;)I

    move-result v6

    sub-int/2addr v4, v6

    int-to-double v6, v4

    # getter for: Lcom/winlator/widget/TouchpadView$Finger;->y:I
    invoke-static {p1}, Lcom/winlator/widget/TouchpadView$Finger;->access$400(Lcom/winlator/widget/TouchpadView$Finger;)I

    move-result v4

    # getter for: Lcom/winlator/widget/TouchpadView$Finger;->y:I
    invoke-static {v1}, Lcom/winlator/widget/TouchpadView$Finger;->access$400(Lcom/winlator/widget/TouchpadView$Finger;)I

    move-result v8

    sub-int/2addr v4, v8

    int-to-double v8, v4

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    double-to-float v4, v6

    mul-float/2addr v4, v5

    .line 228
    .local v4, "currDistance":F
    const/high16 v6, 0x43af0000    # 350.0f

    cmpg-float v7, v4, v6

    if-gez v7, :cond_9d

    .line 229
    iget v6, p0, Lcom/winlator/widget/TouchpadView;->scrollAccumY:F

    # getter for: Lcom/winlator/widget/TouchpadView$Finger;->y:I
    invoke-static {p1}, Lcom/winlator/widget/TouchpadView$Finger;->access$400(Lcom/winlator/widget/TouchpadView$Finger;)I

    move-result v7

    # getter for: Lcom/winlator/widget/TouchpadView$Finger;->y:I
    invoke-static {v1}, Lcom/winlator/widget/TouchpadView$Finger;->access$400(Lcom/winlator/widget/TouchpadView$Finger;)I

    move-result v8

    add-int/2addr v7, v8

    int-to-float v7, v7

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float/2addr v7, v8

    # getter for: Lcom/winlator/widget/TouchpadView$Finger;->lastY:I
    invoke-static {p1}, Lcom/winlator/widget/TouchpadView$Finger;->access$500(Lcom/winlator/widget/TouchpadView$Finger;)I

    move-result v9

    # getter for: Lcom/winlator/widget/TouchpadView$Finger;->lastY:I
    invoke-static {v1}, Lcom/winlator/widget/TouchpadView$Finger;->access$500(Lcom/winlator/widget/TouchpadView$Finger;)I

    move-result v10

    add-int/2addr v9, v10

    int-to-float v9, v9

    mul-float/2addr v9, v8

    sub-float/2addr v7, v9

    add-float/2addr v6, v7

    iput v6, p0, Lcom/winlator/widget/TouchpadView;->scrollAccumY:F

    .line 231
    iget v6, p0, Lcom/winlator/widget/TouchpadView;->scrollAccumY:F

    const/high16 v7, -0x3d380000    # -100.0f

    cmpg-float v6, v6, v7

    const/4 v7, 0x0

    if-gez v6, :cond_82

    .line 232
    iget-object v6, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v8, Lcom/winlator/xserver/Pointer$Button;->BUTTON_SCROLL_DOWN:Lcom/winlator/xserver/Pointer$Button;

    invoke-virtual {v6, v8}, Lcom/winlator/xserver/XServer;->injectPointerButtonPress(Lcom/winlator/xserver/Pointer$Button;)V

    .line 233
    iget-object v6, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v8, Lcom/winlator/xserver/Pointer$Button;->BUTTON_SCROLL_DOWN:Lcom/winlator/xserver/Pointer$Button;

    invoke-virtual {v6, v8}, Lcom/winlator/xserver/XServer;->injectPointerButtonRelease(Lcom/winlator/xserver/Pointer$Button;)V

    .line 234
    iput v7, p0, Lcom/winlator/widget/TouchpadView;->scrollAccumY:F

    goto :goto_9a

    .line 236
    :cond_82
    iget v6, p0, Lcom/winlator/widget/TouchpadView;->scrollAccumY:F

    const/high16 v8, 0x42c80000    # 100.0f

    cmpl-float v6, v6, v8

    if-lez v6, :cond_9a

    .line 237
    iget-object v6, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v8, Lcom/winlator/xserver/Pointer$Button;->BUTTON_SCROLL_UP:Lcom/winlator/xserver/Pointer$Button;

    invoke-virtual {v6, v8}, Lcom/winlator/xserver/XServer;->injectPointerButtonPress(Lcom/winlator/xserver/Pointer$Button;)V

    .line 238
    iget-object v6, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v8, Lcom/winlator/xserver/Pointer$Button;->BUTTON_SCROLL_UP:Lcom/winlator/xserver/Pointer$Button;

    invoke-virtual {v6, v8}, Lcom/winlator/xserver/XServer;->injectPointerButtonRelease(Lcom/winlator/xserver/Pointer$Button;)V

    .line 239
    iput v7, p0, Lcom/winlator/widget/TouchpadView;->scrollAccumY:F

    .line 241
    :cond_9a
    :goto_9a
    iput-boolean v3, p0, Lcom/winlator/widget/TouchpadView;->scrolling:Z

    goto :goto_bb

    .line 243
    :cond_9d
    cmpl-float v6, v4, v6

    if-ltz v6, :cond_bb

    iget-object v6, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v6, v6, Lcom/winlator/xserver/XServer;->pointer:Lcom/winlator/xserver/Pointer;

    sget-object v7, Lcom/winlator/xserver/Pointer$Button;->BUTTON_LEFT:Lcom/winlator/xserver/Pointer$Button;

    invoke-virtual {v6, v7}, Lcom/winlator/xserver/Pointer;->isButtonPressed(Lcom/winlator/xserver/Pointer$Button;)Z

    move-result v6

    if-nez v6, :cond_bb

    .line 244
    # invokes: Lcom/winlator/widget/TouchpadView$Finger;->travelDistance()F
    invoke-static {v1}, Lcom/winlator/widget/TouchpadView$Finger;->access$600(Lcom/winlator/widget/TouchpadView$Finger;)F

    move-result v6

    const/high16 v7, 0x41200000    # 10.0f

    cmpg-float v6, v6, v7

    if-gez v6, :cond_bb

    .line 245
    invoke-direct {p0, p1}, Lcom/winlator/widget/TouchpadView;->pressPointerButtonLeft(Lcom/winlator/widget/TouchpadView$Finger;)V

    .line 246
    const/4 v0, 0x1

    .line 250
    .end local v4    # "currDistance":F
    .end local v5    # "resolutionScale":F
    :cond_bb
    :goto_bb
    iget-boolean v4, p0, Lcom/winlator/widget/TouchpadView;->scrolling:Z

    if-nez v4, :cond_fb

    iget-byte v4, p0, Lcom/winlator/widget/TouchpadView;->numFingers:B

    if-gt v4, v2, :cond_fb

    if-nez v0, :cond_fb

    .line 251
    iget-boolean v2, p0, Lcom/winlator/widget/TouchpadView;->moveCursorToTouchpoint:Z

    if-eqz v2, :cond_db

    iget-byte v2, p0, Lcom/winlator/widget/TouchpadView;->numFingers:B

    if-ne v2, v3, :cond_db

    .line 252
    iget-object v2, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    # getter for: Lcom/winlator/widget/TouchpadView$Finger;->x:I
    invoke-static {p1}, Lcom/winlator/widget/TouchpadView$Finger;->access$300(Lcom/winlator/widget/TouchpadView$Finger;)I

    move-result v3

    # getter for: Lcom/winlator/widget/TouchpadView$Finger;->y:I
    invoke-static {p1}, Lcom/winlator/widget/TouchpadView$Finger;->access$400(Lcom/winlator/widget/TouchpadView$Finger;)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lcom/winlator/xserver/XServer;->injectPointerMove(II)V

    goto :goto_fb

    .line 255
    :cond_db
    # invokes: Lcom/winlator/widget/TouchpadView$Finger;->deltaX()I
    invoke-static {p1}, Lcom/winlator/widget/TouchpadView$Finger;->access$700(Lcom/winlator/widget/TouchpadView$Finger;)I

    move-result v2

    .line 256
    .local v2, "dx":I
    # invokes: Lcom/winlator/widget/TouchpadView$Finger;->deltaY()I
    invoke-static {p1}, Lcom/winlator/widget/TouchpadView$Finger;->access$800(Lcom/winlator/widget/TouchpadView$Finger;)I

    move-result v4

    .line 258
    .local v4, "dy":I
    iget-object v5, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    invoke-virtual {v5}, Lcom/winlator/xserver/XServer;->getWinHandler()Lcom/winlator/winhandler/WinHandler;

    move-result-object v5

    .line 259
    .local v5, "winHandler":Lcom/winlator/winhandler/WinHandler;
    iget-object v6, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    invoke-virtual {v6}, Lcom/winlator/xserver/XServer;->isRelativeMouseMovement()Z

    move-result v6

    if-eqz v6, :cond_f6

    .line 260
    const/4 v6, 0x0

    invoke-virtual {v5, v3, v2, v4, v6}, Lcom/winlator/winhandler/WinHandler;->mouseEvent(IIII)V

    goto :goto_fb

    .line 262
    :cond_f6
    iget-object v3, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    invoke-virtual {v3, v2, v4}, Lcom/winlator/xserver/XServer;->injectPointerMoveDelta(II)V

    .line 265
    .end local v2    # "dx":I
    .end local v4    # "dy":I
    .end local v5    # "winHandler":Lcom/winlator/winhandler/WinHandler;
    :cond_fb
    :goto_fb
    return-void
.end method

.method private handleFingerUp(Lcom/winlator/widget/TouchpadView$Finger;)V
    .registers 5
    .param p1, "finger1"    # Lcom/winlator/widget/TouchpadView$Finger;

    .line 194
    iget-byte v0, p0, Lcom/winlator/widget/TouchpadView;->numFingers:B

    packed-switch v0, :pswitch_data_60

    goto :goto_58

    .line 206
    :pswitch_6
    iget-object v0, p0, Lcom/winlator/widget/TouchpadView;->fourFingersTapCallback:Ljava/lang/Runnable;

    if-eqz v0, :cond_58

    .line 207
    const/4 v0, 0x0

    .local v0, "i":B
    :goto_b
    const/4 v1, 0x4

    if-ge v0, v1, :cond_23

    .line 208
    iget-object v1, p0, Lcom/winlator/widget/TouchpadView;->fingers:[Lcom/winlator/widget/TouchpadView$Finger;

    aget-object v1, v1, v0

    if-eqz v1, :cond_1f

    iget-object v1, p0, Lcom/winlator/widget/TouchpadView;->fingers:[Lcom/winlator/widget/TouchpadView$Finger;

    aget-object v1, v1, v0

    # invokes: Lcom/winlator/widget/TouchpadView$Finger;->isTap()Z
    invoke-static {v1}, Lcom/winlator/widget/TouchpadView$Finger;->access$200(Lcom/winlator/widget/TouchpadView$Finger;)Z

    move-result v1

    if-nez v1, :cond_1f

    return-void

    .line 207
    :cond_1f
    add-int/lit8 v1, v0, 0x1

    int-to-byte v0, v1

    goto :goto_b

    :cond_23
    nop

    .line 210
    .end local v0    # "i":B
    iget-object v0, p0, Lcom/winlator/widget/TouchpadView;->fourFingersTapCallback:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_58

    .line 202
    :pswitch_2a
    invoke-direct {p0, p1}, Lcom/winlator/widget/TouchpadView;->findSecondFinger(Lcom/winlator/widget/TouchpadView$Finger;)Lcom/winlator/widget/TouchpadView$Finger;

    move-result-object v0

    .line 203
    .local v0, "finger2":Lcom/winlator/widget/TouchpadView$Finger;
    if-eqz v0, :cond_58

    # invokes: Lcom/winlator/widget/TouchpadView$Finger;->isTap()Z
    invoke-static {p1}, Lcom/winlator/widget/TouchpadView$Finger;->access$200(Lcom/winlator/widget/TouchpadView$Finger;)Z

    move-result v1

    if-eqz v1, :cond_58

    invoke-direct {p0, p1}, Lcom/winlator/widget/TouchpadView;->pressPointerButtonRight(Lcom/winlator/widget/TouchpadView$Finger;)V

    goto :goto_58

    .line 200
    :pswitch_3a
    invoke-direct {p0}, Lcom/winlator/widget/TouchpadView;->wlThreeFingerTap()V

    goto :goto_58

    .line 196
    .end local v0    # "finger2":Lcom/winlator/widget/TouchpadView$Finger;
    :pswitch_3e
    # invokes: Lcom/winlator/widget/TouchpadView$Finger;->isTap()Z
    invoke-static {p1}, Lcom/winlator/widget/TouchpadView$Finger;->access$200(Lcom/winlator/widget/TouchpadView$Finger;)Z

    move-result v0

    if-eqz v0, :cond_58

    .line 197
    iget-boolean v0, p0, Lcom/winlator/widget/TouchpadView;->moveCursorToTouchpoint:Z

    if-eqz v0, :cond_55

    iget-object v0, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    # getter for: Lcom/winlator/widget/TouchpadView$Finger;->x:I
    invoke-static {p1}, Lcom/winlator/widget/TouchpadView$Finger;->access$300(Lcom/winlator/widget/TouchpadView$Finger;)I

    move-result v1

    # getter for: Lcom/winlator/widget/TouchpadView$Finger;->y:I
    invoke-static {p1}, Lcom/winlator/widget/TouchpadView$Finger;->access$400(Lcom/winlator/widget/TouchpadView$Finger;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/winlator/xserver/XServer;->injectPointerMove(II)V

    .line 198
    :cond_55
    invoke-direct {p0, p1}, Lcom/winlator/widget/TouchpadView;->pressPointerButtonLeft(Lcom/winlator/widget/TouchpadView$Finger;)V

    .line 215
    :cond_58
    :goto_58
    invoke-direct {p0, p1}, Lcom/winlator/widget/TouchpadView;->releasePointerButtonLeft(Lcom/winlator/widget/TouchpadView$Finger;)V

    .line 216
    invoke-direct {p0, p1}, Lcom/winlator/widget/TouchpadView;->releasePointerButtonRight(Lcom/winlator/widget/TouchpadView$Finger;)V

    .line 217
    return-void

    nop

    :pswitch_data_60
    .packed-switch 0x1
        :pswitch_3e
        :pswitch_2a
        :pswitch_3a
        :pswitch_6
    .end packed-switch
.end method

.method private synthetic lambda$new$0(Landroid/view/View;)V
    .registers 2
    .param p1, "view"    # Landroid/view/View;

    .line 56
    invoke-virtual {p0}, Landroid/view/View;->requestPointerCapture()V

    return-void
.end method

.method private synthetic lambda$releasePointerButtonLeft$1()V
    .registers 3

    .line 309
    iget-object v0, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v1, Lcom/winlator/xserver/Pointer$Button;->BUTTON_LEFT:Lcom/winlator/xserver/Pointer$Button;

    invoke-virtual {v0, v1}, Lcom/winlator/xserver/XServer;->injectPointerButtonRelease(Lcom/winlator/xserver/Pointer$Button;)V

    .line 310
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/winlator/widget/TouchpadView;->fingerPointerButtonLeft:Lcom/winlator/widget/TouchpadView$Finger;

    .line 311
    return-void
.end method

.method private synthetic lambda$releasePointerButtonRight$2()V
    .registers 3

    .line 318
    iget-object v0, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v1, Lcom/winlator/xserver/Pointer$Button;->BUTTON_RIGHT:Lcom/winlator/xserver/Pointer$Button;

    invoke-virtual {v0, v1}, Lcom/winlator/xserver/XServer;->injectPointerButtonRelease(Lcom/winlator/xserver/Pointer$Button;)V

    .line 319
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/winlator/widget/TouchpadView;->fingerPointerButtonRight:Lcom/winlator/widget/TouchpadView$Finger;

    .line 320
    return-void
.end method

.method private pressPointerButtonLeft(Lcom/winlator/widget/TouchpadView$Finger;)V
    .registers 4
    .param p1, "finger"    # Lcom/winlator/widget/TouchpadView$Finger;

    .line 293
    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-boolean v0, p0, Lcom/winlator/widget/TouchpadView;->pointerButtonLeftEnabled:Z

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v0, v0, Lcom/winlator/xserver/XServer;->pointer:Lcom/winlator/xserver/Pointer;

    sget-object v1, Lcom/winlator/xserver/Pointer$Button;->BUTTON_LEFT:Lcom/winlator/xserver/Pointer$Button;

    invoke-virtual {v0, v1}, Lcom/winlator/xserver/Pointer;->isButtonPressed(Lcom/winlator/xserver/Pointer$Button;)Z

    move-result v0

    if-nez v0, :cond_1f

    .line 294
    iget-object v0, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v1, Lcom/winlator/xserver/Pointer$Button;->BUTTON_LEFT:Lcom/winlator/xserver/Pointer$Button;

    invoke-virtual {v0, v1}, Lcom/winlator/xserver/XServer;->injectPointerButtonPress(Lcom/winlator/xserver/Pointer$Button;)V

    .line 295
    iput-object p1, p0, Lcom/winlator/widget/TouchpadView;->fingerPointerButtonLeft:Lcom/winlator/widget/TouchpadView$Finger;

    .line 297
    :cond_1f
    return-void
.end method

.method private pressPointerButtonRight(Lcom/winlator/widget/TouchpadView$Finger;)V
    .registers 4
    .param p1, "finger"    # Lcom/winlator/widget/TouchpadView$Finger;

    .line 300
    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-boolean v0, p0, Lcom/winlator/widget/TouchpadView;->pointerButtonRightEnabled:Z

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v0, v0, Lcom/winlator/xserver/XServer;->pointer:Lcom/winlator/xserver/Pointer;

    sget-object v1, Lcom/winlator/xserver/Pointer$Button;->BUTTON_RIGHT:Lcom/winlator/xserver/Pointer$Button;

    invoke-virtual {v0, v1}, Lcom/winlator/xserver/Pointer;->isButtonPressed(Lcom/winlator/xserver/Pointer$Button;)Z

    move-result v0

    if-nez v0, :cond_1f

    .line 301
    iget-object v0, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v1, Lcom/winlator/xserver/Pointer$Button;->BUTTON_RIGHT:Lcom/winlator/xserver/Pointer$Button;

    invoke-virtual {v0, v1}, Lcom/winlator/xserver/XServer;->injectPointerButtonPress(Lcom/winlator/xserver/Pointer$Button;)V

    .line 302
    iput-object p1, p0, Lcom/winlator/widget/TouchpadView;->fingerPointerButtonRight:Lcom/winlator/widget/TouchpadView$Finger;

    .line 304
    :cond_1f
    return-void
.end method

.method private releasePointerButtonLeft(Lcom/winlator/widget/TouchpadView$Finger;)V
    .registers 5
    .param p1, "finger"    # Lcom/winlator/widget/TouchpadView$Finger;

    .line 307
    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_24

    iget-boolean v0, p0, Lcom/winlator/widget/TouchpadView;->pointerButtonLeftEnabled:Z

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/winlator/widget/TouchpadView;->fingerPointerButtonLeft:Lcom/winlator/widget/TouchpadView$Finger;

    if-ne p1, v0, :cond_24

    iget-object v0, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v0, v0, Lcom/winlator/xserver/XServer;->pointer:Lcom/winlator/xserver/Pointer;

    sget-object v1, Lcom/winlator/xserver/Pointer$Button;->BUTTON_LEFT:Lcom/winlator/xserver/Pointer$Button;

    invoke-virtual {v0, v1}, Lcom/winlator/xserver/Pointer;->isButtonPressed(Lcom/winlator/xserver/Pointer$Button;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 308
    new-instance v0, Lcom/winlator/widget/TouchpadView$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/winlator/widget/TouchpadView$$ExternalSyntheticLambda2;-><init>(Lcom/winlator/widget/TouchpadView;)V

    const-wide/16 v1, 0x1e

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 313
    :cond_24
    return-void
.end method

.method private releasePointerButtonRight(Lcom/winlator/widget/TouchpadView$Finger;)V
    .registers 5
    .param p1, "finger"    # Lcom/winlator/widget/TouchpadView$Finger;

    .line 316
    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_24

    iget-boolean v0, p0, Lcom/winlator/widget/TouchpadView;->pointerButtonRightEnabled:Z

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/winlator/widget/TouchpadView;->fingerPointerButtonRight:Lcom/winlator/widget/TouchpadView$Finger;

    if-ne p1, v0, :cond_24

    iget-object v0, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v0, v0, Lcom/winlator/xserver/XServer;->pointer:Lcom/winlator/xserver/Pointer;

    sget-object v1, Lcom/winlator/xserver/Pointer$Button;->BUTTON_RIGHT:Lcom/winlator/xserver/Pointer$Button;

    invoke-virtual {v0, v1}, Lcom/winlator/xserver/Pointer;->isButtonPressed(Lcom/winlator/xserver/Pointer$Button;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 317
    new-instance v0, Lcom/winlator/widget/TouchpadView$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/winlator/widget/TouchpadView$$ExternalSyntheticLambda1;-><init>(Lcom/winlator/widget/TouchpadView;)V

    const-wide/16 v1, 0x1e

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 322
    :cond_24
    return-void
.end method

.method private updateXform(IIII)V
    .registers 10
    .param p1, "outerWidth"    # I
    .param p2, "outerHeight"    # I
    .param p3, "innerWidth"    # I
    .param p4, "innerHeight"    # I

    .line 77
    new-instance v0, Lcom/winlator/renderer/ViewTransformation;

    invoke-direct {v0}, Lcom/winlator/renderer/ViewTransformation;-><init>()V

    .line 78
    .local v0, "viewTransformation":Lcom/winlator/renderer/ViewTransformation;
    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/winlator/renderer/ViewTransformation;->update(IIII)V

    .line 80
    const/high16 v1, 0x3f800000    # 1.0f

    iget v2, v0, Lcom/winlator/renderer/ViewTransformation;->aspect:F

    div-float/2addr v1, v2

    .line 81
    .local v1, "invAspect":F
    iget-object v2, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    invoke-virtual {v2}, Lcom/winlator/xserver/XServer;->getRenderer()Lcom/winlator/renderer/GLRenderer;

    move-result-object v2

    invoke-virtual {v2}, Lcom/winlator/renderer/GLRenderer;->isFullscreen()Z

    move-result v2

    if-nez v2, :cond_2c

    .line 82
    iget-object v2, p0, Lcom/winlator/widget/TouchpadView;->xform:[F

    iget v3, v0, Lcom/winlator/renderer/ViewTransformation;->viewOffsetX:I

    neg-int v3, v3

    int-to-float v3, v3

    iget v4, v0, Lcom/winlator/renderer/ViewTransformation;->viewOffsetY:I

    neg-int v4, v4

    int-to-float v4, v4

    invoke-static {v2, v3, v4}, Lcom/winlator/math/XForm;->makeTranslation([FFF)[F

    .line 83
    iget-object v2, p0, Lcom/winlator/widget/TouchpadView;->xform:[F

    invoke-static {v2, v1, v1}, Lcom/winlator/math/XForm;->scale([FFF)[F

    goto :goto_31

    .line 85
    :cond_2c
    iget-object v2, p0, Lcom/winlator/widget/TouchpadView;->xform:[F

    invoke-static {v2, v1, v1}, Lcom/winlator/math/XForm;->makeScale([FFF)[F

    .line 86
    :goto_31
    return-void
.end method

.method public static wlCheckTextInput()V
    .registers 4

    :try_start_0
    sget-object v0, Lcom/winlator/widget/TouchpadView;->wlTouchpad:Lcom/winlator/widget/TouchpadView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v1, v0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    if-nez v1, :cond_a

    return-void

    :cond_a
    iget-object v1, v1, Lcom/winlator/xserver/XServer;->inputDeviceManager:Lcom/winlator/xserver/InputDeviceManager;

    invoke-virtual {v1}, Lcom/winlator/xserver/InputDeviceManager;->getPointWindow()Lcom/winlator/xserver/Window;

    move-result-object v1

    if-nez v1, :cond_17

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/winlator/renderer/GLRenderer;->wlOnCursorChanged(Z)V

    return-void

    :cond_17
    iget-object v2, v1, Lcom/winlator/xserver/Window;->attributes:Lcom/winlator/xserver/WindowAttributes;

    invoke-virtual {v2}, Lcom/winlator/xserver/WindowAttributes;->getCursor()Lcom/winlator/xserver/Cursor;

    move-result-object v2

    if-eqz v2, :cond_23

    iget-object v3, v2, Lcom/winlator/xserver/Cursor;->cursorImage:Lcom/winlator/xserver/Drawable;

    if-nez v3, :cond_28

    :cond_23
    const/4 v2, 0x0

    invoke-static {v2}, Lcom/winlator/renderer/GLRenderer;->wlOnCursorChanged(Z)V

    return-void

    :cond_28
    iget-short v2, v3, Lcom/winlator/xserver/Drawable;->width:S

    iget-short v3, v3, Lcom/winlator/xserver/Drawable;->height:S

    const/16 v0, 0xc

    if-lt v3, v0, :cond_3a

    if-lez v2, :cond_3a

    mul-int/lit8 v0, v2, 0x5

    mul-int/lit8 v1, v3, 0x2

    if-ge v0, v1, :cond_3a

    const/4 v2, 0x1

    goto :goto_3b

    :cond_3a
    const/4 v2, 0x0

    :goto_3b
    invoke-static {v2}, Lcom/winlator/renderer/GLRenderer;->wlOnCursorChanged(Z)V
    :try_end_3e
    .catchall {:try_start_0 .. :try_end_3e} :catchall_3f

    goto :goto_40

    :catchall_3f
    move-exception v0

    :goto_40
    return-void
.end method

.method private wlDirectTap(Lcom/winlator/widget/TouchpadView$Finger;)V
    .registers 6

    sget-boolean v0, Lcom/winlator/widget/TouchpadView;->wlTouchDirect:Z

    if-nez v0, :cond_1b

    iget-byte v0, p0, Lcom/winlator/widget/TouchpadView;->numFingers:B

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1b

    :try_start_9
    # getter for: Lcom/winlator/widget/TouchpadView$Finger;->x:I
    invoke-static {p1}, Lcom/winlator/widget/TouchpadView$Finger;->access$300(Lcom/winlator/widget/TouchpadView$Finger;)I

    move-result v2

    # getter for: Lcom/winlator/widget/TouchpadView$Finger;->y:I
    invoke-static {p1}, Lcom/winlator/widget/TouchpadView$Finger;->access$400(Lcom/winlator/widget/TouchpadView$Finger;)I

    move-result v3

    iget-object v0, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    invoke-virtual {v0, v2, v3}, Lcom/winlator/xserver/XServer;->injectPointerMove(II)V

    invoke-direct {p0, p1}, Lcom/winlator/widget/TouchpadView;->pressPointerButtonLeft(Lcom/winlator/widget/TouchpadView$Finger;)V
    :try_end_19
    .catchall {:try_start_9 .. :try_end_19} :catchall_1a

    goto :goto_1b

    :catchall_1a
    move-exception v0

    :cond_1b
    :goto_1b
    return-void
.end method

.method private wlDirectTapEvent(Landroid/view/MotionEvent;)V
    .registers 8

    sget-boolean v0, Lcom/winlator/widget/TouchpadView;->wlTouchDirect:Z

    if-nez v0, :cond_2d

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2d

    :try_start_b
    iget-object v2, p0, Lcom/winlator/widget/TouchpadView;->xform:[F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-static {v2, v3, v4}, Lcom/winlator/math/XForm;->transformPoint([FFF)[F

    move-result-object v2

    const/4 v3, 0x0

    aget v3, v2, v3

    float-to-int v3, v3

    const/4 v4, 0x1

    aget v4, v2, v4

    float-to-int v4, v4

    iget-object v5, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    invoke-virtual {v5, v3, v4}, Lcom/winlator/xserver/XServer;->injectPointerMove(II)V

    sget-object v0, Lcom/winlator/xserver/Pointer$Button;->BUTTON_LEFT:Lcom/winlator/xserver/Pointer$Button;

    invoke-virtual {v5, v0}, Lcom/winlator/xserver/XServer;->injectPointerButtonPress(Lcom/winlator/xserver/Pointer$Button;)V
    :try_end_2b
    .catchall {:try_start_b .. :try_end_2b} :catchall_2c

    goto :goto_2d

    :catchall_2c
    move-exception v0

    :cond_2d
    :goto_2d
    return-void
.end method

.method private wlThreeFingerTap()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/winlator/widget/TouchpadView;->threeFingersTapCallback:Ljava/lang/Runnable;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    goto :goto_a

    :catchall_9
    move-exception v0

    :goto_a
    return-void
.end method

.method private wlTwoFingerTap(Lcom/winlator/widget/TouchpadView$Finger;)V
    .registers 6

    :try_start_0
    iget-object v0, p0, Lcom/winlator/widget/TouchpadView;->twoFingersTapCallback:Ljava/lang/Runnable;

    if-nez v0, :cond_25

    iget-byte v1, p0, Lcom/winlator/widget/TouchpadView;->numFingers:B

    const/4 v2, 0x2

    if-ne v1, v2, :cond_25

    # invokes: Lcom/winlator/widget/TouchpadView$Finger;->isTap()Z
    invoke-static {p1}, Lcom/winlator/widget/TouchpadView$Finger;->access$200(Lcom/winlator/widget/TouchpadView$Finger;)Z

    move-result v0

    if-nez v0, :cond_10

    return-void

    :cond_10
    invoke-direct {p0, p1}, Lcom/winlator/widget/TouchpadView;->findSecondFinger(Lcom/winlator/widget/TouchpadView$Finger;)Lcom/winlator/widget/TouchpadView$Finger;

    move-result-object v0

    if-nez v0, :cond_17

    return-void

    :cond_17
    # invokes: Lcom/winlator/widget/TouchpadView$Finger;->isTap()Z
    invoke-static {v0}, Lcom/winlator/widget/TouchpadView$Finger;->access$200(Lcom/winlator/widget/TouchpadView$Finger;)Z

    move-result v0

    if-eqz v0, :cond_1e

    return-void

    :cond_1e
    iget-object v0, p0, Lcom/winlator/widget/TouchpadView;->twoFingersTapCallback:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_23
    .catchall {:try_start_0 .. :try_end_23} :catchall_24

    goto :goto_25

    :catchall_24
    move-exception v0

    :cond_25
    :goto_25
    return-void
.end method


# virtual methods
.method public computeDeltaPoint(FFFF)[F
    .registers 9
    .param p1, "lastX"    # F
    .param p2, "lastY"    # F
    .param p3, "x"    # F
    .param p4, "y"    # F

    .line 402
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_24

    .line 404
    .local v0, "result":[F
    iget-object v1, p0, Lcom/winlator/widget/TouchpadView;->xform:[F

    invoke-static {v1, p1, p2, v0}, Lcom/winlator/math/XForm;->transformPoint([FFF[F)[F

    .line 405
    const/4 v1, 0x0

    aget p1, v0, v1

    .line 406
    const/4 v2, 0x1

    aget p2, v0, v2

    .line 408
    iget-object v3, p0, Lcom/winlator/widget/TouchpadView;->xform:[F

    invoke-static {v3, p3, p4, v0}, Lcom/winlator/math/XForm;->transformPoint([FFF[F)[F

    .line 409
    aget p3, v0, v1

    .line 410
    aget p4, v0, v2

    .line 412
    sub-float v3, p3, p1

    aput v3, v0, v1

    .line 413
    sub-float v1, p4, p2

    aput v1, v0, v2

    .line 414
    return-object v0

    nop

    :array_24
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method public mouseMove(FFI)V
    .registers 5
    .param p1, "x"    # F
    .param p2, "y"    # F
    .param p3, "action"    # I

    .line 268
    packed-switch p3, :pswitch_data_20

    goto :goto_1f

    .line 273
    :pswitch_4
    iget-object v0, p0, Lcom/winlator/widget/TouchpadView;->mouseMoveFinger:Lcom/winlator/widget/TouchpadView$Finger;

    if-eqz v0, :cond_1f

    .line 274
    iget-object v0, p0, Lcom/winlator/widget/TouchpadView;->mouseMoveFinger:Lcom/winlator/widget/TouchpadView$Finger;

    invoke-virtual {v0, p1, p2}, Lcom/winlator/widget/TouchpadView$Finger;->update(FF)V

    .line 275
    iget-object v0, p0, Lcom/winlator/widget/TouchpadView;->mouseMoveFinger:Lcom/winlator/widget/TouchpadView$Finger;

    invoke-direct {p0, v0}, Lcom/winlator/widget/TouchpadView;->handleFingerMove(Lcom/winlator/widget/TouchpadView$Finger;)V

    goto :goto_1f

    .line 280
    :pswitch_13
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/winlator/widget/TouchpadView;->mouseMoveFinger:Lcom/winlator/widget/TouchpadView$Finger;

    goto :goto_1f

    .line 270
    :pswitch_17
    new-instance v0, Lcom/winlator/widget/TouchpadView$Finger;

    invoke-direct {v0, p0, p1, p2}, Lcom/winlator/widget/TouchpadView$Finger;-><init>(Lcom/winlator/widget/TouchpadView;FF)V

    iput-object v0, p0, Lcom/winlator/widget/TouchpadView;->mouseMoveFinger:Lcom/winlator/widget/TouchpadView$Finger;

    .line 271
    nop

    .line 283
    :cond_1f
    :goto_1f
    return-void

    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_17
        :pswitch_13
        :pswitch_4
        :pswitch_13
    .end packed-switch
.end method

.method public onCapturedPointer(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 8
    .param p1, "view"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .line 419
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3a

    .line 420
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Lcom/winlator/widget/TouchpadView;->sensitivity:F

    mul-float/2addr v0, v1

    .line 421
    .local v0, "dx":F
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x40c00000    # 6.0f

    cmpl-float v1, v1, v2

    const/high16 v3, 0x3fc00000    # 1.5f

    if-lez v1, :cond_1b

    mul-float/2addr v0, v3

    .line 423
    :cond_1b
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget v4, p0, Lcom/winlator/widget/TouchpadView;->sensitivity:F

    mul-float/2addr v1, v4

    .line 424
    .local v1, "dy":F
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpl-float v2, v4, v2

    if-lez v2, :cond_2b

    mul-float/2addr v1, v3

    .line 426
    :cond_2b
    iget-object v2, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    invoke-static {v0}, Lcom/winlator/math/Mathf;->roundPoint(F)I

    move-result v3

    invoke-static {v1}, Lcom/winlator/math/Mathf;->roundPoint(F)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lcom/winlator/xserver/XServer;->injectPointerMoveDelta(II)V

    .line 427
    const/4 v2, 0x1

    return v2

    .line 430
    .end local v0    # "dx":F
    .end local v1    # "dy":F
    :cond_3a
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getSource()I

    move-result v0

    or-int/lit16 v0, v0, 0x2002

    invoke-virtual {p2, v0}, Landroid/view/MotionEvent;->setSource(I)V

    .line 431
    invoke-virtual {p0, p2}, Lcom/winlator/widget/TouchpadView;->onExternalMouseEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public onExternalMouseEvent(Landroid/view/MotionEvent;)Z
    .registers 8
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 357
    const/4 v0, 0x0

    .line 358
    .local v0, "handled":Z
    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_95

    const/16 v1, 0x2002

    invoke-virtual {p1, v1}, Landroid/view/InputEvent;->isFromSource(I)Z

    move-result v1

    if-eqz v1, :cond_95

    .line 359
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionButton()I

    move-result v1

    .line 360
    .local v1, "actionButton":I
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x1

    packed-switch v2, :pswitch_data_96

    :pswitch_1c
    goto/16 :goto_95

    .line 371
    :pswitch_1e
    if-ne v1, v4, :cond_28

    .line 372
    iget-object v2, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v3, Lcom/winlator/xserver/Pointer$Button;->BUTTON_LEFT:Lcom/winlator/xserver/Pointer$Button;

    invoke-virtual {v2, v3}, Lcom/winlator/xserver/XServer;->injectPointerButtonRelease(Lcom/winlator/xserver/Pointer$Button;)V

    goto :goto_31

    .line 374
    :cond_28
    if-ne v1, v3, :cond_31

    .line 375
    iget-object v2, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v3, Lcom/winlator/xserver/Pointer$Button;->BUTTON_RIGHT:Lcom/winlator/xserver/Pointer$Button;

    invoke-virtual {v2, v3}, Lcom/winlator/xserver/XServer;->injectPointerButtonRelease(Lcom/winlator/xserver/Pointer$Button;)V

    .line 377
    :cond_31
    :goto_31
    const/4 v0, 0x1

    .line 378
    goto :goto_95

    .line 362
    :pswitch_33
    if-ne v1, v4, :cond_3d

    .line 363
    iget-object v2, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v3, Lcom/winlator/xserver/Pointer$Button;->BUTTON_LEFT:Lcom/winlator/xserver/Pointer$Button;

    invoke-virtual {v2, v3}, Lcom/winlator/xserver/XServer;->injectPointerButtonPress(Lcom/winlator/xserver/Pointer$Button;)V

    goto :goto_46

    .line 365
    :cond_3d
    if-ne v1, v3, :cond_46

    .line 366
    iget-object v2, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v3, Lcom/winlator/xserver/Pointer$Button;->BUTTON_RIGHT:Lcom/winlator/xserver/Pointer$Button;

    invoke-virtual {v2, v3}, Lcom/winlator/xserver/XServer;->injectPointerButtonPress(Lcom/winlator/xserver/Pointer$Button;)V

    .line 368
    :cond_46
    :goto_46
    const/4 v0, 0x1

    .line 369
    goto :goto_95

    .line 385
    :pswitch_48
    const/16 v2, 0x9

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v2

    .line 386
    .local v2, "scrollY":F
    const/high16 v3, -0x40800000    # -1.0f

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_63

    .line 387
    iget-object v3, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v4, Lcom/winlator/xserver/Pointer$Button;->BUTTON_SCROLL_DOWN:Lcom/winlator/xserver/Pointer$Button;

    invoke-virtual {v3, v4}, Lcom/winlator/xserver/XServer;->injectPointerButtonPress(Lcom/winlator/xserver/Pointer$Button;)V

    .line 388
    iget-object v3, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v4, Lcom/winlator/xserver/Pointer$Button;->BUTTON_SCROLL_DOWN:Lcom/winlator/xserver/Pointer$Button;

    invoke-virtual {v3, v4}, Lcom/winlator/xserver/XServer;->injectPointerButtonRelease(Lcom/winlator/xserver/Pointer$Button;)V

    goto :goto_77

    .line 390
    :cond_63
    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v3, v2, v3

    if-ltz v3, :cond_77

    .line 391
    iget-object v3, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v4, Lcom/winlator/xserver/Pointer$Button;->BUTTON_SCROLL_UP:Lcom/winlator/xserver/Pointer$Button;

    invoke-virtual {v3, v4}, Lcom/winlator/xserver/XServer;->injectPointerButtonPress(Lcom/winlator/xserver/Pointer$Button;)V

    .line 392
    iget-object v3, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v4, Lcom/winlator/xserver/Pointer$Button;->BUTTON_SCROLL_UP:Lcom/winlator/xserver/Pointer$Button;

    invoke-virtual {v3, v4}, Lcom/winlator/xserver/XServer;->injectPointerButtonRelease(Lcom/winlator/xserver/Pointer$Button;)V

    .line 394
    :cond_77
    :goto_77
    const/4 v0, 0x1

    goto :goto_95

    .line 380
    .end local v2    # "scrollY":F
    :pswitch_79
    iget-object v2, p0, Lcom/winlator/widget/TouchpadView;->xform:[F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-static {v2, v3, v5}, Lcom/winlator/math/XForm;->transformPoint([FFF)[F

    move-result-object v2

    .line 381
    .local v2, "transformedPoint":[F
    iget-object v3, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    const/4 v5, 0x0

    aget v5, v2, v5

    float-to-int v5, v5

    aget v4, v2, v4

    float-to-int v4, v4

    invoke-virtual {v3, v5, v4}, Lcom/winlator/xserver/XServer;->injectPointerMove(II)V

    .line 382
    const/4 v0, 0x1

    .line 383
    nop

    .line 398
    .end local v1    # "actionButton":I
    .end local v2    # "transformedPoint":[F
    :cond_95
    :goto_95
    return v0

    :pswitch_data_96
    .packed-switch 0x7
        :pswitch_79
        :pswitch_48
        :pswitch_1c
        :pswitch_1c
        :pswitch_33
        :pswitch_1e
    .end packed-switch
.end method

.method protected onSizeChanged(IIII)V
    .registers 7
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "oldw"    # I
    .param p4, "oldh"    # I

    .line 72
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 73
    iget-object v0, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v0, v0, Lcom/winlator/xserver/XServer;->screenInfo:Lcom/winlator/xserver/ScreenInfo;

    iget-short v0, v0, Lcom/winlator/xserver/ScreenInfo;->width:S

    iget-object v1, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v1, v1, Lcom/winlator/xserver/XServer;->screenInfo:Lcom/winlator/xserver/ScreenInfo;

    iget-short v1, v1, Lcom/winlator/xserver/ScreenInfo;->height:S

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/winlator/widget/TouchpadView;->updateXform(IIII)V

    .line 74
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 13
    .param p1, "event"    # Landroid/view/MotionEvent;

    invoke-static {}, Lcom/winlator/widget/TouchpadView;->wlCheckTextInput()V

    .line 139
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    .line 140
    .local v0, "actionIndex":I
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    .line 141
    .local v1, "pointerId":I
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    .line 142
    .local v2, "actionMasked":I
    const/4 v3, 0x1

    const/4 v4, 0x4

    if-lt v1, v4, :cond_14

    return v3

    .line 144
    :cond_14
    const/16 v5, 0x2002

    const/4 v6, 0x0

    const/4 v7, 0x0

    packed-switch v2, :pswitch_data_e0

    :pswitch_1b
    goto/16 :goto_de

    .line 185
    :pswitch_1d
    const/4 v5, 0x0

    .local v5, "i":B
    :goto_1e
    if-ge v5, v4, :cond_28

    iget-object v8, p0, Lcom/winlator/widget/TouchpadView;->fingers:[Lcom/winlator/widget/TouchpadView$Finger;

    aput-object v7, v8, v5

    add-int/lit8 v8, v5, 0x1

    int-to-byte v5, v8

    goto :goto_1e

    .line 186
    .end local v5    # "i":B
    :cond_28
    iput-byte v6, p0, Lcom/winlator/widget/TouchpadView;->numFingers:B

    goto/16 :goto_de

    .line 154
    :pswitch_2c
    invoke-direct {p0, p1}, Lcom/winlator/widget/TouchpadView;->wlDirectTapEvent(Landroid/view/MotionEvent;)V

    invoke-virtual {p1, v5}, Landroid/view/InputEvent;->isFromSource(I)Z

    move-result v5

    if-eqz v5, :cond_56

    .line 155
    iget-object v4, p0, Lcom/winlator/widget/TouchpadView;->xform:[F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v7

    invoke-static {v4, v5, v7}, Lcom/winlator/math/XForm;->transformPoint([FFF)[F

    move-result-object v4

    .line 156
    .local v4, "transformedPoint":[F
    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v5

    if-eqz v5, :cond_54

    iget-object v5, p0, Lcom/winlator/widget/TouchpadView;->xServer:Lcom/winlator/xserver/XServer;

    aget v6, v4, v6

    float-to-int v6, v6

    aget v7, v4, v3

    float-to-int v7, v7

    invoke-virtual {v5, v6, v7}, Lcom/winlator/xserver/XServer;->injectPointerMove(II)V

    .line 157
    .end local v4    # "transformedPoint":[F
    :cond_54
    goto/16 :goto_de

    .line 159
    :cond_56
    const/4 v5, 0x0

    .restart local v5    # "i":B
    :goto_57
    if-ge v5, v4, :cond_91

    .line 160
    iget-object v6, p0, Lcom/winlator/widget/TouchpadView;->fingers:[Lcom/winlator/widget/TouchpadView$Finger;

    aget-object v6, v6, v5

    if-eqz v6, :cond_8d

    .line 161
    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v6

    .line 162
    .local v6, "pointerIndex":I
    if-ltz v6, :cond_7c

    .line 163
    iget-object v8, p0, Lcom/winlator/widget/TouchpadView;->fingers:[Lcom/winlator/widget/TouchpadView$Finger;

    aget-object v8, v8, v5

    invoke-virtual {p1, v6}, Landroid/view/MotionEvent;->getX(I)F

    move-result v9

    invoke-virtual {p1, v6}, Landroid/view/MotionEvent;->getY(I)F

    move-result v10

    invoke-virtual {v8, v9, v10}, Lcom/winlator/widget/TouchpadView$Finger;->update(FF)V

    .line 164
    iget-object v8, p0, Lcom/winlator/widget/TouchpadView;->fingers:[Lcom/winlator/widget/TouchpadView$Finger;

    aget-object v8, v8, v5

    invoke-direct {p0, v8}, Lcom/winlator/widget/TouchpadView;->handleFingerMove(Lcom/winlator/widget/TouchpadView$Finger;)V

    goto :goto_8d

    .line 167
    :cond_7c
    iget-object v8, p0, Lcom/winlator/widget/TouchpadView;->fingers:[Lcom/winlator/widget/TouchpadView$Finger;

    aget-object v8, v8, v5

    invoke-direct {p0, v8}, Lcom/winlator/widget/TouchpadView;->handleFingerUp(Lcom/winlator/widget/TouchpadView$Finger;)V

    .line 168
    iget-object v8, p0, Lcom/winlator/widget/TouchpadView;->fingers:[Lcom/winlator/widget/TouchpadView$Finger;

    aput-object v7, v8, v5

    .line 169
    iget-byte v8, p0, Lcom/winlator/widget/TouchpadView;->numFingers:B

    sub-int/2addr v8, v3

    int-to-byte v8, v8

    iput-byte v8, p0, Lcom/winlator/widget/TouchpadView;->numFingers:B

    .line 159
    .end local v6    # "pointerIndex":I
    :cond_8d
    :goto_8d
    add-int/lit8 v6, v5, 0x1

    int-to-byte v5, v6

    goto :goto_57

    :cond_91
    nop

    .line 174
    .end local v5    # "i":B
    goto :goto_de

    .line 177
    :pswitch_93
    iget-object v4, p0, Lcom/winlator/widget/TouchpadView;->fingers:[Lcom/winlator/widget/TouchpadView$Finger;

    aget-object v4, v4, v1

    if-eqz v4, :cond_de

    .line 178
    iget-object v4, p0, Lcom/winlator/widget/TouchpadView;->fingers:[Lcom/winlator/widget/TouchpadView$Finger;

    aget-object v4, v4, v1

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v5

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v6

    invoke-virtual {v4, v5, v6}, Lcom/winlator/widget/TouchpadView$Finger;->update(FF)V

    .line 179
    iget-object v4, p0, Lcom/winlator/widget/TouchpadView;->fingers:[Lcom/winlator/widget/TouchpadView$Finger;

    aget-object v4, v4, v1

    invoke-direct {p0, v4}, Lcom/winlator/widget/TouchpadView;->handleFingerUp(Lcom/winlator/widget/TouchpadView$Finger;)V

    .line 180
    iget-object v4, p0, Lcom/winlator/widget/TouchpadView;->fingers:[Lcom/winlator/widget/TouchpadView$Finger;

    aput-object v7, v4, v1

    .line 181
    iget-byte v4, p0, Lcom/winlator/widget/TouchpadView;->numFingers:B

    sub-int/2addr v4, v3

    int-to-byte v4, v4

    iput-byte v4, p0, Lcom/winlator/widget/TouchpadView;->numFingers:B

    goto :goto_de

    .line 147
    :pswitch_ba
    invoke-virtual {p1, v5}, Landroid/view/InputEvent;->isFromSource(I)Z

    move-result v4

    if-eqz v4, :cond_c1

    return v3

    .line 148
    :cond_c1
    const/4 v4, 0x0

    iput v4, p0, Lcom/winlator/widget/TouchpadView;->scrollAccumY:F

    .line 149
    iput-boolean v6, p0, Lcom/winlator/widget/TouchpadView;->scrolling:Z

    .line 150
    iget-object v4, p0, Lcom/winlator/widget/TouchpadView;->fingers:[Lcom/winlator/widget/TouchpadView$Finger;

    new-instance v5, Lcom/winlator/widget/TouchpadView$Finger;

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v6

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v7

    invoke-direct {v5, p0, v6, v7}, Lcom/winlator/widget/TouchpadView$Finger;-><init>(Lcom/winlator/widget/TouchpadView;FF)V

    aput-object v5, v4, v1

    .line 151
    iget-byte v4, p0, Lcom/winlator/widget/TouchpadView;->numFingers:B

    add-int/2addr v4, v3

    int-to-byte v4, v4

    iput-byte v4, p0, Lcom/winlator/widget/TouchpadView;->numFingers:B

    .line 152
    nop

    .line 190
    :cond_de
    :goto_de
    return v3

    nop

    :pswitch_data_e0
    .packed-switch 0x0
        :pswitch_ba
        :pswitch_93
        :pswitch_2c
        :pswitch_1d
        :pswitch_1b
        :pswitch_ba
        :pswitch_93
    .end packed-switch
.end method

.method public setFourFingersTapCallback(Ljava/lang/Runnable;)V
    .registers 2
    .param p1, "fourFingersTapCallback"    # Ljava/lang/Runnable;

    .line 345
    iput-object p1, p0, Lcom/winlator/widget/TouchpadView;->fourFingersTapCallback:Ljava/lang/Runnable;

    .line 346
    return-void
.end method

.method public setMoveCursorToTouchpoint(Z)V
    .registers 2
    .param p1, "moveCursorToTouchpoint"    # Z

    .line 353
    iput-boolean p1, p0, Lcom/winlator/widget/TouchpadView;->moveCursorToTouchpoint:Z

    .line 354
    return-void
.end method

.method public setPointerButtonLeftEnabled(Z)V
    .registers 2
    .param p1, "pointerButtonLeftEnabled"    # Z

    .line 333
    iput-boolean p1, p0, Lcom/winlator/widget/TouchpadView;->pointerButtonLeftEnabled:Z

    .line 334
    return-void
.end method

.method public setPointerButtonRightEnabled(Z)V
    .registers 2
    .param p1, "pointerButtonRightEnabled"    # Z

    .line 341
    iput-boolean p1, p0, Lcom/winlator/widget/TouchpadView;->pointerButtonRightEnabled:Z

    .line 342
    return-void
.end method

.method public setSensitivity(F)V
    .registers 2
    .param p1, "sensitivity"    # F

    .line 325
    iput p1, p0, Lcom/winlator/widget/TouchpadView;->sensitivity:F

    .line 326
    return-void
.end method

.method public setThreeFingersTapCallback(Ljava/lang/Runnable;)V
    .registers 2
    .param p1, "threeFingersTapCallback"    # Ljava/lang/Runnable;

    iput-object p1, p0, Lcom/winlator/widget/TouchpadView;->threeFingersTapCallback:Ljava/lang/Runnable;

    return-void
.end method

.method public setTwoFingersTapCallback(Ljava/lang/Runnable;)V
    .registers 2

    iput-object p1, p0, Lcom/winlator/widget/TouchpadView;->twoFingersTapCallback:Ljava/lang/Runnable;

    return-void
.end method
