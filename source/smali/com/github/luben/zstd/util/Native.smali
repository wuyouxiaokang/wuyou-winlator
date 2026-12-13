.class public abstract enum Lcom/github/luben/zstd/util/Native;
.super Ljava/lang/Enum;
.source "Native.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/github/luben/zstd/util/Native;

.field private static final errorMsg:Ljava/lang/String;

.field private static loaded:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 9
    const/4 v0, 0x0

    new-array v1, v0, [Lcom/github/luben/zstd/util/Native;

    sput-object v1, Lcom/github/luben/zstd/util/Native;->$VALUES:[Lcom/github/luben/zstd/util/Native;

    .line 15
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported OS/arch, cannot find "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    invoke-static {}, Lcom/github/luben/zstd/util/Native;->resourceName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " or load "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "zstd-jni-1.5.2-3"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " from system libraries. Please try building from source the jar or providing "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "libzstd-jni-1.5.2-3"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " in your system."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/github/luben/zstd/util/Native;->errorMsg:Ljava/lang/String;

    .line 48
    sput-boolean v0, Lcom/github/luben/zstd/util/Native;->loaded:Z

    return-void
.end method

.method private static libExtension()Ljava/lang/String;
    .registers 2

    .line 35
    invoke-static {}, Lcom/github/luben/zstd/util/Native;->osName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "os_x"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_18

    invoke-static {}, Lcom/github/luben/zstd/util/Native;->osName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "darwin"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_19

    :cond_18
    goto :goto_2b

    .line 37
    :cond_19
    invoke-static {}, Lcom/github/luben/zstd/util/Native;->osName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "win"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_28

    .line 38
    const-string v0, "dll"

    return-object v0

    .line 40
    :cond_28
    const-string v0, "so"

    return-object v0

    .line 36
    :goto_2b
    const-string v0, "dylib"

    return-object v0
.end method

.method public static declared-synchronized load()V
    .registers 2

    const-class v0, Lcom/github/luben/zstd/util/Native;

    monitor-enter v0

    .line 55
    const/4 v1, 0x0

    :try_start_4
    invoke-static {v1}, Lcom/github/luben/zstd/util/Native;->load(Ljava/io/File;)V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_9

    .line 56
    monitor-exit v0

    return-void

    .line 54
    :catchall_9
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized load(Ljava/io/File;)V
    .registers 13
    .param p0, "tempFolder"    # Ljava/io/File;

    const-class v0, Lcom/github/luben/zstd/util/Native;

    monitor-enter v0

    .line 59
    :try_start_3
    sget-boolean v1, Lcom/github/luben/zstd/util/Native;->loaded:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_1d

    if-eqz v1, :cond_9

    .line 60
    monitor-exit v0

    return-void

    .line 62
    :cond_9
    :try_start_9
    invoke-static {}, Lcom/github/luben/zstd/util/Native;->resourceName()Ljava/lang/String;

    move-result-object v1

    .line 64
    .local v1, "resourceName":Ljava/lang/String;
    const-string v2, "ZstdNativePath"

    invoke-static {v2}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 65
    .local v2, "overridePath":Ljava/lang/String;
    const/4 v3, 0x1

    if-eqz v2, :cond_20

    .line 67
    invoke-static {v2}, Ljava/lang/System;->load(Ljava/lang/String;)V

    .line 68
    sput-boolean v3, Lcom/github/luben/zstd/util/Native;->loaded:Z
    :try_end_1b
    .catchall {:try_start_9 .. :try_end_1b} :catchall_1d

    .line 69
    monitor-exit v0

    return-void

    .line 58
    .end local v1    # "resourceName":Ljava/lang/String;
    .end local v2    # "overridePath":Ljava/lang/String;
    .end local p0    # "tempFolder":Ljava/io/File;
    :catchall_1d
    move-exception p0

    goto/16 :goto_14c

    .line 74
    .restart local v1    # "resourceName":Ljava/lang/String;
    .restart local v2    # "overridePath":Ljava/lang/String;
    .restart local p0    # "tempFolder":Ljava/io/File;
    :cond_20
    :try_start_20
    const-string v4, "org.osgi.framework.BundleEvent"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 75
    const-string v4, "libzstd-jni-1.5.2-3"

    invoke-static {v4}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 76
    sput-boolean v3, Lcom/github/luben/zstd/util/Native;->loaded:Z
    :try_end_2c
    .catchall {:try_start_20 .. :try_end_2c} :catchall_2e

    .line 77
    monitor-exit v0

    return-void

    .line 78
    :catchall_2e
    move-exception v4

    .line 82
    :try_start_2f
    const-class v4, Lcom/github/luben/zstd/util/Native;

    invoke-virtual {v4, v1}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4
    :try_end_35
    .catchall {:try_start_2f .. :try_end_35} :catchall_1d

    .line 83
    .local v4, "is":Ljava/io/InputStream;
    if-nez v4, :cond_69

    .line 87
    :try_start_37
    const-string v5, "zstd-jni-1.5.2-3"

    invoke-static {v5}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 88
    sput-boolean v3, Lcom/github/luben/zstd/util/Native;->loaded:Z
    :try_end_3e
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_37 .. :try_end_3e} :catch_40
    .catchall {:try_start_37 .. :try_end_3e} :catchall_1d

    .line 89
    monitor-exit v0

    return-void

    .line 90
    :catch_40
    move-exception v3

    nop

    .line 91
    .local v3, "e":Ljava/lang/UnsatisfiedLinkError;
    :try_start_42
    new-instance v5, Ljava/lang/UnsatisfiedLinkError;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v7, Lcom/github/luben/zstd/util/Native;->errorMsg:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/UnsatisfiedLinkError;-><init>(Ljava/lang/String;)V

    .line 92
    .local v5, "err":Ljava/lang/UnsatisfiedLinkError;
    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 93
    throw v5
    :try_end_69
    .catchall {:try_start_42 .. :try_end_69} :catchall_1d

    .line 96
    .end local v3    # "e":Ljava/lang/UnsatisfiedLinkError;
    .end local v5    # "err":Ljava/lang/UnsatisfiedLinkError;
    :cond_69
    const/4 v5, 0x0

    .line 97
    .local v5, "tempLib":Ljava/io/File;
    const/4 v6, 0x0

    .line 99
    .local v6, "out":Ljava/io/FileOutputStream;
    :try_start_6b
    const-string v7, "libzstd-jni-1.5.2-3"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "."

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/github/luben/zstd/util/Native;->libExtension()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8, p0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v7

    move-object v5, v7

    .line 101
    invoke-virtual {v5}, Ljava/io/File;->deleteOnExit()V

    .line 103
    new-instance v7, Ljava/io/FileOutputStream;

    invoke-direct {v7, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v6, v7

    .line 104
    const/16 v7, 0x1000

    new-array v7, v7, [B

    .line 106
    .local v7, "buf":[B
    :goto_94
    invoke-virtual {v4, v7}, Ljava/io/InputStream;->read([B)I

    move-result v8
    :try_end_98
    .catch Ljava/io/IOException; {:try_start_6b .. :try_end_98} :catch_b0
    .catchall {:try_start_6b .. :try_end_98} :catchall_a4

    .line 107
    .local v8, "read":I
    const/4 v9, -0x1

    if-ne v8, v9, :cond_10b

    .line 108
    nop

    .line 113
    .end local v8    # "read":I
    :try_start_9c
    invoke-virtual {v6}, Ljava/io/OutputStream;->flush()V

    .line 114
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_a2
    .catch Ljava/io/IOException; {:try_start_9c .. :try_end_a2} :catch_a7
    .catchall {:try_start_9c .. :try_end_a2} :catchall_a4

    .line 115
    const/4 v6, 0x0

    .line 118
    goto :goto_a8

    .line 144
    .end local v7    # "buf":[B
    :catchall_a4
    move-exception v3

    goto/16 :goto_134

    .line 116
    .restart local v7    # "buf":[B
    :catch_a7
    move-exception v8

    .line 120
    :goto_a8
    :try_start_a8
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/System;->load(Ljava/lang/String;)V
    :try_end_af
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_a8 .. :try_end_af} :catch_b2
    .catch Ljava/io/IOException; {:try_start_a8 .. :try_end_af} :catch_b0
    .catchall {:try_start_a8 .. :try_end_af} :catchall_a4

    .line 135
    goto :goto_ba

    .line 137
    .end local v7    # "buf":[B
    :catch_b0
    move-exception v3

    goto :goto_110

    .line 121
    .restart local v7    # "buf":[B
    :catch_b2
    move-exception v8

    nop

    .line 124
    .local v8, "e":Ljava/lang/UnsatisfiedLinkError;
    :try_start_b4
    const-string v9, "zstd-jni-1.5.2-3"

    invoke-static {v9}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_b9
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_b4 .. :try_end_b9} :catch_d5
    .catch Ljava/io/IOException; {:try_start_b4 .. :try_end_b9} :catch_b0
    .catchall {:try_start_b4 .. :try_end_b9} :catchall_a4

    .line 134
    nop

    .line 136
    .end local v8    # "e":Ljava/lang/UnsatisfiedLinkError;
    :goto_ba
    :try_start_ba
    sput-boolean v3, Lcom/github/luben/zstd/util/Native;->loaded:Z
    :try_end_bc
    .catch Ljava/io/IOException; {:try_start_ba .. :try_end_bc} :catch_b0
    .catchall {:try_start_ba .. :try_end_bc} :catchall_a4

    .line 145
    .end local v7    # "buf":[B
    :try_start_bc
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 146
    if-eqz v6, :cond_c7

    .line 147
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    goto :goto_c7

    .line 152
    :catch_c5
    move-exception v3

    goto :goto_d1

    .line 149
    :cond_c7
    :goto_c7
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_d0

    .line 150
    invoke-virtual {v5}, Ljava/io/File;->delete()Z
    :try_end_d0
    .catch Ljava/io/IOException; {:try_start_bc .. :try_end_d0} :catch_c5
    .catchall {:try_start_bc .. :try_end_d0} :catchall_1d

    .line 154
    :cond_d0
    goto :goto_d3

    .line 152
    :goto_d1
    nop

    .line 155
    nop

    .line 156
    :goto_d3
    monitor-exit v0

    return-void

    .line 125
    .restart local v7    # "buf":[B
    .restart local v8    # "e":Ljava/lang/UnsatisfiedLinkError;
    :catch_d5
    move-exception v3

    nop

    .line 128
    .local v3, "e1":Ljava/lang/UnsatisfiedLinkError;
    :try_start_d7
    new-instance v9, Ljava/lang/UnsatisfiedLinkError;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 129
    invoke-virtual {v8}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "\n"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 130
    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "\n"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v11, Lcom/github/luben/zstd/util/Native;->errorMsg:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/lang/UnsatisfiedLinkError;-><init>(Ljava/lang/String;)V

    .line 132
    .local v9, "err":Ljava/lang/UnsatisfiedLinkError;
    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 133
    nop

    .end local v1    # "resourceName":Ljava/lang/String;
    .end local v2    # "overridePath":Ljava/lang/String;
    .end local v4    # "is":Ljava/io/InputStream;
    .end local v5    # "tempLib":Ljava/io/File;
    .end local v6    # "out":Ljava/io/FileOutputStream;
    .end local p0    # "tempFolder":Ljava/io/File;
    throw v9

    .line 110
    .end local v3    # "e1":Ljava/lang/UnsatisfiedLinkError;
    .end local v9    # "err":Ljava/lang/UnsatisfiedLinkError;
    .restart local v1    # "resourceName":Ljava/lang/String;
    .restart local v2    # "overridePath":Ljava/lang/String;
    .restart local v4    # "is":Ljava/io/InputStream;
    .restart local v5    # "tempLib":Ljava/io/File;
    .restart local v6    # "out":Ljava/io/FileOutputStream;
    .local v8, "read":I
    .restart local p0    # "tempFolder":Ljava/io/File;
    :cond_10b
    const/4 v9, 0x0

    invoke-virtual {v6, v7, v9, v8}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_10f
    .catch Ljava/io/IOException; {:try_start_d7 .. :try_end_10f} :catch_b0
    .catchall {:try_start_d7 .. :try_end_10f} :catchall_a4

    .line 111
    .end local v8    # "read":I
    goto :goto_94

    .line 137
    .end local v7    # "buf":[B
    :goto_110
    nop

    .line 139
    .local v3, "e":Ljava/io/IOException;
    :try_start_111
    new-instance v7, Ljava/lang/ExceptionInInitializerError;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Cannot unpack libzstd-jni-1.5.2-3: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/ExceptionInInitializerError;-><init>(Ljava/lang/String;)V

    .line 141
    .local v7, "err":Ljava/lang/ExceptionInInitializerError;
    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 142
    nop

    .end local v1    # "resourceName":Ljava/lang/String;
    .end local v2    # "overridePath":Ljava/lang/String;
    .end local v4    # "is":Ljava/io/InputStream;
    .end local v5    # "tempLib":Ljava/io/File;
    .end local v6    # "out":Ljava/io/FileOutputStream;
    .end local p0    # "tempFolder":Ljava/io/File;
    throw v7
    :try_end_134
    .catchall {:try_start_111 .. :try_end_134} :catchall_a4

    .line 145
    .end local v3    # "e":Ljava/io/IOException;
    .end local v7    # "err":Ljava/lang/ExceptionInInitializerError;
    .restart local v1    # "resourceName":Ljava/lang/String;
    .restart local v2    # "overridePath":Ljava/lang/String;
    .restart local v4    # "is":Ljava/io/InputStream;
    .restart local v5    # "tempLib":Ljava/io/File;
    .restart local v6    # "out":Ljava/io/FileOutputStream;
    .restart local p0    # "tempFolder":Ljava/io/File;
    :goto_134
    :try_start_134
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 146
    if-eqz v6, :cond_13f

    .line 147
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    goto :goto_13f

    .line 152
    :catch_13d
    move-exception v7

    goto :goto_14b

    .line 149
    :cond_13f
    :goto_13f
    if-eqz v5, :cond_14a

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_14a

    .line 150
    invoke-virtual {v5}, Ljava/io/File;->delete()Z
    :try_end_14a
    .catch Ljava/io/IOException; {:try_start_134 .. :try_end_14a} :catch_13d
    .catchall {:try_start_134 .. :try_end_14a} :catchall_1d

    .line 154
    :cond_14a
    nop

    .line 155
    :goto_14b
    :try_start_14b
    throw v3
    :try_end_14c
    .catchall {:try_start_14b .. :try_end_14c} :catchall_1d

    .line 58
    .end local v1    # "resourceName":Ljava/lang/String;
    .end local v2    # "overridePath":Ljava/lang/String;
    .end local v4    # "is":Ljava/io/InputStream;
    .end local v5    # "tempLib":Ljava/io/File;
    .end local v6    # "out":Ljava/io/FileOutputStream;
    .end local p0    # "tempFolder":Ljava/io/File;
    :goto_14c
    monitor-exit v0

    throw p0
.end method

.method private static osArch()Ljava/lang/String;
    .registers 1

    .line 31
    const-string v0, "os.arch"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static osName()Ljava/lang/String;
    .registers 3

    .line 20
    const-string v0, "os.name"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x20

    const/16 v2, 0x5f

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 21
    .local v0, "os":Ljava/lang/String;
    const-string v1, "win"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 22
    return-object v1

    .line 23
    :cond_1b
    const-string v1, "mac"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 24
    const-string v1, "darwin"

    return-object v1

    .line 26
    :cond_26
    return-object v0
.end method

.method private static resourceName()Ljava/lang/String;
    .registers 3

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/github/luben/zstd/util/Native;->osName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/github/luben/zstd/util/Native;->osArch()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "libzstd-jni-1.5.2-3"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/github/luben/zstd/util/Native;->libExtension()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/github/luben/zstd/util/Native;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;

    .line 9
    const-class v0, Lcom/github/luben/zstd/util/Native;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    invoke-static {v0}, Landroidx/appcompat/app/ToolbarActionBar$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public static values()[Lcom/github/luben/zstd/util/Native;
    .registers 1

    .line 9
    sget-object v0, Lcom/github/luben/zstd/util/Native;->$VALUES:[Lcom/github/luben/zstd/util/Native;

    invoke-virtual {v0}, [Lcom/github/luben/zstd/util/Native;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/github/luben/zstd/util/Native;

    return-object v0
.end method
