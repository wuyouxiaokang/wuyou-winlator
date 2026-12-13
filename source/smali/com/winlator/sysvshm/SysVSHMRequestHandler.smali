.class public Lcom/winlator/sysvshm/SysVSHMRequestHandler;
.super Ljava/lang/Object;
.source "SysVSHMRequestHandler.java"

# interfaces
.implements Lcom/winlator/xconnector/RequestHandler;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleRequest(Lcom/winlator/xconnector/ConnectedClient;)Z
    .registers 12
    .param p1, "client"    # Lcom/winlator/xconnector/ConnectedClient;

    .line 14
    invoke-virtual {p1}, Lcom/winlator/xconnector/ConnectedClient;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/winlator/sysvshm/SysVSharedMemory;

    .line 15
    .local v0, "sysVSharedMemory":Lcom/winlator/sysvshm/SysVSharedMemory;
    invoke-virtual {p1}, Lcom/winlator/xconnector/ConnectedClient;->getInputStream()Lcom/winlator/xconnector/XInputStream;

    move-result-object v1

    .line 16
    .local v1, "inputStream":Lcom/winlator/xconnector/XInputStream;
    invoke-virtual {p1}, Lcom/winlator/xconnector/ConnectedClient;->getOutputStream()Lcom/winlator/xconnector/XOutputStream;

    move-result-object v2

    .line 18
    .local v2, "outputStream":Lcom/winlator/xconnector/XOutputStream;
    invoke-virtual {v1}, Lcom/winlator/xconnector/XInputStream;->available()I

    move-result v3

    const/4 v4, 0x5

    const/4 v5, 0x0

    if-ge v3, v4, :cond_17

    return v5

    .line 19
    :cond_17
    invoke-virtual {v1}, Lcom/winlator/xconnector/XInputStream;->readByte()B

    move-result v3

    .line 21
    .local v3, "requestCode":B
    packed-switch v3, :pswitch_data_6e

    goto :goto_60

    .line 41
    :pswitch_1f
    invoke-virtual {v1}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v4

    .line 42
    .local v4, "shmid":I
    invoke-virtual {v0, v4}, Lcom/winlator/sysvshm/SysVSharedMemory;->delete(I)V

    .line 43
    goto :goto_60

    .line 32
    .end local v4    # "shmid":I
    :pswitch_27
    invoke-virtual {v1}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v4

    .line 34
    .restart local v4    # "shmid":I
    invoke-virtual {v2}, Lcom/winlator/xconnector/XOutputStream;->lock()Lcom/winlator/xconnector/XStreamLock;

    move-result-object v6

    .line 35
    .local v6, "lock":Lcom/winlator/xconnector/XStreamLock;
    :try_start_2f
    invoke-virtual {v2, v5}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 36
    invoke-virtual {v0, v4}, Lcom/winlator/sysvshm/SysVSharedMemory;->getFd(I)I

    move-result v5

    invoke-virtual {v2, v5}, Lcom/winlator/xconnector/XOutputStream;->setAncillaryFd(I)V
    :try_end_39
    .catchall {:try_start_2f .. :try_end_39} :catchall_3f

    .line 37
    if-eqz v6, :cond_3e

    invoke-interface {v6}, Lcom/winlator/xconnector/XStreamLock;->close()V

    .line 38
    .end local v6    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_3e
    goto :goto_60

    .line 34
    .restart local v6    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :catchall_3f
    move-exception v5

    if-eqz v6, :cond_4a

    :try_start_42
    invoke-interface {v6}, Lcom/winlator/xconnector/XStreamLock;->close()V
    :try_end_45
    .catchall {:try_start_42 .. :try_end_45} :catchall_46

    goto :goto_4a

    :catchall_46
    move-exception v7

    invoke-virtual {v5, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4a
    :goto_4a
    throw v5

    .line 23
    .end local v4    # "shmid":I
    .end local v6    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :pswitch_4b
    invoke-virtual {v1}, Lcom/winlator/xconnector/XInputStream;->readUnsignedInt()J

    move-result-wide v4

    .line 24
    .local v4, "size":J
    invoke-virtual {v0, v4, v5}, Lcom/winlator/sysvshm/SysVSharedMemory;->get(J)I

    move-result v6

    .line 26
    .local v6, "shmid":I
    invoke-virtual {v2}, Lcom/winlator/xconnector/XOutputStream;->lock()Lcom/winlator/xconnector/XStreamLock;

    move-result-object v7

    .line 27
    .local v7, "lock":Lcom/winlator/xconnector/XStreamLock;
    :try_start_57
    invoke-virtual {v2, v6}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V
    :try_end_5a
    .catchall {:try_start_57 .. :try_end_5a} :catchall_62

    .line 28
    if-eqz v7, :cond_5f

    invoke-interface {v7}, Lcom/winlator/xconnector/XStreamLock;->close()V

    .line 29
    .end local v7    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_5f
    nop

    .line 46
    .end local v4    # "size":J
    .end local v6    # "shmid":I
    :goto_60
    const/4 v4, 0x1

    return v4

    .line 26
    .restart local v4    # "size":J
    .restart local v6    # "shmid":I
    .restart local v7    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :catchall_62
    move-exception v8

    if-eqz v7, :cond_6d

    :try_start_65
    invoke-interface {v7}, Lcom/winlator/xconnector/XStreamLock;->close()V
    :try_end_68
    .catchall {:try_start_65 .. :try_end_68} :catchall_69

    goto :goto_6d

    :catchall_69
    move-exception v9

    invoke-virtual {v8, v9}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6d
    :goto_6d
    throw v8

    :pswitch_data_6e
    .packed-switch 0x0
        :pswitch_4b
        :pswitch_27
        :pswitch_1f
    .end packed-switch
.end method
