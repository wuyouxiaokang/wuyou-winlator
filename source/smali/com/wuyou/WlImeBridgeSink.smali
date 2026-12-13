.class public final Lcom/wuyou/WlImeBridgeSink;
.super Ljava/lang/Object;
.source "WlImeBridgeSink.java"

# interfaces
.implements Lcom/wuyou/WlImeBridge$WlTextSink;


# instance fields
.field private final activity:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/winlator/XServerDisplayActivity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/winlator/XServerDisplayActivity;)V
    .registers 3

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/wuyou/WlImeBridgeSink;->activity:Ljava/lang/ref/WeakReference;

    .line 13
    return-void
.end method


# virtual methods
.method public onText(Ljava/lang/String;)V
    .registers 4

    .line 17
    iget-object v0, p0, Lcom/wuyou/WlImeBridgeSink;->activity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/winlator/XServerDisplayActivity;

    .line 18
    if-eqz v0, :cond_17

    if-eqz p1, :cond_17

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_13

    goto :goto_17

    .line 19
    :cond_13
    invoke-virtual {v0, p1}, Lcom/winlator/XServerDisplayActivity;->wlSendText(Ljava/lang/String;)V

    .line 20
    return-void

    .line 18
    :cond_17
    :goto_17
    return-void
.end method
