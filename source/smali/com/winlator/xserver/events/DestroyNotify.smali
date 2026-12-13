.class public Lcom/winlator/xserver/events/DestroyNotify;
.super Lcom/winlator/xserver/events/Event;
.source "DestroyNotify.java"


# instance fields
.field private final event:Lcom/winlator/xserver/Window;

.field private final window:Lcom/winlator/xserver/Window;


# direct methods
.method public constructor <init>(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;)V
    .registers 4
    .param p1, "event"    # Lcom/winlator/xserver/Window;
    .param p2, "window"    # Lcom/winlator/xserver/Window;

    .line 14
    const/16 v0, 0x11

    invoke-direct {p0, v0}, Lcom/winlator/xserver/events/Event;-><init>(I)V

    .line 15
    iput-object p1, p0, Lcom/winlator/xserver/events/DestroyNotify;->event:Lcom/winlator/xserver/Window;

    .line 16
    iput-object p2, p0, Lcom/winlator/xserver/events/DestroyNotify;->window:Lcom/winlator/xserver/Window;

    .line 17
    return-void
.end method


# virtual methods
.method public send(SLcom/winlator/xconnector/XOutputStream;)V
    .registers 6
    .param p1, "sequenceNumber"    # S
    .param p2, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 21
    invoke-virtual {p2}, Lcom/winlator/xconnector/XOutputStream;->lock()Lcom/winlator/xconnector/XStreamLock;

    move-result-object v0

    .line 22
    .local v0, "lock":Lcom/winlator/xconnector/XStreamLock;
    :try_start_4
    iget-byte v1, p0, Lcom/winlator/xserver/events/Event;->code:B

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 23
    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 24
    invoke-virtual {p2, p1}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 25
    iget-object v1, p0, Lcom/winlator/xserver/events/DestroyNotify;->event:Lcom/winlator/xserver/Window;

    iget v1, v1, Lcom/winlator/xserver/XResource;->id:I

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 26
    iget-object v1, p0, Lcom/winlator/xserver/events/DestroyNotify;->window:Lcom/winlator/xserver/Window;

    iget v1, v1, Lcom/winlator/xserver/XResource;->id:I

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 27
    const/16 v1, 0x14

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writePad(I)V
    :try_end_23
    .catchall {:try_start_4 .. :try_end_23} :catchall_29

    .line 28
    if-eqz v0, :cond_28

    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V

    .line 29
    .end local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_28
    return-void

    .line 21
    .restart local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :catchall_29
    move-exception v1

    if-eqz v0, :cond_34

    :try_start_2c
    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_30

    goto :goto_34

    :catchall_30
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_34
    :goto_34
    throw v1
.end method
