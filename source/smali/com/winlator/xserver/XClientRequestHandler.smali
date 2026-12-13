.class public Lcom/winlator/xserver/XClientRequestHandler;
.super Ljava/lang/Object;
.source "XClientRequestHandler.java"

# interfaces
.implements Lcom/winlator/xconnector/RequestHandler;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private handleAuthRequest(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)Z
    .registers 10
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 120
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->available()I

    move-result v0

    const/16 v1, 0xc

    if-ge v0, v1, :cond_a

    const/4 v0, 0x0

    return v0

    .line 121
    :cond_a
    const/4 v0, 0x2

    invoke-virtual {p2, v0}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 123
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v1

    .line 124
    .local v1, "majorVersion":S
    const/16 v2, 0xb

    if-ne v1, v2, :cond_4f

    .line 126
    invoke-virtual {p2, v0}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 127
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v2

    .line 128
    .local v2, "nameLength":S
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v3

    .line 129
    .local v3, "dataLength":S
    invoke-virtual {p2, v0}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 131
    if-lez v2, :cond_29

    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XInputStream;->readString8(I)Ljava/lang/String;

    .line 132
    :cond_29
    if-lez v3, :cond_2e

    invoke-virtual {p2, v3}, Lcom/winlator/xconnector/XInputStream;->readString8(I)Ljava/lang/String;

    .line 134
    :cond_2e
    iget-object v0, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    invoke-virtual {v0, v4}, Lcom/winlator/xserver/XServer;->lock(Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v0

    .line 135
    .local v0, "lock":Lcom/winlator/xserver/XLock;
    :try_start_36
    invoke-direct {p0, p1, p3}, Lcom/winlator/xserver/XClientRequestHandler;->sendServerInformation(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_43

    .line 136
    if-eqz v0, :cond_3e

    invoke-interface {v0}, Lcom/winlator/xserver/XLock;->close()V

    .line 138
    .end local v0    # "lock":Lcom/winlator/xserver/XLock;
    :cond_3e
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/winlator/xserver/XClient;->setAuthenticated(Z)V

    .line 139
    return v0

    .line 134
    .restart local v0    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_43
    move-exception v4

    if-eqz v0, :cond_4e

    :try_start_46
    invoke-interface {v0}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_49
    .catchall {:try_start_46 .. :try_end_49} :catchall_4a

    goto :goto_4e

    :catchall_4a
    move-exception v5

    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4e
    :goto_4e
    throw v4

    .line 124
    .end local v0    # "lock":Lcom/winlator/xserver/XLock;
    .end local v2    # "nameLength":S
    .end local v3    # "dataLength":S
    :cond_4f
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unsupported major X protocol version "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private handleNormalRequest(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)Z
    .registers 12
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 143
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->available()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x4

    if-ge v0, v2, :cond_9

    return v1

    .line 144
    :cond_9
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readByte()B

    move-result v0

    .line 145
    .local v0, "opcode":B
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readByte()B

    move-result v3

    .line 147
    .local v3, "requestData":B
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readUnsignedShort()I

    move-result v4

    .line 148
    .local v4, "requestLength":I
    if-eqz v4, :cond_1b

    .line 149
    mul-int/lit8 v5, v4, 0x4

    sub-int/2addr v5, v2

    .end local v4    # "requestLength":I
    .local v5, "requestLength":I
    goto :goto_29

    .line 151
    .end local v5    # "requestLength":I
    .restart local v4    # "requestLength":I
    :cond_1b
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->available()I

    move-result v5

    if-ge v5, v2, :cond_22

    .line 152
    return v1

    .line 154
    :cond_22
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v5

    mul-int/2addr v5, v2

    add-int/lit8 v5, v5, -0x8

    .line 155
    .end local v4    # "requestLength":I
    .restart local v5    # "requestLength":I
    :goto_29
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->available()I

    move-result v2

    if-ge v2, v5, :cond_30

    return v1

    .line 157
    :cond_30
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->generateSequenceNumber()V

    .line 158
    invoke-virtual {p1, v3}, Lcom/winlator/xserver/XClient;->setRequestData(B)V

    .line 159
    invoke-virtual {p1, v5}, Lcom/winlator/xserver/XClient;->setRequestLength(I)V

    .line 162
    if-gez v0, :cond_4c

    .line 163
    :try_start_3b
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    invoke-virtual {v1, v0}, Lcom/winlator/xserver/XServer;->getExtension(B)Lcom/winlator/xserver/extensions/Extension;

    move-result-object v1

    .line 164
    .local v1, "extension":Lcom/winlator/xserver/extensions/Extension;
    if-eqz v1, :cond_4a

    invoke-virtual {v1, p1, p2, p3}, Lcom/winlator/xserver/extensions/Extension;->handleRequest(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V

    goto :goto_4a

    .line 425
    .end local v1    # "extension":Lcom/winlator/xserver/extensions/Extension;
    :catch_47
    move-exception v1

    goto/16 :goto_626

    .line 165
    :cond_4a
    :goto_4a
    goto/16 :goto_618

    .line 167
    :cond_4c
    sparse-switch v0, :sswitch_data_630

    .line 421
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unsupported opcode "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "."

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v1

    .line 418
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_6b
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->skipRequest()V

    .line 419
    goto/16 :goto_618

    .line 415
    :sswitch_70
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/KeyboardRequests;->getModifierMapping(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V

    .line 416
    goto/16 :goto_618

    .line 412
    :sswitch_75
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/CursorRequests;->getPointerMapping(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V

    .line 413
    goto/16 :goto_618

    .line 409
    :sswitch_7a
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->skipRequest()V

    .line 410
    goto/16 :goto_618

    .line 406
    :sswitch_7f
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/WindowRequests;->getScreenSaver(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V

    .line 407
    goto/16 :goto_618

    .line 403
    :sswitch_84
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->skipRequest()V

    .line 404
    goto/16 :goto_618

    .line 400
    :sswitch_89
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->skipRequest()V

    .line 401
    goto/16 :goto_618

    .line 395
    :sswitch_8e
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->INPUT_DEVICE:Lcom/winlator/xserver/XServer$Lockable;

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock(Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_96
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_3b .. :try_end_96} :catch_47

    .line 396
    .local v1, "lock":Lcom/winlator/xserver/XLock;
    :try_start_96
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/KeyboardRequests;->getKeyboardMapping(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_99
    .catchall {:try_start_96 .. :try_end_99} :catchall_a0

    .line 397
    if-eqz v1, :cond_9e

    :try_start_9b
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_9e
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_9b .. :try_end_9e} :catch_47

    .line 398
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_9e
    goto/16 :goto_618

    .line 395
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_a0
    move-exception v2

    if-eqz v1, :cond_ab

    :try_start_a3
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_a6
    .catchall {:try_start_a3 .. :try_end_a6} :catchall_a7

    goto :goto_ab

    :catchall_a7
    move-exception v4

    :try_start_a8
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_ab
    :goto_ab
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 392
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_ad
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/ExtensionRequests;->queryExtension(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V

    .line 393
    goto/16 :goto_618

    .line 387
    :sswitch_b2
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->PIXMAP_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->DRAWABLE_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v6, Lcom/winlator/xserver/XServer$Lockable;->CURSOR_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4, v6}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_c2
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_a8 .. :try_end_c2} :catch_47

    .line 388
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_c2
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/CursorRequests;->freeCursor(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_c5
    .catchall {:try_start_c2 .. :try_end_c5} :catchall_cc

    .line 389
    if-eqz v1, :cond_ca

    :try_start_c7
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_ca
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_c7 .. :try_end_ca} :catch_47

    .line 390
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_ca
    goto/16 :goto_618

    .line 387
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_cc
    move-exception v2

    if-eqz v1, :cond_d7

    :try_start_cf
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_d2
    .catchall {:try_start_cf .. :try_end_d2} :catchall_d3

    goto :goto_d7

    :catchall_d3
    move-exception v4

    :try_start_d4
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_d7
    :goto_d7
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 384
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_d9
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->skipRequest()V

    .line 385
    goto/16 :goto_618

    .line 379
    :sswitch_de
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->PIXMAP_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->DRAWABLE_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v6, Lcom/winlator/xserver/XServer$Lockable;->CURSOR_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4, v6}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_ee
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_d4 .. :try_end_ee} :catch_47

    .line 380
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_ee
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/CursorRequests;->createCursor(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_f1
    .catchall {:try_start_ee .. :try_end_f1} :catchall_f8

    .line 381
    if-eqz v1, :cond_f6

    :try_start_f3
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_f6
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_f3 .. :try_end_f6} :catch_47

    .line 382
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_f6
    goto/16 :goto_618

    .line 379
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_f8
    move-exception v2

    if-eqz v1, :cond_103

    :try_start_fb
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_fe
    .catchall {:try_start_fb .. :try_end_fe} :catchall_ff

    goto :goto_103

    :catchall_ff
    move-exception v4

    :try_start_100
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_103
    :goto_103
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 376
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_105
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->skipRequest()V

    .line 377
    goto/16 :goto_618

    .line 373
    :sswitch_10a
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->skipRequest()V

    .line 374
    goto/16 :goto_618

    .line 368
    :sswitch_10f
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->PIXMAP_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->DRAWABLE_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_11d
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_100 .. :try_end_11d} :catch_47

    .line 369
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_11d
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/DrawRequests;->getImage(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_120
    .catchall {:try_start_11d .. :try_end_120} :catchall_127

    .line 370
    if-eqz v1, :cond_125

    :try_start_122
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_125
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_122 .. :try_end_125} :catch_47

    .line 371
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_125
    goto/16 :goto_618

    .line 368
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_127
    move-exception v2

    if-eqz v1, :cond_132

    :try_start_12a
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_12d
    .catchall {:try_start_12a .. :try_end_12d} :catchall_12e

    goto :goto_132

    :catchall_12e
    move-exception v4

    :try_start_12f
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_132
    :goto_132
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 363
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_134
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->DRAWABLE_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->GRAPHIC_CONTEXT_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_142
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_12f .. :try_end_142} :catch_47

    .line 364
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_142
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/DrawRequests;->putImage(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_145
    .catchall {:try_start_142 .. :try_end_145} :catchall_14c

    .line 365
    if-eqz v1, :cond_14a

    :try_start_147
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_14a
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_147 .. :try_end_14a} :catch_47

    .line 366
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_14a
    goto/16 :goto_618

    .line 363
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_14c
    move-exception v2

    if-eqz v1, :cond_157

    :try_start_14f
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_152
    .catchall {:try_start_14f .. :try_end_152} :catchall_153

    goto :goto_157

    :catchall_153
    move-exception v4

    :try_start_154
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_157
    :goto_157
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 358
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_159
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->DRAWABLE_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->GRAPHIC_CONTEXT_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_167
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_154 .. :try_end_167} :catch_47

    .line 359
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_167
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/DrawRequests;->polyFillRectangle(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_16a
    .catchall {:try_start_167 .. :try_end_16a} :catchall_171

    .line 360
    if-eqz v1, :cond_16f

    :try_start_16c
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_16f
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_16c .. :try_end_16f} :catch_47

    .line 361
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_16f
    goto/16 :goto_618

    .line 358
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_171
    move-exception v2

    if-eqz v1, :cond_17c

    :try_start_174
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_177
    .catchall {:try_start_174 .. :try_end_177} :catchall_178

    goto :goto_17c

    :catchall_178
    move-exception v4

    :try_start_179
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_17c
    :goto_17c
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 355
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_17e
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->skipRequest()V

    .line 356
    goto/16 :goto_618

    .line 352
    :sswitch_183
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->skipRequest()V

    .line 353
    goto/16 :goto_618

    .line 347
    :sswitch_188
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->DRAWABLE_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->GRAPHIC_CONTEXT_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_196
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_179 .. :try_end_196} :catch_47

    .line 348
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_196
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/DrawRequests;->polyLine(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_199
    .catchall {:try_start_196 .. :try_end_199} :catchall_1a0

    .line 349
    if-eqz v1, :cond_19e

    :try_start_19b
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_19e
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_19b .. :try_end_19e} :catch_47

    .line 350
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_19e
    goto/16 :goto_618

    .line 347
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_1a0
    move-exception v2

    if-eqz v1, :cond_1ab

    :try_start_1a3
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_1a6
    .catchall {:try_start_1a3 .. :try_end_1a6} :catchall_1a7

    goto :goto_1ab

    :catchall_1a7
    move-exception v4

    :try_start_1a8
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1ab
    :goto_1ab
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 342
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_1ad
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->DRAWABLE_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->GRAPHIC_CONTEXT_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_1bb
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_1a8 .. :try_end_1bb} :catch_47

    .line 343
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_1bb
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/DrawRequests;->copyArea(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_1be
    .catchall {:try_start_1bb .. :try_end_1be} :catchall_1c5

    .line 344
    if-eqz v1, :cond_1c3

    :try_start_1c0
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_1c3
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_1c0 .. :try_end_1c3} :catch_47

    .line 345
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_1c3
    goto/16 :goto_618

    .line 342
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_1c5
    move-exception v2

    if-eqz v1, :cond_1d0

    :try_start_1c8
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_1cb
    .catchall {:try_start_1c8 .. :try_end_1cb} :catchall_1cc

    goto :goto_1d0

    :catchall_1cc
    move-exception v4

    :try_start_1cd
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1d0
    :goto_1d0
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 337
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_1d2
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->DRAWABLE_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_1e0
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_1cd .. :try_end_1e0} :catch_47

    .line 338
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_1e0
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/DrawRequests;->clearArea(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_1e3
    .catchall {:try_start_1e0 .. :try_end_1e3} :catchall_1ea

    .line 339
    if-eqz v1, :cond_1e8

    :try_start_1e5
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_1e8
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_1e5 .. :try_end_1e8} :catch_47

    .line 340
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_1e8
    goto/16 :goto_618

    .line 337
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_1ea
    move-exception v2

    if-eqz v1, :cond_1f5

    :try_start_1ed
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_1f0
    .catchall {:try_start_1ed .. :try_end_1f0} :catchall_1f1

    goto :goto_1f5

    :catchall_1f1
    move-exception v4

    :try_start_1f2
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1f5
    :goto_1f5
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 332
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_1f7
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->GRAPHIC_CONTEXT_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock(Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_1ff
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_1f2 .. :try_end_1ff} :catch_47

    .line 333
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_1ff
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/GraphicsContextRequests;->freeGC(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_202
    .catchall {:try_start_1ff .. :try_end_202} :catchall_209

    .line 334
    if-eqz v1, :cond_207

    :try_start_204
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_207
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_204 .. :try_end_207} :catch_47

    .line 335
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_207
    goto/16 :goto_618

    .line 332
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_209
    move-exception v2

    if-eqz v1, :cond_214

    :try_start_20c
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_20f
    .catchall {:try_start_20c .. :try_end_20f} :catchall_210

    goto :goto_214

    :catchall_210
    move-exception v4

    :try_start_211
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_214
    :goto_214
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 329
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_216
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->skipRequest()V

    .line 330
    goto/16 :goto_618

    .line 326
    :sswitch_21b
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->skipRequest()V

    .line 327
    goto/16 :goto_618

    .line 321
    :sswitch_220
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->PIXMAP_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->DRAWABLE_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v6, Lcom/winlator/xserver/XServer$Lockable;->GRAPHIC_CONTEXT_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4, v6}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_230
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_211 .. :try_end_230} :catch_47

    .line 322
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_230
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/GraphicsContextRequests;->changeGC(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_233
    .catchall {:try_start_230 .. :try_end_233} :catchall_23a

    .line 323
    if-eqz v1, :cond_238

    :try_start_235
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_238
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_235 .. :try_end_238} :catch_47

    .line 324
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_238
    goto/16 :goto_618

    .line 321
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_23a
    move-exception v2

    if-eqz v1, :cond_245

    :try_start_23d
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_240
    .catchall {:try_start_23d .. :try_end_240} :catchall_241

    goto :goto_245

    :catchall_241
    move-exception v4

    :try_start_242
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_245
    :goto_245
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 316
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_247
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->PIXMAP_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->DRAWABLE_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v6, Lcom/winlator/xserver/XServer$Lockable;->GRAPHIC_CONTEXT_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4, v6}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_257
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_242 .. :try_end_257} :catch_47

    .line 317
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_257
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/GraphicsContextRequests;->createGC(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_25a
    .catchall {:try_start_257 .. :try_end_25a} :catchall_261

    .line 318
    if-eqz v1, :cond_25f

    :try_start_25c
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_25f
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_25c .. :try_end_25f} :catch_47

    .line 319
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_25f
    goto/16 :goto_618

    .line 316
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_261
    move-exception v2

    if-eqz v1, :cond_26c

    :try_start_264
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_267
    .catchall {:try_start_264 .. :try_end_267} :catchall_268

    goto :goto_26c

    :catchall_268
    move-exception v4

    :try_start_269
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_26c
    :goto_26c
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 311
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_26e
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->PIXMAP_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->DRAWABLE_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_27c
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_269 .. :try_end_27c} :catch_47

    .line 312
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_27c
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/PixmapRequests;->freePixmap(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_27f
    .catchall {:try_start_27c .. :try_end_27f} :catchall_286

    .line 313
    if-eqz v1, :cond_284

    :try_start_281
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_284
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_281 .. :try_end_284} :catch_47

    .line 314
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_284
    goto/16 :goto_618

    .line 311
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_286
    move-exception v2

    if-eqz v1, :cond_291

    :try_start_289
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_28c
    .catchall {:try_start_289 .. :try_end_28c} :catchall_28d

    goto :goto_291

    :catchall_28d
    move-exception v4

    :try_start_28e
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_291
    :goto_291
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 306
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_293
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->PIXMAP_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->DRAWABLE_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_2a1
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_28e .. :try_end_2a1} :catch_47

    .line 307
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_2a1
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/PixmapRequests;->createPixmap(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_2a4
    .catchall {:try_start_2a1 .. :try_end_2a4} :catchall_2ab

    .line 308
    if-eqz v1, :cond_2a9

    :try_start_2a6
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_2a9
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_2a6 .. :try_end_2a9} :catch_47

    .line 309
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_2a9
    goto/16 :goto_618

    .line 306
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_2ab
    move-exception v2

    if-eqz v1, :cond_2b6

    :try_start_2ae
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_2b1
    .catchall {:try_start_2ae .. :try_end_2b1} :catchall_2b2

    goto :goto_2b6

    :catchall_2b2
    move-exception v4

    :try_start_2b3
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2b6
    :goto_2b6
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 303
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_2b8
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/FontRequests;->listFonts(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V

    .line 304
    goto/16 :goto_618

    .line 300
    :sswitch_2bd
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/FontRequests;->openFont(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V

    .line 301
    goto/16 :goto_618

    .line 295
    :sswitch_2c2
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock(Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_2ca
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_2b3 .. :try_end_2ca} :catch_47

    .line 296
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_2ca
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/WindowRequests;->getInputFocus(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_2cd
    .catchall {:try_start_2ca .. :try_end_2cd} :catchall_2d4

    .line 297
    if-eqz v1, :cond_2d2

    :try_start_2cf
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_2d2
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_2cf .. :try_end_2d2} :catch_47

    .line 298
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_2d2
    goto/16 :goto_618

    .line 295
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_2d4
    move-exception v2

    if-eqz v1, :cond_2df

    :try_start_2d7
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_2da
    .catchall {:try_start_2d7 .. :try_end_2da} :catchall_2db

    goto :goto_2df

    :catchall_2db
    move-exception v4

    :try_start_2dc
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2df
    :goto_2df
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 290
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_2e1
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock(Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_2e9
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_2dc .. :try_end_2e9} :catch_47

    .line 291
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_2e9
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/WindowRequests;->setInputFocus(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_2ec
    .catchall {:try_start_2e9 .. :try_end_2ec} :catchall_2f3

    .line 292
    if-eqz v1, :cond_2f1

    :try_start_2ee
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_2f1
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_2ee .. :try_end_2f1} :catch_47

    .line 293
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_2f1
    goto/16 :goto_618

    .line 290
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_2f3
    move-exception v2

    if-eqz v1, :cond_2fe

    :try_start_2f6
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_2f9
    .catchall {:try_start_2f6 .. :try_end_2f9} :catchall_2fa

    goto :goto_2fe

    :catchall_2fa
    move-exception v4

    :try_start_2fb
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2fe
    :goto_2fe
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 285
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_300
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->INPUT_DEVICE:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_30e
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_2fb .. :try_end_30e} :catch_47

    .line 286
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_30e
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/WindowRequests;->warpPointer(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_311
    .catchall {:try_start_30e .. :try_end_311} :catchall_318

    .line 287
    if-eqz v1, :cond_316

    :try_start_313
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_316
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_313 .. :try_end_316} :catch_47

    .line 288
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_316
    goto/16 :goto_618

    .line 285
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_318
    move-exception v2

    if-eqz v1, :cond_323

    :try_start_31b
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_31e
    .catchall {:try_start_31b .. :try_end_31e} :catchall_31f

    goto :goto_323

    :catchall_31f
    move-exception v4

    :try_start_320
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_323
    :goto_323
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 280
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_325
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock(Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_32d
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_320 .. :try_end_32d} :catch_47

    .line 281
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_32d
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/WindowRequests;->translateCoordinates(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_330
    .catchall {:try_start_32d .. :try_end_330} :catchall_337

    .line 282
    if-eqz v1, :cond_335

    :try_start_332
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_335
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_332 .. :try_end_335} :catch_47

    .line 283
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_335
    goto/16 :goto_618

    .line 280
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_337
    move-exception v2

    if-eqz v1, :cond_342

    :try_start_33a
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_33d
    .catchall {:try_start_33a .. :try_end_33d} :catchall_33e

    goto :goto_342

    :catchall_33e
    move-exception v4

    :try_start_33f
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_342
    :goto_342
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 275
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_344
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->INPUT_DEVICE:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_352
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_33f .. :try_end_352} :catch_47

    .line 276
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_352
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/WindowRequests;->queryPointer(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_355
    .catchall {:try_start_352 .. :try_end_355} :catchall_35c

    .line 277
    if-eqz v1, :cond_35a

    :try_start_357
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_35a
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_357 .. :try_end_35a} :catch_47

    .line 278
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_35a
    goto/16 :goto_618

    .line 275
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_35c
    move-exception v2

    if-eqz v1, :cond_367

    :try_start_35f
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_362
    .catchall {:try_start_35f .. :try_end_362} :catchall_363

    goto :goto_367

    :catchall_363
    move-exception v4

    :try_start_364
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_367
    :goto_367
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 270
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_369
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->INPUT_DEVICE:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_377
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_364 .. :try_end_377} :catch_47

    .line 271
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_377
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/GrabRequests;->ungrabPointer(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_37a
    .catchall {:try_start_377 .. :try_end_37a} :catchall_381

    .line 272
    if-eqz v1, :cond_37f

    :try_start_37c
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_37f
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_37c .. :try_end_37f} :catch_47

    .line 273
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_37f
    goto/16 :goto_618

    .line 270
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_381
    move-exception v2

    if-eqz v1, :cond_38c

    :try_start_384
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_387
    .catchall {:try_start_384 .. :try_end_387} :catchall_388

    goto :goto_38c

    :catchall_388
    move-exception v4

    :try_start_389
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_38c
    :goto_38c
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 265
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_38e
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->INPUT_DEVICE:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v6, Lcom/winlator/xserver/XServer$Lockable;->CURSOR_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4, v6}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_39e
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_389 .. :try_end_39e} :catch_47

    .line 266
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_39e
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/GrabRequests;->grabPointer(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_3a1
    .catchall {:try_start_39e .. :try_end_3a1} :catchall_3a8

    .line 267
    if-eqz v1, :cond_3a6

    :try_start_3a3
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_3a6
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_3a3 .. :try_end_3a6} :catch_47

    .line 268
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_3a6
    goto/16 :goto_618

    .line 265
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_3a8
    move-exception v2

    if-eqz v1, :cond_3b3

    :try_start_3ab
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_3ae
    .catchall {:try_start_3ab .. :try_end_3ae} :catchall_3af

    goto :goto_3b3

    :catchall_3af
    move-exception v4

    :try_start_3b0
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3b3
    :goto_3b3
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 260
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_3b5
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    invoke-virtual {v1}, Lcom/winlator/xserver/XServer;->lockAll()Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_3bb
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_3b0 .. :try_end_3bb} :catch_47

    .line 261
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_3bb
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/WindowRequests;->sendEvent(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_3be
    .catchall {:try_start_3bb .. :try_end_3be} :catchall_3c5

    .line 262
    if-eqz v1, :cond_3c3

    :try_start_3c0
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_3c3
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_3c0 .. :try_end_3c3} :catch_47

    .line 263
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_3c3
    goto/16 :goto_618

    .line 260
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_3c5
    move-exception v2

    if-eqz v1, :cond_3d0

    :try_start_3c8
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_3cb
    .catchall {:try_start_3c8 .. :try_end_3cb} :catchall_3cc

    goto :goto_3d0

    :catchall_3cc
    move-exception v4

    :try_start_3cd
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3d0
    :goto_3d0
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 255
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_3d2
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock(Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_3da
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_3cd .. :try_end_3da} :catch_47

    .line 256
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_3da
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/SelectionRequests;->getSelectionOwner(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_3dd
    .catchall {:try_start_3da .. :try_end_3dd} :catchall_3e4

    .line 257
    if-eqz v1, :cond_3e2

    :try_start_3df
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_3e2
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_3df .. :try_end_3e2} :catch_47

    .line 258
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_3e2
    goto/16 :goto_618

    .line 255
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_3e4
    move-exception v2

    if-eqz v1, :cond_3ef

    :try_start_3e7
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_3ea
    .catchall {:try_start_3e7 .. :try_end_3ea} :catchall_3eb

    goto :goto_3ef

    :catchall_3eb
    move-exception v4

    :try_start_3ec
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3ef
    :goto_3ef
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 250
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_3f1
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock(Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_3f9
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_3ec .. :try_end_3f9} :catch_47

    .line 251
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_3f9
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/SelectionRequests;->setSelectionOwner(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_3fc
    .catchall {:try_start_3f9 .. :try_end_3fc} :catchall_403

    .line 252
    if-eqz v1, :cond_401

    :try_start_3fe
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_401
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_3fe .. :try_end_401} :catch_47

    .line 253
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_401
    goto/16 :goto_618

    .line 250
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_403
    move-exception v2

    if-eqz v1, :cond_40e

    :try_start_406
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_409
    .catchall {:try_start_406 .. :try_end_409} :catchall_40a

    goto :goto_40e

    :catchall_40a
    move-exception v4

    :try_start_40b
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_40e
    :goto_40e
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 245
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_410
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock(Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_418
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_40b .. :try_end_418} :catch_47

    .line 246
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_418
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/WindowRequests;->getProperty(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_41b
    .catchall {:try_start_418 .. :try_end_41b} :catchall_422

    .line 247
    if-eqz v1, :cond_420

    :try_start_41d
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_420
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_41d .. :try_end_420} :catch_47

    .line 248
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_420
    goto/16 :goto_618

    .line 245
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_422
    move-exception v2

    if-eqz v1, :cond_42d

    :try_start_425
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_428
    .catchall {:try_start_425 .. :try_end_428} :catchall_429

    goto :goto_42d

    :catchall_429
    move-exception v4

    :try_start_42a
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_42d
    :goto_42d
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 240
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_42f
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock(Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_437
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_42a .. :try_end_437} :catch_47

    .line 241
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_437
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/WindowRequests;->deleteProperty(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_43a
    .catchall {:try_start_437 .. :try_end_43a} :catchall_441

    .line 242
    if-eqz v1, :cond_43f

    :try_start_43c
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_43f
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_43c .. :try_end_43f} :catch_47

    .line 243
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_43f
    goto/16 :goto_618

    .line 240
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_441
    move-exception v2

    if-eqz v1, :cond_44c

    :try_start_444
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_447
    .catchall {:try_start_444 .. :try_end_447} :catchall_448

    goto :goto_44c

    :catchall_448
    move-exception v4

    :try_start_449
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_44c
    :goto_44c
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 235
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_44e
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock(Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_456
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_449 .. :try_end_456} :catch_47

    .line 236
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_456
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/WindowRequests;->changeProperty(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_459
    .catchall {:try_start_456 .. :try_end_459} :catchall_460

    .line 237
    if-eqz v1, :cond_45e

    :try_start_45b
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_45e
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_45b .. :try_end_45e} :catch_47

    .line 238
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_45e
    goto/16 :goto_618

    .line 235
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_460
    move-exception v2

    if-eqz v1, :cond_46b

    :try_start_463
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_466
    .catchall {:try_start_463 .. :try_end_466} :catchall_467

    goto :goto_46b

    :catchall_467
    move-exception v4

    :try_start_468
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_46b
    :goto_46b
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 232
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_46d
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/AtomRequests;->getAtomName(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V

    .line 233
    goto/16 :goto_618

    .line 229
    :sswitch_472
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/AtomRequests;->internAtom(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V

    .line 230
    goto/16 :goto_618

    .line 224
    :sswitch_477
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock(Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_47f
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_468 .. :try_end_47f} :catch_47

    .line 225
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_47f
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/WindowRequests;->queryTree(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_482
    .catchall {:try_start_47f .. :try_end_482} :catchall_489

    .line 226
    if-eqz v1, :cond_487

    :try_start_484
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_487
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_484 .. :try_end_487} :catch_47

    .line 227
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_487
    goto/16 :goto_618

    .line 224
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_489
    move-exception v2

    if-eqz v1, :cond_494

    :try_start_48c
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_48f
    .catchall {:try_start_48c .. :try_end_48f} :catchall_490

    goto :goto_494

    :catchall_490
    move-exception v4

    :try_start_491
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_494
    :goto_494
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 219
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_496
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->DRAWABLE_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_4a4
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_491 .. :try_end_4a4} :catch_47

    .line 220
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_4a4
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/WindowRequests;->getGeometry(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_4a7
    .catchall {:try_start_4a4 .. :try_end_4a7} :catchall_4ae

    .line 221
    if-eqz v1, :cond_4ac

    :try_start_4a9
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_4ac
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_4a9 .. :try_end_4ac} :catch_47

    .line 222
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_4ac
    goto/16 :goto_618

    .line 219
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_4ae
    move-exception v2

    if-eqz v1, :cond_4b9

    :try_start_4b1
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_4b4
    .catchall {:try_start_4b1 .. :try_end_4b4} :catchall_4b5

    goto :goto_4b9

    :catchall_4b5
    move-exception v4

    :try_start_4b6
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4b9
    :goto_4b9
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 214
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_4bb
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->INPUT_DEVICE:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_4c9
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_4b6 .. :try_end_4c9} :catch_47

    .line 215
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_4c9
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/WindowRequests;->configureWindow(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_4cc
    .catchall {:try_start_4c9 .. :try_end_4cc} :catchall_4d3

    .line 216
    if-eqz v1, :cond_4d1

    :try_start_4ce
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_4d1
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_4ce .. :try_end_4d1} :catch_47

    .line 217
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_4d1
    goto/16 :goto_618

    .line 214
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_4d3
    move-exception v2

    if-eqz v1, :cond_4de

    :try_start_4d6
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_4d9
    .catchall {:try_start_4d6 .. :try_end_4d9} :catchall_4da

    goto :goto_4de

    :catchall_4da
    move-exception v4

    :try_start_4db
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4de
    :goto_4de
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 209
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_4e0
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->INPUT_DEVICE:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_4ee
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_4db .. :try_end_4ee} :catch_47

    .line 210
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_4ee
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/WindowRequests;->unmapWindow(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_4f1
    .catchall {:try_start_4ee .. :try_end_4f1} :catchall_4f8

    .line 211
    if-eqz v1, :cond_4f6

    :try_start_4f3
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_4f6
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_4f3 .. :try_end_4f6} :catch_47

    .line 212
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_4f6
    goto/16 :goto_618

    .line 209
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_4f8
    move-exception v2

    if-eqz v1, :cond_503

    :try_start_4fb
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_4fe
    .catchall {:try_start_4fb .. :try_end_4fe} :catchall_4ff

    goto :goto_503

    :catchall_4ff
    move-exception v4

    :try_start_500
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_503
    :goto_503
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 204
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_505
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->INPUT_DEVICE:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_513
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_500 .. :try_end_513} :catch_47

    .line 205
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_513
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/WindowRequests;->mapSubWindows(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_516
    .catchall {:try_start_513 .. :try_end_516} :catchall_51d

    .line 206
    if-eqz v1, :cond_51b

    :try_start_518
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_51b
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_518 .. :try_end_51b} :catch_47

    .line 207
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_51b
    goto/16 :goto_618

    .line 204
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_51d
    move-exception v2

    if-eqz v1, :cond_528

    :try_start_520
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_523
    .catchall {:try_start_520 .. :try_end_523} :catchall_524

    goto :goto_528

    :catchall_524
    move-exception v4

    :try_start_525
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_528
    :goto_528
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 199
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_52a
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->INPUT_DEVICE:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_538
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_525 .. :try_end_538} :catch_47

    .line 200
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_538
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/WindowRequests;->mapWindow(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_53b
    .catchall {:try_start_538 .. :try_end_53b} :catchall_542

    .line 201
    if-eqz v1, :cond_540

    :try_start_53d
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_540
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_53d .. :try_end_540} :catch_47

    .line 202
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_540
    goto/16 :goto_618

    .line 199
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_542
    move-exception v2

    if-eqz v1, :cond_54d

    :try_start_545
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_548
    .catchall {:try_start_545 .. :try_end_548} :catchall_549

    goto :goto_54d

    :catchall_549
    move-exception v4

    :try_start_54a
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_54d
    :goto_54d
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 194
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_54f
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock(Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_557
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_54a .. :try_end_557} :catch_47

    .line 195
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_557
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/WindowRequests;->reparentWindow(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_55a
    .catchall {:try_start_557 .. :try_end_55a} :catchall_561

    .line 196
    if-eqz v1, :cond_55f

    :try_start_55c
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_55f
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_55c .. :try_end_55f} :catch_47

    .line 197
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_55f
    goto/16 :goto_618

    .line 194
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_561
    move-exception v2

    if-eqz v1, :cond_56c

    :try_start_564
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_567
    .catchall {:try_start_564 .. :try_end_567} :catchall_568

    goto :goto_56c

    :catchall_568
    move-exception v4

    :try_start_569
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_56c
    :goto_56c
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 189
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_56e
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->DRAWABLE_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v6, Lcom/winlator/xserver/XServer$Lockable;->INPUT_DEVICE:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4, v6}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_57e
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_569 .. :try_end_57e} :catch_47

    .line 190
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_57e
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/WindowRequests;->destroySubWindows(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_581
    .catchall {:try_start_57e .. :try_end_581} :catchall_588

    .line 191
    if-eqz v1, :cond_586

    :try_start_583
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_586
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_583 .. :try_end_586} :catch_47

    .line 192
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_586
    goto/16 :goto_618

    .line 189
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_588
    move-exception v2

    if-eqz v1, :cond_593

    :try_start_58b
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_58e
    .catchall {:try_start_58b .. :try_end_58e} :catchall_58f

    goto :goto_593

    :catchall_58f
    move-exception v4

    :try_start_590
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_593
    :goto_593
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 184
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_595
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->DRAWABLE_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v6, Lcom/winlator/xserver/XServer$Lockable;->INPUT_DEVICE:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4, v6}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_5a5
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_590 .. :try_end_5a5} :catch_47

    .line 185
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_5a5
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/WindowRequests;->destroyWindow(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_5a8
    .catchall {:try_start_5a5 .. :try_end_5a8} :catchall_5ae

    .line 186
    if-eqz v1, :cond_5ad

    :try_start_5aa
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_5ad
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_5aa .. :try_end_5ad} :catch_47

    .line 187
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_5ad
    goto :goto_618

    .line 184
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_5ae
    move-exception v2

    if-eqz v1, :cond_5b9

    :try_start_5b1
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_5b4
    .catchall {:try_start_5b1 .. :try_end_5b4} :catchall_5b5

    goto :goto_5b9

    :catchall_5b5
    move-exception v4

    :try_start_5b6
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5b9
    :goto_5b9
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 179
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_5bb
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock(Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_5c3
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_5b6 .. :try_end_5c3} :catch_47

    .line 180
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_5c3
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/WindowRequests;->getWindowAttributes(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_5c6
    .catchall {:try_start_5c3 .. :try_end_5c6} :catchall_5cc

    .line 181
    if-eqz v1, :cond_5cb

    :try_start_5c8
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_5cb
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_5c8 .. :try_end_5cb} :catch_47

    .line 182
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_5cb
    goto :goto_618

    .line 179
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_5cc
    move-exception v2

    if-eqz v1, :cond_5d7

    :try_start_5cf
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_5d2
    .catchall {:try_start_5cf .. :try_end_5d2} :catchall_5d3

    goto :goto_5d7

    :catchall_5d3
    move-exception v4

    :try_start_5d4
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5d7
    :goto_5d7
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 174
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_5d9
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->CURSOR_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_5e7
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_5d4 .. :try_end_5e7} :catch_47

    .line 175
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_5e7
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/WindowRequests;->changeWindowAttributes(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_5ea
    .catchall {:try_start_5e7 .. :try_end_5ea} :catchall_5f0

    .line 176
    if-eqz v1, :cond_5ef

    :try_start_5ec
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_5ef
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_5ec .. :try_end_5ef} :catch_47

    .line 177
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_5ef
    goto :goto_618

    .line 174
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_5f0
    move-exception v2

    if-eqz v1, :cond_5fb

    :try_start_5f3
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_5f6
    .catchall {:try_start_5f3 .. :try_end_5f6} :catchall_5f7

    goto :goto_5fb

    :catchall_5f7
    move-exception v4

    :try_start_5f8
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5fb
    :goto_5fb
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 169
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :sswitch_5fd
    iget-object v1, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    sget-object v2, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v4, Lcom/winlator/xserver/XServer$Lockable;->DRAWABLE_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v6, Lcom/winlator/xserver/XServer$Lockable;->INPUT_DEVICE:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v7, Lcom/winlator/xserver/XServer$Lockable;->CURSOR_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v2, v4, v6, v7}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v1
    :try_end_60f
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_5f8 .. :try_end_60f} :catch_47

    .line 170
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :try_start_60f
    invoke-static {p1, p2, p3}, Lcom/winlator/xserver/requests/WindowRequests;->createWindow(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    :try_end_612
    .catchall {:try_start_60f .. :try_end_612} :catchall_619

    .line 171
    if-eqz v1, :cond_617

    :try_start_614
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_617
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_614 .. :try_end_617} :catch_47

    .line 172
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    :cond_617
    nop

    .line 428
    :goto_618
    goto :goto_62d

    .line 169
    .restart local v1    # "lock":Lcom/winlator/xserver/XLock;
    :catchall_619
    move-exception v2

    if-eqz v1, :cond_624

    :try_start_61c
    invoke-interface {v1}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_61f
    .catchall {:try_start_61c .. :try_end_61f} :catchall_620

    goto :goto_624

    :catchall_620
    move-exception v4

    :try_start_621
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_624
    :goto_624
    nop

    .end local v0    # "opcode":B
    .end local v3    # "requestData":B
    .end local v5    # "requestLength":I
    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2
    :try_end_626
    .catch Lcom/winlator/xserver/errors/XRequestError; {:try_start_621 .. :try_end_626} :catch_47

    .line 425
    .end local v1    # "lock":Lcom/winlator/xserver/XLock;
    .restart local v0    # "opcode":B
    .restart local v3    # "requestData":B
    .restart local v5    # "requestLength":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :goto_626
    nop

    .line 426
    .local v1, "e":Lcom/winlator/xserver/errors/XRequestError;
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->skipRequest()V

    .line 427
    invoke-virtual {v1, p1, v0}, Lcom/winlator/xserver/errors/XRequestError;->sendError(Lcom/winlator/xserver/XClient;B)V

    .line 430
    .end local v1    # "e":Lcom/winlator/xserver/errors/XRequestError;
    :goto_62d
    const/4 v1, 0x1

    return v1

    nop

    :sswitch_data_630
    .sparse-switch
        0x1 -> :sswitch_5fd
        0x2 -> :sswitch_5d9
        0x3 -> :sswitch_5bb
        0x4 -> :sswitch_595
        0x5 -> :sswitch_56e
        0x7 -> :sswitch_54f
        0x8 -> :sswitch_52a
        0x9 -> :sswitch_505
        0xa -> :sswitch_4e0
        0xc -> :sswitch_4bb
        0xe -> :sswitch_496
        0xf -> :sswitch_477
        0x10 -> :sswitch_472
        0x11 -> :sswitch_46d
        0x12 -> :sswitch_44e
        0x13 -> :sswitch_42f
        0x14 -> :sswitch_410
        0x16 -> :sswitch_3f1
        0x17 -> :sswitch_3d2
        0x19 -> :sswitch_3b5
        0x1a -> :sswitch_38e
        0x1b -> :sswitch_369
        0x26 -> :sswitch_344
        0x28 -> :sswitch_325
        0x29 -> :sswitch_300
        0x2a -> :sswitch_2e1
        0x2b -> :sswitch_2c2
        0x2d -> :sswitch_2bd
        0x31 -> :sswitch_2b8
        0x35 -> :sswitch_293
        0x36 -> :sswitch_26e
        0x37 -> :sswitch_247
        0x38 -> :sswitch_220
        0x3a -> :sswitch_21b
        0x3b -> :sswitch_216
        0x3c -> :sswitch_1f7
        0x3d -> :sswitch_1d2
        0x3e -> :sswitch_1ad
        0x41 -> :sswitch_188
        0x42 -> :sswitch_183
        0x43 -> :sswitch_17e
        0x46 -> :sswitch_159
        0x48 -> :sswitch_134
        0x49 -> :sswitch_10f
        0x4e -> :sswitch_10a
        0x4f -> :sswitch_105
        0x5d -> :sswitch_de
        0x5e -> :sswitch_d9
        0x5f -> :sswitch_b2
        0x62 -> :sswitch_ad
        0x65 -> :sswitch_8e
        0x68 -> :sswitch_89
        0x6b -> :sswitch_84
        0x6c -> :sswitch_7f
        0x73 -> :sswitch_7a
        0x75 -> :sswitch_75
        0x77 -> :sswitch_70
        0x7f -> :sswitch_6b
    .end sparse-switch
