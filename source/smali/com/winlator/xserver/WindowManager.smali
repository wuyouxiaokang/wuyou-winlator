.class public Lcom/winlator/xserver/WindowManager;
.super Lcom/winlator/xserver/XResourceManager;
.source "WindowManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/winlator/xserver/WindowManager$FocusRevertTo;,
        Lcom/winlator/xserver/WindowManager$OnWindowModificationListener;
    }
.end annotation


# instance fields
.field public final drawableManager:Lcom/winlator/xserver/DrawableManager;

.field private focusRevertTo:Lcom/winlator/xserver/WindowManager$FocusRevertTo;

.field private focusedWindow:Lcom/winlator/xserver/Window;

.field private final onWindowModificationListeners:Ljava/util/ArrayList;

.field public final rootWindow:Lcom/winlator/xserver/Window;

.field private final windows:Landroid/util/SparseArray;


# direct methods
.method public static synthetic $r8$lambda$DIpb-S306oSWiBvQAAeRLEKAVpo(Lcom/winlator/xserver/WindowManager;Lcom/winlator/xserver/Window;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/winlator/xserver/WindowManager;->lambda$changeWindowGeometry$1(Lcom/winlator/xserver/Window;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Z_Tb4B96U80VuV6uW17zyESeJRw(Lcom/winlator/xserver/WindowManager;Lcom/winlator/xserver/Window;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/winlator/xserver/WindowManager;->lambda$createWindow$0(Lcom/winlator/xserver/Window;)V

    return-void
.end method

.method public constructor <init>(Lcom/winlator/xserver/ScreenInfo;Lcom/winlator/xserver/DrawableManager;)V
    .registers 14
    .param p1, "screenInfo"    # Lcom/winlator/xserver/ScreenInfo;
    .param p2, "drawableManager"    # Lcom/winlator/xserver/DrawableManager;

    .line 49
    invoke-direct {p0}, Lcom/winlator/xserver/XResourceManager;-><init>()V

    .line 27
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/winlator/xserver/WindowManager;->windows:Landroid/util/SparseArray;

    .line 30
    sget-object v0, Lcom/winlator/xserver/WindowManager$FocusRevertTo;->NONE:Lcom/winlator/xserver/WindowManager$FocusRevertTo;

    iput-object v0, p0, Lcom/winlator/xserver/WindowManager;->focusRevertTo:Lcom/winlator/xserver/WindowManager$FocusRevertTo;

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/winlator/xserver/WindowManager;->onWindowModificationListeners:Ljava/util/ArrayList;

    .line 50
    iput-object p2, p0, Lcom/winlator/xserver/WindowManager;->drawableManager:Lcom/winlator/xserver/DrawableManager;

    .line 51
    invoke-static {}, Lcom/winlator/xserver/IDGenerator;->generate()I

    move-result v0

    .line 52
    .local v0, "id":I
    iget-short v1, p1, Lcom/winlator/xserver/ScreenInfo;->width:S

    iget-short v2, p1, Lcom/winlator/xserver/ScreenInfo;->height:S

    invoke-virtual {p2}, Lcom/winlator/xserver/DrawableManager;->getVisual()Lcom/winlator/xserver/Visual;

    move-result-object v3

    invoke-virtual {p2, v0, v1, v2, v3}, Lcom/winlator/xserver/DrawableManager;->createDrawable(ISSLcom/winlator/xserver/Visual;)Lcom/winlator/xserver/Drawable;

    move-result-object v9

    .line 53
    .local v9, "drawable":Lcom/winlator/xserver/Drawable;
    new-instance v10, Lcom/winlator/xserver/Window;

    iget-short v6, p1, Lcom/winlator/xserver/ScreenInfo;->width:S

    iget-short v7, p1, Lcom/winlator/xserver/ScreenInfo;->height:S

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, v10

    move v2, v0

    move-object v3, v9

    invoke-direct/range {v1 .. v8}, Lcom/winlator/xserver/Window;-><init>(ILcom/winlator/xserver/Drawable;IIIILcom/winlator/xserver/XClient;)V

    iput-object v10, p0, Lcom/winlator/xserver/WindowManager;->rootWindow:Lcom/winlator/xserver/Window;

    .line 54
    iget-object v1, p0, Lcom/winlator/xserver/WindowManager;->rootWindow:Lcom/winlator/xserver/Window;

    iget-object v1, v1, Lcom/winlator/xserver/Window;->attributes:Lcom/winlator/xserver/WindowAttributes;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/WindowAttributes;->setMapped(Z)V

    .line 55
    iget-object v1, p0, Lcom/winlator/xserver/WindowManager;->windows:Landroid/util/SparseArray;

    iget-object v2, p0, Lcom/winlator/xserver/WindowManager;->rootWindow:Lcom/winlator/xserver/Window;

    invoke-virtual {v1, v0, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 56
    return-void
.end method

.method private changeWindowGeometry(Lcom/winlator/xserver/Window;SSSS)V
    .registers 11
    .param p1, "window"    # Lcom/winlator/xserver/Window;
    .param p2, "x"    # S
    .param p3, "y"    # S
    .param p4, "width"    # S
    .param p5, "height"    # S

    .line 199
    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getWidth()S

    move-result v0

    if-ne v0, p4, :cond_c

    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getHeight()S

    move-result v0

    if-eq v0, p5, :cond_d

    :cond_c
    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :goto_f
    const/4 v0, 0x1

    .line 200
    .local v0, "resized":Z
    :goto_10
    if-eqz v0, :cond_2d

    const/high16 v1, 0x40000

    invoke-virtual {p1, v1}, Lcom/winlator/xserver/Window;->hasEventListenerFor(I)Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 201
    new-instance v1, Lcom/winlator/xserver/events/ResizeRequest;

    invoke-direct {v1, p1, p4, p5}, Lcom/winlator/xserver/events/ResizeRequest;-><init>(Lcom/winlator/xserver/Window;SS)V

    const/high16 v2, 0x100000

    invoke-virtual {p1, v2, v1}, Lcom/winlator/xserver/Window;->sendEvent(ILcom/winlator/xserver/events/Event;)V

    .line 202
    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getWidth()S

    move-result p4

    .line 203
    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getHeight()S

    move-result p5

    .line 204
    const/4 v0, 0x0

    .line 207
    :cond_2d
    if-eqz v0, :cond_5c

    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->isInputOutput()Z

    move-result v1

    if-eqz v1, :cond_5c

    .line 208
    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getContent()Lcom/winlator/xserver/Drawable;

    move-result-object v1

    .line 209
    .local v1, "oldContent":Lcom/winlator/xserver/Drawable;
    iget-object v2, p0, Lcom/winlator/xserver/WindowManager;->drawableManager:Lcom/winlator/xserver/DrawableManager;

    iget v3, v1, Lcom/winlator/xserver/XResource;->id:I

    invoke-virtual {v2, v3}, Lcom/winlator/xserver/DrawableManager;->removeDrawable(I)V

    .line 210
    iget-object v2, p0, Lcom/winlator/xserver/WindowManager;->drawableManager:Lcom/winlator/xserver/DrawableManager;

    iget v3, v1, Lcom/winlator/xserver/XResource;->id:I

    iget-object v4, v1, Lcom/winlator/xserver/Drawable;->visual:Lcom/winlator/xserver/Visual;

    invoke-virtual {v2, v3, p4, p5, v4}, Lcom/winlator/xserver/DrawableManager;->createDrawable(ISSLcom/winlator/xserver/Visual;)Lcom/winlator/xserver/Drawable;

    move-result-object v2

    .line 211
    .local v2, "newContent":Lcom/winlator/xserver/Drawable;
    invoke-virtual {v1}, Lcom/winlator/xserver/Drawable;->isOffscreenStorage()Z

    move-result v3

    invoke-virtual {v2, v3}, Lcom/winlator/xserver/Drawable;->setOffscreenStorage(Z)V

    .line 212
    new-instance v3, Lcom/winlator/xserver/WindowManager$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, p1}, Lcom/winlator/xserver/WindowManager$$ExternalSyntheticLambda1;-><init>(Lcom/winlator/xserver/WindowManager;Lcom/winlator/xserver/Window;)V

    invoke-virtual {v2, v3}, Lcom/winlator/xserver/Drawable;->setOnDrawListener(Ljava/lang/Runnable;)V

    .line 213
    invoke-virtual {p1, v2}, Lcom/winlator/xserver/Window;->setContent(Lcom/winlator/xserver/Drawable;)V

    .line 216
    .end local v1    # "oldContent":Lcom/winlator/xserver/Drawable;
    .end local v2    # "newContent":Lcom/winlator/xserver/Drawable;
    :cond_5c
    if-nez v0, :cond_6a

    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getX()S

    move-result v1

    if-ne v1, p2, :cond_6a

    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getY()S

    move-result v1

    if-eq v1, p3, :cond_79

    .line 217
    :cond_6a
    invoke-virtual {p1, p2}, Lcom/winlator/xserver/Window;->setX(S)V

    .line 218
    invoke-virtual {p1, p3}, Lcom/winlator/xserver/Window;->setY(S)V

    .line 219
    invoke-virtual {p1, p4}, Lcom/winlator/xserver/Window;->setWidth(S)V

    .line 220
    invoke-virtual {p1, p5}, Lcom/winlator/xserver/Window;->setHeight(S)V

    .line 221
    invoke-virtual {p0, p1, v0}, Lcom/winlator/xserver/WindowManager;->triggerOnUpdateWindowGeometry(Lcom/winlator/xserver/Window;Z)V

    .line 224
    :cond_79
    if-eqz v0, :cond_91

    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->isInputOutput()Z

    move-result v1

    if-eqz v1, :cond_91

    iget-object v1, p1, Lcom/winlator/xserver/Window;->attributes:Lcom/winlator/xserver/WindowAttributes;

    invoke-virtual {v1}, Lcom/winlator/xserver/WindowAttributes;->isMapped()Z

    move-result v1

    if-eqz v1, :cond_91

    .line 225
    new-instance v1, Lcom/winlator/xserver/events/Expose;

    invoke-direct {v1, p1}, Lcom/winlator/xserver/events/Expose;-><init>(Lcom/winlator/xserver/Window;)V

    invoke-virtual {p1, v1}, Lcom/winlator/xserver/Window;->sendEvent(Lcom/winlator/xserver/events/Event;)V

    .line 227
    :cond_91
    return-void
.end method

.method private changeWindowZOrder(Lcom/winlator/xserver/Window$StackMode;Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;)V
    .registers 7
    .param p1, "stackMode"    # Lcom/winlator/xserver/Window$StackMode;
    .param p2, "window"    # Lcom/winlator/xserver/Window;
    .param p3, "sibling"    # Lcom/winlator/xserver/Window;

    .line 230
    invoke-virtual {p2}, Lcom/winlator/xserver/Window;->getParent()Lcom/winlator/xserver/Window;

    move-result-object v0

    .line 231
    .local v0, "parent":Lcom/winlator/xserver/Window;
    sget-object v1, Lcom/winlator/xserver/WindowManager$1;->$SwitchMap$com$winlator$xserver$Window$StackMode:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_1c

    goto :goto_18

    .line 236
    :pswitch_10
    invoke-virtual {v0, p2, p3}, Lcom/winlator/xserver/Window;->moveChildBelow(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;)V

    goto :goto_18

    .line 233
    :pswitch_14
    invoke-virtual {v0, p2, p3}, Lcom/winlator/xserver/Window;->moveChildAbove(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;)V

    .line 234
    nop

    .line 239
    :goto_18
    invoke-virtual {p0, p2}, Lcom/winlator/xserver/WindowManager;->triggerOnChangeWindowZOrder(Lcom/winlator/xserver/Window;)V

    .line 240
    return-void

    :pswitch_data_1c
    .packed-switch 0x1
        :pswitch_14
        :pswitch_10
    .end packed-switch
.end method

.method private findPointWindow(Lcom/winlator/xserver/Window;SSZ)Lcom/winlator/xserver/Window;
    .registers 7
    .param p1, "window"    # Lcom/winlator/xserver/Window;
    .param p2, "rootX"    # S
    .param p3, "rootY"    # S
    .param p4, "useFullscreenTransformation"    # Z

    .line 310
    iget-object v0, p1, Lcom/winlator/xserver/Window;->attributes:Lcom/winlator/xserver/WindowAttributes;

    invoke-virtual {v0}, Lcom/winlator/xserver/WindowAttributes;->isMapped()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {p1, p2, p3, p4}, Lcom/winlator/xserver/Window;->containsPoint(SSZ)Z

    move-result v0

    if-nez v0, :cond_f

    :cond_e
    goto :goto_1c

    .line 311
    :cond_f
    invoke-virtual {p1, p2, p3, p4}, Lcom/winlator/xserver/Window;->getChildByCoords(SSZ)Lcom/winlator/xserver/Window;

    move-result-object v0

    .line 312
    .local v0, "child":Lcom/winlator/xserver/Window;
    if-eqz v0, :cond_1a

    invoke-direct {p0, v0, p2, p3, p4}, Lcom/winlator/xserver/WindowManager;->findPointWindow(Lcom/winlator/xserver/Window;SSZ)Lcom/winlator/xserver/Window;

    move-result-object v1

    goto :goto_1b

    :cond_1a
    move-object v1, p1

    :goto_1b
    return-object v1

    .line 310
    .end local v0    # "child":Lcom/winlator/xserver/Window;
    :goto_1c
    const/4 v0, 0x0

    return-object v0
.end method

.method private synthetic lambda$changeWindowGeometry$1(Lcom/winlator/xserver/Window;)V
    .registers 2
    .param p1, "window"    # Lcom/winlator/xserver/Window;

    .line 212
    invoke-virtual {p0, p1}, Lcom/winlator/xserver/WindowManager;->triggerOnUpdateWindowContent(Lcom/winlator/xserver/Window;)V

    return-void
.end method

.method private synthetic lambda$createWindow$0(Lcom/winlator/xserver/Window;)V
    .registers 2
    .param p1, "window"    # Lcom/winlator/xserver/Window;

    .line 191
    invoke-virtual {p0, p1}, Lcom/winlator/xserver/WindowManager;->triggerOnUpdateWindowContent(Lcom/winlator/xserver/Window;)V

    return-void
.end method

.method private removeAllSubwindowsAndWindow(Lcom/winlator/xserver/Window;)V
    .registers 6
    .param p1, "window"    # Lcom/winlator/xserver/Window;

    .line 88
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getChildren()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 89
    .local v0, "children":Ljava/util/List;, "Ljava/util/List<Lcom/winlator/xserver/Window;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/winlator/xserver/Window;

    .local v2, "child":Lcom/winlator/xserver/Window;
    invoke-direct {p0, v2}, Lcom/winlator/xserver/WindowManager;->removeAllSubwindowsAndWindow(Lcom/winlator/xserver/Window;)V

    .end local v2    # "child":Lcom/winlator/xserver/Window;
    goto :goto_d

    .line 91
    :cond_1d
    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getParent()Lcom/winlator/xserver/Window;

    move-result-object v1

    .line 92
    .local v1, "parent":Lcom/winlator/xserver/Window;
    new-instance v2, Lcom/winlator/xserver/events/DestroyNotify;

    invoke-direct {v2, p1, p1}, Lcom/winlator/xserver/events/DestroyNotify;-><init>(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;)V

    const/high16 v3, 0x20000

    invoke-virtual {p1, v3, v2}, Lcom/winlator/xserver/Window;->sendEvent(ILcom/winlator/xserver/events/Event;)V

    .line 93
    new-instance v2, Lcom/winlator/xserver/events/DestroyNotify;

    invoke-direct {v2, v1, p1}, Lcom/winlator/xserver/events/DestroyNotify;-><init>(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;)V

    const/high16 v3, 0x80000

    invoke-virtual {v1, v3, v2}, Lcom/winlator/xserver/Window;->sendEvent(ILcom/winlator/xserver/events/Event;)V

    .line 94
    iget-object v2, p0, Lcom/winlator/xserver/WindowManager;->windows:Landroid/util/SparseArray;

    iget v3, p1, Lcom/winlator/xserver/XResource;->id:I

    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->remove(I)V

    .line 95
    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->isInputOutput()Z

    move-result v2

    if-eqz v2, :cond_4d

    iget-object v2, p0, Lcom/winlator/xserver/WindowManager;->drawableManager:Lcom/winlator/xserver/DrawableManager;

    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getContent()Lcom/winlator/xserver/Drawable;

    move-result-object v3

    iget v3, v3, Lcom/winlator/xserver/XResource;->id:I

    invoke-virtual {v2, v3}, Lcom/winlator/xserver/DrawableManager;->removeDrawable(I)V

    .line 96
    :cond_4d
    invoke-virtual {p0, p1}, Lcom/winlator/xserver/XResourceManager;->triggerOnFreeResourceListener(Lcom/winlator/xserver/XResource;)V

    .line 97
    iget-object v2, p0, Lcom/winlator/xserver/WindowManager;->focusedWindow:Lcom/winlator/xserver/Window;

    if-ne p1, v2, :cond_57

    invoke-virtual {p0}, Lcom/winlator/xserver/WindowManager;->revertFocus()V

    .line 98
    :cond_57
    invoke-virtual {v1, p1}, Lcom/winlator/xserver/Window;->removeChild(Lcom/winlator/xserver/Window;)V

    .line 99
    return-void
.end method


# virtual methods
.method public addOnWindowModificationListener(Lcom/winlator/xserver/WindowManager$OnWindowModificationListener;)V
    .registers 3
    .param p1, "onWindowModificationListener"    # Lcom/winlator/xserver/WindowManager$OnWindowModificationListener;

    .line 316
    iget-object v0, p0, Lcom/winlator/xserver/WindowManager;->onWindowModificationListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 317
    return-void
.end method

.method public configureWindow(Lcom/winlator/xserver/Window;Lcom/winlator/core/Bitmask;Lcom/winlator/xconnector/XInputStream;)V
    .registers 28
    .param p1, "window"    # Lcom/winlator/xserver/Window;
    .param p2, "valueMask"    # Lcom/winlator/core/Bitmask;
    .param p3, "inputStream"    # Lcom/winlator/xconnector/XInputStream;

    .line 243
    move-object/from16 v6, p0

    move-object/from16 v5, p1

    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xserver/Window;->getX()S

    move-result v0

    .line 244
    .local v0, "x":S
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xserver/Window;->getY()S

    move-result v1

    .line 245
    .local v1, "y":S
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xserver/Window;->getWidth()S

    move-result v2

    .line 246
    .local v2, "width":S
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xserver/Window;->getHeight()S

    move-result v3

    .line 247
    .local v3, "height":S
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xserver/Window;->getBorderWidth()S

    move-result v4

    .line 248
    .local v4, "borderWidth":S
    const/4 v7, 0x0

    .line 249
    .local v7, "sibling":Lcom/winlator/xserver/Window;
    const/4 v8, 0x0

    .line 251
    .local v8, "stackMode":Lcom/winlator/xserver/Window$StackMode;
    invoke-virtual/range {p2 .. p2}, Lcom/winlator/core/Bitmask;->iterator()Ljava/util/Iterator;

    move-result-object v9

    move/from16 v18, v0

    move/from16 v19, v1

    move-object v1, v7

    move-object v0, v8

    move/from16 v23, v4

    move v4, v2

    move/from16 v2, v23

    .end local v7    # "sibling":Lcom/winlator/xserver/Window;
    .end local v8    # "stackMode":Lcom/winlator/xserver/Window$StackMode;
    .local v0, "stackMode":Lcom/winlator/xserver/Window$StackMode;
    .local v1, "sibling":Lcom/winlator/xserver/Window;
    .local v2, "borderWidth":S
    .local v4, "width":S
    .local v18, "x":S
    .local v19, "y":S
    :goto_29
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_73

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 252
    .local v7, "index":I
    sparse-switch v7, :sswitch_data_136

    goto :goto_72

    .line 272
    :sswitch_3d
    invoke-static {}, Lcom/winlator/xserver/Window$StackMode;->values()[Lcom/winlator/xserver/Window$StackMode;

    move-result-object v8

    invoke-virtual/range {p3 .. p3}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v10

    aget-object v0, v8, v10

    goto :goto_72

    .line 269
    :sswitch_48
    invoke-virtual/range {p3 .. p3}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v8

    invoke-virtual {v6, v8}, Lcom/winlator/xserver/WindowManager;->getWindow(I)Lcom/winlator/xserver/Window;

    move-result-object v1

    .line 270
    goto :goto_72

    .line 266
    :sswitch_51
    invoke-virtual/range {p3 .. p3}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v8

    int-to-short v2, v8

    .line 267
    goto :goto_72

    .line 263
    :sswitch_57
    invoke-virtual/range {p3 .. p3}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v8

    int-to-short v3, v8

    .line 264
    goto :goto_72

    .line 260
    :sswitch_5d
    invoke-virtual/range {p3 .. p3}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v8

    int-to-short v4, v8

    .line 261
    goto :goto_72

    .line 257
    :sswitch_63
    invoke-virtual/range {p3 .. p3}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v8

    int-to-short v8, v8

    .line 258
    .end local v19    # "y":S
    .local v8, "y":S
    move/from16 v19, v8

    goto :goto_72

    .line 254
    .end local v8    # "y":S
    .restart local v19    # "y":S
    :sswitch_6b
    invoke-virtual/range {p3 .. p3}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v8

    int-to-short v8, v8

    .line 255
    .end local v18    # "x":S
    .local v8, "x":S
    move/from16 v18, v8

    .line 275
    .end local v7    # "index":I
    .end local v8    # "x":S
    .restart local v18    # "x":S
    :goto_72
    goto :goto_29

    .line 277
    :cond_73
    if-lez v4, :cond_12a

    .line 278
    if-lez v3, :cond_11e

    .line 280
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xserver/Window;->getParent()Lcom/winlator/xserver/Window;

    move-result-object v15

    .line 281
    .local v15, "parent":Lcom/winlator/xserver/Window;
    iget-object v7, v5, Lcom/winlator/xserver/Window;->attributes:Lcom/winlator/xserver/WindowAttributes;

    invoke-virtual {v7}, Lcom/winlator/xserver/WindowAttributes;->isOverrideRedirect()Z

    move-result v20

    .line 282
    .local v20, "overrideRedirect":Z
    const/high16 v14, 0x100000

    invoke-virtual {v15, v14}, Lcom/winlator/xserver/Window;->hasEventListenerFor(I)Z

    move-result v7

    if-eqz v7, :cond_c0

    if-eqz v20, :cond_91

    move-object/from16 v21, v1

    move/from16 v22, v4

    move-object v6, v15

    goto :goto_c5

    .line 292
    :cond_91
    new-instance v13, Lcom/winlator/xserver/events/ConfigureRequest;

    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xserver/Window;->previousSibling()Lcom/winlator/xserver/Window;

    move-result-object v10

    move-object v7, v13

    move-object v8, v15

    move-object/from16 v9, p1

    move/from16 v11, v18

    move/from16 v12, v19

    move-object/from16 v21, v1

    move-object v1, v13

    .end local v1    # "sibling":Lcom/winlator/xserver/Window;
    .local v21, "sibling":Lcom/winlator/xserver/Window;
    move v13, v4

    move/from16 v22, v4

    move v4, v14

    .end local v4    # "width":S
    .local v22, "width":S
    move v14, v3

    move-object v6, v15

    .end local v15    # "parent":Lcom/winlator/xserver/Window;
    .local v6, "parent":Lcom/winlator/xserver/Window;
    move v15, v2

    move-object/from16 v16, v0

    move-object/from16 v17, p2

    invoke-direct/range {v7 .. v17}, Lcom/winlator/xserver/events/ConfigureRequest;-><init>(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;SSSSSLcom/winlator/xserver/Window$StackMode;Lcom/winlator/core/Bitmask;)V

    invoke-virtual {v6, v4, v1}, Lcom/winlator/xserver/Window;->sendEvent(ILcom/winlator/xserver/events/Event;)V

    move/from16 v17, v2

    move-object v4, v5

    move-object v1, v6

    move/from16 v5, v22

    move-object/from16 v22, v0

    move v6, v3

    move-object/from16 v0, p0

    goto/16 :goto_11d

    .line 282
    .end local v6    # "parent":Lcom/winlator/xserver/Window;
    .end local v21    # "sibling":Lcom/winlator/xserver/Window;
    .end local v22    # "width":S
    .restart local v1    # "sibling":Lcom/winlator/xserver/Window;
    .restart local v4    # "width":S
    .restart local v15    # "parent":Lcom/winlator/xserver/Window;
    :cond_c0
    move-object/from16 v21, v1

    move/from16 v22, v4

    move-object v6, v15

    .line 283
    .end local v1    # "sibling":Lcom/winlator/xserver/Window;
    .end local v4    # "width":S
    .end local v15    # "parent":Lcom/winlator/xserver/Window;
    .restart local v6    # "parent":Lcom/winlator/xserver/Window;
    .restart local v21    # "sibling":Lcom/winlator/xserver/Window;
    .restart local v22    # "width":S
    :goto_c5
    move-object v15, v0

    .end local v0    # "stackMode":Lcom/winlator/xserver/Window$StackMode;
    .local v15, "stackMode":Lcom/winlator/xserver/Window$StackMode;
    move-object/from16 v0, p0

    move-object/from16 v14, v21

    .end local v21    # "sibling":Lcom/winlator/xserver/Window;
    .local v14, "sibling":Lcom/winlator/xserver/Window;
    move-object/from16 v1, p1

    move v13, v2

    .end local v2    # "borderWidth":S
    .local v13, "borderWidth":S
    move/from16 v2, v18

    move v12, v3

    .end local v3    # "height":S
    .local v12, "height":S
    move/from16 v3, v19

    move/from16 v11, v22

    .end local v22    # "width":S
    .local v11, "width":S
    move v4, v11

    move-object v10, v5

    move v5, v12

    invoke-direct/range {v0 .. v5}, Lcom/winlator/xserver/WindowManager;->changeWindowGeometry(Lcom/winlator/xserver/Window;SSSS)V

    .line 285
    invoke-virtual {v10, v13}, Lcom/winlator/xserver/Window;->setBorderWidth(S)V

    .line 286
    if-eqz v15, :cond_e6

    move-object/from16 v0, p0

    move-object v1, v6

    .end local v6    # "parent":Lcom/winlator/xserver/Window;
    .local v1, "parent":Lcom/winlator/xserver/Window;
    invoke-direct {v0, v15, v10, v14}, Lcom/winlator/xserver/WindowManager;->changeWindowZOrder(Lcom/winlator/xserver/Window$StackMode;Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;)V

    goto :goto_e9

    .end local v1    # "parent":Lcom/winlator/xserver/Window;
    .restart local v6    # "parent":Lcom/winlator/xserver/Window;
    :cond_e6
    move-object/from16 v0, p0

    move-object v1, v6

    .line 288
    .end local v6    # "parent":Lcom/winlator/xserver/Window;
    .restart local v1    # "parent":Lcom/winlator/xserver/Window;
    :goto_e9
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xserver/Window;->previousSibling()Lcom/winlator/xserver/Window;

    move-result-object v2

    .line 289
    .local v2, "previousSibling":Lcom/winlator/xserver/Window;
    new-instance v3, Lcom/winlator/xserver/events/ConfigureNotify;

    move-object v7, v3

    move-object/from16 v8, p1

    move-object/from16 v9, p1

    move-object v4, v10

    move-object v10, v2

    move v5, v11

    .end local v11    # "width":S
    .local v5, "width":S
    move/from16 v11, v18

    move v6, v12

    .end local v12    # "height":S
    .local v6, "height":S
    move/from16 v12, v19

    move/from16 v17, v13

    .end local v13    # "borderWidth":S
    .local v17, "borderWidth":S
    move v13, v5

    move-object/from16 v21, v14

    .end local v14    # "sibling":Lcom/winlator/xserver/Window;
    .restart local v21    # "sibling":Lcom/winlator/xserver/Window;
    move v14, v6

    move-object/from16 v22, v15

    .end local v15    # "stackMode":Lcom/winlator/xserver/Window$StackMode;
    .local v22, "stackMode":Lcom/winlator/xserver/Window$StackMode;
    move/from16 v15, v17

    move/from16 v16, v20

    invoke-direct/range {v7 .. v16}, Lcom/winlator/xserver/events/ConfigureNotify;-><init>(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;IIIIIZ)V

    const/high16 v7, 0x20000

    invoke-virtual {v4, v7, v3}, Lcom/winlator/xserver/Window;->sendEvent(ILcom/winlator/xserver/events/Event;)V

    .line 290
    new-instance v3, Lcom/winlator/xserver/events/ConfigureNotify;

    move-object v7, v3

    move-object v8, v1

    invoke-direct/range {v7 .. v16}, Lcom/winlator/xserver/events/ConfigureNotify;-><init>(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;IIIIIZ)V

    const/high16 v7, 0x80000

    invoke-virtual {v1, v7, v3}, Lcom/winlator/xserver/Window;->sendEvent(ILcom/winlator/xserver/events/Event;)V

    .line 291
    .end local v2    # "previousSibling":Lcom/winlator/xserver/Window;
    nop

    .line 293
    :goto_11d
    return-void

    .line 278
    .end local v5    # "width":S
    .end local v6    # "height":S
    .end local v17    # "borderWidth":S
    .end local v20    # "overrideRedirect":Z
    .end local v21    # "sibling":Lcom/winlator/xserver/Window;
    .end local v22    # "stackMode":Lcom/winlator/xserver/Window$StackMode;
    .restart local v0    # "stackMode":Lcom/winlator/xserver/Window$StackMode;
    .local v1, "sibling":Lcom/winlator/xserver/Window;
    .local v2, "borderWidth":S
    .restart local v3    # "height":S
    .restart local v4    # "width":S
    :cond_11e
    move-object/from16 v22, v0

    move-object/from16 v21, v1

    move-object v0, v6

    move v6, v3

    .end local v0    # "stackMode":Lcom/winlator/xserver/Window$StackMode;
    .end local v1    # "sibling":Lcom/winlator/xserver/Window;
    .end local v3    # "height":S
    .restart local v6    # "height":S
    .restart local v21    # "sibling":Lcom/winlator/xserver/Window;
    .restart local v22    # "stackMode":Lcom/winlator/xserver/Window$StackMode;
    new-instance v1, Lcom/winlator/xserver/errors/BadValue;

    invoke-direct {v1, v6}, Lcom/winlator/xserver/errors/BadValue;-><init>(I)V

    throw v1

    .line 277
    .end local v6    # "height":S
    .end local v21    # "sibling":Lcom/winlator/xserver/Window;
    .end local v22    # "stackMode":Lcom/winlator/xserver/Window$StackMode;
    .restart local v0    # "stackMode":Lcom/winlator/xserver/Window$StackMode;
    .restart local v1    # "sibling":Lcom/winlator/xserver/Window;
    .restart local v3    # "height":S
    :cond_12a
    move-object/from16 v21, v1

    move-object/from16 v23, v5

    move v5, v4

    .end local v1    # "sibling":Lcom/winlator/xserver/Window;
    .end local v4    # "width":S
    .restart local v5    # "width":S
    .restart local v21    # "sibling":Lcom/winlator/xserver/Window;
    new-instance v1, Lcom/winlator/xserver/errors/BadValue;

    invoke-direct {v1, v5}, Lcom/winlator/xserver/errors/BadValue;-><init>(I)V

    throw v1

    nop

    :sswitch_data_136
    .sparse-switch
        0x1 -> :sswitch_6b
        0x2 -> :sswitch_63
        0x4 -> :sswitch_5d
        0x8 -> :sswitch_57
        0x10 -> :sswitch_51
        0x20 -> :sswitch_48
        0x40 -> :sswitch_3d
    .end sparse-switch
.end method

.method public createWindow(ILcom/winlator/xserver/Window;SSSSLcom/winlator/xserver/WindowAttributes$WindowClass;Lcom/winlator/xserver/Visual;BLcom/winlator/xserver/XClient;)Lcom/winlator/xserver/Window;
    .registers 28
    .param p1, "id"    # I
    .param p2, "parent"    # Lcom/winlator/xserver/Window;
    .param p3, "x"    # S
    .param p4, "y"    # S
    .param p5, "width"    # S
    .param p6, "height"    # S
    .param p7, "windowClass"    # Lcom/winlator/xserver/WindowAttributes$WindowClass;
    .param p8, "visual"    # Lcom/winlator/xserver/Visual;
    .param p9, "depth"    # B
    .param p10, "client"    # Lcom/winlator/xserver/XClient;

    .line 159
    move-object/from16 v0, p0

    move/from16 v9, p1

    iget-object v1, v0, Lcom/winlator/xserver/WindowManager;->windows:Landroid/util/SparseArray;

    invoke-virtual {v1, v9}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v1

    if-gez v1, :cond_c2

    .line 161
    const/4 v1, 0x0

    .line 162
    .local v1, "isInputOutput":Z
    sget-object v2, Lcom/winlator/xserver/WindowManager$1;->$SwitchMap$com$winlator$xserver$WindowAttributes$WindowClass:[I

    invoke-virtual/range {p7 .. p7}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_d0

    move/from16 v10, p9

    move v11, v1

    goto :goto_58

    .line 174
    :pswitch_1c
    const/4 v1, 0x0

    move/from16 v10, p9

    move v11, v1

    goto :goto_58

    .line 168
    :pswitch_21
    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xserver/Window;->isInputOutput()Z

    move-result v2

    if-eqz v2, :cond_38

    .line 169
    if-nez p9, :cond_32

    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xserver/Window;->getContent()Lcom/winlator/xserver/Drawable;

    move-result-object v2

    iget-object v2, v2, Lcom/winlator/xserver/Drawable;->visual:Lcom/winlator/xserver/Visual;

    iget-byte v2, v2, Lcom/winlator/xserver/Visual;->depth:B

    goto :goto_34

    :cond_32
    move/from16 v2, p9

    .line 170
    .end local p9    # "depth":B
    .local v2, "depth":B
    :goto_34
    const/4 v1, 0x1

    move v11, v1

    move v10, v2

    goto :goto_58

    .line 171
    .end local v2    # "depth":B
    .restart local p9    # "depth":B
    :cond_38
    new-instance v2, Lcom/winlator/xserver/errors/BadMatch;

    invoke-direct {v2}, Lcom/winlator/xserver/errors/BadMatch;-><init>()V

    throw v2

    .line 164
    :pswitch_3e
    if-nez p9, :cond_46

    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xserver/Window;->isInputOutput()Z

    move-result v2

    if-nez v2, :cond_47

    :cond_46
    goto :goto_50

    :cond_47
    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xserver/Window;->getContent()Lcom/winlator/xserver/Drawable;

    move-result-object v2

    iget-object v2, v2, Lcom/winlator/xserver/Drawable;->visual:Lcom/winlator/xserver/Visual;

    iget-byte v2, v2, Lcom/winlator/xserver/Visual;->depth:B

    goto :goto_52

    :goto_50
    move/from16 v2, p9

    .line 165
    .end local p9    # "depth":B
    .restart local v2    # "depth":B
    :goto_52
    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xserver/Window;->isInputOutput()Z

    move-result v1

    .line 166
    move v11, v1

    move v10, v2

    .line 178
    .end local v1    # "isInputOutput":Z
    .end local v2    # "depth":B
    .local v10, "depth":B
    .local v11, "isInputOutput":Z
    :goto_58
    if-eqz v11, :cond_71

    .line 179
    if-nez p8, :cond_63

    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xserver/Window;->getContent()Lcom/winlator/xserver/Drawable;

    move-result-object v1

    iget-object v1, v1, Lcom/winlator/xserver/Drawable;->visual:Lcom/winlator/xserver/Visual;

    goto :goto_65

    :cond_63
    move-object/from16 v1, p8

    .line 180
    .end local p8    # "visual":Lcom/winlator/xserver/Visual;
    .local v1, "visual":Lcom/winlator/xserver/Visual;
    :goto_65
    iget-byte v2, v1, Lcom/winlator/xserver/Visual;->depth:B

    if-ne v10, v2, :cond_6b

    move-object v12, v1

    goto :goto_73

    :cond_6b
    new-instance v2, Lcom/winlator/xserver/errors/BadMatch;

    invoke-direct {v2}, Lcom/winlator/xserver/errors/BadMatch;-><init>()V

    throw v2

    .line 178
    .end local v1    # "visual":Lcom/winlator/xserver/Visual;
    .restart local p8    # "visual":Lcom/winlator/xserver/Visual;
    :cond_71
    move-object/from16 v12, p8

    .line 183
    .end local p8    # "visual":Lcom/winlator/xserver/Visual;
    .local v12, "visual":Lcom/winlator/xserver/Visual;
    :goto_73
    const/4 v1, 0x0

    .line 184
    .local v1, "drawable":Lcom/winlator/xserver/Drawable;
    if-eqz v11, :cond_8a

    .line 185
    iget-object v2, v0, Lcom/winlator/xserver/WindowManager;->drawableManager:Lcom/winlator/xserver/DrawableManager;

    move/from16 v13, p5

    move/from16 v14, p6

    invoke-virtual {v2, v9, v13, v14, v12}, Lcom/winlator/xserver/DrawableManager;->createDrawable(ISSLcom/winlator/xserver/Visual;)Lcom/winlator/xserver/Drawable;

    move-result-object v1

    .line 186
    if-eqz v1, :cond_84

    move-object v15, v1

    goto :goto_8f

    :cond_84
    new-instance v2, Lcom/winlator/xserver/errors/BadIdChoice;

    invoke-direct {v2, v9}, Lcom/winlator/xserver/errors/BadIdChoice;-><init>(I)V

    throw v2

    .line 184
    :cond_8a
    move/from16 v13, p5

    move/from16 v14, p6

    move-object v15, v1

    .line 189
    .end local v1    # "drawable":Lcom/winlator/xserver/Drawable;
    .local v15, "drawable":Lcom/winlator/xserver/Drawable;
    :goto_8f
    new-instance v16, Lcom/winlator/xserver/Window;

    move-object/from16 v1, v16

    move/from16 v2, p1

    move-object v3, v15

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p10

    invoke-direct/range {v1 .. v8}, Lcom/winlator/xserver/Window;-><init>(ILcom/winlator/xserver/Drawable;IIIILcom/winlator/xserver/XClient;)V

    .line 190
    .local v1, "window":Lcom/winlator/xserver/Window;
    iget-object v2, v1, Lcom/winlator/xserver/Window;->attributes:Lcom/winlator/xserver/WindowAttributes;

    move-object/from16 v3, p7

    invoke-virtual {v2, v3}, Lcom/winlator/xserver/WindowAttributes;->setWindowClass(Lcom/winlator/xserver/WindowAttributes$WindowClass;)V

    .line 191
    if-eqz v15, :cond_b4

    new-instance v2, Lcom/winlator/xserver/WindowManager$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0, v1}, Lcom/winlator/xserver/WindowManager$$ExternalSyntheticLambda0;-><init>(Lcom/winlator/xserver/WindowManager;Lcom/winlator/xserver/Window;)V

    invoke-virtual {v15, v2}, Lcom/winlator/xserver/Drawable;->setOnDrawListener(Ljava/lang/Runnable;)V

    .line 192
    :cond_b4
    iget-object v2, v0, Lcom/winlator/xserver/WindowManager;->windows:Landroid/util/SparseArray;

    invoke-virtual {v2, v9, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 193
    move-object/from16 v2, p2

    invoke-virtual {v2, v1}, Lcom/winlator/xserver/Window;->addChild(Lcom/winlator/xserver/Window;)V

    .line 194
    invoke-virtual {v0, v1}, Lcom/winlator/xserver/XResourceManager;->triggerOnCreateResourceListener(Lcom/winlator/xserver/XResource;)V

    .line 195
    return-object v1

    .line 159
    .end local v1    # "window":Lcom/winlator/xserver/Window;
    .end local v10    # "depth":B
    .end local v11    # "isInputOutput":Z
    .end local v12    # "visual":Lcom/winlator/xserver/Visual;
    .end local v15    # "drawable":Lcom/winlator/xserver/Drawable;
    .restart local p8    # "visual":Lcom/winlator/xserver/Visual;
    .restart local p9    # "depth":B
    :cond_c2
    move-object/from16 v2, p2

    move/from16 v13, p5

    move/from16 v14, p6

    move-object/from16 v3, p7

    new-instance v1, Lcom/winlator/xserver/errors/BadIdChoice;

    invoke-direct {v1, v9}, Lcom/winlator/xserver/errors/BadIdChoice;-><init>(I)V

    throw v1

    :pswitch_data_d0
    .packed-switch 0x1
        :pswitch_3e
        :pswitch_21
        :pswitch_1c
    .end packed-switch
.end method

.method public destroyWindow(I)V
    .registers 4
    .param p1, "id"    # I

    .line 80
    invoke-virtual {p0, p1}, Lcom/winlator/xserver/WindowManager;->getWindow(I)Lcom/winlator/xserver/Window;

    move-result-object v0

    .line 81
    .local v0, "window":Lcom/winlator/xserver/Window;
    if-eqz v0, :cond_12

    iget-object v1, p0, Lcom/winlator/xserver/WindowManager;->rootWindow:Lcom/winlator/xserver/Window;

    iget v1, v1, Lcom/winlator/xserver/XResource;->id:I

    if-eq v1, p1, :cond_12

    .line 82
    invoke-virtual {p0, v0}, Lcom/winlator/xserver/WindowManager;->unmapWindow(Lcom/winlator/xserver/Window;)V

    .line 83
    invoke-direct {p0, v0}, Lcom/winlator/xserver/WindowManager;->removeAllSubwindowsAndWindow(Lcom/winlator/xserver/Window;)V

    .line 85
    :cond_12
    return-void
.end method

.method public findDialogWindows(I)Ljava/util/ArrayList;
    .registers 6
    .param p1, "id"    # I

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 64
    .local v0, "result":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/winlator/xserver/Window;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    iget-object v2, p0, Lcom/winlator/xserver/WindowManager;->windows:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_2a

    .line 65
    iget-object v2, p0, Lcom/winlator/xserver/WindowManager;->windows:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/winlator/xserver/Window;

    .line 66
    .local v2, "window":Lcom/winlator/xserver/Window;
    if-eqz v2, :cond_27

    invoke-virtual {v2}, Lcom/winlator/xserver/Window;->getTransientFor()I

    move-result v3

    if-ne v3, p1, :cond_27

    invoke-virtual {v2}, Lcom/winlator/xserver/Window;->isDialogBox()Z

    move-result v3

    if-eqz v3, :cond_27

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 64
    .end local v2    # "window":Lcom/winlator/xserver/Window;
    :cond_27
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_2a
    nop

    .line 68
    .end local v1    # "i":I
    return-object v0
.end method

.method public findPointWindow(SS)Lcom/winlator/xserver/Window;
    .registers 5
    .param p1, "rootX"    # S
    .param p2, "rootY"    # S

    .line 302
    iget-object v0, p0, Lcom/winlator/xserver/WindowManager;->rootWindow:Lcom/winlator/xserver/Window;

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, p2, v1}, Lcom/winlator/xserver/WindowManager;->findPointWindow(Lcom/winlator/xserver/Window;SSZ)Lcom/winlator/xserver/Window;

    move-result-object v0

    return-object v0
.end method

.method public findPointWindow(SSZ)Lcom/winlator/xserver/Window;
    .registers 5
    .param p1, "rootX"    # S
    .param p2, "rootY"    # S
    .param p3, "useFullscreenTransformation"    # Z

    .line 306
    iget-object v0, p0, Lcom/winlator/xserver/WindowManager;->rootWindow:Lcom/winlator/xserver/Window;

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/winlator/xserver/WindowManager;->findPointWindow(Lcom/winlator/xserver/Window;SSZ)Lcom/winlator/xserver/Window;

    move-result-object v0

    return-object v0
.end method

.method public findWindowWithProcessId(I)Lcom/winlator/xserver/Window;
    .registers 5
    .param p1, "processId"    # I

    .line 72
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Lcom/winlator/xserver/WindowManager;->windows:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1d

    .line 73
    iget-object v1, p0, Lcom/winlator/xserver/WindowManager;->windows:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/winlator/xserver/Window;

    .line 74
    .local v1, "window":Lcom/winlator/xserver/Window;
    if-eqz v1, :cond_1a

    invoke-virtual {v1}, Lcom/winlator/xserver/Window;->getProcessId()I

    move-result v2

    if-ne v2, p1, :cond_1a

    return-object v1

    .line 72
    .end local v1    # "window":Lcom/winlator/xserver/Window;
    :cond_1a
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1d
    nop

    .line 76
    .end local v0    # "i":I
    const/4 v0, 0x0

    return-object v0
.end method

.method public getFocusRevertTo()Lcom/winlator/xserver/WindowManager$FocusRevertTo;
    .registers 2

    .line 155
    iget-object v0, p0, Lcom/winlator/xserver/WindowManager;->focusRevertTo:Lcom/winlator/xserver/WindowManager$FocusRevertTo;

    return-object v0
.end method

.method public getFocusedWindow()Lcom/winlator/xserver/Window;
    .registers 2

    .line 132
    iget-object v0, p0, Lcom/winlator/xserver/WindowManager;->focusedWindow:Lcom/winlator/xserver/Window;

    return-object v0
.end method

.method public getWindow(I)Lcom/winlator/xserver/Window;
    .registers 3
    .param p1, "id"    # I

    .line 59
    iget-object v0, p0, Lcom/winlator/xserver/WindowManager;->windows:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/winlator/xserver/Window;

    return-object v0
.end method

.method public mapSubWindows(Lcom/winlator/xserver/Window;)V
    .registers 4
    .param p1, "window"    # Lcom/winlator/xserver/Window;

    .line 127
    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getChildren()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/winlator/xserver/Window;

    .local v1, "child":Lcom/winlator/xserver/Window;
    invoke-virtual {p0, v1}, Lcom/winlator/xserver/WindowManager;->mapSubWindows(Lcom/winlator/xserver/Window;)V

    .end local v1    # "child":Lcom/winlator/xserver/Window;
    goto :goto_8

    .line 128
    :cond_18
    invoke-virtual {p0, p1}, Lcom/winlator/xserver/WindowManager;->mapWindow(Lcom/winlator/xserver/Window;)V

    .line 129
    return-void
.end method

.method public mapWindow(Lcom/winlator/xserver/Window;)V
    .registers 5
    .param p1, "window"    # Lcom/winlator/xserver/Window;

    .line 102
    iget-object v0, p1, Lcom/winlator/xserver/Window;->attributes:Lcom/winlator/xserver/WindowAttributes;

    invoke-virtual {v0}, Lcom/winlator/xserver/WindowAttributes;->isMapped()Z

    move-result v0

    if-nez v0, :cond_4e

    .line 103
    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getParent()Lcom/winlator/xserver/Window;

    move-result-object v0

    .line 104
    .local v0, "parent":Lcom/winlator/xserver/Window;
    const/high16 v1, 0x100000

    invoke-virtual {v0, v1}, Lcom/winlator/xserver/Window;->hasEventListenerFor(I)Z

    move-result v2

    if-eqz v2, :cond_1c

    iget-object v2, p1, Lcom/winlator/xserver/Window;->attributes:Lcom/winlator/xserver/WindowAttributes;

    invoke-virtual {v2}, Lcom/winlator/xserver/WindowAttributes;->isOverrideRedirect()Z

    move-result v2

    if-eqz v2, :cond_1d

    :cond_1c
    goto :goto_26

    .line 111
    :cond_1d
    new-instance v2, Lcom/winlator/xserver/events/MapRequest;

    invoke-direct {v2, v0, p1}, Lcom/winlator/xserver/events/MapRequest;-><init>(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;)V

    invoke-virtual {v0, v1, v2}, Lcom/winlator/xserver/Window;->sendEvent(ILcom/winlator/xserver/events/Event;)V

    goto :goto_4e

    .line 105
    :goto_26
    iget-object v1, p1, Lcom/winlator/xserver/Window;->attributes:Lcom/winlator/xserver/WindowAttributes;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/WindowAttributes;->setMapped(Z)V

    .line 106
    new-instance v1, Lcom/winlator/xserver/events/MapNotify;

    invoke-direct {v1, p1, p1}, Lcom/winlator/xserver/events/MapNotify;-><init>(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;)V

    const/high16 v2, 0x20000

    invoke-virtual {p1, v2, v1}, Lcom/winlator/xserver/Window;->sendEvent(ILcom/winlator/xserver/events/Event;)V

    .line 107
    new-instance v1, Lcom/winlator/xserver/events/MapNotify;

    invoke-direct {v1, v0, p1}, Lcom/winlator/xserver/events/MapNotify;-><init>(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;)V

    const/high16 v2, 0x80000

    invoke-virtual {v0, v2, v1}, Lcom/winlator/xserver/Window;->sendEvent(ILcom/winlator/xserver/events/Event;)V

    .line 108
    new-instance v1, Lcom/winlator/xserver/events/Expose;

    invoke-direct {v1, p1}, Lcom/winlator/xserver/events/Expose;-><init>(Lcom/winlator/xserver/Window;)V

    const v2, 0x8000

    invoke-virtual {p1, v2, v1}, Lcom/winlator/xserver/Window;->sendEvent(ILcom/winlator/xserver/events/Event;)V

    .line 109
    invoke-virtual {p0, p1}, Lcom/winlator/xserver/WindowManager;->triggerOnMapWindow(Lcom/winlator/xserver/Window;)V

    .line 113
    .end local v0    # "parent":Lcom/winlator/xserver/Window;
    :cond_4e
    :goto_4e
    return-void
.end method

.method public reparentWindow(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;)V
    .registers 4
    .param p1, "window"    # Lcom/winlator/xserver/Window;
    .param p2, "newParent"    # Lcom/winlator/xserver/Window;

    .line 296
    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getParent()Lcom/winlator/xserver/Window;

    move-result-object v0

    .line 297
    .local v0, "oldParent":Lcom/winlator/xserver/Window;
    if-eqz v0, :cond_9

    invoke-virtual {v0, p1}, Lcom/winlator/xserver/Window;->removeChild(Lcom/winlator/xserver/Window;)V

    .line 298
    :cond_9
    invoke-virtual {p2, p1}, Lcom/winlator/xserver/Window;->addChild(Lcom/winlator/xserver/Window;)V

    .line 299
    return-void
.end method

.method public revertFocus()V
    .registers 3

    .line 136
    sget-object v0, Lcom/winlator/xserver/WindowManager$1;->$SwitchMap$com$winlator$xserver$WindowManager$FocusRevertTo:[I

    iget-object v1, p0, Lcom/winlator/xserver/WindowManager;->focusRevertTo:Lcom/winlator/xserver/WindowManager$FocusRevertTo;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_2a

    goto :goto_28

    .line 144
    :pswitch_e
    iget-object v0, p0, Lcom/winlator/xserver/WindowManager;->focusedWindow:Lcom/winlator/xserver/Window;

    invoke-virtual {v0}, Lcom/winlator/xserver/Window;->getParent()Lcom/winlator/xserver/Window;

    move-result-object v0

    if-eqz v0, :cond_28

    iget-object v0, p0, Lcom/winlator/xserver/WindowManager;->focusedWindow:Lcom/winlator/xserver/Window;

    invoke-virtual {v0}, Lcom/winlator/xserver/Window;->getParent()Lcom/winlator/xserver/Window;

    move-result-object v0

    iput-object v0, p0, Lcom/winlator/xserver/WindowManager;->focusedWindow:Lcom/winlator/xserver/Window;

    goto :goto_28

    .line 141
    :pswitch_1f
    iget-object v0, p0, Lcom/winlator/xserver/WindowManager;->rootWindow:Lcom/winlator/xserver/Window;

    iput-object v0, p0, Lcom/winlator/xserver/WindowManager;->focusedWindow:Lcom/winlator/xserver/Window;

    .line 142
    goto :goto_28

    .line 138
    :pswitch_24
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/winlator/xserver/WindowManager;->focusedWindow:Lcom/winlator/xserver/Window;

    .line 139
    nop

    .line 147
    :cond_28
    :goto_28
    return-void

    nop

    :pswitch_data_2a
    .packed-switch 0x1
        :pswitch_24
        :pswitch_1f
        :pswitch_e
    .end packed-switch
.end method

.method public setFocus(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/WindowManager$FocusRevertTo;)V
    .registers 3
    .param p1, "focusedWindow"    # Lcom/winlator/xserver/Window;
    .param p2, "focusRevertTo"    # Lcom/winlator/xserver/WindowManager$FocusRevertTo;

    .line 150
    iput-object p1, p0, Lcom/winlator/xserver/WindowManager;->focusedWindow:Lcom/winlator/xserver/Window;

    .line 151
    iput-object p2, p0, Lcom/winlator/xserver/WindowManager;->focusRevertTo:Lcom/winlator/xserver/WindowManager$FocusRevertTo;

    .line 152
    return-void
.end method

.method public triggerOnChangeWindowZOrder(Lcom/winlator/xserver/Window;)V
    .registers 4
    .param p1, "window"    # Lcom/winlator/xserver/Window;

    .line 336
    iget-object v0, p0, Lcom/winlator/xserver/WindowManager;->onWindowModificationListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_18

    .line 337
    iget-object v1, p0, Lcom/winlator/xserver/WindowManager;->onWindowModificationListeners:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/winlator/xserver/WindowManager$OnWindowModificationListener;

    invoke-interface {v1, p1}, Lcom/winlator/xserver/WindowManager$OnWindowModificationListener;->onChangeWindowZOrder(Lcom/winlator/xserver/Window;)V

    .line 336
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_18
    nop

    .line 339
    .end local v0    # "i":I
    return-void
.end method

.method public triggerOnMapWindow(Lcom/winlator/xserver/Window;)V
    .registers 4
    .param p1, "window"    # Lcom/winlator/xserver/Window;

    .line 324
    iget-object v0, p0, Lcom/winlator/xserver/WindowManager;->onWindowModificationListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_18

    .line 325
    iget-object v1, p0, Lcom/winlator/xserver/WindowManager;->onWindowModificationListeners:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/winlator/xserver/WindowManager$OnWindowModificationListener;

    invoke-interface {v1, p1}, Lcom/winlator/xserver/WindowManager$OnWindowModificationListener;->onMapWindow(Lcom/winlator/xserver/Window;)V

    .line 324
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_18
    nop

    .line 327
    .end local v0    # "i":I
    return-void
.end method

.method public triggerOnModifyWindowProperty(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Property;)V
    .registers 5
    .param p1, "window"    # Lcom/winlator/xserver/Window;
    .param p2, "property"    # Lcom/winlator/xserver/Property;

    .line 360
    iget-object v0, p0, Lcom/winlator/xserver/WindowManager;->onWindowModificationListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_18

    .line 361
    iget-object v1, p0, Lcom/winlator/xserver/WindowManager;->onWindowModificationListeners:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/winlator/xserver/WindowManager$OnWindowModificationListener;

    invoke-interface {v1, p1, p2}, Lcom/winlator/xserver/WindowManager$OnWindowModificationListener;->onModifyWindowProperty(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Property;)V

    .line 360
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_18
    nop

    .line 363
    .end local v0    # "i":I
    return-void
.end method

.method public triggerOnUnmapWindow(Lcom/winlator/xserver/Window;)V
    .registers 4
    .param p1, "window"    # Lcom/winlator/xserver/Window;

    .line 330
    iget-object v0, p0, Lcom/winlator/xserver/WindowManager;->onWindowModificationListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_18

    .line 331
    iget-object v1, p0, Lcom/winlator/xserver/WindowManager;->onWindowModificationListeners:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/winlator/xserver/WindowManager$OnWindowModificationListener;

    invoke-interface {v1, p1}, Lcom/winlator/xserver/WindowManager$OnWindowModificationListener;->onUnmapWindow(Lcom/winlator/xserver/Window;)V

    .line 330
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_18
    nop

    .line 333
    .end local v0    # "i":I
    return-void
.end method

.method public triggerOnUpdateWindowAttributes(Lcom/winlator/xserver/Window;Lcom/winlator/core/Bitmask;)V
    .registers 5
    .param p1, "window"    # Lcom/winlator/xserver/Window;
    .param p2, "mask"    # Lcom/winlator/core/Bitmask;

    .line 354
    iget-object v0, p0, Lcom/winlator/xserver/WindowManager;->onWindowModificationListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_18

    .line 355
    iget-object v1, p0, Lcom/winlator/xserver/WindowManager;->onWindowModificationListeners:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/winlator/xserver/WindowManager$OnWindowModificationListener;

    invoke-interface {v1, p1, p2}, Lcom/winlator/xserver/WindowManager$OnWindowModificationListener;->onUpdateWindowAttributes(Lcom/winlator/xserver/Window;Lcom/winlator/core/Bitmask;)V

    .line 354
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_18
    nop

    .line 357
    .end local v0    # "i":I
    return-void
.end method

.method public triggerOnUpdateWindowContent(Lcom/winlator/xserver/Window;)V
    .registers 4
    .param p1, "window"    # Lcom/winlator/xserver/Window;

    .line 342
    iget-object v0, p0, Lcom/winlator/xserver/WindowManager;->onWindowModificationListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_18

    .line 343
    iget-object v1, p0, Lcom/winlator/xserver/WindowManager;->onWindowModificationListeners:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/winlator/xserver/WindowManager$OnWindowModificationListener;

    invoke-interface {v1, p1}, Lcom/winlator/xserver/WindowManager$OnWindowModificationListener;->onUpdateWindowContent(Lcom/winlator/xserver/Window;)V

    .line 342
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_18
    nop

    .line 345
    .end local v0    # "i":I
    return-void
.end method

.method public triggerOnUpdateWindowGeometry(Lcom/winlator/xserver/Window;Z)V
    .registers 5
    .param p1, "window"    # Lcom/winlator/xserver/Window;
    .param p2, "resized"    # Z

    .line 348
    iget-object v0, p0, Lcom/winlator/xserver/WindowManager;->onWindowModificationListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_18

    .line 349
    iget-object v1, p0, Lcom/winlator/xserver/WindowManager;->onWindowModificationListeners:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/winlator/xserver/WindowManager$OnWindowModificationListener;

    invoke-interface {v1, p1, p2}, Lcom/winlator/xserver/WindowManager$OnWindowModificationListener;->onUpdateWindowGeometry(Lcom/winlator/xserver/Window;Z)V

    .line 348
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_18
    nop

    .line 351
    .end local v0    # "i":I
    return-void
.end method

.method public unmapWindow(Lcom/winlator/xserver/Window;)V
    .registers 5
    .param p1, "window"    # Lcom/winlator/xserver/Window;

    .line 116
    iget-object v0, p0, Lcom/winlator/xserver/WindowManager;->rootWindow:Lcom/winlator/xserver/Window;

    iget v0, v0, Lcom/winlator/xserver/XResource;->id:I

    iget v1, p1, Lcom/winlator/xserver/XResource;->id:I

    if-eq v0, v1, :cond_38

    iget-object v0, p1, Lcom/winlator/xserver/Window;->attributes:Lcom/winlator/xserver/WindowAttributes;

    invoke-virtual {v0}, Lcom/winlator/xserver/WindowAttributes;->isMapped()Z

    move-result v0

    if-eqz v0, :cond_38

    .line 117
    iget-object v0, p1, Lcom/winlator/xserver/Window;->attributes:Lcom/winlator/xserver/WindowAttributes;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/winlator/xserver/WindowAttributes;->setMapped(Z)V

    .line 118
    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getParent()Lcom/winlator/xserver/Window;

    move-result-object v0

    .line 119
    .local v0, "parent":Lcom/winlator/xserver/Window;
    new-instance v1, Lcom/winlator/xserver/events/UnmapNotify;

    invoke-direct {v1, p1, p1}, Lcom/winlator/xserver/events/UnmapNotify;-><init>(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;)V

    const/high16 v2, 0x20000

    invoke-virtual {p1, v2, v1}, Lcom/winlator/xserver/Window;->sendEvent(ILcom/winlator/xserver/events/Event;)V

    .line 120
    new-instance v1, Lcom/winlator/xserver/events/UnmapNotify;

    invoke-direct {v1, v0, p1}, Lcom/winlator/xserver/events/UnmapNotify;-><init>(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;)V

    const/high16 v2, 0x80000

    invoke-virtual {v0, v2, v1}, Lcom/winlator/xserver/Window;->sendEvent(ILcom/winlator/xserver/events/Event;)V

    .line 121
    iget-object v1, p0, Lcom/winlator/xserver/WindowManager;->focusedWindow:Lcom/winlator/xserver/Window;

    if-ne p1, v1, :cond_35

    invoke-virtual {p0}, Lcom/winlator/xserver/WindowManager;->revertFocus()V

    .line 122
    :cond_35
    invoke-virtual {p0, p1}, Lcom/winlator/xserver/WindowManager;->triggerOnUnmapWindow(Lcom/winlator/xserver/Window;)V

    .line 124
    .end local v0    # "parent":Lcom/winlator/xserver/Window;
    :cond_38
    return-void
.end method
