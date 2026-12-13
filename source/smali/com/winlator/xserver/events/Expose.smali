.class public Lcom/winlator/xserver/events/Expose;
.super Lcom/winlator/xserver/events/Event;
.source "Expose.java"


# instance fields
.field private final height:S

.field private final width:S

.field private final window:Lcom/winlator/xserver/Window;

.field private final x:S

.field private final y:S


# direct methods
.method public constructor <init>(Lcom/winlator/xserver/Window;)V
    .registers 3
    .param p1, "window"    # Lcom/winlator/xserver/Window;

    .line 17
    const/16 v0, 0xc

    invoke-direct {p0, v0}, Lcom/winlator/xserver/events/Event;-><init>(I)V

    .line 18
    iput-object p1, p0, Lcom/winlator/xserver/events/Expose;->window:Lcom/winlator/xserver/Window;

    .line 19
    const/4 v0, 0x0

    iput-short v0, p0, Lcom/winlator/xserver/events/Expose;->y:S

    .line 20
    iput-short v0, p0, Lcom/winlator/xserver/events/Expose;->x:S

    .line 21
    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getWidth()S

    move-result v0

    iput-short v0, p0, Lcom/winlator/xserver/events/Expose;->width:S

    .line 22
    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getHeight()S

    move-result v0

    iput-short v0, p0, Lcom/winlator/xserver/events/Expose;->height:S

    .line 23
    return-void
.end method


# virtual methods
.method public send(SLcom/winlator/xconnector/XOutputStream;)V
    .registers 6
    .param p1, "sequenceNumber"    # S
    .param p2, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 27
    invoke-virtual {p2}, Lcom/winlator/xconnector/XOutputStream;->lock()Lcom/winlator/xconnector/XStreamLock;

    move-result-object v0

    .line 28
    .local v0, "lock":Lcom/winlator/xconnector/XStreamLock;
    :try_start_4
    iget-byte v1, p0, Lcom/winlator/xserver/events/Event;->code:B

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 29
    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 30
    invoke-virtual {p2, p1}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 31
    iget-object v2, p0, Lcom/winlator/xserver/events/Expose;->window:Lcom/winlator/xserver/Window;

    iget v2, v2, Lcom/winlator/xserver/XResource;->id:I

    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 32
    iget-short v2, p0, Lcom/winlator/xserver/events/Expose;->x:S

    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 33
    iget-short v2, p0, Lcom/winlator/xserver/events/Expose;->y:S

    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 34
    iget-short v2, p0, Lcom/winlator/xserver/events/Expose;->width:S

    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 35
    iget-short v2, p0, Lcom/winlator/xserver/events/Expose;->height:S

    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 36
    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 37
    const/16 v1, 0xe

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writePad(I)V
    :try_end_33
    .catchall {:try_start_4 .. :try_end_33} :catchall_39

    .line 38
    if-eqz v0, :cond_38

    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V

    .line 39
    .end local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_38
    return-void

    .line 27
    .restart local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :catchall_39
    move-exception v1

    if-eqz v0, :cond_44

    :try_start_3c
    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V
    :try_end_3f
    .catchall {:try_start_3c .. :try_end_3f} :catchall_40

    goto :goto_44

    :catchall_40
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_44
    :goto_44
    throw v1
.end method