.end method

.method private sendServerInformation(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 16
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 44
    const-string v0, "Elbrus Technologies, LLC"

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    int-to-short v1, v1

    .line 45
    .local v1, "vendorNameLength":S
    iget-object v2, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v2, v2, Lcom/winlator/xserver/XServer;->pixmapManager:Lcom/winlator/xserver/PixmapManager;

    iget-object v2, v2, Lcom/winlator/xserver/PixmapManager;->supportedPixmapFormats:[Lcom/winlator/xserver/PixmapFormat;

    array-length v2, v2

    int-to-byte v2, v2

    .line 47
    .local v2, "pixmapFormatCount":B
    invoke-virtual {p2}, Lcom/winlator/xconnector/XOutputStream;->lock()Lcom/winlator/xconnector/XStreamLock;

    move-result-object v3

    .line 48
    .local v3, "lock":Lcom/winlator/xconnector/XStreamLock;
    const/4 v4, 0x1

    :try_start_14
    invoke-virtual {p2, v4}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 49
    const/4 v5, 0x0

    invoke-virtual {p2, v5}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 50
    const/16 v6, 0xb

    invoke-virtual {p2, v6}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 51
    invoke-virtual {p2, v5}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 52
    invoke-virtual {p2, v5}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 53
    invoke-virtual {p2, v4}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 54
    iget-object v6, p1, Lcom/winlator/xserver/XClient;->resourceIDBase:Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {p2, v6}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 55
    iget-object v6, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v6, v6, Lcom/winlator/xserver/XServer;->resourceIDs:Lcom/winlator/xserver/ResourceIDs;

    iget v6, v6, Lcom/winlator/xserver/ResourceIDs;->idMask:I

    invoke-virtual {p2, v6}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 56
    const/16 v6, 0x100

    invoke-virtual {p2, v6}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 57
    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 58
    const/4 v7, -0x1

    invoke-virtual {p2, v7}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 59
    invoke-virtual {p2, v4}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 60
    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 61
    invoke-virtual {p2, v5}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 62
    invoke-virtual {p2, v5}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 63
    const/16 v8, 0x20

    invoke-virtual {p2, v8}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 64
    invoke-virtual {p2, v8}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 65
    const/16 v8, 0x8

    invoke-virtual {p2, v8}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 66
    invoke-virtual {p2, v7}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 67
    invoke-virtual {p2, v5}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 68
    invoke-virtual {p2, v0}, Lcom/winlator/xconnector/XOutputStream;->writeString8(Ljava/lang/String;)V

    .line 70
    iget-object v0, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v0, v0, Lcom/winlator/xserver/XServer;->pixmapManager:Lcom/winlator/xserver/PixmapManager;

    iget-object v0, v0, Lcom/winlator/xserver/PixmapManager;->supportedPixmapFormats:[Lcom/winlator/xserver/PixmapFormat;

    array-length v7, v0

    move v9, v5

    :goto_71
    if-ge v9, v7, :cond_8e

    aget-object v10, v0, v9

    .line 71
    .local v10, "pixmapFormat":Lcom/winlator/xserver/PixmapFormat;
    iget-byte v11, v10, Lcom/winlator/xserver/PixmapFormat;->depth:B

    invoke-virtual {p2, v11}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 72
    iget-byte v11, v10, Lcom/winlator/xserver/PixmapFormat;->bitsPerPixel:B

    invoke-virtual {p2, v11}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 73
    iget-byte v11, v10, Lcom/winlator/xserver/PixmapFormat;->scanlinePad:B

    invoke-virtual {p2, v11}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 74
    const/4 v11, 0x5

    invoke-virtual {p2, v11}, Lcom/winlator/xconnector/XOutputStream;->writePad(I)V

    .line 70
    .end local v10    # "pixmapFormat":Lcom/winlator/xserver/PixmapFormat;
    add-int/lit8 v9, v9, 0x1

    goto :goto_71

    .line 47
    :catchall_8b
    move-exception v0

    goto/16 :goto_172

    .line 77
    :cond_8e
    iget-object v0, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v0, v0, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    iget-object v0, v0, Lcom/winlator/xserver/WindowManager;->rootWindow:Lcom/winlator/xserver/Window;

    invoke-virtual {v0}, Lcom/winlator/xserver/Window;->getContent()Lcom/winlator/xserver/Drawable;

    move-result-object v0

    iget-object v0, v0, Lcom/winlator/xserver/Drawable;->visual:Lcom/winlator/xserver/Visual;

    .line 79
    .local v0, "rootVisual":Lcom/winlator/xserver/Visual;
    iget-object v7, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v7, v7, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    iget-object v7, v7, Lcom/winlator/xserver/WindowManager;->rootWindow:Lcom/winlator/xserver/Window;

    iget v7, v7, Lcom/winlator/xserver/XResource;->id:I

    invoke-virtual {p2, v7}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 80
    invoke-virtual {p2, v5}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 81
    const v7, 0xffffff

    invoke-virtual {p2, v7}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 82
    invoke-virtual {p2, v5}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 83
    iget-object v7, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v7, v7, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    iget-object v7, v7, Lcom/winlator/xserver/WindowManager;->rootWindow:Lcom/winlator/xserver/Window;

    invoke-virtual {v7}, Lcom/winlator/xserver/Window;->getAllEventMasks()Lcom/winlator/core/Bitmask;

    move-result-object v7

    invoke-virtual {v7}, Lcom/winlator/core/Bitmask;->getBits()I

    move-result v7

    invoke-virtual {p2, v7}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 84
    iget-object v7, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v7, v7, Lcom/winlator/xserver/XServer;->screenInfo:Lcom/winlator/xserver/ScreenInfo;

    iget-short v7, v7, Lcom/winlator/xserver/ScreenInfo;->width:S

    invoke-virtual {p2, v7}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 85
    iget-object v7, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v7, v7, Lcom/winlator/xserver/XServer;->screenInfo:Lcom/winlator/xserver/ScreenInfo;

    iget-short v7, v7, Lcom/winlator/xserver/ScreenInfo;->height:S

    invoke-virtual {p2, v7}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 86
    iget-object v7, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v7, v7, Lcom/winlator/xserver/XServer;->screenInfo:Lcom/winlator/xserver/ScreenInfo;

    invoke-virtual {v7}, Lcom/winlator/xserver/ScreenInfo;->getWidthInMillimeters()S

    move-result v7

    invoke-virtual {p2, v7}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 87
    iget-object v7, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v7, v7, Lcom/winlator/xserver/XServer;->screenInfo:Lcom/winlator/xserver/ScreenInfo;

    invoke-virtual {v7}, Lcom/winlator/xserver/ScreenInfo;->getHeightInMillimeters()S

    move-result v7

    invoke-virtual {p2, v7}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 88
    invoke-virtual {p2, v4}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 89
    invoke-virtual {p2, v4}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 90
    iget v7, v0, Lcom/winlator/xserver/Visual;->id:I

    invoke-virtual {p2, v7}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 91
    invoke-virtual {p2, v5}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 92
    invoke-virtual {p2, v5}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 93
    iget-byte v7, v0, Lcom/winlator/xserver/Visual;->depth:B

    invoke-virtual {p2, v7}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 94
    iget-object v7, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v7, v7, Lcom/winlator/xserver/XServer;->pixmapManager:Lcom/winlator/xserver/PixmapManager;

    iget-object v7, v7, Lcom/winlator/xserver/PixmapManager;->supportedVisuals:[Lcom/winlator/xserver/Visual;

    array-length v7, v7

    int-to-byte v7, v7

    invoke-virtual {p2, v7}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 96
    iget-object v7, p1, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v7, v7, Lcom/winlator/xserver/XServer;->pixmapManager:Lcom/winlator/xserver/PixmapManager;

    iget-object v7, v7, Lcom/winlator/xserver/PixmapManager;->supportedVisuals:[Lcom/winlator/xserver/Visual;

    array-length v9, v7

    move v10, v5

    :goto_113
    if-ge v10, v9, :cond_160

    aget-object v11, v7, v10

    .line 97
    .local v11, "visual":Lcom/winlator/xserver/Visual;
    iget-byte v12, v11, Lcom/winlator/xserver/Visual;->depth:B

    invoke-virtual {p2, v12}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 98
    invoke-virtual {p2, v5}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 99
    iget-boolean v12, v11, Lcom/winlator/xserver/Visual;->displayable:Z

    if-eqz v12, :cond_125

    move v12, v4

    goto :goto_126

    :cond_125
    move v12, v5

    :goto_126
    int-to-short v12, v12

    invoke-virtual {p2, v12}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 100
    invoke-virtual {p2, v5}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 102
    iget-boolean v12, v11, Lcom/winlator/xserver/Visual;->displayable:Z

    if-eqz v12, :cond_15d

    .line 103
    iget v12, v11, Lcom/winlator/xserver/Visual;->id:I

    invoke-virtual {p2, v12}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 104
    iget-object v12, v11, Lcom/winlator/xserver/Visual;->type:Lcom/winlator/xserver/Visual$Type;

    invoke-virtual {v12}, Ljava/lang/Enum;->ordinal()I

    move-result v12

    int-to-byte v12, v12

    invoke-virtual {p2, v12}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 105
    iget-byte v12, v11, Lcom/winlator/xserver/Visual;->bitsPerRGBValue:B

    invoke-virtual {p2, v12}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 106
    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p2, v6}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 107
    iget v12, v11, Lcom/winlator/xserver/Visual;->redMask:I

    invoke-virtual {p2, v12}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 108
    iget v12, v11, Lcom/winlator/xserver/Visual;->greenMask:I

    invoke-virtual {p2, v12}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 109
    iget v12, v11, Lcom/winlator/xserver/Visual;->blueMask:I

    invoke-virtual {p2, v12}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 110
    invoke-virtual {p2, v5}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 96
    .end local v11    # "visual":Lcom/winlator/xserver/Visual;
    :cond_15d
    add-int/lit8 v10, v10, 0x1

    goto :goto_113

    .line 114
    :cond_160
    invoke-virtual {p2}, Lcom/winlator/xconnector/XOutputStream;->length()I

    move-result v4

    sub-int/2addr v4, v8

    div-int/lit8 v4, v4, 0x4

    int-to-short v4, v4

    .line 115
    .local v4, "additionalDataLength":S
    const/4 v5, 0x6

    invoke-virtual {p2, v5, v4}, Lcom/winlator/xconnector/XOutputStream;->writeShortAt(IS)V
    :try_end_16c
    .catchall {:try_start_14 .. :try_end_16c} :catchall_8b

    .line 116
    .end local v0    # "rootVisual":Lcom/winlator/xserver/Visual;
    .end local v4    # "additionalDataLength":S
    if-eqz v3, :cond_171

    invoke-interface {v3}, Lcom/winlator/xconnector/XStreamLock;->close()V

    .line 117
    .end local v3    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_171
    return-void

    .line 47
    .restart local v3    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :goto_172
    if-eqz v3, :cond_17c

    :try_start_174
    invoke-interface {v3}, Lcom/winlator/xconnector/XStreamLock;->close()V
    :try_end_177
    .catchall {:try_start_174 .. :try_end_177} :catchall_178

    goto :goto_17c

    :catchall_178
    move-exception v4

    invoke-virtual {v0, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_17c
    :goto_17c
    throw v0
.end method


# virtual methods
.method public handleRequest(Lcom/winlator/xconnector/ConnectedClient;)Z
    .registers 6
    .param p1, "client"    # Lcom/winlator/xconnector/ConnectedClient;

    .line 33
    move-object v0, p1

    check-cast v0, Lcom/winlator/xserver/XClient;

    .line 34
    .local v0, "xClient":Lcom/winlator/xserver/XClient;
    invoke-virtual {p1}, Lcom/winlator/xconnector/ConnectedClient;->getInputStream()Lcom/winlator/xconnector/XInputStream;

    move-result-object v1

    .line 35
    .local v1, "inputStream":Lcom/winlator/xconnector/XInputStream;
    invoke-virtual {p1}, Lcom/winlator/xconnector/ConnectedClient;->getOutputStream()Lcom/winlator/xconnector/XOutputStream;

    move-result-object v2

    .line 37
    .local v2, "outputStream":Lcom/winlator/xconnector/XOutputStream;
    invoke-virtual {v0}, Lcom/winlator/xserver/XClient;->isAuthenticated()Z

    move-result v3

    if-eqz v3, :cond_16

    .line 38
    invoke-direct {p0, v0, v1, v2}, Lcom/winlator/xserver/XClientRequestHandler;->handleNormalRequest(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)Z

    move-result v3

    return v3

    .line 40
    :cond_16
    invoke-direct {p0, v0, v1, v2}, Lcom/winlator/xserver/XClientRequestHandler;->handleAuthRequest(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)Z

    move-result v3

    return v3
.end method
