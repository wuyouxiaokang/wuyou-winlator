.class public Lcom/winlator/xserver/events/PresentCompleteNotify;
.super Lcom/winlator/xserver/events/Event;
.source "PresentCompleteNotify.java"


# instance fields
.field private final eventId:I

.field private final kind:Lcom/winlator/xserver/extensions/PresentExtension$CompleteKind;

.field private final mode:Lcom/winlator/xserver/extensions/PresentExtension$CompleteMode;

.field private final msc:J

.field private final presentExtension:Lcom/winlator/xserver/extensions/PresentExtension;

.field private final serial:I

.field private final ust:J

.field private final windowId:I


# direct methods
.method public constructor <init>(Lcom/winlator/xserver/extensions/PresentExtension;ILcom/winlator/xserver/Window;ILcom/winlator/xserver/extensions/PresentExtension$CompleteKind;Lcom/winlator/xserver/extensions/PresentExtension$CompleteMode;JJ)V
    .registers 12
    .param p1, "presentExtension"    # Lcom/winlator/xserver/extensions/PresentExtension;
    .param p2, "eventId"    # I
    .param p3, "window"    # Lcom/winlator/xserver/Window;
    .param p4, "serial"    # I
    .param p5, "kind"    # Lcom/winlator/xserver/extensions/PresentExtension$CompleteKind;
    .param p6, "mode"    # Lcom/winlator/xserver/extensions/PresentExtension$CompleteMode;
    .param p7, "ust"    # J
    .param p9, "msc"    # J

    .line 22
    const/16 v0, 0x23

    invoke-direct {p0, v0}, Lcom/winlator/xserver/events/Event;-><init>(I)V

    .line 23
    iput-object p1, p0, Lcom/winlator/xserver/events/PresentCompleteNotify;->presentExtension:Lcom/winlator/xserver/extensions/PresentExtension;

    .line 24
    iput p2, p0, Lcom/winlator/xserver/events/PresentCompleteNotify;->eventId:I

    .line 25
    iget v0, p3, Lcom/winlator/xserver/XResource;->id:I

    iput v0, p0, Lcom/winlator/xserver/events/PresentCompleteNotify;->windowId:I

    .line 26
    iput p4, p0, Lcom/winlator/xserver/events/PresentCompleteNotify;->serial:I

    .line 27
    iput-object p5, p0, Lcom/winlator/xserver/events/PresentCompleteNotify;->kind:Lcom/winlator/xserver/extensions/PresentExtension$CompleteKind;

    .line 28
    iput-object p6, p0, Lcom/winlator/xserver/events/PresentCompleteNotify;->mode:Lcom/winlator/xserver/extensions/PresentExtension$CompleteMode;

    .line 29
    iput-wide p7, p0, Lcom/winlator/xserver/events/PresentCompleteNotify;->ust:J

    .line 30
    iput-wide p9, p0, Lcom/winlator/xserver/events/PresentCompleteNotify;->msc:J

    .line 31
    return-void
.end method


# virtual methods
.method public send(SLcom/winlator/xconnector/XOutputStream;)V
    .registers 6
    .param p1, "sequenceNumber"    # S
    .param p2, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 35
    invoke-virtual {p2}, Lcom/winlator/xconnector/XOutputStream;->lock()Lcom/winlator/xconnector/XStreamLock;

    move-result-object v0

    .line 36
    .local v0, "lock":Lcom/winlator/xconnector/XStreamLock;
    :try_start_4
    iget-byte v1, p0, Lcom/winlator/xserver/events/Event;->code:B

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 37
    iget-object v1, p0, Lcom/winlator/xserver/events/PresentCompleteNotify;->presentExtension:Lcom/winlator/xserver/extensions/PresentExtension;

    invoke-virtual {v1}, Lcom/winlator/xserver/extensions/Extension;->getMajorOpcode()B

    move-result v1

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 38
    invoke-virtual {p2, p1}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 39
    const/4 v1, 0x2

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 40
    const/4 v1, 0x1

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 41
    iget-object v1, p0, Lcom/winlator/xserver/events/PresentCompleteNotify;->kind:Lcom/winlator/xserver/extensions/PresentExtension$CompleteKind;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    int-to-byte v1, v1

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 42
    iget-object v1, p0, Lcom/winlator/xserver/events/PresentCompleteNotify;->mode:Lcom/winlator/xserver/extensions/PresentExtension$CompleteMode;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    int-to-byte v1, v1

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 43
    iget v1, p0, Lcom/winlator/xserver/events/PresentCompleteNotify;->eventId:I

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 44
    iget v1, p0, Lcom/winlator/xserver/events/PresentCompleteNotify;->windowId:I

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 45
    iget v1, p0, Lcom/winlator/xserver/events/PresentCompleteNotify;->serial:I

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 46
    iget-wide v1, p0, Lcom/winlator/xserver/events/PresentCompleteNotify;->ust:J

    invoke-virtual {p2, v1, v2}, Lcom/winlator/xconnector/XOutputStream;->writeLong(J)V

    .line 47
    iget-wide v1, p0, Lcom/winlator/xserver/events/PresentCompleteNotify;->msc:J

    invoke-virtual {p2, v1, v2}, Lcom/winlator/xconnector/XOutputStream;->writeLong(J)V
    :try_end_4a
    .catchall {:try_start_4 .. :try_end_4a} :catchall_50

    .line 48
    if-eqz v0, :cond_4f

    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V

    .line 49
    .end local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_4f
    return-void

    .line 35
    .restart local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :catchall_50
    move-exception v1

    if-eqz v0, :cond_5b

    :try_start_53
    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V
    :try_end_56
    .catchall {:try_start_53 .. :try_end_56} :catchall_57

    goto :goto_5b

    :catchall_57
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5b
    :goto_5b
    throw v1
.end method
