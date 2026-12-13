.class public Lcom/winlator/xserver/extensions/PresentExtension;
.super Lcom/winlator/xserver/extensions/Extension;
.source "PresentExtension.java"

# interfaces
.implements Lcom/winlator/xserver/WindowManager$OnWindowModificationListener;
.implements Lcom/winlator/xserver/XResourceManager$OnResourceLifecycleListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;,
        Lcom/winlator/xserver/extensions/PresentExtension$CompleteKind;,
        Lcom/winlator/xserver/extensions/PresentExtension$CompleteMode;
    }
.end annotation


# instance fields
.field private eglContextPtr:J

.field private final events:Landroid/util/SparseArray;

.field private idleNotifyScheduler:Ljava/util/concurrent/ScheduledExecutorService;

.field private syncExtension:Lcom/winlator/xserver/extensions/SyncExtension;


# direct methods
.method public static synthetic $r8$lambda$Q3imovMdIYKYkB-Jw2u5OY_82dw(Lcom/winlator/xserver/extensions/PresentExtension;Lcom/winlator/xserver/XClient;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/winlator/xserver/extensions/PresentExtension;->lambda$createCopyEGLContext$1(Lcom/winlator/xserver/XClient;)V

    return-void
.end method

.method public static synthetic $r8$lambda$q_f8jc6JpLFt-12HVSOwOkW5lUQ(Lcom/winlator/xserver/extensions/PresentExtension;Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Pixmap;II)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/winlator/xserver/extensions/PresentExtension;->lambda$sendIdleNotifyScheduled$0(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Pixmap;II)V

    return-void
.end method

.method public constructor <init>(Lcom/winlator/xserver/XServer;B)V
    .registers 4
    .param p1, "xServer"    # Lcom/winlator/xserver/XServer;
    .param p2, "majorOpcode"    # B

    .line 61
    invoke-direct {p0, p1, p2}, Lcom/winlator/xserver/extensions/Extension;-><init>(Lcom/winlator/xserver/XServer;B)V

    .line 42
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/winlator/xserver/extensions/PresentExtension;->events:Landroid/util/SparseArray;

    .line 62
    iget-object v0, p1, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    invoke-virtual {v0, p0}, Lcom/winlator/xserver/WindowManager;->addOnWindowModificationListener(Lcom/winlator/xserver/WindowManager$OnWindowModificationListener;)V

    .line 63
    iget-object v0, p1, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    invoke-virtual {v0, p0}, Lcom/winlator/xserver/XResourceManager;->addOnResourceLifecycleListener(Lcom/winlator/xserver/XResourceManager$OnResourceLifecycleListener;)V

    .line 64
    return-void
.end method

.method private createCopyEGLContext(Lcom/winlator/xserver/XClient;)V
    .registers 4
    .param p1, "client"    # Lcom/winlator/xserver/XClient;

    .line 147
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/winlator/core/GPUHelper;->createOffscreenEGLContext(Z)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/winlator/xserver/extensions/PresentExtension;->eglContextPtr:J

    .line 148
    new-instance v0, Lcom/winlator/xserver/extensions/PresentExtension$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/winlator/xserver/extensions/PresentExtension$$ExternalSyntheticLambda1;-><init>(Lcom/winlator/xserver/extensions/PresentExtension;)V

    invoke-virtual {p1, v0}, Lcom/winlator/xserver/XClient;->addOnDestroyListener(Lcom/winlator/core/Callback;)V

    .line 152
    return-void
.end method

.method private synthetic lambda$createCopyEGLContext$1(Lcom/winlator/xserver/XClient;)V
    .registers 4
    .param p1, "unused"    # Lcom/winlator/xserver/XClient;

    .line 149
    iget-wide v0, p0, Lcom/winlator/xserver/extensions/PresentExtension;->eglContextPtr:J

    invoke-static {v0, v1}, Lcom/winlator/core/GPUHelper;->destroyOffscreenEGLContext(J)V

    .line 150
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/winlator/xserver/extensions/PresentExtension;->eglContextPtr:J

    .line 151
    return-void
.end method

.method private synthetic lambda$sendIdleNotifyScheduled$0(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Pixmap;II)V
    .registers 5
    .param p1, "window"    # Lcom/winlator/xserver/Window;
    .param p2, "pixmap"    # Lcom/winlator/xserver/Pixmap;
    .param p3, "serial"    # I
    .param p4, "idleFence"    # I

    .line 115
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/winlator/xserver/extensions/PresentExtension;->sendIdleNotify(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Pixmap;II)V

    return-void
.end method

.method private presentPixmap(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 34
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 155
    move-object/from16 v10, p0

    move-object/from16 v11, p2

    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v12

    .line 156
    .local v12, "windowId":I
    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v13

    .line 157
    .local v13, "pixmapId":I
    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v14

    .line 158
    .local v14, "serial":I
    const/16 v0, 0x8

    invoke-virtual {v11, v0}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 159
    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v15

    .line 160
    .local v15, "xOff":S
    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v16

    .line 161
    .local v16, "yOff":S
    invoke-virtual {v11, v0}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 162
    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v8

    .line 163
    .local v8, "idleFence":I
    invoke-virtual {v11, v0}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 164
    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xconnector/XInputStream;->readLong()J

    move-result-wide v17

    .line 165
    .local v17, "targetMSC":J
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xserver/XClient;->getRemainingRequestLength()I

    move-result v0

    invoke-virtual {v11, v0}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 167
    iget-object v0, v10, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v0, v0, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    invoke-virtual {v0, v12}, Lcom/winlator/xserver/WindowManager;->getWindow(I)Lcom/winlator/xserver/Window;

    move-result-object v9

    .line 168
    .local v9, "window":Lcom/winlator/xserver/Window;
    if-eqz v9, :cond_f1

    .line 170
    iget-object v0, v10, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v0, v0, Lcom/winlator/xserver/XServer;->pixmapManager:Lcom/winlator/xserver/PixmapManager;

    invoke-virtual {v0, v13}, Lcom/winlator/xserver/PixmapManager;->getPixmap(I)Lcom/winlator/xserver/Pixmap;

    move-result-object v6

    .line 172
    .local v6, "pixmap":Lcom/winlator/xserver/Pixmap;
    invoke-virtual {v9}, Lcom/winlator/xserver/Window;->getContent()Lcom/winlator/xserver/Drawable;

    move-result-object v7

    .line 173
    .local v7, "content":Lcom/winlator/xserver/Drawable;
    if-eqz v6, :cond_56

    iget-object v0, v7, Lcom/winlator/xserver/Drawable;->visual:Lcom/winlator/xserver/Visual;

    iget-byte v0, v0, Lcom/winlator/xserver/Visual;->depth:B

    iget-object v1, v6, Lcom/winlator/xserver/Pixmap;->drawable:Lcom/winlator/xserver/Drawable;

    iget-object v1, v1, Lcom/winlator/xserver/Drawable;->visual:Lcom/winlator/xserver/Visual;

    iget-byte v1, v1, Lcom/winlator/xserver/Visual;->depth:B

    if-ne v0, v1, :cond_57

    :cond_56
    goto :goto_5d

    :cond_57
    new-instance v0, Lcom/winlator/xserver/errors/BadMatch;

    invoke-direct {v0}, Lcom/winlator/xserver/errors/BadMatch;-><init>()V

    throw v0

    .line 175
    :goto_5d
    const/16 v19, 0x411a

    .line 176
    .local v19, "frameTime":I
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long v20, v0, v2

    .line 177
    .local v20, "ust":J
    const-wide/16 v0, 0x411a

    div-long v22, v20, v0

    .line 179
    .local v22, "msc":J
    iget-object v5, v7, Lcom/winlator/xserver/Drawable;->renderLock:Ljava/lang/Object;

    monitor-enter v5

    .line 180
    :try_start_6e
    sget-object v4, Lcom/winlator/xserver/extensions/PresentExtension$CompleteKind;->PIXMAP:Lcom/winlator/xserver/extensions/PresentExtension$CompleteKind;

    sget-object v0, Lcom/winlator/xserver/extensions/PresentExtension$CompleteMode;->COPY:Lcom/winlator/xserver/extensions/PresentExtension$CompleteMode;
    :try_end_72
    .catchall {:try_start_6e .. :try_end_72} :catchall_e4

    move-object/from16 v1, p0

    move-object v2, v9

    move v3, v14

    move-object/from16 v24, v5

    move-object v5, v0

    move-object v11, v6

    move/from16 v25, v13

    move-object v13, v7

    .end local v6    # "pixmap":Lcom/winlator/xserver/Pixmap;
    .end local v7    # "content":Lcom/winlator/xserver/Drawable;
    .local v11, "pixmap":Lcom/winlator/xserver/Pixmap;
    .local v13, "content":Lcom/winlator/xserver/Drawable;
    .local v25, "pixmapId":I
    move-wide/from16 v6, v20

    move-object/from16 v27, v9

    move/from16 v26, v12

    move v12, v8

    .end local v8    # "idleFence":I
    .end local v9    # "window":Lcom/winlator/xserver/Window;
    .local v12, "idleFence":I
    .local v26, "windowId":I
    .local v27, "window":Lcom/winlator/xserver/Window;
    move-wide/from16 v8, v22

    :try_start_86
    invoke-direct/range {v1 .. v9}, Lcom/winlator/xserver/extensions/PresentExtension;->sendCompleteNotify(Lcom/winlator/xserver/Window;ILcom/winlator/xserver/extensions/PresentExtension$CompleteKind;Lcom/winlator/xserver/extensions/PresentExtension$CompleteMode;JJ)V

    .line 182
    if-eqz v11, :cond_dd

    .line 183
    iget-object v0, v11, Lcom/winlator/xserver/Pixmap;->drawable:Lcom/winlator/xserver/Drawable;

    invoke-virtual {v0}, Lcom/winlator/xserver/Drawable;->getTexture()Lcom/winlator/renderer/Texture;

    move-result-object v0

    .line 184
    .local v0, "srcTexture":Lcom/winlator/renderer/Texture;
    instance-of v1, v0, Lcom/winlator/renderer/GPUImage;
    :try_end_93
    .catchall {:try_start_86 .. :try_end_93} :catchall_d9

    const-wide/16 v28, 0x0

    if-eqz v1, :cond_b4

    .line 185
    :try_start_97
    iget-wide v1, v10, Lcom/winlator/xserver/extensions/PresentExtension;->eglContextPtr:J

    cmp-long v1, v1, v28

    if-nez v1, :cond_a5

    invoke-direct/range {p0 .. p1}, Lcom/winlator/xserver/extensions/PresentExtension;->createCopyEGLContext(Lcom/winlator/xserver/XClient;)V

    goto :goto_a5

    .line 198
    .end local v0    # "srcTexture":Lcom/winlator/renderer/Texture;
    :catchall_a1
    move-exception v0

    move-object/from16 v1, v27

    goto :goto_ef

    .line 186
    .restart local v0    # "srcTexture":Lcom/winlator/renderer/Texture;
    :cond_a5
    :goto_a5
    const/4 v1, 0x0

    invoke-virtual {v13, v1}, Lcom/winlator/xserver/Drawable;->setData(Ljava/nio/ByteBuffer;)V

    .line 187
    invoke-virtual {v13}, Lcom/winlator/xserver/Drawable;->getTexture()Lcom/winlator/renderer/Texture;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/winlator/renderer/Texture;->copyFromSource(Lcom/winlator/renderer/Texture;)V

    .line 188
    invoke-virtual {v13}, Lcom/winlator/xserver/Drawable;->forceUpdate()V
    :try_end_b3
    .catchall {:try_start_97 .. :try_end_b3} :catchall_a1

    goto :goto_c7

    .line 190
    :cond_b4
    :try_start_b4
    iget-object v1, v11, Lcom/winlator/xserver/Pixmap;->drawable:Lcom/winlator/xserver/Drawable;

    iget-short v6, v1, Lcom/winlator/xserver/Drawable;->width:S

    iget-object v1, v11, Lcom/winlator/xserver/Pixmap;->drawable:Lcom/winlator/xserver/Drawable;

    iget-short v7, v1, Lcom/winlator/xserver/Drawable;->height:S

    iget-object v8, v11, Lcom/winlator/xserver/Pixmap;->drawable:Lcom/winlator/xserver/Drawable;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, v13

    move v4, v15

    move/from16 v5, v16

    invoke-virtual/range {v1 .. v8}, Lcom/winlator/xserver/Drawable;->copyArea(SSSSSSLcom/winlator/xserver/Drawable;)V
    :try_end_c7
    .catchall {:try_start_b4 .. :try_end_c7} :catchall_d9

    .line 192
    :goto_c7
    cmp-long v1, v17, v28

    if-lez v1, :cond_d3

    .line 193
    move-object/from16 v1, v27

    .end local v27    # "window":Lcom/winlator/xserver/Window;
    .local v1, "window":Lcom/winlator/xserver/Window;
    :try_start_cd
    invoke-direct {v10, v1, v11, v14, v12}, Lcom/winlator/xserver/extensions/PresentExtension;->sendIdleNotifyScheduled(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Pixmap;II)V

    goto :goto_d8

    .line 198
    .end local v0    # "srcTexture":Lcom/winlator/renderer/Texture;
    :catchall_d1
    move-exception v0

    goto :goto_ef

    .line 195
    .end local v1    # "window":Lcom/winlator/xserver/Window;
    .restart local v0    # "srcTexture":Lcom/winlator/renderer/Texture;
    .restart local v27    # "window":Lcom/winlator/xserver/Window;
    :cond_d3
    move-object/from16 v1, v27

    .end local v27    # "window":Lcom/winlator/xserver/Window;
    .restart local v1    # "window":Lcom/winlator/xserver/Window;
    invoke-direct {v10, v1, v11, v14, v12}, Lcom/winlator/xserver/extensions/PresentExtension;->sendIdleNotify(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Pixmap;II)V

    .line 196
    .end local v0    # "srcTexture":Lcom/winlator/renderer/Texture;
    :goto_d8
    goto :goto_e2

    .line 198
    .end local v1    # "window":Lcom/winlator/xserver/Window;
    .restart local v27    # "window":Lcom/winlator/xserver/Window;
    :catchall_d9
    move-exception v0

    move-object/from16 v1, v27

    .end local v27    # "window":Lcom/winlator/xserver/Window;
    .restart local v1    # "window":Lcom/winlator/xserver/Window;
    goto :goto_ef

    .line 197
    .end local v1    # "window":Lcom/winlator/xserver/Window;
    .restart local v27    # "window":Lcom/winlator/xserver/Window;
    :cond_dd
    move-object/from16 v1, v27

    .end local v27    # "window":Lcom/winlator/xserver/Window;
    .restart local v1    # "window":Lcom/winlator/xserver/Window;
    invoke-virtual {v13}, Lcom/winlator/xserver/Drawable;->forceUpdate()V

    .line 198
    :goto_e2
    monitor-exit v24

    .line 199
    return-void

    .line 198
    .end local v1    # "window":Lcom/winlator/xserver/Window;
    .end local v11    # "pixmap":Lcom/winlator/xserver/Pixmap;
    .end local v25    # "pixmapId":I
    .end local v26    # "windowId":I
    .restart local v6    # "pixmap":Lcom/winlator/xserver/Pixmap;
    .restart local v7    # "content":Lcom/winlator/xserver/Drawable;
    .restart local v8    # "idleFence":I
    .restart local v9    # "window":Lcom/winlator/xserver/Window;
    .local v12, "windowId":I
    .local v13, "pixmapId":I
    :catchall_e4
    move-exception v0

    move-object/from16 v24, v5

    move-object v11, v6

    move-object v1, v9

    move/from16 v26, v12

    move/from16 v25, v13

    move-object v13, v7

    move v12, v8

    .end local v6    # "pixmap":Lcom/winlator/xserver/Pixmap;
    .end local v7    # "content":Lcom/winlator/xserver/Drawable;
    .end local v8    # "idleFence":I
    .end local v9    # "window":Lcom/winlator/xserver/Window;
    .restart local v1    # "window":Lcom/winlator/xserver/Window;
    .restart local v11    # "pixmap":Lcom/winlator/xserver/Pixmap;
    .local v12, "idleFence":I
    .local v13, "content":Lcom/winlator/xserver/Drawable;
    .restart local v25    # "pixmapId":I
    .restart local v26    # "windowId":I
    :goto_ef
    monitor-exit v24
    :try_end_f0
    .catchall {:try_start_cd .. :try_end_f0} :catchall_d1

    throw v0

    .line 168
    .end local v1    # "window":Lcom/winlator/xserver/Window;
    .end local v11    # "pixmap":Lcom/winlator/xserver/Pixmap;
    .end local v19    # "frameTime":I
    .end local v20    # "ust":J
    .end local v22    # "msc":J
    .end local v25    # "pixmapId":I
    .end local v26    # "windowId":I
    .restart local v8    # "idleFence":I
    .restart local v9    # "window":Lcom/winlator/xserver/Window;
    .local v12, "windowId":I
    .local v13, "pixmapId":I
    :cond_f1
    move/from16 v26, v12

    .end local v12    # "windowId":I
    .restart local v26    # "windowId":I
    new-instance v0, Lcom/winlator/xserver/errors/BadWindow;

    move/from16 v2, v26

    .end local v26    # "windowId":I
    .local v2, "windowId":I
    invoke-direct {v0, v2}, Lcom/winlator/xserver/errors/BadWindow;-><init>(I)V

    throw v0
.end method

.method private queryVersion(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 8
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 133
    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 135
    invoke-virtual {p3}, Lcom/winlator/xconnector/XOutputStream;->lock()Lcom/winlator/xconnector/XStreamLock;

    move-result-object v0

    .line 136
    .local v0, "lock":Lcom/winlator/xconnector/XStreamLock;
    const/4 v1, 0x1

    :try_start_a
    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 137
    const/4 v2, 0x0

    invoke-virtual {p3, v2}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 138
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->getSequenceNumber()S

    move-result v3

    invoke-virtual {p3, v3}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 139
    invoke-virtual {p3, v2}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 140
    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 141
    invoke-virtual {p3, v2}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 142
    const/16 v1, 0x10

    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writePad(I)V
    :try_end_26
    .catchall {:try_start_a .. :try_end_26} :catchall_2c

    .line 143
    if-eqz v0, :cond_2b

    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V

    .line 144
    .end local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_2b
    return-void

    .line 135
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

.method private selectInput(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 12
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 202
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v0

    .line 203
    .local v0, "eventId":I
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v1

    .line 204
    .local v1, "windowId":I
    new-instance v2, Lcom/winlator/core/Bitmask;

    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v3

    invoke-direct {v2, v3}, Lcom/winlator/core/Bitmask;-><init>(I)V

    .line 206
    .local v2, "mask":Lcom/winlator/core/Bitmask;
    iget-object v3, p0, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v3, v3, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    invoke-virtual {v3, v1}, Lcom/winlator/xserver/WindowManager;->getWindow(I)Lcom/winlator/xserver/Window;

    move-result-object v3

    .line 207
    .local v3, "window":Lcom/winlator/xserver/Window;
    if-eqz v3, :cond_7a

    .line 209
    const-string v4, "lastIdleTime"

    invoke-virtual {v3, v4}, Lcom/winlator/xserver/Window;->removeTag(Ljava/lang/String;)V

    .line 210
    iget-object v4, p0, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    invoke-virtual {v3}, Lcom/winlator/xserver/Window;->getContent()Lcom/winlator/xserver/Drawable;

    move-result-object v5

    const/4 v6, 0x1

    invoke-static {v4, v5, v6, v6}, Lcom/winlator/renderer/GPUImage;->createOrObtain(Lcom/winlator/xserver/XServer;Lcom/winlator/xserver/Drawable;ZZ)Lcom/winlator/renderer/GPUImage;

    .line 212
    if-lez v0, :cond_79

    .line 213
    iget-object v4, p0, Lcom/winlator/xserver/extensions/PresentExtension;->events:Landroid/util/SparseArray;

    monitor-enter v4

    .line 214
    :try_start_2f
    iget-object v5, p0, Lcom/winlator/xserver/extensions/PresentExtension;->events:Landroid/util/SparseArray;

    invoke-virtual {v5, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;

    .line 215
    .local v5, "event":Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;
    if-eqz v5, :cond_5d

    .line 216
    # getter for: Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->window:Lcom/winlator/xserver/Window;
    invoke-static {v5}, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->access$000(Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;)Lcom/winlator/xserver/Window;

    move-result-object v6

    if-ne v6, v3, :cond_57

    # getter for: Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->client:Lcom/winlator/xserver/XClient;
    invoke-static {v5}, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->access$300(Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;)Lcom/winlator/xserver/XClient;

    move-result-object v6

    if-ne v6, p1, :cond_57

    .line 218
    invoke-virtual {v2}, Lcom/winlator/core/Bitmask;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_51

    .line 219
    # setter for: Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->mask:Lcom/winlator/core/Bitmask;
    invoke-static {v5, v2}, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->access$102(Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;Lcom/winlator/core/Bitmask;)Lcom/winlator/core/Bitmask;

    goto :goto_75

    .line 231
    .end local v5    # "event":Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;
    :catchall_4f
    move-exception v5

    goto :goto_77

    .line 221
    .restart local v5    # "event":Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;
    :cond_51
    iget-object v6, p0, Lcom/winlator/xserver/extensions/PresentExtension;->events:Landroid/util/SparseArray;

    invoke-virtual {v6, v0}, Landroid/util/SparseArray;->remove(I)V

    goto :goto_75

    .line 216
    :cond_57
    new-instance v6, Lcom/winlator/xserver/errors/BadMatch;

    invoke-direct {v6}, Lcom/winlator/xserver/errors/BadMatch;-><init>()V

    .end local v0    # "eventId":I
    .end local v1    # "windowId":I
    .end local v2    # "mask":Lcom/winlator/core/Bitmask;
    .end local v3    # "window":Lcom/winlator/xserver/Window;
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v6

    .line 224
    .restart local v0    # "eventId":I
    .restart local v1    # "windowId":I
    .restart local v2    # "mask":Lcom/winlator/core/Bitmask;
    .restart local v3    # "window":Lcom/winlator/xserver/Window;
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :cond_5d
    new-instance v6, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;

    const/4 v7, 0x0

    invoke-direct {v6, v7}, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;-><init>(Lcom/winlator/xserver/extensions/PresentExtension$1;)V

    move-object v5, v6

    .line 225
    # setter for: Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->id:I
    invoke-static {v5, v0}, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->access$202(Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;I)I

    .line 226
    # setter for: Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->window:Lcom/winlator/xserver/Window;
    invoke-static {v5, v3}, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->access$002(Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;Lcom/winlator/xserver/Window;)Lcom/winlator/xserver/Window;

    .line 227
    # setter for: Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->client:Lcom/winlator/xserver/XClient;
    invoke-static {v5, p1}, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->access$302(Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;Lcom/winlator/xserver/XClient;)Lcom/winlator/xserver/XClient;

    .line 228
    # setter for: Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->mask:Lcom/winlator/core/Bitmask;
    invoke-static {v5, v2}, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->access$102(Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;Lcom/winlator/core/Bitmask;)Lcom/winlator/core/Bitmask;

    .line 229
    iget-object v6, p0, Lcom/winlator/xserver/extensions/PresentExtension;->events:Landroid/util/SparseArray;

    invoke-virtual {v6, v0, v5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 231
    .end local v5    # "event":Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;
    :goto_75
    monitor-exit v4

    goto :goto_79

    :goto_77
    monitor-exit v4
    :try_end_78
    .catchall {:try_start_2f .. :try_end_78} :catchall_4f

    throw v5

    .line 233
    :cond_79
    :goto_79
    return-void

    .line 207
    :cond_7a
    new-instance v4, Lcom/winlator/xserver/errors/BadWindow;

    invoke-direct {v4, v1}, Lcom/winlator/xserver/errors/BadWindow;-><init>(I)V

    throw v4
.end method

.method private sendCompleteNotify(Lcom/winlator/xserver/Window;ILcom/winlator/xserver/extensions/PresentExtension$CompleteKind;Lcom/winlator/xserver/extensions/PresentExtension$CompleteMode;JJ)V
    .registers 26
    .param p1, "window"    # Lcom/winlator/xserver/Window;
    .param p2, "serial"    # I
    .param p3, "kind"    # Lcom/winlator/xserver/extensions/PresentExtension$CompleteKind;
    .param p4, "mode"    # Lcom/winlator/xserver/extensions/PresentExtension$CompleteMode;
    .param p5, "ust"    # J
    .param p7, "msc"    # J

    .line 119
    move-object/from16 v12, p0

    iget-object v0, v12, Lcom/winlator/xserver/extensions/PresentExtension;->events:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 120
    :cond_b
    const/4 v13, 0x2

    .line 122
    .local v13, "mask":I
    iget-object v14, v12, Lcom/winlator/xserver/extensions/PresentExtension;->events:Landroid/util/SparseArray;

    monitor-enter v14

    .line 123
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_10
    :try_start_10
    iget-object v1, v12, Lcom/winlator/xserver/extensions/PresentExtension;->events:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_66

    .line 124
    iget-object v1, v12, Lcom/winlator/xserver/extensions/PresentExtension;->events:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;

    move-object v15, v1

    .line 125
    .local v15, "event":Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;
    # getter for: Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->window:Lcom/winlator/xserver/Window;
    invoke-static {v15}, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->access$000(Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;)Lcom/winlator/xserver/Window;

    move-result-object v1

    move-object/from16 v10, p1

    if-ne v1, v10, :cond_5d

    # getter for: Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->mask:Lcom/winlator/core/Bitmask;
    invoke-static {v15}, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->access$100(Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;)Lcom/winlator/core/Bitmask;

    move-result-object v1

    invoke-virtual {v1, v13}, Lcom/winlator/core/Bitmask;->isSet(I)Z

    move-result v1

    if-eqz v1, :cond_5d

    .line 126
    # getter for: Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->client:Lcom/winlator/xserver/XClient;
    invoke-static {v15}, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->access$300(Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;)Lcom/winlator/xserver/XClient;

    move-result-object v11

    new-instance v8, Lcom/winlator/xserver/events/PresentCompleteNotify;

    # getter for: Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->id:I
    invoke-static {v15}, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->access$200(Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;)I

    move-result v3
    :try_end_3d
    .catchall {:try_start_10 .. :try_end_3d} :catchall_59

    move-object v1, v8

    move-object/from16 v2, p0

    move-object/from16 v4, p1

    move/from16 v5, p2

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move-object v12, v8

    move-wide/from16 v8, p5

    move/from16 v16, v13

    move-object v13, v11

    .end local v13    # "mask":I
    .local v16, "mask":I
    move-wide/from16 v10, p7

    :try_start_50
    invoke-direct/range {v1 .. v11}, Lcom/winlator/xserver/events/PresentCompleteNotify;-><init>(Lcom/winlator/xserver/extensions/PresentExtension;ILcom/winlator/xserver/Window;ILcom/winlator/xserver/extensions/PresentExtension$CompleteKind;Lcom/winlator/xserver/extensions/PresentExtension$CompleteMode;JJ)V

    invoke-virtual {v13, v12}, Lcom/winlator/xserver/XClient;->sendEvent(Lcom/winlator/xserver/events/Event;)V

    goto :goto_5f

    .line 129
    .end local v0    # "i":I
    .end local v15    # "event":Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;
    :catchall_57
    move-exception v0

    goto :goto_6a

    .end local v16    # "mask":I
    .restart local v13    # "mask":I
    :catchall_59
    move-exception v0

    move/from16 v16, v13

    .end local v13    # "mask":I
    .restart local v16    # "mask":I
    goto :goto_6a

    .line 125
    .end local v16    # "mask":I
    .restart local v0    # "i":I
    .restart local v13    # "mask":I
    .restart local v15    # "event":Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;
    :cond_5d
    move/from16 v16, v13

    .line 123
    .end local v13    # "mask":I
    .end local v15    # "event":Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;
    .restart local v16    # "mask":I
    :goto_5f
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v12, p0

    move/from16 v13, v16

    goto :goto_10

    .end local v16    # "mask":I
    .restart local v13    # "mask":I
    :cond_66
    move/from16 v16, v13

    .line 129
    .end local v0    # "i":I
    .end local v13    # "mask":I
    .restart local v16    # "mask":I
    monitor-exit v14

    .line 130
    return-void

    .line 129
    :goto_6a
    monitor-exit v14
    :try_end_6b
    .catchall {:try_start_50 .. :try_end_6b} :catchall_57

    throw v0
.end method

.method private sendConfigureNotify(Lcom/winlator/xserver/Window;I)V
    .registers 10
    .param p1, "window"    # Lcom/winlator/xserver/Window;
    .param p2, "pixmapFlags"    # I

    .line 77
    iget-object v0, p0, Lcom/winlator/xserver/extensions/PresentExtension;->events:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 78
    :cond_9
    const/4 v0, 0x1

    .line 80
    .local v0, "mask":I
    iget-object v1, p0, Lcom/winlator/xserver/extensions/PresentExtension;->events:Landroid/util/SparseArray;

    monitor-enter v1

    .line 81
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_e
    :try_start_e
    iget-object v3, p0, Lcom/winlator/xserver/extensions/PresentExtension;->events:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_44

    .line 82
    iget-object v3, p0, Lcom/winlator/xserver/extensions/PresentExtension;->events:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;

    .line 83
    .local v3, "event":Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;
    # getter for: Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->window:Lcom/winlator/xserver/Window;
    invoke-static {v3}, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->access$000(Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;)Lcom/winlator/xserver/Window;

    move-result-object v4

    if-ne v4, p1, :cond_41

    # getter for: Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->mask:Lcom/winlator/core/Bitmask;
    invoke-static {v3}, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->access$100(Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;)Lcom/winlator/core/Bitmask;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/winlator/core/Bitmask;->isSet(I)Z

    move-result v4

    if-eqz v4, :cond_41

    .line 84
    # getter for: Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->client:Lcom/winlator/xserver/XClient;
    invoke-static {v3}, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->access$300(Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;)Lcom/winlator/xserver/XClient;

    move-result-object v4

    new-instance v5, Lcom/winlator/xserver/events/PresentConfigureNotify;

    # getter for: Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->id:I
    invoke-static {v3}, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->access$200(Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;)I

    move-result v6

    invoke-direct {v5, p0, v6, p1, p2}, Lcom/winlator/xserver/events/PresentConfigureNotify;-><init>(Lcom/winlator/xserver/extensions/PresentExtension;ILcom/winlator/xserver/Window;I)V

    invoke-virtual {v4, v5}, Lcom/winlator/xserver/XClient;->sendEvent(Lcom/winlator/xserver/events/Event;)V

    goto :goto_41

    .line 87
    .end local v2    # "i":I
    .end local v3    # "event":Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;
    :catchall_3f
    move-exception v2

    goto :goto_47

    .line 81
    .restart local v2    # "i":I
    :cond_41
    :goto_41
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_44
    nop

    .line 87
    .end local v2    # "i":I
    monitor-exit v1

    .line 88
    return-void

    .line 87
    :goto_47
    monitor-exit v1
    :try_end_48
    .catchall {:try_start_e .. :try_end_48} :catchall_3f

    throw v2
.end method

.method private sendIdleNotify(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Pixmap;II)V
    .registers 21
    .param p1, "window"    # Lcom/winlator/xserver/Window;
    .param p2, "pixmap"    # Lcom/winlator/xserver/Pixmap;
    .param p3, "serial"    # I
    .param p4, "idleFence"    # I

    .line 91
    move-object/from16 v8, p0

    move/from16 v9, p4

    if-eqz v9, :cond_b

    iget-object v0, v8, Lcom/winlator/xserver/extensions/PresentExtension;->syncExtension:Lcom/winlator/xserver/extensions/SyncExtension;

    invoke-virtual {v0, v9}, Lcom/winlator/xserver/extensions/SyncExtension;->setTriggered(I)V

    .line 92
    :cond_b
    iget-object v0, v8, Lcom/winlator/xserver/extensions/PresentExtension;->events:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-nez v0, :cond_14

    return-void

    .line 93
    :cond_14
    const/4 v10, 0x4

    .line 95
    .local v10, "mask":I
    iget-object v11, v8, Lcom/winlator/xserver/extensions/PresentExtension;->events:Landroid/util/SparseArray;

    monitor-enter v11

    .line 96
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_19
    :try_start_19
    iget-object v1, v8, Lcom/winlator/xserver/extensions/PresentExtension;->events:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_61

    .line 97
    iget-object v1, v8, Lcom/winlator/xserver/extensions/PresentExtension;->events:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;

    move-object v12, v1

    .line 98
    .local v12, "event":Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;
    # getter for: Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->window:Lcom/winlator/xserver/Window;
    invoke-static {v12}, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->access$000(Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;)Lcom/winlator/xserver/Window;

    move-result-object v1
    :try_end_2e
    .catchall {:try_start_19 .. :try_end_2e} :catchall_5d

    move-object/from16 v13, p1

    if-ne v1, v13, :cond_5a

    :try_start_32
    # getter for: Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->mask:Lcom/winlator/core/Bitmask;
    invoke-static {v12}, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->access$100(Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;)Lcom/winlator/core/Bitmask;

    move-result-object v1

    invoke-virtual {v1, v10}, Lcom/winlator/core/Bitmask;->isSet(I)Z

    move-result v1

    if-eqz v1, :cond_5a

    .line 99
    # getter for: Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->client:Lcom/winlator/xserver/XClient;
    invoke-static {v12}, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->access$300(Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;)Lcom/winlator/xserver/XClient;

    move-result-object v14

    new-instance v15, Lcom/winlator/xserver/events/PresentIdleNotify;

    # getter for: Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->id:I
    invoke-static {v12}, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->access$200(Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;)I

    move-result v3

    move-object v1, v15

    move-object/from16 v2, p0

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    invoke-direct/range {v1 .. v7}, Lcom/winlator/xserver/events/PresentIdleNotify;-><init>(Lcom/winlator/xserver/extensions/PresentExtension;ILcom/winlator/xserver/Window;Lcom/winlator/xserver/Pixmap;II)V

    invoke-virtual {v14, v15}, Lcom/winlator/xserver/XClient;->sendEvent(Lcom/winlator/xserver/events/Event;)V

    goto :goto_5a

    .line 102
    .end local v0    # "i":I
    .end local v12    # "event":Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;
    :catchall_58
    move-exception v0

    goto :goto_65

    .line 96
    .restart local v0    # "i":I
    :cond_5a
    :goto_5a
    add-int/lit8 v0, v0, 0x1

    goto :goto_19

    .line 102
    .end local v0    # "i":I
    :catchall_5d
    move-exception v0

    move-object/from16 v13, p1

    goto :goto_65

    .line 96
    .restart local v0    # "i":I
    :cond_61
    move-object/from16 v13, p1

    .line 102
    .end local v0    # "i":I
    monitor-exit v11

    .line 103
    return-void

    .line 102
    :goto_65
    monitor-exit v11
    :try_end_66
    .catchall {:try_start_32 .. :try_end_66} :catchall_58

    throw v0
.end method

.method private sendIdleNotifyScheduled(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Pixmap;II)V
    .registers 21
    .param p1, "window"    # Lcom/winlator/xserver/Window;
    .param p2, "pixmap"    # Lcom/winlator/xserver/Pixmap;
    .param p3, "serial"    # I
    .param p4, "idleFence"    # I

    .line 106
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    const-wide/32 v8, 0xfe502a

    .line 107
    .local v8, "frameTime":J
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v10

    .line 109
    .local v10, "now":J
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "lastIdleTime"

    invoke-virtual {v7, v1, v0}, Lcom/winlator/xserver/Window;->getTag(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 110
    .local v2, "lastIdleTime":J
    const-wide/32 v4, 0xfe502a

    sub-long v12, v10, v4

    cmp-long v0, v2, v12

    if-gtz v0, :cond_26

    add-long/2addr v4, v10

    goto :goto_27

    :cond_26
    add-long/2addr v4, v2

    :goto_27
    move-wide v12, v4

    .line 111
    .end local v2    # "lastIdleTime":J
    .local v12, "lastIdleTime":J
    sub-long v14, v12, v10

    .line 112
    .local v14, "delayNanos":J
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v7, v1, v0}, Lcom/winlator/xserver/Window;->setTag(Ljava/lang/String;Ljava/lang/Object;)V

    .line 114
    iget-object v0, v6, Lcom/winlator/xserver/extensions/PresentExtension;->idleNotifyScheduler:Ljava/util/concurrent/ScheduledExecutorService;

    if-nez v0, :cond_3b

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, v6, Lcom/winlator/xserver/extensions/PresentExtension;->idleNotifyScheduler:Ljava/util/concurrent/ScheduledExecutorService;

    .line 115
    :cond_3b
    iget-object v5, v6, Lcom/winlator/xserver/extensions/PresentExtension;->idleNotifyScheduler:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v4, Lcom/winlator/xserver/extensions/PresentExtension$$ExternalSyntheticLambda0;

    move-object v0, v4

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object v6, v4

    move/from16 v4, p3

    move-object v7, v5

    move/from16 v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/winlator/xserver/extensions/PresentExtension$$ExternalSyntheticLambda0;-><init>(Lcom/winlator/xserver/extensions/PresentExtension;Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Pixmap;II)V

    sget-object v0, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v7, v6, v14, v15, v0}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 116
    return-void
.end method


# virtual methods
.method public getEventCount()B
    .registers 2

    .line 73
    const/4 v0, 0x3

    return v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 68
    const-string v0, "Present"

    return-object v0
.end method

.method public handleRequest(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 8
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 237
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->getRequestData()B

    move-result v0

    .line 238
    .local v0, "opcode":I
    iget-object v1, p0, Lcom/winlator/xserver/extensions/PresentExtension;->syncExtension:Lcom/winlator/xserver/extensions/SyncExtension;

    if-nez v1, :cond_14

    iget-object v1, p0, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    const-string v2, "SYNC"

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->getExtensionByName(Ljava/lang/String;)Lcom/winlator/xserver/extensions/Extension;

    move-result-object v1

    check-cast v1, Lcom/winlator/xserver/extensions/SyncExtension;

    iput-object v1, p0, Lcom/winlator/xserver/extensions/PresentExtension;->syncExtension:Lcom/winlator/xserver/extensions/SyncExtension;

    .line 240
    :cond_14
    packed-switch v0, :pswitch_data_62

    .line 255
    :pswitch_17
    new-instance v1, Lcom/winlator/xserver/errors/BadImplementation;

    invoke-direct {v1}, Lcom/winlator/xserver/errors/BadImplementation;-><init>()V

    throw v1

    .line 250
    :pswitch_1d
    iget-object v1, p0, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock(Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1

    .line 251
    .local v1, "lock":Lcom/winlator/xserver/XLock;
    :try_start_25
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/xserver/extensions/PresentExtension;->selectInput(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_2e

    .line 252
    if-eqz v1, :cond_2d

    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V

    .line 253
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_2d
    goto :goto_61

    .line 250
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_2e
    move-exception v2

    if-eqz v1, :cond_39

    :try_start_31
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_35

    goto :goto_39

    :catchall_35
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_39
    :goto_39
    throw v2

    .line 245
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :pswitch_3a
    iget-object v1, p0, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v3, Lcom/winlator/xserver/XServer$Lockable;->PIXMAP_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v3}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1

    .line 246
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_48
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/xserver/extensions/PresentExtension;->presentPixmap(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_51

    .line 247
    if-eqz v1, :cond_50

    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V

    .line 248
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_50
    goto :goto_61

    .line 245
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_51
    move-exception v2

    if-eqz v1, :cond_5c

    :try_start_54
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_57
    .catchall {:try_start_54 .. :try_end_57} :catchall_58

    goto :goto_5c

    :catchall_58
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5c
    :goto_5c
    throw v2

    .line 242
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :pswitch_5d
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/xserver/extensions/PresentExtension;->queryVersion(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V

    .line 243
    nop

    .line 257
    :goto_61
    return-void

    :pswitch_data_62
    .packed-switch 0x0
        :pswitch_5d
        :pswitch_3a
        :pswitch_17
        :pswitch_1d
    .end packed-switch
.end method

.method public onFreeResource(Lcom/winlator/xserver/XResource;)V
    .registers 6
    .param p1, "resource"    # Lcom/winlator/xserver/XResource;

    .line 261
    instance-of v0, p1, Lcom/winlator/xserver/Window;

    if-eqz v0, :cond_35

    .line 262
    move-object v0, p1

    check-cast v0, Lcom/winlator/xserver/Window;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/winlator/xserver/extensions/PresentExtension;->sendConfigureNotify(Lcom/winlator/xserver/Window;I)V

    .line 263
    iget-object v0, p0, Lcom/winlator/xserver/extensions/PresentExtension;->events:Landroid/util/SparseArray;

    monitor-enter v0

    .line 264
    :try_start_e
    iget-object v2, p0, Lcom/winlator/xserver/extensions/PresentExtension;->events:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    sub-int/2addr v2, v1

    .local v2, "i":I
    :goto_15
    if-ltz v2, :cond_30

    .line 265
    iget-object v1, p0, Lcom/winlator/xserver/extensions/PresentExtension;->events:Landroid/util/SparseArray;

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;

    .line 266
    .local v1, "event":Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;
    # getter for: Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->window:Lcom/winlator/xserver/Window;
    invoke-static {v1}, Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;->access$000(Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;)Lcom/winlator/xserver/Window;

    move-result-object v3

    if-ne v3, p1, :cond_2d

    iget-object v3, p0, Lcom/winlator/xserver/extensions/PresentExtension;->events:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->removeAt(I)V

    goto :goto_2d

    .line 268
    .end local v1    # "event":Lcom/winlator/xserver/extensions/PresentExtension$PresentEvent;
    .end local v2    # "i":I
    :catchall_2b
    move-exception v1

    goto :goto_33

    .line 264
    .restart local v2    # "i":I
    :cond_2d
    :goto_2d
    add-int/lit8 v2, v2, -0x1

    goto :goto_15

    :cond_30
    nop

    .line 268
    .end local v2    # "i":I
    monitor-exit v0

    goto :goto_35

    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_e .. :try_end_34} :catchall_2b

    throw v1

    .line 270
    :cond_35
    :goto_35
    return-void
.end method

.method public onUpdateWindowGeometry(Lcom/winlator/xserver/Window;Z)V
    .registers 4
    .param p1, "window"    # Lcom/winlator/xserver/Window;
    .param p2, "resized"    # Z

    .line 274
    const-string v0, "lastIdleTime"

    invoke-virtual {p1, v0}, Lcom/winlator/xserver/Window;->removeTag(Ljava/lang/String;)V

    .line 275
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/winlator/xserver/extensions/PresentExtension;->sendConfigureNotify(Lcom/winlator/xserver/Window;I)V

    .line 276
    return-void
.end method
