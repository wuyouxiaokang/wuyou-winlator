.class Lcom/winlator/xserver/XServer$MultiXLock;
.super Ljava/lang/Object;
.source "XServer.java"

# interfaces
.implements Lcom/winlator/xserver/XLock;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/winlator/xserver/XServer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MultiXLock"
.end annotation


# instance fields
.field private final lockables:[Lcom/winlator/xserver/XServer$Lockable;

.field final synthetic this$0:Lcom/winlator/xserver/XServer;


# direct methods
.method private constructor <init>(Lcom/winlator/xserver/XServer;[Lcom/winlator/xserver/XServer$Lockable;)V
    .registers 7
    .param p2, "lockables"    # [Lcom/winlator/xserver/XServer$Lockable;

    .line 118
    iput-object p1, p0, Lcom/winlator/xserver/XServer$MultiXLock;->this$0:Lcom/winlator/xserver/XServer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    iput-object p2, p0, Lcom/winlator/xserver/XServer$MultiXLock;->lockables:[Lcom/winlator/xserver/XServer$Lockable;

    .line 120
    array-length v0, p2

    const/4 v1, 0x0

    :goto_9
    if-ge v1, v0, :cond_1d

    aget-object v2, p2, v1

    .local v2, "lockable":Lcom/winlator/xserver/XServer$Lockable;
    # getter for: Lcom/winlator/xserver/XServer;->locks:Ljava/util/EnumMap;
    invoke-static {p1}, Lcom/winlator/xserver/XServer;->access$000(Lcom/winlator/xserver/XServer;)Ljava/util/EnumMap;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .end local v2    # "lockable":Lcom/winlator/xserver/XServer$Lockable;
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 121
    :cond_1d
    return-void
.end method

.method synthetic constructor <init>(Lcom/winlator/xserver/XServer;[Lcom/winlator/xserver/XServer$Lockable;Lcom/winlator/xserver/XServer$1;)V
    .registers 4
    .param p1, "x0"    # Lcom/winlator/xserver/XServer;
    .param p2, "x1"    # [Lcom/winlator/xserver/XServer$Lockable;
    .param p3, "x2"    # Lcom/winlator/xserver/XServer$1;

    .line 115
    invoke-direct {p0, p1, p2}, Lcom/winlator/xserver/XServer$MultiXLock;-><init>(Lcom/winlator/xserver/XServer;[Lcom/winlator/xserver/XServer$Lockable;)V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 4

    .line 125
    iget-object v0, p0, Lcom/winlator/xserver/XServer$MultiXLock;->lockables:[Lcom/winlator/xserver/XServer$Lockable;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_5
    if-ltz v0, :cond_1d

    .line 126
    iget-object v1, p0, Lcom/winlator/xserver/XServer$MultiXLock;->this$0:Lcom/winlator/xserver/XServer;

    # getter for: Lcom/winlator/xserver/XServer;->locks:Ljava/util/EnumMap;
    invoke-static {v1}, Lcom/winlator/xserver/XServer;->access$000(Lcom/winlator/xserver/XServer;)Ljava/util/EnumMap;

    move-result-object v1

    iget-object v2, p0, Lcom/winlator/xserver/XServer$MultiXLock;->lockables:[Lcom/winlator/xserver/XServer$Lockable;

    aget-object v2, v2, v0

    invoke-virtual {v1, v2}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 125
    add-int/lit8 v0, v0, -0x1

    goto :goto_5

    :cond_1d
    nop

    .line 128
    .end local v0    # "i":I
    return-void
.end method
