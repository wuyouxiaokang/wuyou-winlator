.class public abstract Lcom/winlator/xserver/requests/ExtensionRequests;
.super Ljava/lang/Object;
.source "ExtensionRequests.java"


# direct methods
.method public static queryExtension(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 10
    .param p0, "client"    # Lcom/winlator/xserver/XClient;
    .param p1, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p2, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 16
    invoke-virtual {p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v0

    .line 17
    .local v0, "length":S
    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 18
    invoke-virtual {p1, v0}, Lcom/winlator/xconnector/XInputStream;->readString8(I)Ljava/lang/String;

    move-result-object v1

    .line 19
    .local v1, "name":Ljava/lang/String;
    iget-object v2, p0, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    invoke-virtual {v2, v1}, Lcom/winlator/xserver/XServer;->getExtensionByName(Ljava/lang/String;)Lcom/winlator/xserver/extensions/Extension;

    move-result-object v2

    .line 20
    .local v2, "extension":Lcom/winlator/xserver/extensions/Extension;
    invoke-virtual {p2}, Lcom/winlator/xconnector/XOutputStream;->lock()Lcom/winlator/xconnector/XStreamLock;

    move-result-object v3

    .line 21
    .local v3, "lock":Lcom/winlator/xconnector/XStreamLock;
    const/4 v4, 0x1

    :try_start_17
    invoke-virtual {p2, v4}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 22
    const/4 v5, 0x0

    invoke-virtual {p2, v5}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 23
    invoke-virtual {p0}, Lcom/winlator/xserver/XClient;->getSequenceNumber()S

    move-result v6

    invoke-virtual {p2, v6}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 24
    invoke-virtual {p2, v5}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 26
    if-eqz v2, :cond_4a

    .line 27
    invoke-virtual {p2, v4}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 28
    invoke-virtual {v2}, Lcom/winlator/xserver/extensions/Extension;->getMajorOpcode()B

    move-result v4

    invoke-virtual {p2, v4}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 29
    invoke-virtual {v2}, Lcom/winlator/xserver/extensions/Extension;->getFirstEventId()B

    move-result v4

    invoke-virtual {p2, v4}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 30
    invoke-virtual {v2}, Lcom/winlator/xserver/extensions/Extension;->getFirstErrorId()B

    move-result v4

    invoke-virtual {p2, v4}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 31
    const/16 v4, 0x14

    invoke-virtual {p2, v4}, Lcom/winlator/xconnector/XOutputStream;->writePad(I)V

    goto :goto_52

    .line 20
    :catchall_48
    move-exception v4

    goto :goto_58

    .line 34
    :cond_4a
    invoke-virtual {p2, v5}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 35
    const/16 v4, 0x17

    invoke-virtual {p2, v4}, Lcom/winlator/xconnector/XOutputStream;->writePad(I)V
    :try_end_52
    .catchall {:try_start_17 .. :try_end_52} :catchall_48

    .line 37
    :goto_52
    if-eqz v3, :cond_57

    invoke-interface {v3}, Lcom/winlator/xconnector/XStreamLock;->close()V

    .line 38
    .end local v3    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_57
    return-void

    .line 20
    .restart local v3    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :goto_58
    if-eqz v3, :cond_62

    :try_start_5a
    invoke-interface {v3}, Lcom/winlator/xconnector/XStreamLock;->close()V
    :try_end_5d
    .catchall {:try_start_5a .. :try_end_5d} :catchall_5e

    goto :goto_62

    :catchall_5e
    move-exception v5

    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_62
    :goto_62
    throw v4
.end method
