.class public Lcom/winlator/sysvshm/SysVSharedMemory;
.super Ljava/lang/Object;
.source "SysVSharedMemory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;
    }
.end annotation


# instance fields
.field private maxSHMemoryId:I

.field private final shmemories:Landroid/util/SparseArray;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 14
    const-string v0, "winlator"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 15
    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/winlator/sysvshm/SysVSharedMemory;->shmemories:Landroid/util/SparseArray;

    .line 11
    const/4 v0, 0x0

    iput v0, p0, Lcom/winlator/sysvshm/SysVSharedMemory;->maxSHMemoryId:I

    return-void
.end method

.method private static native ashmemCreateRegion(IJ)I
.end method

.method public static native createMemoryFd(Ljava/lang/String;I)I
.end method

.method public static native mapSHMSegment(IJIZ)Ljava/nio/ByteBuffer;
.end method

.method public static native unmapSHMSegment(Ljava/nio/ByteBuffer;J)V
.end method


# virtual methods
.method public attach(I)Ljava/nio/ByteBuffer;
    .registers 9
    .param p1, "shmid"    # I

    .line 65
    iget-object v0, p0, Lcom/winlator/sysvshm/SysVSharedMemory;->shmemories:Landroid/util/SparseArray;

    monitor-enter v0

    .line 66
    :try_start_3
    iget-object v1, p0, Lcom/winlator/sysvshm/SysVSharedMemory;->shmemories:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;

    .line 67
    .local v1, "shmemory":Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;
    if-eqz v1, :cond_2d

    .line 68
    # getter for: Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->data:Ljava/nio/ByteBuffer;
    invoke-static {v1}, Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->access$300(Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;)Ljava/nio/ByteBuffer;

    move-result-object v2

    if-nez v2, :cond_27

    # getter for: Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->fd:I
    invoke-static {v1}, Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->access$000(Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;)I

    move-result v2

    # getter for: Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->size:J
    invoke-static {v1}, Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->access$200(Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;)J

    move-result-wide v3

    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-static {v2, v3, v4, v5, v6}, Lcom/winlator/sysvshm/SysVSharedMemory;->mapSHMSegment(IJIZ)Ljava/nio/ByteBuffer;

    move-result-object v2

    # setter for: Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->data:Ljava/nio/ByteBuffer;
    invoke-static {v1, v2}, Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->access$302(Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    goto :goto_27

    .line 72
    .end local v1    # "shmemory":Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;
    :catchall_25
    move-exception v1

    goto :goto_30

    .line 69
    .restart local v1    # "shmemory":Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;
    :cond_27
    :goto_27
    # getter for: Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->data:Ljava/nio/ByteBuffer;
    invoke-static {v1}, Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->access$300(Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;)Ljava/nio/ByteBuffer;

    move-result-object v2

    monitor-exit v0

    return-object v2

    .line 71
    :cond_2d
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    .line 72
    .end local v1    # "shmemory":Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;
    :goto_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_3 .. :try_end_31} :catchall_25

    throw v1
.end method

