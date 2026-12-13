.class public abstract Lcom/winlator/xserver/events/InputDeviceEvent;
.super Lcom/winlator/xserver/events/Event;
.source "InputDeviceEvent.java"


# instance fields
.field private final child:Lcom/winlator/xserver/Window;

.field private final detail:B

.field private final event:Lcom/winlator/xserver/Window;

.field private final eventX:S

.field private final eventY:S

.field private final root:Lcom/winlator/xserver/Window;

.field private final rootX:S

.field private final rootY:S

.field private final state:Lcom/winlator/core/Bitmask;

.field private final timestamp:I


# direct methods
.method public constructor <init>(IBLcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;SSSSLcom/winlator/core/Bitmask;)V
    .registers 13
    .param p1, "code"    # I
    .param p2, "detail"    # B
    .param p3, "root"    # Lcom/winlator/xserver/Window;
    .param p4, "event"    # Lcom/winlator/xserver/Window;
    .param p5, "child"    # Lcom/winlator/xserver/Window;
    .param p6, "rootX"    # S
    .param p7, "rootY"    # S
    .param p8, "eventX"    # S
    .param p9, "eventY"    # S
    .param p10, "state"    # Lcom/winlator/core/Bitmask;

    .line 23
    invoke-direct {p0, p1}, Lcom/winlator/xserver/events/Event;-><init>(I)V

    .line 24
    iput-byte p2, p0, Lcom/winlator/xserver/events/InputDeviceEvent;->detail:B

    .line 25
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    long-to-int v0, v0

    iput v0, p0, Lcom/winlator/xserver/events/InputDeviceEvent;->timestamp:I

    .line 26
    iput-object p3, p0, Lcom/winlator/xserver/events/InputDeviceEvent;->root:Lcom/winlator/xserver/Window;

    .line 27
    iput-object p4, p0, Lcom/winlator/xserver/events/InputDeviceEvent;->event:Lcom/winlator/xserver/Window;

    .line 28
    iput-object p5, p0, Lcom/winlator/xserver/events/InputDeviceEvent;->child:Lcom/winlator/xserver/Window;

    .line 29
    iput-short p6, p0, Lcom/winlator/xserver/events/InputDeviceEvent;->rootX:S

    .line 30
    iput-short p7, p0, Lcom/winlator/xserver/events/InputDeviceEvent;->rootY:S

    .line 31
    iput-short p8, p0, Lcom/winlator/xserver/events/InputDeviceEvent;->eventX:S

    .line 32
    iput-short p9, p0, Lcom/winlator/xserver/events/InputDeviceEvent;->eventY:S

    .line 33
    iput-object p10, p0, Lcom/winlator/xserver/events/InputDeviceEvent;->state:Lcom/winlator/core/Bitmask;

    .line 34
    return-void
.end method


# virtual methods
.method public send(SLcom/winlator/xconnector/XOutputStream;)V
    .registers 6
    .param p1, "sequenceNumber"    # S
    .param p2, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 38
    invoke-virtual {p2}, Lcom/winlator/xconnector/XOutputStream;->lock()Lcom/winlator/xconnector/XStreamLock;

    move-result-object v0

    .line 39
    .local v0, "lock":Lcom/winlator/xconnector/XStreamLock;
    :try_start_4
    iget-byte v1, p0, Lcom/winlator/xserver/events/Event;->code:B

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 40
    iget-byte v1, p0, Lcom/winlator/xserver/events/InputDeviceEvent;->detail:B

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 41
    invoke-virtual {p2, p1}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 42
    iget v1, p0, Lcom/winlator/xserver/events/InputDeviceEvent;->timestamp:I

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 43
    iget-object v1, p0, Lcom/winlator/xserver/events/InputDeviceEvent;->root:Lcom/winlator/xserver/Window;

    iget v1, v1, Lcom/winlator/xserver/XResource;->id:I

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 44
    iget-object v1, p0, Lcom/winlator/xserver/events/InputDeviceEvent;->event:Lcom/winlator/xserver/Window;

    iget v1, v1, Lcom/winlator/xserver/XResource;->id:I

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 45
    iget-object v1, p0, Lcom/winlator/xserver/events/InputDeviceEvent;->child:Lcom/winlator/xserver/Window;

    const/4 v2, 0x0

    if-eqz v1, :cond_30

    iget-object v1, p0, Lcom/winlator/xserver/events/InputDeviceEvent;->child:Lcom/winlator/xserver/Window;

    iget v1, v1, Lcom/winlator/xserver/XResource;->id:I

    goto :goto_31

    .line 38
    :catchall_2e
    move-exception v1

    goto :goto_5f

    .line 45
    :cond_30
    move v1, v2

    :goto_31
    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 46
    iget-short v1, p0, Lcom/winlator/xserver/events/InputDeviceEvent;->rootX:S

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 47
    iget-short v1, p0, Lcom/winlator/xserver/events/InputDeviceEvent;->rootY:S

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 48
    iget-short v1, p0, Lcom/winlator/xserver/events/InputDeviceEvent;->eventX:S

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 49
    iget-short v1, p0, Lcom/winlator/xserver/events/InputDeviceEvent;->eventY:S

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 50
    iget-object v1, p0, Lcom/winlator/xserver/events/InputDeviceEvent;->state:Lcom/winlator/core/Bitmask;

    invoke-virtual {v1}, Lcom/winlator/core/Bitmask;->getBits()I

    move-result v1

    int-to-short v1, v1

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 51
    const/4 v1, 0x1

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 52
    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V
    :try_end_59
    .catchall {:try_start_4 .. :try_end_59} :catchall_2e

    .line 53
    if-eqz v0, :cond_5e

    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V

    .line 54
    .end local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_5e
    return-void

    .line 38
    .restart local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :goto_5f
    if-eqz v0, :cond_69

    :try_start_61
    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V
    :try_end_64
    .catchall {:try_start_61 .. :try_end_64} :catchall_65

    goto :goto_69

    :catchall_65
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_69
    :goto_69
    throw v1
.end method
