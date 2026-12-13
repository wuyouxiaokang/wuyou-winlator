.class public abstract Lcom/winlator/xserver/requests/DrawRequests;
.super Ljava/lang/Object;
.source "DrawRequests.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/winlator/xserver/requests/DrawRequests$Format;,
        Lcom/winlator/xserver/requests/DrawRequests$CoordinateMode;
    }
.end annotation


# direct methods
.method public static clearArea(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 18
    .param p0, "client"    # Lcom/winlator/xserver/XClient;
    .param p1, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p2, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 100
    invoke-virtual {p0}, Lcom/winlator/xserver/XClient;->getRequestData()B

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    goto :goto_9

    :cond_8
    const/4 v1, 0x0

    :goto_9
    move v0, v1

    .line 101
    .local v0, "exposures":Z
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v1

    .line 102
    .local v1, "windowId":I
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v8

    .line 103
    .local v8, "x":S
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v9

    .line 104
    .local v9, "y":S
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v10

    .line 105
    .local v10, "width":S
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v11

    .line 107
    .local v11, "height":S
    move-object v12, p0

    iget-object v2, v12, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v2, v2, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    invoke-virtual {v2, v1}, Lcom/winlator/xserver/WindowManager;->getWindow(I)Lcom/winlator/xserver/Window;

    move-result-object v13

    .line 108
    .local v13, "window":Lcom/winlator/xserver/Window;
    if-eqz v13, :cond_4d

    .line 109
    invoke-virtual {v13}, Lcom/winlator/xserver/Window;->isInputOutput()Z

    move-result v2

    if-eqz v2, :cond_47

    .line 111
    invoke-virtual {v13}, Lcom/winlator/xserver/Window;->getContent()Lcom/winlator/xserver/Drawable;

    move-result-object v14

    .line 112
    .local v14, "drawable":Lcom/winlator/xserver/Drawable;
    const/4 v7, 0x0

    move-object v2, v14

    move v3, v8

    move v4, v9

    move v5, v10

    move v6, v11

    invoke-virtual/range {v2 .. v7}, Lcom/winlator/xserver/Drawable;->fillRect(IIIII)V

    .line 114
    if-eqz v0, :cond_46

    new-instance v2, Lcom/winlator/xserver/events/Expose;

    invoke-direct {v2, v13}, Lcom/winlator/xserver/events/Expose;-><init>(Lcom/winlator/xserver/Window;)V

    invoke-virtual {v13, v2}, Lcom/winlator/xserver/Window;->sendEvent(Lcom/winlator/xserver/events/Event;)V

    .line 115
    :cond_46
    return-void

    .line 109
    .end local v14    # "drawable":Lcom/winlator/xserver/Drawable;
    :cond_47
    new-instance v2, Lcom/winlator/xserver/errors/BadMatch;

    invoke-direct {v2}, Lcom/winlator/xserver/errors/BadMatch;-><init>()V

    throw v2

    .line 108
    :cond_4d
    new-instance v2, Lcom/winlator/xserver/errors/BadWindow;

    invoke-direct {v2, v1}, Lcom/winlator/xserver/errors/BadWindow;-><init>(I)V

    throw v2
.end method

.method public static copyArea(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 26
    .param p0, "client"    # Lcom/winlator/xserver/XClient;
    .param p1, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p2, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 118
    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v1

    .line 119
    .local v1, "srcDrawableId":I
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v2

    .line 120
    .local v2, "dstDrawableId":I
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v3

    .line 121
    .local v3, "gcId":I
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v13

    .line 122
    .local v13, "srcX":S
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v14

    .line 123
    .local v14, "srcY":S
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v15

    .line 124
    .local v15, "dstX":S
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v16

    .line 125
    .local v16, "dstY":S
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v17

    .line 126
    .local v17, "width":S
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v18

    .line 128
    .local v18, "height":S
    iget-object v4, v0, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v4, v4, Lcom/winlator/xserver/XServer;->drawableManager:Lcom/winlator/xserver/DrawableManager;

    invoke-virtual {v4, v1}, Lcom/winlator/xserver/DrawableManager;->getDrawable(I)Lcom/winlator/xserver/Drawable;

    move-result-object v12

    .line 129
    .local v12, "srcDrawable":Lcom/winlator/xserver/Drawable;
    if-eqz v12, :cond_af

    .line 131
    iget-object v4, v0, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v4, v4, Lcom/winlator/xserver/XServer;->drawableManager:Lcom/winlator/xserver/DrawableManager;

    invoke-virtual {v4, v2}, Lcom/winlator/xserver/DrawableManager;->getDrawable(I)Lcom/winlator/xserver/Drawable;

    move-result-object v11

    .line 132
    .local v11, "dstDrawable":Lcom/winlator/xserver/Drawable;
    if-eqz v11, :cond_a9

    .line 134
    invoke-virtual {v12}, Lcom/winlator/xserver/Drawable;->isOffscreenStorage()Z

    move-result v4

    if-eqz v4, :cond_70

    invoke-virtual {v12}, Lcom/winlator/xserver/Drawable;->getData()Ljava/nio/ByteBuffer;

    move-result-object v4

    if-eqz v4, :cond_4c

    invoke-virtual {v12}, Lcom/winlator/xserver/Drawable;->isUseSharedData()Z

    move-result v4

    if-eqz v4, :cond_70

    .line 135
    :cond_4c
    const/4 v4, 0x0

    invoke-virtual {v11, v4}, Lcom/winlator/xserver/Drawable;->setData(Ljava/nio/ByteBuffer;)V

    .line 136
    invoke-virtual {v12}, Lcom/winlator/xserver/Drawable;->getTexture()Lcom/winlator/renderer/Texture;

    move-result-object v4

    invoke-virtual {v11, v4}, Lcom/winlator/xserver/Drawable;->setTexture(Lcom/winlator/renderer/Texture;)V

    .line 138
    iget-object v4, v0, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v4, v4, Lcom/winlator/xserver/XServer;->activity:Lcom/winlator/XServerDisplayActivity;

    iget v4, v4, Lcom/winlator/XServerDisplayActivity;->frameRatingWindowId:I

    if-eq v1, v4, :cond_6f

    .line 139
    iget-object v4, v0, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v4, v4, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    invoke-virtual {v4, v1}, Lcom/winlator/xserver/WindowManager;->getWindow(I)Lcom/winlator/xserver/Window;

    move-result-object v4

    .line 140
    .local v4, "srcWindow":Lcom/winlator/xserver/Window;
    iget-object v5, v0, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v5, v5, Lcom/winlator/xserver/XServer;->activity:Lcom/winlator/XServerDisplayActivity;

    const/4 v6, 0x1

    invoke-virtual {v5, v4, v6}, Lcom/winlator/XServerDisplayActivity;->changeFrameRatingVisibility(Lcom/winlator/xserver/Window;Z)V

    .line 142
    .end local v4    # "srcWindow":Lcom/winlator/xserver/Window;
    :cond_6f
    return-void

    .line 145
    :cond_70
    iget-object v4, v0, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v4, v4, Lcom/winlator/xserver/XServer;->graphicsContextManager:Lcom/winlator/xserver/GraphicsContextManager;

    invoke-virtual {v4, v3}, Lcom/winlator/xserver/GraphicsContextManager;->getGraphicsContext(I)Lcom/winlator/xserver/GraphicsContext;

    move-result-object v19

    .line 146
    .local v19, "graphicsContext":Lcom/winlator/xserver/GraphicsContext;
    if-eqz v19, :cond_a3

    .line 148
    iget-object v4, v12, Lcom/winlator/xserver/Drawable;->visual:Lcom/winlator/xserver/Visual;

    iget-byte v4, v4, Lcom/winlator/xserver/Visual;->depth:B

    iget-object v5, v11, Lcom/winlator/xserver/Drawable;->visual:Lcom/winlator/xserver/Visual;

    iget-byte v5, v5, Lcom/winlator/xserver/Visual;->depth:B

    if-ne v4, v5, :cond_9d

    .line 150
    invoke-virtual/range {v19 .. v19}, Lcom/winlator/xserver/GraphicsContext;->getFunction()Lcom/winlator/xserver/GraphicsContext$Function;

    move-result-object v20

    move-object v4, v11

    move v5, v13

    move v6, v14

    move v7, v15

    move/from16 v8, v16

    move/from16 v9, v17

    move/from16 v10, v18

    move-object/from16 v21, v11

    .end local v11    # "dstDrawable":Lcom/winlator/xserver/Drawable;
    .local v21, "dstDrawable":Lcom/winlator/xserver/Drawable;
    move-object v11, v12

    move-object/from16 v22, v12

    .end local v12    # "srcDrawable":Lcom/winlator/xserver/Drawable;
    .local v22, "srcDrawable":Lcom/winlator/xserver/Drawable;
    move-object/from16 v12, v20

    invoke-virtual/range {v4 .. v12}, Lcom/winlator/xserver/Drawable;->copyArea(SSSSSSLcom/winlator/xserver/Drawable;Lcom/winlator/xserver/GraphicsContext$Function;)V

    .line 151
    return-void

    .line 148
    .end local v21    # "dstDrawable":Lcom/winlator/xserver/Drawable;
    .end local v22    # "srcDrawable":Lcom/winlator/xserver/Drawable;
    .restart local v11    # "dstDrawable":Lcom/winlator/xserver/Drawable;
    .restart local v12    # "srcDrawable":Lcom/winlator/xserver/Drawable;
    :cond_9d
    new-instance v4, Lcom/winlator/xserver/errors/BadMatch;

    invoke-direct {v4}, Lcom/winlator/xserver/errors/BadMatch;-><init>()V

    throw v4

    .line 146
    :cond_a3
    new-instance v4, Lcom/winlator/xserver/errors/BadGraphicsContext;

    invoke-direct {v4, v3}, Lcom/winlator/xserver/errors/BadGraphicsContext;-><init>(I)V

    throw v4

    .line 132
    .end local v19    # "graphicsContext":Lcom/winlator/xserver/GraphicsContext;
    :cond_a9
    new-instance v4, Lcom/winlator/xserver/errors/BadDrawable;

    invoke-direct {v4, v2}, Lcom/winlator/xserver/errors/BadDrawable;-><init>(I)V

    throw v4

    .line 129
    .end local v11    # "dstDrawable":Lcom/winlator/xserver/Drawable;
    :cond_af
    new-instance v4, Lcom/winlator/xserver/errors/BadDrawable;

    invoke-direct {v4, v1}, Lcom/winlator/xserver/errors/BadDrawable;-><init>(I)V

    throw v4
.end method

.method public static getImage(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 16
    .param p0, "client"    # Lcom/winlator/xserver/XClient;
    .param p1, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p2, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 71
    invoke-static {}, Lcom/winlator/xserver/requests/DrawRequests$Format;->values()[Lcom/winlator/xserver/requests/DrawRequests$Format;

    move-result-object v0

    invoke-virtual {p0}, Lcom/winlator/xserver/XClient;->getRequestData()B

    move-result v1

    aget-object v0, v0, v1

    .line 72
    .local v0, "format":Lcom/winlator/xserver/requests/DrawRequests$Format;
    invoke-virtual {p1}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v1

    .line 73
    .local v1, "drawableId":I
    invoke-virtual {p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v2

    .line 74
    .local v2, "x":S
    invoke-virtual {p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v3

    .line 75
    .local v3, "y":S
    invoke-virtual {p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v4

    .line 76
    .local v4, "width":S
    invoke-virtual {p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v5

    .line 77
    .local v5, "height":S
    const/4 v6, 0x4

    invoke-virtual {p1, v6}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 79
    sget-object v7, Lcom/winlator/xserver/requests/DrawRequests$Format;->Z_PIXMAP:Lcom/winlator/xserver/requests/DrawRequests$Format;

    if-ne v0, v7, :cond_94

    .line 81
    iget-object v7, p0, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v7, v7, Lcom/winlator/xserver/XServer;->drawableManager:Lcom/winlator/xserver/DrawableManager;

    invoke-virtual {v7, v1}, Lcom/winlator/xserver/DrawableManager;->getDrawable(I)Lcom/winlator/xserver/Drawable;

    move-result-object v7

    .line 82
    .local v7, "drawable":Lcom/winlator/xserver/Drawable;
    if-eqz v7, :cond_8e

    .line 83
    iget-object v8, p0, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v8, v8, Lcom/winlator/xserver/XServer;->pixmapManager:Lcom/winlator/xserver/PixmapManager;

    invoke-virtual {v8, v1}, Lcom/winlator/xserver/PixmapManager;->getPixmap(I)Lcom/winlator/xserver/Pixmap;

    move-result-object v8

    if-nez v8, :cond_3f

    iget-object v8, v7, Lcom/winlator/xserver/Drawable;->visual:Lcom/winlator/xserver/Visual;

    iget v8, v8, Lcom/winlator/xserver/Visual;->id:I

    goto :goto_40

    :cond_3f
    const/4 v8, 0x0

    .line 84
    .local v8, "visualId":I
    :goto_40
    invoke-virtual {v7, v2, v3, v4, v5}, Lcom/winlator/xserver/Drawable;->getImage(SSSS)Ljava/nio/ByteBuffer;

    move-result-object v9

    .line 85
    .local v9, "data":Ljava/nio/ByteBuffer;
    invoke-virtual {v9}, Ljava/nio/Buffer;->limit()I

    move-result v10

    .line 87
    .local v10, "length":I
    invoke-virtual {p2}, Lcom/winlator/xconnector/XOutputStream;->lock()Lcom/winlator/xconnector/XStreamLock;

    move-result-object v11

    .line 88
    .local v11, "lock":Lcom/winlator/xconnector/XStreamLock;
    const/4 v12, 0x1

    :try_start_4d
    invoke-virtual {p2, v12}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 89
    iget-object v12, v7, Lcom/winlator/xserver/Drawable;->visual:Lcom/winlator/xserver/Visual;

    iget-byte v12, v12, Lcom/winlator/xserver/Visual;->depth:B

    invoke-virtual {p2, v12}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 90
    invoke-virtual {p0}, Lcom/winlator/xserver/XClient;->getSequenceNumber()S

    move-result v12

    invoke-virtual {p2, v12}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 91
    add-int/lit8 v12, v10, 0x3

    div-int/2addr v12, v6

    invoke-virtual {p2, v12}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 92
    invoke-virtual {p2, v8}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 93
    const/16 v6, 0x14

    invoke-virtual {p2, v6}, Lcom/winlator/xconnector/XOutputStream;->writePad(I)V

    .line 94
    invoke-virtual {p2, v9}, Lcom/winlator/xconnector/XOutputStream;->write(Ljava/nio/ByteBuffer;)V

    .line 95
    neg-int v6, v10

    and-int/lit8 v6, v6, 0x3

    if-lez v6, :cond_7d

    neg-int v6, v10

    and-int/lit8 v6, v6, 0x3

    invoke-virtual {p2, v6}, Lcom/winlator/xconnector/XOutputStream;->writePad(I)V
    :try_end_7a
    .catchall {:try_start_4d .. :try_end_7a} :catchall_7b

    goto :goto_7d

    .line 87
    :catchall_7b
    move-exception v6

    goto :goto_83

    .line 96
    :cond_7d
    :goto_7d
    if-eqz v11, :cond_82

    invoke-interface {v11}, Lcom/winlator/xconnector/XStreamLock;->close()V

    .line 97
    .end local v11    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_82
    return-void

    .line 87
    .restart local v11    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :goto_83
    if-eqz v11, :cond_8d

    :try_start_85
    invoke-interface {v11}, Lcom/winlator/xconnector/XStreamLock;->close()V
    :try_end_88
    .catchall {:try_start_85 .. :try_end_88} :catchall_89

    goto :goto_8d

    :catchall_89
    move-exception v12

    invoke-virtual {v6, v12}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8d
    :goto_8d
    throw v6

    .line 82
    .end local v8    # "visualId":I
    .end local v9    # "data":Ljava/nio/ByteBuffer;
    .end local v10    # "length":I
    .end local v11    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_8e
    new-instance v6, Lcom/winlator/xserver/errors/BadDrawable;

    invoke-direct {v6, v1}, Lcom/winlator/xserver/errors/BadDrawable;-><init>(I)V

    throw v6

    .line 79
    .end local v7    # "drawable":Lcom/winlator/xserver/Drawable;
    :cond_94
    new-instance v6, Ljava/lang/UnsupportedOperationException;

    const-string v7, "Only Z_PIXMAP is supported."

    invoke-direct {v6, v7}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v6
.end method

.method public static polyFillRectangle(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 19
    .param p0, "client"    # Lcom/winlator/xserver/XClient;
    .param p1, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p2, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 178
    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v1

    .line 179
    .local v1, "drawableId":I
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v2

    .line 181
    .local v2, "gcId":I
    iget-object v3, v0, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v3, v3, Lcom/winlator/xserver/XServer;->drawableManager:Lcom/winlator/xserver/DrawableManager;

    invoke-virtual {v3, v1}, Lcom/winlator/xserver/DrawableManager;->getDrawable(I)Lcom/winlator/xserver/Drawable;

    move-result-object v3

    .line 182
    .local v3, "drawable":Lcom/winlator/xserver/Drawable;
    if-eqz v3, :cond_4c

    .line 183
    iget-object v4, v0, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v4, v4, Lcom/winlator/xserver/XServer;->graphicsContextManager:Lcom/winlator/xserver/GraphicsContextManager;

    invoke-virtual {v4, v2}, Lcom/winlator/xserver/GraphicsContextManager;->getGraphicsContext(I)Lcom/winlator/xserver/GraphicsContext;

    move-result-object v10

    .line 184
    .local v10, "graphicsContext":Lcom/winlator/xserver/GraphicsContext;
    if-eqz v10, :cond_46

    .line 185
    invoke-virtual/range {p0 .. p0}, Lcom/winlator/xserver/XClient;->getRemainingRequestLength()I

    move-result v4

    move v11, v4

    .line 187
    .local v11, "length":I
    :goto_23
    if-eqz v11, :cond_45

    .line 188
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v12

    .line 189
    .local v12, "x":S
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v13

    .line 190
    .local v13, "y":S
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v14

    .line 191
    .local v14, "width":S
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v15

    .line 192
    .local v15, "height":S
    invoke-virtual {v10}, Lcom/winlator/xserver/GraphicsContext;->getBackground()I

    move-result v9

    move-object v4, v3

    move v5, v12

    move v6, v13

    move v7, v14

    move v8, v15

    invoke-virtual/range {v4 .. v9}, Lcom/winlator/xserver/Drawable;->fillRect(IIIII)V

    .line 193
    nop

    .end local v12    # "x":S
    .end local v13    # "y":S
    .end local v14    # "width":S
    .end local v15    # "height":S
    add-int/lit8 v11, v11, -0x8

    .line 194
    goto :goto_23

    .line 195
    :cond_45
    return-void

    .line 184
    .end local v11    # "length":I
    :cond_46
    new-instance v4, Lcom/winlator/xserver/errors/BadGraphicsContext;

    invoke-direct {v4, v2}, Lcom/winlator/xserver/errors/BadGraphicsContext;-><init>(I)V

    throw v4

    .line 182
    .end local v10    # "graphicsContext":Lcom/winlator/xserver/GraphicsContext;
    :cond_4c
    new-instance v4, Lcom/winlator/xserver/errors/BadDrawable;

    invoke-direct {v4, v1}, Lcom/winlator/xserver/errors/BadDrawable;-><init>(I)V

    throw v4
.end method

.method public static polyLine(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 13
    .param p0, "client"    # Lcom/winlator/xserver/XClient;
    .param p1, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p2, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 154
    invoke-static {}, Lcom/winlator/xserver/requests/DrawRequests$CoordinateMode;->values()[Lcom/winlator/xserver/requests/DrawRequests$CoordinateMode;

    move-result-object v0

    invoke-virtual {p0}, Lcom/winlator/xserver/XClient;->getRequestData()B

    move-result v1

    aget-object v0, v0, v1

    .line 155
    .local v0, "coordinateMode":Lcom/winlator/xserver/requests/DrawRequests$CoordinateMode;
    invoke-virtual {p1}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v1

    .line 156
    .local v1, "drawableId":I
    invoke-virtual {p1}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v2

    .line 158
    .local v2, "gcId":I
    iget-object v3, p0, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v3, v3, Lcom/winlator/xserver/XServer;->drawableManager:Lcom/winlator/xserver/DrawableManager;

    invoke-virtual {v3, v1}, Lcom/winlator/xserver/DrawableManager;->getDrawable(I)Lcom/winlator/xserver/Drawable;

    move-result-object v3

    .line 159
    .local v3, "drawable":Lcom/winlator/xserver/Drawable;
    if-eqz v3, :cond_60

    .line 160
    iget-object v4, p0, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v4, v4, Lcom/winlator/xserver/XServer;->graphicsContextManager:Lcom/winlator/xserver/GraphicsContextManager;

    invoke-virtual {v4, v2}, Lcom/winlator/xserver/GraphicsContextManager;->getGraphicsContext(I)Lcom/winlator/xserver/GraphicsContext;

    move-result-object v4

    .line 161
    .local v4, "graphicsContext":Lcom/winlator/xserver/GraphicsContext;
    if-eqz v4, :cond_5a

    .line 162
    invoke-virtual {p0}, Lcom/winlator/xserver/XClient;->getRemainingRequestLength()I

    move-result v5

    .line 164
    .local v5, "length":I
    div-int/lit8 v6, v5, 0x2

    new-array v6, v6, [S

    .line 165
    .local v6, "points":[S
    const/4 v7, 0x0

    .line 166
    .local v7, "i":I
    :goto_2f
    if-eqz v5, :cond_44

    .line 167
    add-int/lit8 v8, v7, 0x1

    .end local v7    # "i":I
    .local v8, "i":I
    invoke-virtual {p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v9

    aput-short v9, v6, v7

    .line 168
    add-int/lit8 v7, v8, 0x1

    .end local v8    # "i":I
    .restart local v7    # "i":I
    invoke-virtual {p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v9

    aput-short v9, v6, v8

    .line 169
    add-int/lit8 v5, v5, -0x4

    goto :goto_2f

    .line 172
    :cond_44
    sget-object v8, Lcom/winlator/xserver/requests/DrawRequests$CoordinateMode;->ORIGIN:Lcom/winlator/xserver/requests/DrawRequests$CoordinateMode;

    if-ne v0, v8, :cond_59

    invoke-virtual {v4}, Lcom/winlator/xserver/GraphicsContext;->getLineWidth()I

    move-result v8

    if-lez v8, :cond_59

    .line 173
    invoke-virtual {v4}, Lcom/winlator/xserver/GraphicsContext;->getForeground()I

    move-result v8

    invoke-virtual {v4}, Lcom/winlator/xserver/GraphicsContext;->getLineWidth()I

    move-result v9

    invoke-virtual {v3, v8, v9, v6}, Lcom/winlator/xserver/Drawable;->drawLines(II[S)V

    .line 175
    :cond_59
    return-void

    .line 161
    .end local v5    # "length":I
    .end local v6    # "points":[S
    .end local v7    # "i":I
    :cond_5a
    new-instance v5, Lcom/winlator/xserver/errors/BadGraphicsContext;

    invoke-direct {v5, v2}, Lcom/winlator/xserver/errors/BadGraphicsContext;-><init>(I)V

    throw v5

    .line 159
    .end local v4    # "graphicsContext":Lcom/winlator/xserver/GraphicsContext;
    :cond_60
    new-instance v4, Lcom/winlator/xserver/errors/BadDrawable;

    invoke-direct {v4, v1}, Lcom/winlator/xserver/errors/BadDrawable;-><init>(I)V

    throw v4
.end method

.method public static putImage(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 28
    .param p0, "client"    # Lcom/winlator/xserver/XClient;
    .param p1, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p2, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 27
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {}, Lcom/winlator/xserver/requests/DrawRequests$Format;->values()[Lcom/winlator/xserver/requests/DrawRequests$Format;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lcom/winlator/xserver/XClient;->getRequestData()B

    move-result v3

    aget-object v2, v2, v3

    .line 28
    .local v2, "format":Lcom/winlator/xserver/requests/DrawRequests$Format;
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v3

    .line 29
    .local v3, "drawableId":I
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v4

    .line 30
    .local v4, "gcId":I
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v16

    .line 31
    .local v16, "width":S
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v17

    .line 32
    .local v17, "height":S
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v18

    .line 33
    .local v18, "dstX":S
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v19

    .line 34
    .local v19, "dstY":S
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readByte()B

    move-result v20

    .line 35
    .local v20, "leftPad":B
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/xconnector/XInputStream;->readByte()B

    move-result v15

    .line 36
    .local v15, "depth":B
    const/4 v5, 0x2

    invoke-virtual {v1, v5}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 37
    invoke-virtual/range {p0 .. p0}, Lcom/winlator/xserver/XClient;->getRemainingRequestLength()I

    move-result v14

    .line 38
    .local v14, "length":I
    invoke-virtual {v1, v14}, Lcom/winlator/xconnector/XInputStream;->readByteBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v21

    .line 40
    .local v21, "data":Ljava/nio/ByteBuffer;
    iget-object v5, v0, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v5, v5, Lcom/winlator/xserver/XServer;->drawableManager:Lcom/winlator/xserver/DrawableManager;

    invoke-virtual {v5, v3}, Lcom/winlator/xserver/DrawableManager;->getDrawable(I)Lcom/winlator/xserver/Drawable;

    move-result-object v13

    .line 41
    .local v13, "drawable":Lcom/winlator/xserver/Drawable;
    if-eqz v13, :cond_e3

    .line 43
    iget-object v5, v0, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v5, v5, Lcom/winlator/xserver/XServer;->graphicsContextManager:Lcom/winlator/xserver/GraphicsContextManager;

    invoke-virtual {v5, v4}, Lcom/winlator/xserver/GraphicsContextManager;->getGraphicsContext(I)Lcom/winlator/xserver/GraphicsContext;

    move-result-object v22

    .line 44
    .local v22, "graphicsContext":Lcom/winlator/xserver/GraphicsContext;
    if-eqz v22, :cond_dd

    .line 46
    invoke-virtual/range {v22 .. v22}, Lcom/winlator/xserver/GraphicsContext;->getFunction()Lcom/winlator/xserver/GraphicsContext$Function;

    move-result-object v5

    sget-object v6, Lcom/winlator/xserver/GraphicsContext$Function;->COPY:Lcom/winlator/xserver/GraphicsContext$Function;

    if-eq v5, v6, :cond_5a

    sget-object v5, Lcom/winlator/xserver/requests/DrawRequests$Format;->Z_PIXMAP:Lcom/winlator/xserver/requests/DrawRequests$Format;

    if-ne v2, v5, :cond_5b

    :cond_5a
    goto :goto_63

    .line 47
    :cond_5b
    new-instance v5, Ljava/lang/UnsupportedOperationException;

    const-string v6, "GC Function other than COPY is not supported."

    invoke-direct {v5, v6}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 50
    :goto_63
    sget-object v5, Lcom/winlator/xserver/requests/DrawRequests$1;->$SwitchMap$com$winlator$xserver$requests$DrawRequests$Format:[I

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v6

    aget v5, v5, v6

    packed-switch v5, :pswitch_data_ea

    move-object/from16 v23, v13

    move/from16 v24, v14

    move v0, v15

    goto/16 :goto_ce

    .line 62
    :pswitch_75
    if-nez v20, :cond_92

    .line 63
    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v5, v13

    move/from16 v8, v18

    move/from16 v9, v19

    move/from16 v10, v16

    move/from16 v11, v17

    move v12, v15

    move-object/from16 v23, v13

    .end local v13    # "drawable":Lcom/winlator/xserver/Drawable;
    .local v23, "drawable":Lcom/winlator/xserver/Drawable;
    move-object/from16 v13, v21

    move/from16 v24, v14

    .end local v14    # "length":I
    .local v24, "length":I
    move/from16 v14, v16

    move v0, v15

    .end local v15    # "depth":B
    .local v0, "depth":B
    move/from16 v15, v17

    invoke-virtual/range {v5 .. v15}, Lcom/winlator/xserver/Drawable;->drawImage(SSSSSSBLjava/nio/ByteBuffer;SS)V

    goto :goto_ce

    .line 65
    .end local v0    # "depth":B
    .end local v23    # "drawable":Lcom/winlator/xserver/Drawable;
    .end local v24    # "length":I
    .restart local v13    # "drawable":Lcom/winlator/xserver/Drawable;
    .restart local v14    # "length":I
    .restart local v15    # "depth":B
    :cond_92
    new-instance v5, Lcom/winlator/xserver/errors/BadMatch;

    invoke-direct {v5}, Lcom/winlator/xserver/errors/BadMatch;-><init>()V

    throw v5

    .line 59
    :pswitch_98
    move-object/from16 v23, v13

    move/from16 v24, v14

    move v0, v15

    .end local v13    # "drawable":Lcom/winlator/xserver/Drawable;
    .end local v14    # "length":I
    .end local v15    # "depth":B
    .restart local v0    # "depth":B
    .restart local v23    # "drawable":Lcom/winlator/xserver/Drawable;
    .restart local v24    # "length":I
    move-object/from16 v15, v23

    .end local v23    # "drawable":Lcom/winlator/xserver/Drawable;
    .local v15, "drawable":Lcom/winlator/xserver/Drawable;
    iget-object v5, v15, Lcom/winlator/xserver/Drawable;->visual:Lcom/winlator/xserver/Visual;

    iget-byte v5, v5, Lcom/winlator/xserver/Visual;->depth:B

    if-ne v5, v0, :cond_a8

    move-object/from16 v23, v15

    goto :goto_ce

    :cond_a8
    new-instance v5, Lcom/winlator/xserver/errors/BadMatch;

    invoke-direct {v5}, Lcom/winlator/xserver/errors/BadMatch;-><init>()V

    throw v5

    .line 52
    .end local v0    # "depth":B
    .end local v24    # "length":I
    .restart local v13    # "drawable":Lcom/winlator/xserver/Drawable;
    .restart local v14    # "length":I
    .local v15, "depth":B
    :pswitch_ae
    move/from16 v24, v14

    move v0, v15

    move-object v15, v13

    .end local v13    # "drawable":Lcom/winlator/xserver/Drawable;
    .end local v14    # "length":I
    .restart local v0    # "depth":B
    .local v15, "drawable":Lcom/winlator/xserver/Drawable;
    .restart local v24    # "length":I
    if-nez v20, :cond_d5

    .line 53
    const/4 v5, 0x1

    if-ne v0, v5, :cond_cf

    .line 54
    const/4 v7, 0x0

    const/4 v12, 0x1

    const/4 v6, 0x0

    move-object v5, v15

    move/from16 v8, v18

    move/from16 v9, v19

    move/from16 v10, v16

    move/from16 v11, v17

    move-object/from16 v13, v21

    move/from16 v14, v16

    move-object/from16 v23, v15

    .end local v15    # "drawable":Lcom/winlator/xserver/Drawable;
    .restart local v23    # "drawable":Lcom/winlator/xserver/Drawable;
    move/from16 v15, v17

    invoke-virtual/range {v5 .. v15}, Lcom/winlator/xserver/Drawable;->drawImage(SSSSSSBLjava/nio/ByteBuffer;SS)V

    .line 68
    :goto_ce
    return-void

    .line 56
    .end local v23    # "drawable":Lcom/winlator/xserver/Drawable;
    .restart local v15    # "drawable":Lcom/winlator/xserver/Drawable;
    :cond_cf
    new-instance v5, Lcom/winlator/xserver/errors/BadMatch;

    invoke-direct {v5}, Lcom/winlator/xserver/errors/BadMatch;-><init>()V

    throw v5

    .line 52
    :cond_d5
    new-instance v5, Ljava/lang/UnsupportedOperationException;

    const-string v6, "PutImage.leftPad cannot be != 0."

    invoke-direct {v5, v6}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 44
    .end local v0    # "depth":B
    .end local v24    # "length":I
    .restart local v13    # "drawable":Lcom/winlator/xserver/Drawable;
    .restart local v14    # "length":I
    .local v15, "depth":B
    :cond_dd
    new-instance v5, Lcom/winlator/xserver/errors/BadGraphicsContext;

    invoke-direct {v5, v4}, Lcom/winlator/xserver/errors/BadGraphicsContext;-><init>(I)V

    throw v5

    .line 41
    .end local v22    # "graphicsContext":Lcom/winlator/xserver/GraphicsContext;
    :cond_e3
    new-instance v5, Lcom/winlator/xserver/errors/BadDrawable;

    invoke-direct {v5, v3}, Lcom/winlator/xserver/errors/BadDrawable;-><init>(I)V

    throw v5

    nop

    :pswitch_data_ea
    .packed-switch 0x1
        :pswitch_ae
        :pswitch_98
        :pswitch_75
    .end packed-switch
.end method
