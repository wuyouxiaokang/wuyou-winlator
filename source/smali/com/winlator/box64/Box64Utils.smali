.class public abstract Lcom/winlator/box64/Box64Utils;
.super Ljava/lang/Object;
.source "Box64Utils.java"


# direct methods
.method public static extractBinVersion(Landroid/content/Context;)Ljava/lang/String;
    .registers 13
    .param p0, "context"    # Landroid/content/Context;

    .line 16
    const/4 v0, 0x0

    const/16 v1, 0x20

    const-string v2, ""

    new-instance v3, Ljava/io/File;

    invoke-static {p0}, Lcom/winlator/xenvironment/RootFS;->find(Landroid/content/Context;)Lcom/winlator/xenvironment/RootFS;

    move-result-object v4

    invoke-virtual {v4}, Lcom/winlator/xenvironment/RootFS;->getRootDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "/usr/local/bin/box64"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 17
    .local v3, "binFile":Ljava/io/File;
    :try_start_14
    new-instance v4, Ljava/io/BufferedInputStream;

    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 v6, 0x10000

    invoke-direct {v4, v5, v6}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_20} :catch_55

    .line 19
    .local v4, "inStream":Ljava/io/BufferedInputStream;
    const/16 v5, 0x1000

    :try_start_22
    new-array v5, v5, [B

    .line 20
    .local v5, "buffer":[B
    const/16 v6, 0xd

    new-array v6, v6, [B

    fill-array-data v6, :array_68

    .line 21
    .local v6, "str":[B
    :goto_2b
    invoke-virtual {v4, v5}, Ljava/io/InputStream;->read([B)I

    move-result v7

    move v8, v7

    .local v8, "bytesRead":I
    const/4 v9, -0x1

    if-eq v7, v9, :cond_59

    .line 22
    invoke-static {v5, v0, v8, v6}, Lcom/winlator/core/ArrayUtils;->indexOf([BII[B)I

    move-result v7

    .line 23
    .local v7, "index":I
    if-eq v7, v9, :cond_57

    .line 24
    array-length v10, v6

    add-int/2addr v10, v7

    .line 25
    .local v10, "start":I
    const/4 v11, 0x1

    new-array v11, v11, [B

    aput-byte v1, v11, v0

    invoke-static {v5, v10, v8, v11}, Lcom/winlator/core/ArrayUtils;->indexOf([BII[B)I

    move-result v0

    .line 26
    .local v0, "end":I
    if-eq v0, v9, :cond_50

    new-instance v1, Ljava/lang/String;

    sub-int v9, v0, v10

    invoke-direct {v1, v5, v10, v9}, Ljava/lang/String;-><init>([BII)V
    :try_end_4d
    .catchall {:try_start_22 .. :try_end_4d} :catchall_4e

    goto :goto_51

    .line 17
    .end local v0    # "end":I
    .end local v5    # "buffer":[B
    .end local v6    # "str":[B
    .end local v7    # "index":I
    .end local v8    # "bytesRead":I
    .end local v10    # "start":I
    :catchall_4e
    move-exception v0

    goto :goto_5e

    .line 26
    .restart local v0    # "end":I
    .restart local v5    # "buffer":[B
    .restart local v6    # "str":[B
    .restart local v7    # "index":I
    .restart local v8    # "bytesRead":I
    .restart local v10    # "start":I
    :cond_50
    move-object v1, v2

    .line 29
    :goto_51
    :try_start_51
    invoke-virtual {v4}, Ljava/io/BufferedInputStream;->close()V

    .line 26
    return-object v1

    .line 30
    .end local v0    # "end":I
    .end local v4    # "inStream":Ljava/io/BufferedInputStream;
    .end local v5    # "buffer":[B
    .end local v6    # "str":[B
    .end local v7    # "index":I
    .end local v8    # "bytesRead":I
    .end local v10    # "start":I
    :catch_55
    move-exception v0

    goto :goto_5d

    .line 23
    .restart local v4    # "inStream":Ljava/io/BufferedInputStream;
    .restart local v5    # "buffer":[B
    .restart local v6    # "str":[B
    .restart local v7    # "index":I
    .restart local v8    # "bytesRead":I
    :cond_57
    nop

    .line 28
    .end local v7    # "index":I
    goto :goto_2b

    .line 21
    :cond_59
    nop

    .line 29
    .end local v5    # "buffer":[B
    .end local v6    # "str":[B
    .end local v8    # "bytesRead":I
    invoke-virtual {v4}, Ljava/io/BufferedInputStream;->close()V
    :try_end_5d
    .catch Ljava/io/IOException; {:try_start_51 .. :try_end_5d} :catch_55

    .line 30
    .end local v4    # "inStream":Ljava/io/BufferedInputStream;
    :goto_5d
    goto :goto_67

    .line 17
    .restart local v4    # "inStream":Ljava/io/BufferedInputStream;
    :goto_5e
    :try_start_5e
    invoke-virtual {v4}, Ljava/io/BufferedInputStream;->close()V
    :try_end_61
    .catchall {:try_start_5e .. :try_end_61} :catchall_62

    goto :goto_66

    :catchall_62
    move-exception v1

    :try_start_63
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v3    # "binFile":Ljava/io/File;
    .end local p0    # "context":Landroid/content/Context;
    :goto_66
    throw v0
    :try_end_67
    .catch Ljava/io/IOException; {:try_start_63 .. :try_end_67} :catch_55

    .line 31
    .end local v4    # "inStream":Ljava/io/BufferedInputStream;
    .restart local v3    # "binFile":Ljava/io/File;
    .restart local p0    # "context":Landroid/content/Context;
    :goto_67
    return-object v2

    :array_68
    .array-data 1
        0x42t
        0x6ft
        0x78t
        0x36t
        0x34t
        0x20t
        0x61t
        0x72t
        0x6dt
        0x36t
        0x34t
        0x20t
        0x76t
    .end array-data
.end method
