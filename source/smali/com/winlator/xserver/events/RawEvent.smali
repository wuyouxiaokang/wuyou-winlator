.class public Lcom/winlator/xserver/events/RawEvent;
.super Lcom/winlator/xserver/events/Event;
.source "RawEvent.java"


# instance fields
.field private final data:[B


# direct methods
.method public constructor <init>([B)V
    .registers 3
    .param p1, "data"    # [B

    .line 12
    const/4 v0, 0x0

    aget-byte v0, p1, v0

    invoke-direct {p0, v0}, Lcom/winlator/xserver/events/Event;-><init>(I)V

    .line 13
    iput-object p1, p0, Lcom/winlator/xserver/events/RawEvent;->data:[B

    .line 14
    return-void
.end method


# virtual methods
.method public send(SLcom/winlator/xconnector/XOutputStream;)V
    .registers 6
    .param p1, "sequenceNumber"    # S
    .param p2, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 18
    invoke-virtual {p2}, Lcom/winlator/xconnector/XOutputStream;->lock()Lcom/winlator/xconnector/XStreamLock;

    move-result-object v0

    .line 19
    .local v0, "lock":Lcom/winlator/xconnector/XStreamLock;
    :try_start_4
    iget-object v1, p0, Lcom/winlator/xserver/events/RawEvent;->data:[B

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->write([B)V
    :try_end_9
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 20
    if-eqz v0, :cond_e

    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V

    .line 21
    .end local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_e
    return-void

    .line 18
    .restart local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :catchall_f
    move-exception v1

    if-eqz v0, :cond_1a

    :try_start_12
    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V
    :try_end_15
    .catchall {:try_start_12 .. :try_end_15} :catchall_16

    goto :goto_1a

    :catchall_16
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1a
    :goto_1a
    throw v1
.end method