.method public delete(I)V
    .registers 6
    .param p1, "shmid"    # I

    .line 46
    iget-object v0, p0, Lcom/winlator/sysvshm/SysVSharedMemory;->shmemories:Landroid/util/SparseArray;

    monitor-enter v0

    .line 47
    :try_start_3
    iget-object v1, p0, Lcom/winlator/sysvshm/SysVSharedMemory;->shmemories:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;

    .line 48
    .local v1, "shmemory":Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;
    if-eqz v1, :cond_26

    .line 49
    # getter for: Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->fd:I
    invoke-static {v1}, Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->access$000(Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_21

    .line 50
    # getter for: Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->fd:I
    invoke-static {v1}, Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->access$000(Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;)I

    move-result v2

    invoke-static {v2}, Lcom/winlator/xconnector/XConnectorEpoll;->closeFd(I)V

    .line 51
    # setter for: Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->fd:I
    invoke-static {v1, v3}, Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->access$002(Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;I)I

    goto :goto_21

    .line 55
    .end local v1    # "shmemory":Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;
    :catchall_1f
    move-exception v1

    goto :goto_28

    .line 53
    .restart local v1    # "shmemory":Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;
    :cond_21
    :goto_21
    iget-object v2, p0, Lcom/winlator/sysvshm/SysVSharedMemory;->shmemories:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 55
    .end local v1    # "shmemory":Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;
    :cond_26
    monitor-exit v0

    .line 56
    return-void

    .line 55
    :goto_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_1f

    throw v1
.end method

.method public deleteAll()V
    .registers 4

    .line 59
    iget-object v0, p0, Lcom/winlator/sysvshm/SysVSharedMemory;->shmemories:Landroid/util/SparseArray;

    monitor-enter v0

    .line 60
    :try_start_3
    iget-object v1, p0, Lcom/winlator/sysvshm/SysVSharedMemory;->shmemories:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_b
    nop

    if-ltz v1, :cond_1c

    iget-object v2, p0, Lcom/winlator/sysvshm/SysVSharedMemory;->shmemories:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/winlator/sysvshm/SysVSharedMemory;->delete(I)V

    add-int/lit8 v1, v1, -0x1

    goto :goto_b

    .line 61
    .end local v1    # "i":I
    :catchall_1a
    move-exception v1

    goto :goto_1e

    :cond_1c
    monitor-exit v0

    .line 62
    return-void

    .line 61
    :goto_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_1a

    throw v1
.end method

.method public detach(Ljava/nio/ByteBuffer;)V
    .registers 8
    .param p1, "data"    # Ljava/nio/ByteBuffer;

    .line 76
    iget-object v0, p0, Lcom/winlator/sysvshm/SysVSharedMemory;->shmemories:Landroid/util/SparseArray;

    monitor-enter v0

    .line 77
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_4
    :try_start_4
    iget-object v2, p0, Lcom/winlator/sysvshm/SysVSharedMemory;->shmemories:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_36

    .line 78
    iget-object v2, p0, Lcom/winlator/sysvshm/SysVSharedMemory;->shmemories:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;

    .line 79
    .local v2, "shmemory":Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;
    # getter for: Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->data:Ljava/nio/ByteBuffer;
    invoke-static {v2}, Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->access$300(Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;)Ljava/nio/ByteBuffer;

    move-result-object v3

    if-ne v3, p1, :cond_32

    .line 80
    # getter for: Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->data:Ljava/nio/ByteBuffer;
    invoke-static {v2}, Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->access$300(Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;)Ljava/nio/ByteBuffer;

    move-result-object v3

    if-eqz v3, :cond_36

    .line 81
    # getter for: Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->data:Ljava/nio/ByteBuffer;
    invoke-static {v2}, Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->access$300(Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;)Ljava/nio/ByteBuffer;

    move-result-object v3

    # getter for: Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->size:J
    invoke-static {v2}, Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->access$200(Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;)J

    move-result-wide v4

    invoke-static {v3, v4, v5}, Lcom/winlator/sysvshm/SysVSharedMemory;->unmapSHMSegment(Ljava/nio/ByteBuffer;J)V

    .line 82
    const/4 v3, 0x0

    # setter for: Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->data:Ljava/nio/ByteBuffer;
    invoke-static {v2, v3}, Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->access$302(Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    goto :goto_36

    .line 87
    .end local v1    # "i":I
    .end local v2    # "shmemory":Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;
    :catchall_30
    move-exception v1

    goto :goto_38

    .line 79
    .restart local v1    # "i":I
    .restart local v2    # "shmemory":Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;
    :cond_32
    nop

    .line 77
    .end local v2    # "shmemory":Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 87
    .end local v1    # "i":I
    :cond_36
    :goto_36
    monitor-exit v0

    .line 88
    return-void

    .line 87
    :goto_38
    monitor-exit v0
    :try_end_39
    .catchall {:try_start_4 .. :try_end_39} :catchall_30

    throw v1
.end method

.method public get(J)I
    .registers 9
    .param p1, "size"    # J

    .line 31
    iget-object v0, p0, Lcom/winlator/sysvshm/SysVSharedMemory;->shmemories:Landroid/util/SparseArray;

    monitor-enter v0

    .line 32
    :try_start_3
    iget-object v1, p0, Lcom/winlator/sysvshm/SysVSharedMemory;->shmemories:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    .line 33
    .local v1, "index":I
    invoke-static {v1, p1, p2}, Lcom/winlator/sysvshm/SysVSharedMemory;->ashmemCreateRegion(IJ)I

    move-result v2

    .line 34
    .local v2, "fd":I
    if-gez v2, :cond_14

    monitor-exit v0

    const/4 v0, -0x1

    return v0

    .line 42
    .end local v1    # "index":I
    .end local v2    # "fd":I
    :catchall_12
    move-exception v1

    goto :goto_2d

    .line 36
    .restart local v1    # "index":I
    .restart local v2    # "fd":I
    :cond_14
    new-instance v3, Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;-><init>(Lcom/winlator/sysvshm/SysVSharedMemory$1;)V

    .line 37
    .local v3, "shmemory":Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;
    iget v4, p0, Lcom/winlator/sysvshm/SysVSharedMemory;->maxSHMemoryId:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lcom/winlator/sysvshm/SysVSharedMemory;->maxSHMemoryId:I

    .line 38
    .local v4, "id":I
    # setter for: Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->fd:I
    invoke-static {v3, v2}, Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->access$002(Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;I)I

    .line 39
    # setter for: Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->size:J
    invoke-static {v3, p1, p2}, Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->access$202(Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;J)J

    .line 40
    iget-object v5, p0, Lcom/winlator/sysvshm/SysVSharedMemory;->shmemories:Landroid/util/SparseArray;

    invoke-virtual {v5, v4, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 41
    monitor-exit v0

    return v4

    .line 42
    .end local v1    # "index":I
    .end local v2    # "fd":I
    .end local v3    # "shmemory":Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;
    .end local v4    # "id":I
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_3 .. :try_end_2e} :catchall_12

    throw v1
.end method

.method public getFd(I)I
    .registers 5
    .param p1, "shmid"    # I

    .line 24
    iget-object v0, p0, Lcom/winlator/sysvshm/SysVSharedMemory;->shmemories:Landroid/util/SparseArray;

    monitor-enter v0

    .line 25
    :try_start_3
    iget-object v1, p0, Lcom/winlator/sysvshm/SysVSharedMemory;->shmemories:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;

    .line 26
    .local v1, "shmemory":Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;
    if-eqz v1, :cond_14

    # getter for: Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->fd:I
    invoke-static {v1}, Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;->access$000(Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;)I

    move-result v2

    goto :goto_15

    .line 27
    .end local v1    # "shmemory":Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;
    :catchall_12
    move-exception v1

    goto :goto_17

    .line 26
    .restart local v1    # "shmemory":Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;
    :cond_14
    const/4 v2, -0x1

    :goto_15
    monitor-exit v0

    return v2

    .line 27
    .end local v1    # "shmemory":Lcom/winlator/sysvshm/SysVSharedMemory$SHMemory;
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_12

    throw v1
.end method
