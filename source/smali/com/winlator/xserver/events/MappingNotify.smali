.class public Lcom/winlator/xserver/events/MappingNotify;
.super Lcom/winlator/xserver/events/Event;
.source "MappingNotify.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/winlator/xserver/events/MappingNotify$Request;
    }
.end annotation


# instance fields
.field private final count:B

.field private final firstKeycode:B

.field private final request:Lcom/winlator/xserver/events/MappingNotify$Request;


# direct methods
.method public constructor <init>(Lcom/winlator/xserver/events/MappingNotify$Request;BI)V
    .registers 5
    .param p1, "request"    # Lcom/winlator/xserver/events/MappingNotify$Request;
    .param p2, "firstKeycode"    # B
    .param p3, "count"    # I

    .line 15
    const/16 v0, 0x22

    invoke-direct {p0, v0}, Lcom/winlator/xserver/events/Event;-><init>(I)V

    .line 16
    iput-object p1, p0, Lcom/winlator/xserver/events/MappingNotify;->request:Lcom/winlator/xserver/events/MappingNotify$Request;

    .line 17
    iput-byte p2, p0, Lcom/winlator/xserver/events/MappingNotify;->firstKeycode:B

    .line 18
    int-to-byte v0, p3

    iput-byte v0, p0, Lcom/winlator/xserver/events/MappingNotify;->count:B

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
    iget-object v1, p0, Lcom/winlator/xserver/events/MappingNotify;->request:Lcom/winlator/xserver/events/MappingNotify$Request;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    int-to-byte v1, v1

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 28
    iget-byte v1, p0, Lcom/winlator/xserver/events/MappingNotify;->firstKeycode:B

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 29
    iget-byte v1, p0, Lcom/winlator/xserver/events/MappingNotify;->count:B

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 30
    const/16 v1, 0x19

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XOutputStream;->writePad(I)V
    :try_end_29
    .catchall {:try_start_4 .. :try_end_29} :catchall_2f

    .line 31
    if-eqz v0, :cond_2e

    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V

    .line 32
    .end local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_2e
    return-void

    .line 23
    .restart local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :catchall_2f
    move-exception v1

    if-eqz v0, :cond_3a

    :try_start_32
    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_36

    goto :goto_3a

    :catchall_36
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3a
    :goto_3a
    throw v1
.end method
