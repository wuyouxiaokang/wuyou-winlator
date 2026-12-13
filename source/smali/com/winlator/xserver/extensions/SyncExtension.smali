.class public Lcom/winlator/xserver/extensions/SyncExtension;
.super Lcom/winlator/xserver/extensions/Extension;
.source "SyncExtension.java"


# instance fields
.field private final fences:Landroid/util/SparseBooleanArray;


# direct methods
.method public constructor <init>(Lcom/winlator/xserver/XServer;B)V
    .registers 4
    .param p1, "xServer"    # Lcom/winlator/xserver/XServer;
    .param p2, "majorOpcode"    # B

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/winlator/xserver/extensions/Extension;-><init>(Lcom/winlator/xserver/XServer;B)V

    .line 19
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Lcom/winlator/xserver/extensions/SyncExtension;->fences:Landroid/util/SparseBooleanArray;

    .line 31
    return-void
.end method

.method private awaitFence(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 11
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 102
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->getRemainingRequestLength()I

    move-result v0

    .line 103
    .local v0, "length":I
    div-int/lit8 v1, v0, 0x4

    new-array v1, v1, [I

    .line 104
    .local v1, "ids":[I
    const/4 v2, 0x0

    .line 106
    .local v2, "i":I
    :goto_9
    if-eqz v0, :cond_17

    .line 107
    add-int/lit8 v3, v2, 0x1

    .end local v2    # "i":I
    .local v3, "i":I
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v4

    aput v4, v1, v2

    .line 108
    add-int/lit8 v0, v0, -0x4

    move v2, v3

    goto :goto_9

    .line 111
    .end local v3    # "i":I
    .restart local v2    # "i":I
    :cond_17
    const/4 v3, 0x0

    .line 112
    .local v3, "busyWaitIter":I
    :goto_18
    invoke-direct {p0, v1}, Lcom/winlator/xserver/extensions/SyncExtension;->isAnyTriggered([I)Z

    move-result v4

    if-nez v4, :cond_35

    .line 114
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "busyWaitIter":I
    .local v4, "busyWaitIter":I
    const/16 v5, 0x1f4

    if-ge v3, v5, :cond_2a

    .line 115
    :try_start_24
    invoke-static {}, Ljava/lang/Thread;->yield()V

    goto :goto_31

    .line 119
    :catch_28
    move-exception v3

    goto :goto_33

    .line 117
    :cond_2a
    sget-object v3, Ljava/util/concurrent/TimeUnit;->MICROSECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x64

    invoke-virtual {v3, v5, v6}, Ljava/util/concurrent/TimeUnit;->sleep(J)V
    :try_end_31
    .catch Ljava/lang/InterruptedException; {:try_start_24 .. :try_end_31} :catch_28

    .line 121
    :goto_31
    move v3, v4

    goto :goto_18

    .line 119
    :goto_33
    nop

    .line 120
    .local v3, "e":Ljava/lang/InterruptedException;
    move v3, v4

    .line 123
    .end local v4    # "busyWaitIter":I
    .local v3, "busyWaitIter":I
    :cond_35
    return-void
.end method

.method private createFence(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 8
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 60
    iget-object v0, p0, Lcom/winlator/xserver/extensions/SyncExtension;->fences:Landroid/util/SparseBooleanArray;

    monitor-enter v0

    .line 61
    const/4 v1, 0x4

    :try_start_4
    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 62
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v1

    .line 64
    .local v1, "id":I
    iget-object v2, p0, Lcom/winlator/xserver/extensions/SyncExtension;->fences:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseBooleanArray;->indexOfKey(I)I

    move-result v2

    if-gez v2, :cond_2a

    .line 66
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readByte()B

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1b

    goto :goto_1c

    :cond_1b
    const/4 v3, 0x0

    :goto_1c
    move v2, v3

    .line 67
    .local v2, "initiallyTriggered":Z
    const/4 v3, 0x3

    invoke-virtual {p2, v3}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 69
    iget-object v3, p0, Lcom/winlator/xserver/extensions/SyncExtension;->fences:Landroid/util/SparseBooleanArray;

    invoke-virtual {v3, v1, v2}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 70
    .end local v1    # "id":I
    .end local v2    # "initiallyTriggered":Z
    monitor-exit v0

    .line 71
    return-void

    .line 70
    :catchall_28
    move-exception v1

    goto :goto_30

    .line 64
    .restart local v1    # "id":I
    :cond_2a
    new-instance v2, Lcom/winlator/xserver/errors/BadIdChoice;

    invoke-direct {v2, v1}, Lcom/winlator/xserver/errors/BadIdChoice;-><init>(I)V

    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 70
    .end local v1    # "id":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :goto_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_4 .. :try_end_31} :catchall_28

    throw v1
.end method

.method private destroyFence(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 7
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 94
    iget-object v0, p0, Lcom/winlator/xserver/extensions/SyncExtension;->fences:Landroid/util/SparseBooleanArray;

    monitor-enter v0

    .line 95
    :try_start_3
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v1

    .line 96
    .local v1, "id":I
    iget-object v2, p0, Lcom/winlator/xserver/extensions/SyncExtension;->fences:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseBooleanArray;->indexOfKey(I)I

    move-result v2

    if-ltz v2, :cond_18

    .line 97
    iget-object v2, p0, Lcom/winlator/xserver/extensions/SyncExtension;->fences:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseBooleanArray;->delete(I)V

    .line 98
    .end local v1    # "id":I
    monitor-exit v0

    .line 99
    return-void

    .line 98
    :catchall_16
    move-exception v1

    goto :goto_1e

    .line 96
    .restart local v1    # "id":I
    :cond_18
    new-instance v2, Lcom/winlator/xserver/errors/BadFence;

    invoke-direct {v2, v1}, Lcom/winlator/xserver/errors/BadFence;-><init>(I)V

    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 98
    .end local v1    # "id":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :goto_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_16

    throw v1
.end method

.method private isAnyTriggered([I)Z
    .registers 8
    .param p1, "ids"    # [I

    .line 50
    iget-object v0, p0, Lcom/winlator/xserver/extensions/SyncExtension;->fences:Landroid/util/SparseBooleanArray;

    monitor-enter v0

    .line 51
    :try_start_3
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_6
    if-ge v3, v1, :cond_29

    aget v4, p1, v3

    .line 52
    .local v4, "id":I
    iget-object v5, p0, Lcom/winlator/xserver/extensions/SyncExtension;->fences:Landroid/util/SparseBooleanArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseBooleanArray;->indexOfKey(I)I

    move-result v5

    if-ltz v5, :cond_23

    .line 53
    iget-object v5, p0, Lcom/winlator/xserver/extensions/SyncExtension;->fences:Landroid/util/SparseBooleanArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v5

    if-eqz v5, :cond_1f

    monitor-exit v0

    const/4 v0, 0x1

    return v0

    .line 56
    .end local v4    # "id":I
    :catchall_1d
    move-exception v1

    goto :goto_2b

    .line 53
    .restart local v4    # "id":I
    :cond_1f
    nop

    .line 51
    .end local v4    # "id":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 52
    .restart local v4    # "id":I
    :cond_23
    new-instance v1, Lcom/winlator/xserver/errors/BadFence;

    invoke-direct {v1, v4}, Lcom/winlator/xserver/errors/BadFence;-><init>(I)V

    .end local p1    # "ids":[I
    throw v1

    .line 55
    .end local v4    # "id":I
    .restart local p1    # "ids":[I
    :cond_29
    monitor-exit v0

    return v2

    .line 56
    :goto_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_1d

    throw v1
.end method

.method private resetFence(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 9
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 82
    iget-object v0, p0, Lcom/winlator/xserver/extensions/SyncExtension;->fences:Landroid/util/SparseBooleanArray;

    monitor-enter v0

    .line 83
    :try_start_3
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v1

    .line 84
    .local v1, "id":I
    iget-object v2, p0, Lcom/winlator/xserver/extensions/SyncExtension;->fences:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseBooleanArray;->indexOfKey(I)I

    move-result v2

    if-ltz v2, :cond_27

    .line 86
    iget-object v2, p0, Lcom/winlator/xserver/extensions/SyncExtension;->fences:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v2

    .line 87
    .local v2, "triggered":Z
    if-eqz v2, :cond_21

    .line 89
    iget-object v3, p0, Lcom/winlator/xserver/extensions/SyncExtension;->fences:Landroid/util/SparseBooleanArray;

    const/4 v4, 0x0

    invoke-virtual {v3, v1, v4}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 90
    .end local v1    # "id":I
    .end local v2    # "triggered":Z
    monitor-exit v0

    .line 91
    return-void

    .line 90
    :catchall_1f
    move-exception v1

    goto :goto_2d

    .line 87
    .restart local v1    # "id":I
    .restart local v2    # "triggered":Z
    :cond_21
    new-instance v3, Lcom/winlator/xserver/errors/BadMatch;

    invoke-direct {v3}, Lcom/winlator/xserver/errors/BadMatch;-><init>()V

    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v3

    .line 84
    .end local v2    # "triggered":Z
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :cond_27
    new-instance v2, Lcom/winlator/xserver/errors/BadFence;

    invoke-direct {v2, v1}, Lcom/winlator/xserver/errors/BadFence;-><init>(I)V

    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 90
    .end local v1    # "id":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_3 .. :try_end_2e} :catchall_1f

    throw v1
.end method

.method private triggerFence(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 8
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 74
    iget-object v0, p0, Lcom/winlator/xserver/extensions/SyncExtension;->fences:Landroid/util/SparseBooleanArray;

    monitor-enter v0

    .line 75
    :try_start_3
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v1

    .line 76
    .local v1, "id":I
    iget-object v2, p0, Lcom/winlator/xserver/extensions/SyncExtension;->fences:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseBooleanArray;->indexOfKey(I)I

    move-result v2

    if-ltz v2, :cond_19

    .line 77
    iget-object v2, p0, Lcom/winlator/xserver/extensions/SyncExtension;->fences:Landroid/util/SparseBooleanArray;

    const/4 v3, 0x1

    invoke-virtual {v2, v1, v3}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 78
    .end local v1    # "id":I
    monitor-exit v0

    .line 79
    return-void

    .line 78
    :catchall_17
    move-exception v1

    goto :goto_1f

    .line 76
    .restart local v1    # "id":I
    :cond_19
    new-instance v2, Lcom/winlator/xserver/errors/BadFence;

    invoke-direct {v2, v1}, Lcom/winlator/xserver/errors/BadFence;-><init>(I)V

    .end local p1    # "client":Lcom/winlator/xserver/XClient;
    .end local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .end local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    throw v2

    .line 78
    .end local v1    # "id":I
    .restart local p1    # "client":Lcom/winlator/xserver/XClient;
    .restart local p2    # "inputStream":Lcom/winlator/xconnector/XInputStream;
    .restart local p3    # "outputStream":Lcom/winlator/xconnector/XOutputStream;
    :goto_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_17

    throw v1
.end method


# virtual methods
.method public getErrorCount()B
    .registers 2

    .line 40
    const/4 v0, 0x1

    return v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 35
    const-string v0, "SYNC"

    return-object v0
.end method

.method public handleRequest(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 6
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 127
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->getRequestData()B

    move-result v0

    .line 128
    .local v0, "opcode":I
    packed-switch v0, :pswitch_data_22

    .line 145
    :pswitch_7
    new-instance v1, Lcom/winlator/xserver/errors/BadImplementation;

    invoke-direct {v1}, Lcom/winlator/xserver/errors/BadImplementation;-><init>()V

    throw v1

    .line 142
    :pswitch_d
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/xserver/extensions/SyncExtension;->awaitFence(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V

    .line 143
    goto :goto_21

    .line 139
    :pswitch_11
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/xserver/extensions/SyncExtension;->destroyFence(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V

    .line 140
    goto :goto_21

    .line 136
    :pswitch_15
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/xserver/extensions/SyncExtension;->resetFence(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V

    .line 137
    goto :goto_21

    .line 133
    :pswitch_19
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/xserver/extensions/SyncExtension;->triggerFence(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V

    .line 134
    goto :goto_21

    .line 130
    :pswitch_1d
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/xserver/extensions/SyncExtension;->createFence(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V

    .line 131
    nop

    .line 147
    :goto_21
    return-void

    :pswitch_data_22
    .packed-switch 0xe
        :pswitch_1d
        :pswitch_19
        :pswitch_15
        :pswitch_11
        :pswitch_7
        :pswitch_d
    .end packed-switch
.end method

.method public setTriggered(I)V
    .registers 5
    .param p1, "id"    # I

    .line 44
    iget-object v0, p0, Lcom/winlator/xserver/extensions/SyncExtension;->fences:Landroid/util/SparseBooleanArray;

    monitor-enter v0

    .line 45
    :try_start_3
    iget-object v1, p0, Lcom/winlator/xserver/extensions/SyncExtension;->fences:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseBooleanArray;->indexOfKey(I)I

    move-result v1

    if-ltz v1, :cond_14

    iget-object v1, p0, Lcom/winlator/xserver/extensions/SyncExtension;->fences:Landroid/util/SparseBooleanArray;

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v2}, Landroid/util/SparseBooleanArray;->put(IZ)V

    goto :goto_14

    .line 46
    :catchall_12
    move-exception v1

    goto :goto_16

    :cond_14
    :goto_14
    monitor-exit v0

    .line 47
    return-void

    .line 46
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_12

    throw v1
.end method
