.class public Lcom/winlator/xserver/extensions/XComposite;
.super Lcom/winlator/xserver/extensions/Extension;
.source "XComposite.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/winlator/xserver/extensions/XComposite$UpdateMode;
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/winlator/xserver/XServer;B)V
    .registers 3
    .param p1, "xServer"    # Lcom/winlator/xserver/XServer;
    .param p2, "majorOpcode"    # B

    .line 36
    invoke-direct {p0, p1, p2}, Lcom/winlator/xserver/extensions/Extension;-><init>(Lcom/winlator/xserver/XServer;B)V

    .line 37
    return-void
.end method

.method private queryVersion(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 8
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 54
    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 56
    invoke-virtual {p3}, Lcom/winlator/xconnector/XOutputStream;->lock()Lcom/winlator/xconnector/XStreamLock;

    move-result-object v0

    .line 57
    .local v0, "lock":Lcom/winlator/xconnector/XStreamLock;
    const/4 v1, 0x1

    :try_start_a
    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 58
    const/4 v2, 0x0

    invoke-virtual {p3, v2}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 59
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->getSequenceNumber()S

    move-result v3

    invoke-virtual {p3, v3}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 60
    invoke-virtual {p3, v2}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 61
    invoke-virtual {p3, v2}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 62
    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 63
    const/16 v1, 0x10

    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writePad(I)V
    :try_end_26
    .catchall {:try_start_a .. :try_end_26} :catchall_2c

    .line 64
    if-eqz v0, :cond_2b

    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V

    .line 65
    .end local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_2b
    return-void

    .line 56
    .restart local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :catchall_2c
    move-exception v1

    if-eqz v0, :cond_37

    :try_start_2f
    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_33

    goto :goto_37

    :catchall_33
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_37
    :goto_37
    throw v1
.end method

.method private redirectWindow(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 12
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 68
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v0

    .line 69
    .local v0, "windowId":I
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readByte()B

    move-result v1

    .line 70
    .local v1, "updateMode":B
    const/4 v2, 0x3

    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 72
    iget-object v2, p0, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v2, v2, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    invoke-virtual {v2, v0}, Lcom/winlator/xserver/WindowManager;->getWindow(I)Lcom/winlator/xserver/Window;

    move-result-object v2

    .line 73
    .local v2, "window":Lcom/winlator/xserver/Window;
    if-eqz v2, :cond_7b

    .line 75
    iget-object v3, p0, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v3, v3, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    iget-object v3, v3, Lcom/winlator/xserver/WindowManager;->rootWindow:Lcom/winlator/xserver/Window;

    if-eq v2, v3, :cond_75

    .line 76
    const-string v3, "compositeRedirectParent"

    invoke-virtual {v2, v3}, Lcom/winlator/xserver/Window;->getTag(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_6f

    .line 78
    invoke-virtual {v2}, Lcom/winlator/xserver/Window;->getParent()Lcom/winlator/xserver/Window;

    move-result-object v4

    .line 79
    .local v4, "parent":Lcom/winlator/xserver/Window;
    invoke-virtual {v2, v3, v4}, Lcom/winlator/xserver/Window;->setTag(Ljava/lang/String;Ljava/lang/Object;)V

    .line 80
    const/4 v3, 0x1

    invoke-direct {p0, v2, v3}, Lcom/winlator/xserver/extensions/XComposite;->setWindowsToOffscreenStorage(Lcom/winlator/xserver/Window;Z)V

    .line 81
    iget-object v3, v4, Lcom/winlator/xserver/Window;->attributes:Lcom/winlator/xserver/WindowAttributes;

    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Lcom/winlator/xserver/WindowAttributes;->setRenderSubwindows(Z)V

    .line 82
    iget-object v3, p0, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v3, v3, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    invoke-virtual {v3, v2}, Lcom/winlator/xserver/WindowManager;->triggerOnChangeWindowZOrder(Lcom/winlator/xserver/Window;)V

    .line 84
    sget-object v3, Lcom/winlator/xserver/extensions/XComposite$UpdateMode;->REDIRECT_AUTOMATIC:Lcom/winlator/xserver/extensions/XComposite$UpdateMode;

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    if-ne v1, v3, :cond_6e

    .line 85
    invoke-virtual {v4}, Lcom/winlator/xserver/Window;->getContent()Lcom/winlator/xserver/Drawable;

    move-result-object v3

    .line 86
    .local v3, "parentContent":Lcom/winlator/xserver/Drawable;
    invoke-virtual {v3}, Lcom/winlator/xserver/Drawable;->getTexture()Lcom/winlator/renderer/Texture;

    move-result-object v5

    .line 87
    .local v5, "texture":Lcom/winlator/renderer/Texture;
    if-eqz v5, :cond_63

    iget-object v6, p0, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    invoke-virtual {v6}, Lcom/winlator/xserver/XServer;->getRenderer()Lcom/winlator/renderer/GLRenderer;

    move-result-object v6

    iget-object v6, v6, Lcom/winlator/renderer/GLRenderer;->xServerView:Lcom/winlator/widget/XServerView;

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v7, Lcom/winlator/renderer/GPUImage$$ExternalSyntheticLambda0;

    invoke-direct {v7, v5}, Lcom/winlator/renderer/GPUImage$$ExternalSyntheticLambda0;-><init>(Lcom/winlator/renderer/Texture;)V

    invoke-virtual {v6, v7}, Landroid/opengl/GLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    .line 88
    :cond_63
    invoke-virtual {v2}, Lcom/winlator/xserver/Window;->getContent()Lcom/winlator/xserver/Drawable;

    move-result-object v6

    invoke-virtual {v6}, Lcom/winlator/xserver/Drawable;->getTexture()Lcom/winlator/renderer/Texture;

    move-result-object v6

    invoke-virtual {v3, v6}, Lcom/winlator/xserver/Drawable;->setTexture(Lcom/winlator/renderer/Texture;)V

    .line 90
    .end local v3    # "parentContent":Lcom/winlator/xserver/Drawable;
    .end local v5    # "texture":Lcom/winlator/renderer/Texture;
    :cond_6e
    return-void

    .line 76
    .end local v4    # "parent":Lcom/winlator/xserver/Window;
    :cond_6f
    new-instance v3, Lcom/winlator/xserver/errors/BadAccess;

    invoke-direct {v3}, Lcom/winlator/xserver/errors/BadAccess;-><init>()V

    throw v3

    .line 75
    :cond_75
    new-instance v3, Lcom/winlator/xserver/errors/BadMatch;

    invoke-direct {v3}, Lcom/winlator/xserver/errors/BadMatch;-><init>()V

    throw v3

    .line 73
    :cond_7b
    new-instance v3, Lcom/winlator/xserver/errors/BadWindow;

    invoke-direct {v3, v0}, Lcom/winlator/xserver/errors/BadWindow;-><init>(I)V

    throw v3
.end method

.method private setWindowsToOffscreenStorage(Lcom/winlator/xserver/Window;Z)V
    .registers 5
    .param p1, "window"    # Lcom/winlator/xserver/Window;
    .param p2, "offscreenStorage"    # Z

    .line 45
    iget-object v0, p1, Lcom/winlator/xserver/Window;->attributes:Lcom/winlator/xserver/WindowAttributes;

    invoke-virtual {v0}, Lcom/winlator/xserver/WindowAttributes;->isMapped()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 46
    :cond_9
    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getContent()Lcom/winlator/xserver/Drawable;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/winlator/xserver/Drawable;->setOffscreenStorage(Z)V

    .line 48
    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getChildren()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/winlator/xserver/Window;

    .line 49
    .local v1, "child":Lcom/winlator/xserver/Window;
    invoke-direct {p0, v1, p2}, Lcom/winlator/xserver/extensions/XComposite;->setWindowsToOffscreenStorage(Lcom/winlator/xserver/Window;Z)V

    .line 50
    .end local v1    # "child":Lcom/winlator/xserver/Window;
    goto :goto_18

    .line 51
    :cond_28
    return-void
.end method

.method private unredirectWindow(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 13
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 93
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v0

    .line 94
    .local v0, "windowId":I
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readByte()B

    move-result v1

    .line 95
    .local v1, "updateMode":B
    const/4 v2, 0x3

    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 97
    iget-object v2, p0, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v2, v2, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    invoke-virtual {v2, v0}, Lcom/winlator/xserver/WindowManager;->getWindow(I)Lcom/winlator/xserver/Window;

    move-result-object v2

    .line 98
    .local v2, "window":Lcom/winlator/xserver/Window;
    if-eqz v2, :cond_83

    .line 100
    iget-object v3, p0, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v3, v3, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    iget-object v3, v3, Lcom/winlator/xserver/WindowManager;->rootWindow:Lcom/winlator/xserver/Window;

    if-eq v2, v3, :cond_7d

    .line 101
    const-string v3, "compositeRedirectParent"

    invoke-virtual {v2, v3}, Lcom/winlator/xserver/Window;->getTag(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/winlator/xserver/Window;

    .line 102
    .local v4, "oldParent":Lcom/winlator/xserver/Window;
    if-eqz v4, :cond_77

    .line 104
    invoke-virtual {v2}, Lcom/winlator/xserver/Window;->isSurface()Z

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v5, :cond_46

    invoke-virtual {v2}, Lcom/winlator/xserver/Window;->getWidth()S

    move-result v5

    invoke-virtual {v4}, Lcom/winlator/xserver/Window;->getWidth()S

    move-result v8

    if-ne v5, v8, :cond_46

    invoke-virtual {v2}, Lcom/winlator/xserver/Window;->getHeight()S

    move-result v5

    invoke-virtual {v4}, Lcom/winlator/xserver/Window;->getHeight()S

    move-result v8

    if-ne v5, v8, :cond_46

    move v5, v7

    goto :goto_47

    :cond_46
    move v5, v6

    .line 105
    .local v5, "forceRedirectAutomatic":Z
    :goto_47
    if-eqz v5, :cond_50

    sget-object v8, Lcom/winlator/xserver/extensions/XComposite$UpdateMode;->REDIRECT_AUTOMATIC:Lcom/winlator/xserver/extensions/XComposite$UpdateMode;

    invoke-virtual {v8}, Ljava/lang/Enum;->ordinal()I

    move-result v8

    int-to-byte v1, v8

    .line 107
    :cond_50
    invoke-virtual {v2, v3}, Lcom/winlator/xserver/Window;->removeTag(Ljava/lang/String;)V

    .line 108
    invoke-direct {p0, v2, v6}, Lcom/winlator/xserver/extensions/XComposite;->setWindowsToOffscreenStorage(Lcom/winlator/xserver/Window;Z)V

    .line 109
    iget-object v3, v4, Lcom/winlator/xserver/Window;->attributes:Lcom/winlator/xserver/WindowAttributes;

    invoke-virtual {v3, v7}, Lcom/winlator/xserver/WindowAttributes;->setRenderSubwindows(Z)V

    .line 110
    iget-object v3, p0, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v3, v3, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    invoke-virtual {v3, v2}, Lcom/winlator/xserver/WindowManager;->triggerOnChangeWindowZOrder(Lcom/winlator/xserver/Window;)V

    .line 112
    sget-object v3, Lcom/winlator/xserver/extensions/XComposite$UpdateMode;->REDIRECT_AUTOMATIC:Lcom/winlator/xserver/extensions/XComposite$UpdateMode;

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    if-ne v1, v3, :cond_76

    .line 113
    invoke-virtual {v4}, Lcom/winlator/xserver/Window;->getContent()Lcom/winlator/xserver/Drawable;

    move-result-object v3

    .line 114
    .local v3, "parentContent":Lcom/winlator/xserver/Drawable;
    new-instance v6, Lcom/winlator/renderer/Texture;

    invoke-direct {v6, v3}, Lcom/winlator/renderer/Texture;-><init>(Lcom/winlator/xserver/Drawable;)V

    invoke-virtual {v3, v6}, Lcom/winlator/xserver/Drawable;->setTexture(Lcom/winlator/renderer/Texture;)V

    .line 116
    .end local v3    # "parentContent":Lcom/winlator/xserver/Drawable;
    :cond_76
    return-void

    .line 102
    .end local v5    # "forceRedirectAutomatic":Z
    :cond_77
    new-instance v3, Lcom/winlator/xserver/errors/BadValue;

    invoke-direct {v3, v0}, Lcom/winlator/xserver/errors/BadValue;-><init>(I)V

    throw v3

    .line 100
    .end local v4    # "oldParent":Lcom/winlator/xserver/Window;
    :cond_7d
    new-instance v3, Lcom/winlator/xserver/errors/BadMatch;

    invoke-direct {v3}, Lcom/winlator/xserver/errors/BadMatch;-><init>()V

    throw v3

    .line 98
    :cond_83
    new-instance v3, Lcom/winlator/xserver/errors/BadWindow;

    invoke-direct {v3, v0}, Lcom/winlator/xserver/errors/BadWindow;-><init>(I)V

    throw v3
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 2

    .line 41
    const-string v0, "Composite"

    return-object v0
.end method

.method public handleRequest(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 8
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 120
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->getRequestData()B

    move-result v0

    .line 122
    .local v0, "opcode":I
    packed-switch v0, :pswitch_data_58

    .line 137
    :pswitch_7
    new-instance v1, Lcom/winlator/xserver/errors/BadImplementation;

    invoke-direct {v1}, Lcom/winlator/xserver/errors/BadImplementation;-><init>()V

    throw v1

    .line 132
    :pswitch_d
    iget-object v1, p0, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v3, Lcom/winlator/xserver/XServer$Lockable;->DRAWABLE_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v3}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1

    .line 133
    .local v1, "lock":Lcom/winlator/xserver/XLock;
    :try_start_1b
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/xserver/extensions/XComposite;->unredirectWindow(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_1e
    .catchall {:try_start_1b .. :try_end_1e} :catchall_24

    .line 134
    if-eqz v1, :cond_23

    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V

    .line 135
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_23
    goto :goto_57

    .line 132
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_24
    move-exception v2

    if-eqz v1, :cond_2f

    :try_start_27
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_2b

    goto :goto_2f

    :catchall_2b
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2f
    :goto_2f
    throw v2

    .line 127
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :pswitch_30
    iget-object v1, p0, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v3, Lcom/winlator/xserver/XServer$Lockable;->DRAWABLE_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v3}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1

    .line 128
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_3e
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/xserver/extensions/XComposite;->redirectWindow(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_47

    .line 129
    if-eqz v1, :cond_46

    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V

    .line 130
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_46
    goto :goto_57

    .line 127
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_47
    move-exception v2

    if-eqz v1, :cond_52

    :try_start_4a
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_4d
    .catchall {:try_start_4a .. :try_end_4d} :catchall_4e

    goto :goto_52

    :catchall_4e
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_52
    :goto_52
    throw v2

    .line 124
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :pswitch_53
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/xserver/extensions/XComposite;->queryVersion(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V

    .line 125
    nop

    .line 139
    :goto_57
    return-void

    :pswitch_data_58
    .packed-switch 0x0
        :pswitch_53
        :pswitch_30
        :pswitch_7
        :pswitch_d
    .end packed-switch
.end method
