.class public Lcom/winlator/xserver/extensions/MITSHMExtension;
.super Lcom/winlator/xserver/extensions/Extension;
.source "MITSHMExtension.java"


# direct methods
.method public constructor <init>(Lcom/winlator/xserver/XServer;B)V
    .registers 3
    .param p1, "xServer"    # Lcom/winlator/xserver/XServer;
    .param p2, "majorOpcode"    # B

    .line 35
    invoke-direct {p0, p1, p2}, Lcom/winlator/xserver/extensions/Extension;-><init>(Lcom/winlator/xserver/XServer;B)V

    .line 36
    return-void
.end method

.method private attach(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 7
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 68
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v0

    .line 69
    .local v0, "xid":I
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v1

    .line 70
    .local v1, "shmid":I
    const/4 v2, 0x4

    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 71
    iget-object v2, p0, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    invoke-virtual {v2}, Lcom/winlator/xserver/XServer;->getSHMSegmentManager()Lcom/winlator/xserver/SHMSegmentManager;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Lcom/winlator/xserver/SHMSegmentManager;->attach(II)V

    .line 72
    return-void
.end method

.method private createPixmap(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 8
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 117
    const/4 v0, 0x4

    invoke-virtual {p2, v0}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 118
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v0

    .line 119
    .local v0, "drawableId":I
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v1

    .line 120
    .local v1, "width":S
    const/16 v2, 0xe

    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 122
    iget-object v2, p0, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v2, v2, Lcom/winlator/xserver/XServer;->drawableManager:Lcom/winlator/xserver/DrawableManager;

    invoke-virtual {v2, v0}, Lcom/winlator/xserver/DrawableManager;->getDrawable(I)Lcom/winlator/xserver/Drawable;

    move-result-object v2

    .line 123
    .local v2, "drawable":Lcom/winlator/xserver/Drawable;
    if-eqz v2, :cond_26

    .line 125
    iget-short v3, v2, Lcom/winlator/xserver/Drawable;->width:S

    if-ne v1, v3, :cond_21

    const/4 v3, 0x1

    goto :goto_22

    :cond_21
    const/4 v3, 0x0

    :goto_22
    invoke-virtual {v2, v3}, Lcom/winlator/xserver/Drawable;->setUseSharedData(Z)V

    .line 126
    return-void

    .line 123
    :cond_26
    new-instance v3, Lcom/winlator/xserver/errors/BadDrawable;

    invoke-direct {v3, v0}, Lcom/winlator/xserver/errors/BadDrawable;-><init>(I)V

    throw v3
.end method

.method private detach(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 6
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 75
    iget-object v0, p0, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    invoke-virtual {v0}, Lcom/winlator/xserver/XServer;->getSHMSegmentManager()Lcom/winlator/xserver/SHMSegmentManager;

    move-result-object v0

    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/winlator/xserver/SHMSegmentManager;->detach(I)V

    .line 76
    return-void
.end method

.method private putImage(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 32
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 79
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v3

    .line 80
    .local v3, "drawableId":I
    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v4

    .line 81
    .local v4, "gcId":I
    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v16

    .line 82
    .local v16, "totalWidth":S
    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v17

    .line 83
    .local v17, "totalHeight":S
    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v18

    .line 84
    .local v18, "srcX":S
    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v19

    .line 85
    .local v19, "srcY":S
    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v20

    .line 86
    .local v20, "srcWidth":S
    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v21

    .line 87
    .local v21, "srcHeight":S
    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v22

    .line 88
    .local v22, "dstX":S
    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v23

    .line 89
    .local v23, "dstY":S
    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xconnector/XInputStream;->readByte()B

    move-result v24

    .line 90
    .local v24, "depth":B
    const/4 v0, 0x3

    invoke-virtual {v2, v0}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 91
    invoke-virtual/range {p2 .. p2}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v15

    .line 92
    .local v15, "shmseg":I
    const/4 v0, 0x4

    invoke-virtual {v2, v0}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 94
    iget-object v0, v1, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v0, v0, Lcom/winlator/xserver/XServer;->drawableManager:Lcom/winlator/xserver/DrawableManager;

    invoke-virtual {v0, v3}, Lcom/winlator/xserver/DrawableManager;->getDrawable(I)Lcom/winlator/xserver/Drawable;

    move-result-object v14

    .line 95
    .local v14, "drawable":Lcom/winlator/xserver/Drawable;
    if-eqz v14, :cond_b6

    .line 97
    iget-object v0, v1, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v0, v0, Lcom/winlator/xserver/XServer;->graphicsContextManager:Lcom/winlator/xserver/GraphicsContextManager;

    invoke-virtual {v0, v4}, Lcom/winlator/xserver/GraphicsContextManager;->getGraphicsContext(I)Lcom/winlator/xserver/GraphicsContext;

    move-result-object v25

    .line 98
    .local v25, "graphicsContext":Lcom/winlator/xserver/GraphicsContext;
    if-eqz v25, :cond_b0

    .line 100
    iget-object v0, v1, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    invoke-virtual {v0}, Lcom/winlator/xserver/XServer;->getSHMSegmentManager()Lcom/winlator/xserver/SHMSegmentManager;

    move-result-object v0

    invoke-virtual {v0, v15}, Lcom/winlator/xserver/SHMSegmentManager;->getData(I)Ljava/nio/ByteBuffer;

    move-result-object v13

    .line 101
    .local v13, "data":Ljava/nio/ByteBuffer;
    if-eqz v13, :cond_a9

    .line 103
    invoke-virtual/range {v25 .. v25}, Lcom/winlator/xserver/GraphicsContext;->getFunction()Lcom/winlator/xserver/GraphicsContext$Function;

    move-result-object v0

    sget-object v5, Lcom/winlator/xserver/GraphicsContext$Function;->COPY:Lcom/winlator/xserver/GraphicsContext$Function;

    if-ne v0, v5, :cond_a1

    .line 107
    invoke-virtual {v14}, Lcom/winlator/xserver/Drawable;->isUseSharedData()Z

    move-result v0

    if-eqz v0, :cond_85

    .line 108
    iget-object v5, v14, Lcom/winlator/xserver/Drawable;->renderLock:Ljava/lang/Object;

    monitor-enter v5

    .line 109
    :try_start_6d
    invoke-virtual {v14}, Lcom/winlator/xserver/Drawable;->getData()Ljava/nio/ByteBuffer;

    move-result-object v0

    if-eq v0, v13, :cond_79

    invoke-virtual {v14, v13}, Lcom/winlator/xserver/Drawable;->setData(Ljava/nio/ByteBuffer;)V

    goto :goto_79

    .line 111
    :catchall_77
    move-exception v0

    goto :goto_83

    .line 110
    :cond_79
    :goto_79
    invoke-virtual {v14}, Lcom/winlator/xserver/Drawable;->forceUpdate()V

    .line 111
    monitor-exit v5

    move-object/from16 v26, v13

    move-object/from16 v27, v14

    move v1, v15

    goto :goto_a0

    :goto_83
    monitor-exit v5
    :try_end_84
    .catchall {:try_start_6d .. :try_end_84} :catchall_77

    throw v0

    .line 113
    :cond_85
    move-object v5, v14

    move/from16 v6, v18

    move/from16 v7, v19

    move/from16 v8, v22

    move/from16 v9, v23

    move/from16 v10, v20

    move/from16 v11, v21

    move/from16 v12, v24

    move-object/from16 v26, v13

    .end local v13    # "data":Ljava/nio/ByteBuffer;
    .local v26, "data":Ljava/nio/ByteBuffer;
    move-object/from16 v27, v14

    .end local v14    # "drawable":Lcom/winlator/xserver/Drawable;
    .local v27, "drawable":Lcom/winlator/xserver/Drawable;
    move/from16 v14, v16

    move v1, v15

    .end local v15    # "shmseg":I
    .local v1, "shmseg":I
    move/from16 v15, v17

    invoke-virtual/range {v5 .. v15}, Lcom/winlator/xserver/Drawable;->drawImage(SSSSSSBLjava/nio/ByteBuffer;SS)V

    .line 114
    :goto_a0
    return-void

    .line 104
    .end local v1    # "shmseg":I
    .end local v26    # "data":Ljava/nio/ByteBuffer;
    .end local v27    # "drawable":Lcom/winlator/xserver/Drawable;
    .restart local v13    # "data":Ljava/nio/ByteBuffer;
    .restart local v14    # "drawable":Lcom/winlator/xserver/Drawable;
    .restart local v15    # "shmseg":I
    :cond_a1
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v5, "GC Function other than COPY is not supported."

    invoke-direct {v0, v5}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 101
    :cond_a9
    move v1, v15

    .end local v15    # "shmseg":I
    .restart local v1    # "shmseg":I
    new-instance v0, Lcom/winlator/xserver/errors/BadSHMSegment;

    invoke-direct {v0, v1}, Lcom/winlator/xserver/errors/BadSHMSegment;-><init>(I)V

    throw v0

    .line 98
    .end local v1    # "shmseg":I
    .end local v13    # "data":Ljava/nio/ByteBuffer;
    .restart local v15    # "shmseg":I
    :cond_b0
    new-instance v0, Lcom/winlator/xserver/errors/BadGraphicsContext;

    invoke-direct {v0, v4}, Lcom/winlator/xserver/errors/BadGraphicsContext;-><init>(I)V

    throw v0

    .line 95
    .end local v25    # "graphicsContext":Lcom/winlator/xserver/GraphicsContext;
    :cond_b6
    new-instance v0, Lcom/winlator/xserver/errors/BadDrawable;

    invoke-direct {v0, v3}, Lcom/winlator/xserver/errors/BadDrawable;-><init>(I)V

    throw v0
.end method

.method private queryVersion(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 8
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 54
    invoke-virtual {p3}, Lcom/winlator/xconnector/XOutputStream;->lock()Lcom/winlator/xconnector/XStreamLock;

    move-result-object v0

    .line 55
    .local v0, "lock":Lcom/winlator/xconnector/XStreamLock;
    const/4 v1, 0x1

    :try_start_5
    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 56
    const/4 v2, 0x0

    invoke-virtual {p3, v2}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 57
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->getSequenceNumber()S

    move-result v3

    invoke-virtual {p3, v3}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 58
    invoke-virtual {p3, v2}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 59
    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 60
    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 61
    invoke-virtual {p3, v2}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 62
    invoke-virtual {p3, v2}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 63
    invoke-virtual {p3, v2}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V
    :try_end_25
    .catchall {:try_start_5 .. :try_end_25} :catchall_2b

    .line 64
    if-eqz v0, :cond_2a

    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V

    .line 65
    .end local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_2a
    return-void

    .line 54
    .restart local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :catchall_2b
    move-exception v1

    if-eqz v0, :cond_36

    :try_start_2e
    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_32

    goto :goto_36

    :catchall_32
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_36
    :goto_36
    throw v1
.end method


# virtual methods
.method public getErrorCount()B
    .registers 2

    .line 50
    const/4 v0, 0x1

    return v0
.end method

.method public getEventCount()B
    .registers 2

    .line 45
    const/4 v0, 0x1

    return v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 40
    const-string v0, "MIT-SHM"

    return-object v0
.end method

.method public handleRequest(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 9
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 130
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->getRequestData()B

    move-result v0

    .line 131
    .local v0, "opcode":I
    packed-switch v0, :pswitch_data_90

    .line 156
    :pswitch_7
    new-instance v1, Lcom/winlator/xserver/errors/BadImplementation;

    invoke-direct {v1}, Lcom/winlator/xserver/errors/BadImplementation;-><init>()V

    throw v1

    .line 151
    :pswitch_d
    iget-object v1, p0, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->DRAWABLE_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock(Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1

    .line 152
    .local v1, "lock":Lcom/winlator/xserver/XLock;
    :try_start_15
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/xserver/extensions/MITSHMExtension;->createPixmap(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_18
    .catchall {:try_start_15 .. :try_end_18} :catchall_1f

    .line 153
    if-eqz v1, :cond_1d

    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V

    .line 154
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_1d
    goto/16 :goto_8e

    .line 151
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_1f
    move-exception v2

    if-eqz v1, :cond_2a

    :try_start_22
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_25
    .catchall {:try_start_22 .. :try_end_25} :catchall_26

    goto :goto_2a

    :catchall_26
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2a
    :goto_2a
    throw v2

    .line 146
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :pswitch_2b
    iget-object v1, p0, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->SHMSEGMENT_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v3, Lcom/winlator/xserver/XServer$Lockable;->DRAWABLE_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->GRAPHIC_CONTEXT_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v3, v4}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1

    .line 147
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_3b
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/xserver/extensions/MITSHMExtension;->putImage(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_44

    .line 148
    if-eqz v1, :cond_43

    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V

    .line 149
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_43
    goto :goto_8e

    .line 146
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_44
    move-exception v2

    if-eqz v1, :cond_4f

    :try_start_47
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_4a
    .catchall {:try_start_47 .. :try_end_4a} :catchall_4b

    goto :goto_4f

    :catchall_4b
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4f
    :goto_4f
    throw v2

    .line 141
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :pswitch_50
    iget-object v1, p0, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->SHMSEGMENT_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock(Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1

    .line 142
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_58
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/xserver/extensions/MITSHMExtension;->detach(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_5b
    .catchall {:try_start_58 .. :try_end_5b} :catchall_61

    .line 143
    if-eqz v1, :cond_60

    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V

    .line 144
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_60
    goto :goto_8e

    .line 141
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_61
    move-exception v2

    if-eqz v1, :cond_6c

    :try_start_64
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_67
    .catchall {:try_start_64 .. :try_end_67} :catchall_68

    goto :goto_6c

    :catchall_68
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6c
    :goto_6c
    throw v2

    .line 136
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :pswitch_6d
    iget-object v1, p0, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->SHMSEGMENT_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock(Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1

    .line 137
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_75
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/xserver/extensions/MITSHMExtension;->attach(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_78
    .catchall {:try_start_75 .. :try_end_78} :catchall_7e

    .line 138
    if-eqz v1, :cond_7d

    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V

    .line 139
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_7d
    goto :goto_8e

    .line 136
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_7e
    move-exception v2

    if-eqz v1, :cond_89

    :try_start_81
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_84
    .catchall {:try_start_81 .. :try_end_84} :catchall_85

    goto :goto_89

    :catchall_85
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_89
    :goto_89
    throw v2

    .line 133
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :pswitch_8a
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/xserver/extensions/MITSHMExtension;->queryVersion(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V

    .line 134
    nop

    .line 158
    :goto_8e
    return-void

    nop

    :pswitch_data_90
    .packed-switch 0x0
        :pswitch_8a
        :pswitch_6d
        :pswitch_50
        :pswitch_2b
        :pswitch_7
        :pswitch_d
    .end packed-switch
.end method
