.class public abstract Lcom/winlator/xserver/requests/FontRequests;
.super Ljava/lang/Object;
.source "FontRequests.java"


# direct methods
.method public static listFonts(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 7
    .param p0, "client"    # Lcom/winlator/xserver/XClient;
    .param p1, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p2, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 23
    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 24
    invoke-virtual {p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v0

    .line 25
    .local v0, "patternLength":S
    invoke-virtual {p1, v0}, Lcom/winlator/xconnector/XInputStream;->readString8(I)Ljava/lang/String;

    .line 27
    invoke-virtual {p2}, Lcom/winlator/xconnector/XOutputStream;->lock()Lcom/winlator/xconnector/XStreamLock;

    move-result-object v1

    .line 28
    .local v1, "lock":Lcom/winlator/xconnector/XStreamLock;
    const/4 v2, 0x1

    :try_start_10
    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 29
    const/4 v2, 0x0

    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 30
    invoke-virtual {p0}, Lcom/winlator/xserver/XClient;->getSequenceNumber()S

    move-result v3

    invoke-virtual {p2, v3}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 31
    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 32
    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 33
    const/16 v2, 0x16

    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XOutputStream;->writePad(I)V
    :try_end_29
    .catchall {:try_start_10 .. :try_end_29} :catchall_2f

    .line 34
    if-eqz v1, :cond_2e

    invoke-interface {v1}, Lcom/winlator/xconnector/XStreamLock;->close()V

    .line 35
    .end local v1    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_2e
    return-void

    .line 27
    .restart local v1    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :catchall_2f
    move-exception v2

    if-eqz v1, :cond_3a

    :try_start_32
    invoke-interface {v1}, Lcom/winlator/xconnector/XStreamLock;->close()V
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_36

    goto :goto_3a

    :catchall_36
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3a
    :goto_3a
    throw v2
.end method

.method public static openFont(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 7
    .param p0, "client"    # Lcom/winlator/xserver/XClient;
    .param p1, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p2, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 15
    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 16
    invoke-virtual {p1}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v0

    .line 17
    .local v0, "length":I
    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 18
    invoke-virtual {p1, v0}, Lcom/winlator/xconnector/XInputStream;->readString8(I)Ljava/lang/String;

    move-result-object v1

    .line 19
    .local v1, "name":Ljava/lang/String;
    const-string v2, "cursor"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 20
    return-void

    .line 19
    :cond_19
    new-instance v2, Ljava/lang/UnsupportedOperationException;

    const-string v3, "OpenFont supports only name: cursor."

    invoke-direct {v2, v3}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v2
.end method
