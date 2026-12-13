.class public Lcom/winlator/xserver/events/SelectionClear;
.super Lcom/winlator/xserver/events/Event;
.source "SelectionClear.java"


# instance fields
.field private final owner:Lcom/winlator/xserver/Window;

.field private final selection:I

.field private final timestamp:I


# direct methods
.method public constructor <init>(ILcom/winlator/xserver/Window;I)V
    .registers 5
    .param p1, "timestamp"    # I
    .param p2, "owner"    # Lcom/winlator/xserver/Window;
    .param p3, "selection"    # I

    .line 15
    const/16 v0, 0x1d

    invoke-direct {p0, v0}, Lcom/winlator/xserver/events/Event;-><init>(I)V

    .line 16
    iput p1, p0, Lcom/winlator/xserver/events/SelectionClear;->timestamp:I

    .line 17
    iput-object p2, p0, Lcom/winlator/xserver/events/SelectionClear;->owner:Lcom/winlator/xserver/Window;

    .line 18
    iput p3, p0, Lcom/winlator/xserver/events/SelectionClear;->selection:I

    .line 19
    return-void
.end method


# virtual methods
.method public send(SLcom/winlator/xconnector/XOutputStream;)V
    .registers 6
    .param p1, "sequenceNumber"    # S
    .param p2, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 23
    invoke-virtual {p2}, Lcom/winlator/xconnector/XOutputStream;->lock()Lcom/winlator/xconnector/XStreamLock;

    move-result-object v0

    .line 24
    .local v0, "lock":Lcom/winlator/xconnector/XStreamLock;
    :try_start_4
    iget-byte v1, p0, Lcom/winlator/xserver/events/Event;->code:B

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 25
    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 26
    invoke-virtual {p2, p1}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 27
    iget v1, p0, Lcom/winlator/xserver/events/SelectionClear;->timestamp:I

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 28
    iget-object v1, p0, Lcom/winlator/xserver/events/SelectionClear;->owner:Lcom/winlator/xserver/Window;

    iget v1, v1, Lcom/winlator/xserver/XResource;->id:I

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 29
    iget v1, p0, Lcom/winlator/xserver/events/SelectionClear;->selection:I

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 30
    const/16 v1, 0x10

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writePad(I)V
    :try_end_26
    .catchall {:try_start_4 .. :try_end_26} :catchall_2c

    .line 31
    if-eqz v0, :cond_2b

    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V

    .line 32
    .end local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_2b
    return-void

    .line 23
    .restart local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :catchall_2c
    move-exception v1

    if-eqz v0, :cond_37

    :try_start_2f
    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_33

    goto :goto_37

    :catchall_33
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_37
    :goto_37
    throw v1
.end method
