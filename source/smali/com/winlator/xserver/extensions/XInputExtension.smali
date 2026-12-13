.class public Lcom/winlator/xserver/extensions/XInputExtension;
.super Lcom/winlator/xserver/extensions/Extension;
.source "XInputExtension.java"

# interfaces
.implements Lcom/winlator/xserver/XResourceManager$OnResourceLifecycleListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/winlator/xserver/extensions/XInputExtension$DeviceID;,
        Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;,
        Lcom/winlator/xserver/extensions/XInputExtension$DeviceClass;
    }
.end annotation


# instance fields
.field private final events:Ljava/util/List;

.field private final onDestroyClientListener:Lcom/winlator/core/Callback;


# direct methods
.method public static synthetic $r8$lambda$k4ZSA9wTqvuiMQOrefXJ6ZdSUpk(Lcom/winlator/xserver/extensions/XInputExtension;Lcom/winlator/xserver/XClient;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/winlator/xserver/extensions/XInputExtension;->lambda$new$0(Lcom/winlator/xserver/XClient;)V

    return-void
.end method

.method public constructor <init>(Lcom/winlator/xserver/XServer;B)V
    .registers 4
    .param p1, "xServer"    # Lcom/winlator/xserver/XServer;
    .param p2, "majorOpcode"    # B

    .line 43
    invoke-direct {p0, p1, p2}, Lcom/winlator/xserver/extensions/Extension;-><init>(Lcom/winlator/xserver/XServer;B)V

    .line 34
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/winlator/xserver/extensions/XInputExtension;->events:Ljava/util/List;

    .line 35
    new-instance v0, Lcom/winlator/xserver/extensions/XInputExtension$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/winlator/xserver/extensions/XInputExtension$$ExternalSyntheticLambda0;-><init>(Lcom/winlator/xserver/extensions/XInputExtension;)V

    iput-object v0, p0, Lcom/winlator/xserver/extensions/XInputExtension;->onDestroyClientListener:Lcom/winlator/core/Callback;

    .line 44
    iget-object v0, p1, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    invoke-virtual {v0, p0}, Lcom/winlator/xserver/XResourceManager;->addOnResourceLifecycleListener(Lcom/winlator/xserver/XResourceManager$OnResourceLifecycleListener;)V

    .line 45
    return-void
.end method

.method private getClientPointer(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 8
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 88
    const/4 v0, 0x4

    invoke-virtual {p2, v0}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 90
    invoke-virtual {p3}, Lcom/winlator/xconnector/XOutputStream;->lock()Lcom/winlator/xconnector/XStreamLock;

    move-result-object v0

    .line 91
    .local v0, "lock":Lcom/winlator/xconnector/XStreamLock;
    const/4 v1, 0x1

    :try_start_9
    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 92
    const/4 v2, 0x0

    invoke-virtual {p3, v2}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 93
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->getSequenceNumber()S

    move-result v3

    invoke-virtual {p3, v3}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 94
    invoke-virtual {p3, v2}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 95
    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 96
    invoke-virtual {p3, v2}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 97
    sget-object v1, Lcom/winlator/xserver/extensions/XInputExtension$DeviceID;->MASTER_POINTER:Lcom/winlator/xserver/extensions/XInputExtension$DeviceID;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    int-to-short v1, v1

    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 98
    const/16 v1, 0x14

    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writePad(I)V
    :try_end_2f
    .catchall {:try_start_9 .. :try_end_2f} :catchall_35

    .line 99
    if-eqz v0, :cond_34

    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V

    .line 100
    .end local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_34
    return-void

    .line 90
    .restart local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :catchall_35
    move-exception v1

    if-eqz v0, :cond_40

    :try_start_38
    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V
    :try_end_3b
    .catchall {:try_start_38 .. :try_end_3b} :catchall_3c

    goto :goto_40

    :catchall_3c
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_40
    :goto_40
    throw v1
.end method

.method private getExtensionVersion(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 8
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 73
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->skipRequest()V

    .line 75
    invoke-virtual {p3}, Lcom/winlator/xconnector/XOutputStream;->lock()Lcom/winlator/xconnector/XStreamLock;

    move-result-object v0

    .line 76
    .local v0, "lock":Lcom/winlator/xconnector/XStreamLock;
    const/4 v1, 0x1

    :try_start_8
    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 77
    const/4 v2, 0x0

    invoke-virtual {p3, v2}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 78
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->getSequenceNumber()S

    move-result v3

    invoke-virtual {p3, v3}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 79
    invoke-virtual {p3, v2}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 80
    const/4 v2, 0x2

    invoke-virtual {p3, v2}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 81
    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 82
    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 83
    const/16 v1, 0x13

    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writePad(I)V
    :try_end_28
    .catchall {:try_start_8 .. :try_end_28} :catchall_2e

    .line 84
    if-eqz v0, :cond_2d

    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V

    .line 85
    .end local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_2d
    return-void

    .line 75
    .restart local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :catchall_2e
    move-exception v1

    if-eqz v0, :cond_39

    :try_start_31
    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_35

    goto :goto_39

    :catchall_35
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_39
    :goto_39
    throw v1
.end method

.method private isValidDeviceId(I)Z
    .registers 3
    .param p1, "deviceId"    # I

    .line 235
    sget-object v0, Lcom/winlator/xserver/extensions/XInputExtension$DeviceID;->MASTER_POINTER:Lcom/winlator/xserver/extensions/XInputExtension$DeviceID;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    nop

    if-eq p1, v0, :cond_1d

    sget-object v0, Lcom/winlator/xserver/extensions/XInputExtension$DeviceID;->ALL_DEVICES:Lcom/winlator/xserver/extensions/XInputExtension$DeviceID;

    .line 236
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    nop

    if-eq p1, v0, :cond_1d

    sget-object v0, Lcom/winlator/xserver/extensions/XInputExtension$DeviceID;->ALL_MASTER_DEVICES:Lcom/winlator/xserver/extensions/XInputExtension$DeviceID;

    .line 237
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-ne p1, v0, :cond_1b

    goto :goto_1d

    :cond_1b
    const/4 v0, 0x0

    goto :goto_1e

    :cond_1d
    :goto_1d
    const/4 v0, 0x1

    .line 235
    :goto_1e
    return v0
.end method

.method private synthetic lambda$new$0(Lcom/winlator/xserver/XClient;)V
    .registers 5
    .param p1, "client"    # Lcom/winlator/xserver/XClient;

    .line 36
    iget-object v0, p0, Lcom/winlator/xserver/extensions/XInputExtension;->events:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_20

    .line 37
    iget-object v1, p0, Lcom/winlator/xserver/extensions/XInputExtension;->events:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;

    .line 38
    .local v1, "event":Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;
    # getter for: Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->client:Lcom/winlator/xserver/XClient;
    invoke-static {v1}, Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->access$000(Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;)Lcom/winlator/xserver/XClient;

    move-result-object v2

    if-ne v2, p1, :cond_1d

    iget-object v2, p0, Lcom/winlator/xserver/extensions/XInputExtension;->events:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 36
    .end local v1    # "event":Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;
    :cond_1d
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_20
    nop

    .line 40
    .end local v0    # "i":I
    return-void
.end method

.method private queryDevice(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 14
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 158
    const-string v0, "Virtual Core Pointer"

    const/4 v1, 0x4

    invoke-virtual {p2, v1}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 160
    const/4 v2, 0x1

    .line 161
    .local v2, "numDevices":S
    const/4 v3, 0x3

    .line 163
    .local v3, "numClasses":S
    invoke-virtual {p3}, Lcom/winlator/xconnector/XOutputStream;->lock()Lcom/winlator/xconnector/XStreamLock;

    move-result-object v4

    .line 164
    .local v4, "lock":Lcom/winlator/xconnector/XStreamLock;
    const/4 v5, 0x1

    :try_start_d
    invoke-virtual {p3, v5}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 165
    const/4 v6, 0x0

    invoke-virtual {p3, v6}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 166
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->getSequenceNumber()S

    move-result v7

    invoke-virtual {p3, v7}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 167
    invoke-virtual {p3, v6}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 168
    invoke-virtual {p3, v5}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 169
    const/16 v7, 0x16

    invoke-virtual {p3, v7}, Lcom/winlator/xconnector/XOutputStream;->writePad(I)V

    .line 171
    sget-object v7, Lcom/winlator/xserver/extensions/XInputExtension$DeviceID;->MASTER_POINTER:Lcom/winlator/xserver/extensions/XInputExtension$DeviceID;

    invoke-virtual {v7}, Ljava/lang/Enum;->ordinal()I

    move-result v7

    int-to-short v7, v7

    invoke-virtual {p3, v7}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 172
    invoke-virtual {p3, v5}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 173
    invoke-virtual {p3, v6}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 174
    const/4 v7, 0x3

    invoke-virtual {p3, v7}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 175
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v8

    int-to-short v8, v8

    invoke-virtual {p3, v8}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 176
    invoke-virtual {p3, v5}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 177
    invoke-virtual {p3, v6}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 178
    invoke-virtual {p3, v0}, Lcom/winlator/xconnector/XOutputStream;->writeString8(Ljava/lang/String;)V

    .line 180
    invoke-virtual {p3}, Lcom/winlator/xconnector/XOutputStream;->length()I

    move-result v0

    .line 181
    .local v0, "start":I
    sget-object v5, Lcom/winlator/xserver/extensions/XInputExtension$DeviceClass;->BUTTON_CLASS:Lcom/winlator/xserver/extensions/XInputExtension$DeviceClass;

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    int-to-short v5, v5

    invoke-virtual {p3, v5}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 182
    invoke-virtual {p3, v6}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 183
    sget-object v5, Lcom/winlator/xserver/extensions/XInputExtension$DeviceID;->MASTER_POINTER:Lcom/winlator/xserver/extensions/XInputExtension$DeviceID;

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    int-to-short v5, v5

    invoke-virtual {p3, v5}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 184
    invoke-virtual {p3, v7}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 185
    invoke-virtual {p3, v6}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 186
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_6d
    nop

    if-ge v5, v7, :cond_78

    invoke-virtual {p3, v6}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_6d

    .line 163
    .end local v0    # "start":I
    .end local v5    # "i":I
    :catchall_76
    move-exception v0

    goto :goto_cf

    .line 187
    .restart local v0    # "start":I
    :cond_78
    invoke-virtual {p3}, Lcom/winlator/xconnector/XOutputStream;->length()I

    move-result v5

    sub-int/2addr v5, v0

    div-int/2addr v5, v1

    .line 188
    .local v5, "deviceClassLength":I
    add-int/lit8 v8, v0, 0x2

    invoke-virtual {p3, v8, v5}, Lcom/winlator/xconnector/XOutputStream;->writeIntAt(II)V

    .line 190
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_84
    const/4 v9, 0x2

    if-ge v8, v9, :cond_bd

    .line 191
    sget-object v9, Lcom/winlator/xserver/extensions/XInputExtension$DeviceClass;->VALUATOR_CLASS:Lcom/winlator/xserver/extensions/XInputExtension$DeviceClass;

    invoke-virtual {v9}, Ljava/lang/Enum;->ordinal()I

    move-result v9

    int-to-short v9, v9

    invoke-virtual {p3, v9}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 192
    const/16 v9, 0xb

    invoke-virtual {p3, v9}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 193
    sget-object v9, Lcom/winlator/xserver/extensions/XInputExtension$DeviceID;->MASTER_POINTER:Lcom/winlator/xserver/extensions/XInputExtension$DeviceID;

    invoke-virtual {v9}, Ljava/lang/Enum;->ordinal()I

    move-result v9

    int-to-short v9, v9

    invoke-virtual {p3, v9}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 194
    int-to-short v9, v8

    invoke-virtual {p3, v9}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 195
    invoke-virtual {p3, v6}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 196
    const/4 v9, 0x0

    invoke-virtual {p3, v9}, Lcom/winlator/xconnector/XOutputStream;->writeFP3232(F)V

    .line 197
    invoke-virtual {p3, v9}, Lcom/winlator/xconnector/XOutputStream;->writeFP3232(F)V

    .line 198
    invoke-virtual {p3, v9}, Lcom/winlator/xconnector/XOutputStream;->writeFP3232(F)V

    .line 199
    invoke-virtual {p3, v6}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 200
    invoke-virtual {p3, v6}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 201
    invoke-virtual {p3, v7}, Lcom/winlator/xconnector/XOutputStream;->writePad(I)V

    .line 190
    add-int/lit8 v8, v8, 0x1

    goto :goto_84

    :cond_bd
    nop

    .line 204
    .end local v8    # "i":I
    invoke-virtual {p3}, Lcom/winlator/xconnector/XOutputStream;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x20

    div-int/2addr v6, v1

    int-to-short v6, v6

    .line 205
    .local v6, "deviceInfoLength":S
    invoke-virtual {p3, v1, v6}, Lcom/winlator/xconnector/XOutputStream;->writeIntAt(II)V
    :try_end_c9
    .catchall {:try_start_d .. :try_end_c9} :catchall_76

    .line 206
    .end local v0    # "start":I
    .end local v5    # "deviceClassLength":I
    .end local v6    # "deviceInfoLength":S
    if-eqz v4, :cond_ce

    invoke-interface {v4}, Lcom/winlator/xconnector/XStreamLock;->close()V

    .line 207
    .end local v4    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_ce
    return-void

    .line 163
    .restart local v4    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :goto_cf
    if-eqz v4, :cond_d9

    :try_start_d1
    invoke-interface {v4}, Lcom/winlator/xconnector/XStreamLock;->close()V
    :try_end_d4
    .catchall {:try_start_d1 .. :try_end_d4} :catchall_d5

    goto :goto_d9

    :catchall_d5
    move-exception v1

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_d9
    :goto_d9
    throw v0
.end method

.method private queryVersion(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 8
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 144
    const/4 v0, 0x4

    invoke-virtual {p2, v0}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 146
    invoke-virtual {p3}, Lcom/winlator/xconnector/XOutputStream;->lock()Lcom/winlator/xconnector/XStreamLock;

    move-result-object v0

    .line 147
    .local v0, "lock":Lcom/winlator/xconnector/XStreamLock;
    const/4 v1, 0x1

    :try_start_9
    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 148
    const/4 v2, 0x0

    invoke-virtual {p3, v2}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 149
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->getSequenceNumber()S

    move-result v3

    invoke-virtual {p3, v3}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 150
    invoke-virtual {p3, v2}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 151
    const/4 v2, 0x2

    invoke-virtual {p3, v2}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 152
    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 153
    const/16 v1, 0x14

    invoke-virtual {p3, v1}, Lcom/winlator/xconnector/XOutputStream;->writePad(I)V
    :try_end_26
    .catchall {:try_start_9 .. :try_end_26} :catchall_2c

    .line 154
    if-eqz v0, :cond_2b

    invoke-interface {v0}, Lcom/winlator/xconnector/XStreamLock;->close()V

    .line 155
    .end local v0    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_2b
    return-void

    .line 146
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

.method private selectEvents(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 14
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 103
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v0

    .line 104
    .local v0, "windowId":I
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v1

    .line 105
    .local v1, "numMasks":S
    const/4 v2, 0x2

    invoke-virtual {p2, v2}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 107
    iget-object v2, p0, Lcom/winlator/xserver/extensions/Extension;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v2, v2, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    invoke-virtual {v2, v0}, Lcom/winlator/xserver/WindowManager;->getWindow(I)Lcom/winlator/xserver/Window;

    move-result-object v2

    .line 108
    .local v2, "window":Lcom/winlator/xserver/Window;
    if-eqz v2, :cond_92

    .line 110
    if-eqz v1, :cond_8c

    .line 112
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_19
    if-ge v3, v1, :cond_83

    .line 113
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v4

    .line 114
    .local v4, "deviceId":S
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readShort()S

    move-result v5

    .line 116
    .local v5, "maskLen":S
    new-instance v6, Lcom/winlator/core/Bitmask;

    invoke-direct {v6}, Lcom/winlator/core/Bitmask;-><init>()V

    .line 117
    .local v6, "mask":Lcom/winlator/core/Bitmask;
    const/4 v7, 0x0

    .local v7, "j":I
    :goto_29
    if-ge v7, v5, :cond_37

    .line 118
    invoke-virtual {p2}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v8

    .line 119
    .local v8, "value":I
    shl-int v9, v8, v7

    invoke-virtual {v6, v9}, Lcom/winlator/core/Bitmask;->set(I)V

    .line 117
    .end local v8    # "value":I
    add-int/lit8 v7, v7, 0x1

    goto :goto_29

    .line 122
    :cond_37
    iget-object v8, p0, Lcom/winlator/xserver/extensions/XInputExtension;->events:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    add-int/lit8 v8, v8, -0x1

    .end local v7    # "j":I
    .local v8, "j":I
    :goto_3f
    if-ltz v8, :cond_64

    .line 123
    iget-object v7, p0, Lcom/winlator/xserver/extensions/XInputExtension;->events:Ljava/util/List;

    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;

    .line 124
    .local v7, "event":Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;
    # getter for: Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->client:Lcom/winlator/xserver/XClient;
    invoke-static {v7}, Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->access$000(Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;)Lcom/winlator/xserver/XClient;

    move-result-object v9

    if-ne v9, p1, :cond_61

    # getter for: Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->window:Lcom/winlator/xserver/Window;
    invoke-static {v7}, Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->access$100(Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;)Lcom/winlator/xserver/Window;

    move-result-object v9

    if-ne v9, v2, :cond_61

    # getter for: Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->deviceId:I
    invoke-static {v7}, Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->access$200(Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;)I

    move-result v9

    if-ne v9, v4, :cond_61

    .line 125
    iget-object v9, p0, Lcom/winlator/xserver/extensions/XInputExtension;->events:Ljava/util/List;

    invoke-interface {v9, v8}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 126
    goto :goto_64

    .line 122
    .end local v7    # "event":Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;
    :cond_61
    add-int/lit8 v8, v8, -0x1

    goto :goto_3f

    .line 130
    :cond_64
    :goto_64
    new-instance v7, Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;

    const/4 v9, 0x0

    invoke-direct {v7, v9}, Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;-><init>(Lcom/winlator/xserver/extensions/XInputExtension$1;)V

    .line 131
    .restart local v7    # "event":Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;
    # setter for: Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->deviceId:I
    invoke-static {v7, v4}, Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->access$202(Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;I)I

    .line 132
    # setter for: Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->window:Lcom/winlator/xserver/Window;
    invoke-static {v7, v2}, Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->access$102(Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;Lcom/winlator/xserver/Window;)Lcom/winlator/xserver/Window;

    .line 133
    # setter for: Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->client:Lcom/winlator/xserver/XClient;
    invoke-static {v7, p1}, Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->access$002(Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;Lcom/winlator/xserver/XClient;)Lcom/winlator/xserver/XClient;

    .line 134
    # setter for: Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->mask:Lcom/winlator/core/Bitmask;
    invoke-static {v7, v6}, Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->access$402(Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;Lcom/winlator/core/Bitmask;)Lcom/winlator/core/Bitmask;

    .line 136
    iget-object v9, p0, Lcom/winlator/xserver/extensions/XInputExtension;->onDestroyClientListener:Lcom/winlator/core/Callback;

    invoke-virtual {p1, v9}, Lcom/winlator/xserver/XClient;->addOnDestroyListener(Lcom/winlator/core/Callback;)V

    .line 137
    iget-object v9, p0, Lcom/winlator/xserver/extensions/XInputExtension;->events:Ljava/util/List;

    invoke-interface {v9, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 112
    .end local v4    # "deviceId":S
    .end local v5    # "maskLen":S
    .end local v6    # "mask":Lcom/winlator/core/Bitmask;
    .end local v7    # "event":Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;
    add-int/lit8 v3, v3, 0x1

    goto :goto_19

    .end local v8    # "j":I
    :cond_83
    nop

    .line 140
    .end local v3    # "i":I
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->getRemainingRequestLength()I

    move-result v3

    invoke-virtual {p2, v3}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    .line 141
    return-void

    .line 110
    :cond_8c
    new-instance v3, Lcom/winlator/xserver/errors/BadValue;

    invoke-direct {v3, v1}, Lcom/winlator/xserver/errors/BadValue;-><init>(I)V

    throw v3

    .line 108
    :cond_92
    new-instance v3, Lcom/winlator/xserver/errors/BadWindow;

    invoke-direct {v3, v0}, Lcom/winlator/xserver/errors/BadWindow;-><init>(I)V

    throw v3
.end method


# virtual methods
.method public getEventCount()B
    .registers 2

    .line 69
    const/4 v0, 0x3

    return v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 64
    const-string v0, "XInputExtension"

    return-object v0
.end method

.method public handleRequest(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 6
    .param p1, "client"    # Lcom/winlator/xserver/XClient;
    .param p2, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p3, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 211
    invoke-virtual {p1}, Lcom/winlator/xserver/XClient;->getRequestData()B

    move-result v0

    .line 213
    .local v0, "opcode":I
    sparse-switch v0, :sswitch_data_22

    .line 230
    new-instance v1, Lcom/winlator/xserver/errors/BadImplementation;

    invoke-direct {v1}, Lcom/winlator/xserver/errors/BadImplementation;-><init>()V

    throw v1

    .line 227
    :sswitch_d
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/xserver/extensions/XInputExtension;->queryDevice(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V

    .line 228
    goto :goto_21

    .line 224
    :sswitch_11
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/xserver/extensions/XInputExtension;->queryVersion(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V

    .line 225
    goto :goto_21

    .line 221
    :sswitch_15
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/xserver/extensions/XInputExtension;->selectEvents(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V

    .line 222
    goto :goto_21

    .line 218
    :sswitch_19
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/xserver/extensions/XInputExtension;->getClientPointer(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V

    .line 219
    goto :goto_21

    .line 215
    :sswitch_1d
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/xserver/extensions/XInputExtension;->getExtensionVersion(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V

    .line 216
    nop

    .line 232
    :goto_21
    return-void

    :sswitch_data_22
    .sparse-switch
        0x1 -> :sswitch_1d
        0x2d -> :sswitch_19
        0x2e -> :sswitch_15
        0x2f -> :sswitch_11
        0x30 -> :sswitch_d
    .end sparse-switch
.end method

.method public onFreeResource(Lcom/winlator/xserver/XResource;)V
    .registers 5
    .param p1, "resource"    # Lcom/winlator/xserver/XResource;

    .line 266
    instance-of v0, p1, Lcom/winlator/xserver/Window;

    if-eqz v0, :cond_24

    .line 267
    iget-object v0, p0, Lcom/winlator/xserver/extensions/XInputExtension;->events:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_c
    if-ltz v0, :cond_24

    .line 268
    iget-object v1, p0, Lcom/winlator/xserver/extensions/XInputExtension;->events:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;

    .line 269
    .local v1, "event":Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;
    # getter for: Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->window:Lcom/winlator/xserver/Window;
    invoke-static {v1}, Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->access$100(Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;)Lcom/winlator/xserver/Window;

    move-result-object v2

    if-ne v2, p1, :cond_21

    iget-object v2, p0, Lcom/winlator/xserver/extensions/XInputExtension;->events:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 267
    .end local v1    # "event":Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;
    :cond_21
    add-int/lit8 v0, v0, -0x1

    goto :goto_c

    .line 272
    .end local v0    # "i":I
    :cond_24
    return-void
.end method

.method public sendRawButtonState(IZ)V
    .registers 9
    .param p1, "buttonCode"    # I
    .param p2, "pressed"    # Z

    .line 241
    if-eqz p2, :cond_6

    const v0, 0x8000

    goto :goto_8

    :cond_6
    const/high16 v0, 0x10000

    .line 243
    .local v0, "mask":I
    :goto_8
    iget-object v1, p0, Lcom/winlator/xserver/extensions/XInputExtension;->events:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_58

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;

    .line 244
    .local v2, "event":Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;
    # getter for: Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->deviceId:I
    invoke-static {v2}, Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->access$200(Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;)I

    move-result v3

    invoke-direct {p0, v3}, Lcom/winlator/xserver/extensions/XInputExtension;->isValidDeviceId(I)Z

    move-result v3

    if-eqz v3, :cond_57

    # getter for: Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->mask:Lcom/winlator/core/Bitmask;
    invoke-static {v2}, Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->access$400(Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;)Lcom/winlator/core/Bitmask;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/winlator/core/Bitmask;->isSet(I)Z

    move-result v3

    if-eqz v3, :cond_57

    .line 245
    if-eqz p2, :cond_44

    .line 246
    # getter for: Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->client:Lcom/winlator/xserver/XClient;
    invoke-static {v2}, Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->access$000(Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;)Lcom/winlator/xserver/XClient;

    move-result-object v3

    new-instance v4, Lcom/winlator/xserver/events/XIRawButtonPressNotify;

    sget-object v5, Lcom/winlator/xserver/extensions/XInputExtension$DeviceID;->MASTER_POINTER:Lcom/winlator/xserver/extensions/XInputExtension$DeviceID;

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    int-to-short v5, v5

    invoke-direct {v4, p0, v5, p1}, Lcom/winlator/xserver/events/XIRawButtonPressNotify;-><init>(Lcom/winlator/xserver/extensions/XInputExtension;SI)V

    invoke-virtual {v3, v4}, Lcom/winlator/xserver/XClient;->sendEvent(Lcom/winlator/xserver/events/Event;)V

    goto :goto_57

    .line 248
    :cond_44
    # getter for: Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->client:Lcom/winlator/xserver/XClient;
    invoke-static {v2}, Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->access$000(Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;)Lcom/winlator/xserver/XClient;

    move-result-object v3

    new-instance v4, Lcom/winlator/xserver/events/XIRawButtonReleaseNotify;

    sget-object v5, Lcom/winlator/xserver/extensions/XInputExtension$DeviceID;->MASTER_POINTER:Lcom/winlator/xserver/extensions/XInputExtension$DeviceID;

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    int-to-short v5, v5

    invoke-direct {v4, p0, v5, p1}, Lcom/winlator/xserver/events/XIRawButtonReleaseNotify;-><init>(Lcom/winlator/xserver/extensions/XInputExtension;SI)V

    invoke-virtual {v3, v4}, Lcom/winlator/xserver/XClient;->sendEvent(Lcom/winlator/xserver/events/Event;)V

    .line 250
    .end local v2    # "event":Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;
    :cond_57
    :goto_57
    goto :goto_e

    .line 251
    :cond_58
    return-void
.end method

.method public sendRawMotion(FF)V
    .registers 12
    .param p1, "dx"    # F
    .param p2, "dy"    # F

    .line 254
    const/high16 v0, 0x20000

    .line 255
    .local v0, "mask":I
    const/4 v1, 0x3

    .line 257
    .local v1, "valuatorMask":I
    iget-object v2, p0, Lcom/winlator/xserver/extensions/XInputExtension;->events:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_49

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;

    .line 258
    .local v3, "event":Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;
    # getter for: Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->deviceId:I
    invoke-static {v3}, Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->access$200(Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;)I

    move-result v4

    invoke-direct {p0, v4}, Lcom/winlator/xserver/extensions/XInputExtension;->isValidDeviceId(I)Z

    move-result v4

    if-eqz v4, :cond_48

    # getter for: Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->mask:Lcom/winlator/core/Bitmask;
    invoke-static {v3}, Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->access$400(Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;)Lcom/winlator/core/Bitmask;

    move-result-object v4

    const/high16 v5, 0x20000

    invoke-virtual {v4, v5}, Lcom/winlator/core/Bitmask;->isSet(I)Z

    move-result v4

    if-eqz v4, :cond_48

    .line 259
    # getter for: Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->client:Lcom/winlator/xserver/XClient;
    invoke-static {v3}, Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;->access$000(Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;)Lcom/winlator/xserver/XClient;

    move-result-object v4

    new-instance v5, Lcom/winlator/xserver/events/XIRawMotionNotify;

    sget-object v6, Lcom/winlator/xserver/extensions/XInputExtension$DeviceID;->MASTER_POINTER:Lcom/winlator/xserver/extensions/XInputExtension$DeviceID;

    invoke-virtual {v6}, Ljava/lang/Enum;->ordinal()I

    move-result v6

    int-to-short v6, v6

    const/4 v7, 0x2

    new-array v7, v7, [F

    const/4 v8, 0x0

    aput p1, v7, v8

    const/4 v8, 0x1

    aput p2, v7, v8

    const/4 v8, 0x3

    invoke-direct {v5, p0, v6, v7, v8}, Lcom/winlator/xserver/events/XIRawMotionNotify;-><init>(Lcom/winlator/xserver/extensions/XInputExtension;S[FI)V

    invoke-virtual {v4, v5}, Lcom/winlator/xserver/XClient;->sendEvent(Lcom/winlator/xserver/events/Event;)V

    .line 261
    .end local v3    # "event":Lcom/winlator/xserver/extensions/XInputExtension$XIEvent;
    :cond_48
    goto :goto_9

    .line 262
    :cond_49
    return-void
.end method
