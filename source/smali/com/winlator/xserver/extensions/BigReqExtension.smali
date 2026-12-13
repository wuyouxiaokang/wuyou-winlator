.class public Lcom/winlator/xserver/extensions/BigReqExtension;
.super Lcom/winlator/xserver/extensions/Extension;
.source "BigReqExtension.java"


# direct methods
.method public constructor <init>(Lcom/winlator/xserver/XServer;B)V
    .registers 3
    .param p1, "xServer"    # Lcom/winlator/xserver/XServer;
    .param p2, "majorOpcode"    # B

    .line 17
    invoke-direct {p0, p1, p2}, Lcom/winlator/xserver/extensions/Extension;-><init>(Lcom/winlator/xserver/XServer;B)V

    .line 18
    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 2

    .line 22
    const-string v0, "BIG-REQUESTS"

    return-object v0
.end method

.method public handleRequest(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 7
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 27
    invoke-virtual {p3}, Lcom/winlator/xconnector/XOutputStream;->lock()Lcom/winlator/xconnector/XStreamLock;

    move-result-object v0

    .line 28
    .local v0, "lock":Lcom/winlator/xconnector/XStreamLock;
    const/4 v1, 0x1

    :try_start_5
    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 29
    const/4 v1, 0x0

    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 30
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->getSequenceNumber()S

    move-result v2

    invoke-virtual {p3, v2}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 31
    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 32
    const v1, 0x3fffff

    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 33
    const/16 v1, 0x14

    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writePad(I)V
    :try_end_21
    .catchall {:try_start_5 .. :try_end_21} :catchall_27

    .line 34
    if-eqz v0, :cond_26

    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V

    .line 35
    .end local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_26
    return-void

    .line 27
    .restart local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :catchall_27
    move-exception v1

    if-eqz v0, :cond_32

    :try_start_2a
    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_2e

    goto :goto_32

    :catchall_2e
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_32
    :goto_32
    throw v1
.end method
