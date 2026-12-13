.class public Lcom/winlator/xserver/events/ConfigureNotify;
.super Lcom/winlator/xserver/events/Event;
.source "ConfigureNotify.java"


# instance fields
.field private final aboveSibling:Lcom/winlator/xserver/Window;

.field private final borderWidth:S

.field private final event:Lcom/winlator/xserver/Window;

.field private final height:S

.field private final overrideRedirect:Z

.field private final width:S

.field private final window:Lcom/winlator/xserver/Window;

.field private final x:S

.field private final y:S


# direct methods
.method public constructor <init>(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;IIIIIZ)V
    .registers 11
    .param p1, "event"    # Lcom/winlator/xserver/Window;
    .param p2, "window"    # Lcom/winlator/xserver/Window;
    .param p3, "aboveSibling"    # Lcom/winlator/xserver/Window;
    .param p4, "x"    # I
    .param p5, "y"    # I
    .param p6, "width"    # I
    .param p7, "height"    # I
    .param p8, "borderWidth"    # I
    .param p9, "overrideRedirect"    # Z

    .line 21
    const/16 v0, 0x16

    invoke-direct {p0, v0}, Lcom/winlator/xserver/events/Event;-><init>(I)V

    .line 22
    iput-object p1, p0, Lcom/winlator/xserver/events/ConfigureNotify;->event:Lcom/winlator/xserver/Window;

    .line 23
    iput-object p2, p0, Lcom/winlator/xserver/events/ConfigureNotify;->window:Lcom/winlator/xserver/Window;

    .line 24
    iput-object p3, p0, Lcom/winlator/xserver/events/ConfigureNotify;->aboveSibling:Lcom/winlator/xserver/Window;

    .line 25
    int-to-short v0, p4

    iput-short v0, p0, Lcom/winlator/xserver/events/ConfigureNotify;->x:S

    .line 26
    int-to-short v0, p5

    iput-short v0, p0, Lcom/winlator/xserver/events/ConfigureNotify;->y:S

    .line 27
    int-to-short v0, p6

    iput-short v0, p0, Lcom/winlator/xserver/events/ConfigureNotify;->width:S

    .line 28
    int-to-short v0, p7

    iput-short v0, p0, Lcom/winlator/xserver/events/ConfigureNotify;->height:S

    .line 29
    int-to-short v0, p8

    iput-short v0, p0, Lcom/winlator/xserver/events/ConfigureNotify;->borderWidth:S

    .line 30
    iput-boolean p9, p0, Lcom/winlator/xserver/events/ConfigureNotify;->overrideRedirect:Z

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
    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 38
    invoke-virtual {p2, p1}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 39
    iget-object v2, p0, Lcom/winlator/xserver/events/ConfigureNotify;->event:Lcom/winlator/xserver/Window;

    iget v2, v2, Lcom/winlator/xserver/XResource;->id:I

    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 40
    iget-object v2, p0, Lcom/winlator/xserver/events/ConfigureNotify;->window:Lcom/winlator/xserver/Window;

    iget v2, v2, Lcom/winlator/xserver/XResource;->id:I

    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 41
    iget-object v2, p0, Lcom/winlator/xserver/events/ConfigureNotify;->aboveSibling:Lcom/winlator/xserver/Window;

    if-eqz v2, :cond_29

    iget-object v2, p0, Lcom/winlator/xserver/events/ConfigureNotify;->aboveSibling:Lcom/winlator/xserver/Window;

    iget v2, v2, Lcom/winlator/xserver/XResource;->id:I

    goto :goto_2a

    .line 35
    :catchall_27
    move-exception v1

    goto :goto_59

    .line 41
    :cond_29
    move v2, v1

    :goto_2a
    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 42
    iget-short v2, p0, Lcom/winlator/xserver/events/ConfigureNotify;->x:S

    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 43
    iget-short v2, p0, Lcom/winlator/xserver/events/ConfigureNotify;->y:S

    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 44
    iget-short v2, p0, Lcom/winlator/xserver/events/ConfigureNotify;->width:S

    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 45
    iget-short v2, p0, Lcom/winlator/xserver/events/ConfigureNotify;->height:S

    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 46
    iget-short v2, p0, Lcom/winlator/xserver/events/ConfigureNotify;->borderWidth:S

    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 47
    iget-boolean v2, p0, Lcom/winlator/xserver/events/ConfigureNotify;->overrideRedirect:Z

    if-eqz v2, :cond_4b

    const/4 v1, 0x1

    :cond_4b
    int-to-byte v1, v1

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 48
    const/4 v1, 0x5

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writePad(I)V
    :try_end_53
    .catchall {:try_start_4 .. :try_end_53} :catchall_27

    .line 49
    if-eqz v0, :cond_58

    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V

    .line 50
    .end local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_58
    return-void

    .line 35
    .restart local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :goto_59
    if-eqz v0, :cond_63

    :try_start_5b
    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V
    :try_end_5e
    .catchall {:try_start_5b .. :try_end_5e} :catchall_5f

    goto :goto_63

    :catchall_5f
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_63
    :goto_63
    throw v1
.end method
