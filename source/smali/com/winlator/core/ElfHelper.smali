.class public abstract Lcom/winlator/core/ElfHelper;
.super Ljava/lang/Object;
.source "ElfHelper.java"


# direct methods
.method private static getEIClass(Ljava/io/File;)I
    .registers 6
    .param p0, "binFile"    # Ljava/io/File;

    .line 13
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_6} :catch_2f

    .line 14
    .local v1, "inStream":Ljava/io/InputStream;
    const/16 v2, 0x34

    :try_start_8
    new-array v2, v2, [B

    .line 15
    .local v2, "header":[B
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    .line 16
    aget-byte v3, v2, v0

    const/16 v4, 0x7f

    if-ne v3, v4, :cond_33

    const/4 v3, 0x1

    aget-byte v3, v2, v3

    const/16 v4, 0x45

    if-ne v3, v4, :cond_33

    const/4 v3, 0x2

    aget-byte v3, v2, v3

    const/16 v4, 0x4c

    if-ne v3, v4, :cond_33

    const/4 v3, 0x3

    aget-byte v3, v2, v3

    const/16 v4, 0x46

    if-ne v3, v4, :cond_33

    .line 17
    const/4 v3, 0x4

    aget-byte v3, v2, v3
    :try_end_2b
    .catchall {:try_start_8 .. :try_end_2b} :catchall_31

    .line 19
    :try_start_2b
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 17
    return v3

    .line 20
    .end local v1    # "inStream":Ljava/io/InputStream;
    .end local v2    # "header":[B
    :catch_2f
    move-exception v1

    goto :goto_36

    .line 13
    .restart local v1    # "inStream":Ljava/io/InputStream;
    :catchall_31
    move-exception v2

    goto :goto_37

    .line 19
    :cond_33
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_36
    .catch Ljava/io/IOException; {:try_start_2b .. :try_end_36} :catch_2f

    .line 20
    .end local v1    # "inStream":Ljava/io/InputStream;
    :goto_36
    goto :goto_40

    .line 13
    .restart local v1    # "inStream":Ljava/io/InputStream;
    :goto_37
    :try_start_37
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3a
    .catchall {:try_start_37 .. :try_end_3a} :catchall_3b

    goto :goto_3f

    :catchall_3b
    move-exception v3

    :try_start_3c
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "binFile":Ljava/io/File;
    :goto_3f
    throw v2
    :try_end_40
    .catch Ljava/io/IOException; {:try_start_3c .. :try_end_40} :catch_2f

    .line 21
    .end local v1    # "inStream":Ljava/io/InputStream;
    .restart local p0    # "binFile":Ljava/io/File;
    :goto_40
    return v0
.end method

.method public static is64Bit(Ljava/io/File;)Z
    .registers 3
    .param p0, "binFile"    # Ljava/io/File;

    .line 29
    invoke-static {p0}, Lcom/winlator/core/ElfHelper;->getEIClass(Ljava/io/File;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method
