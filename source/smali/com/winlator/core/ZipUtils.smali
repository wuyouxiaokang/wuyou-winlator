.class public abstract Lcom/winlator/core/ZipUtils;
.super Ljava/lang/Object;
.source "ZipUtils.java"


# direct methods
.method public static extract(Ljava/io/File;Ljava/io/File;)Z
    .registers 11
    .param p0, "source"    # Ljava/io/File;
    .param p1, "destination"    # Ljava/io/File;

    .line 74
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Lorg/apache/commons/compress/archivers/zip/ZipFile;

    invoke-direct {v1, p0}, Lorg/apache/commons/compress/archivers/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 75
    .local v1, "zipFile":Lorg/apache/commons/compress/archivers/zip/ZipFile;
    invoke-virtual {v1}, Lorg/apache/commons/compress/archivers/zip/ZipFile;->getEntries()Ljava/util/Enumeration;

    move-result-object v2

    .line 76
    .local v2, "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;>;"
    :goto_a
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_88

    .line 77
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;

    .line 78
    .local v3, "entry":Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;
    new-instance v4, Ljava/io/File;

    invoke-virtual {v3}, Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, p1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 80
    .local v4, "file":Ljava/io/File;
    invoke-virtual {v3}, Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_31

    .line 81
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_6c

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    goto :goto_6c

    .line 101
    .end local v1    # "zipFile":Lorg/apache/commons/compress/archivers/zip/ZipFile;
    .end local v2    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;>;"
    .end local v3    # "entry":Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;
    .end local v4    # "file":Ljava/io/File;
    :catch_2f
    move-exception v1

    goto :goto_8d

    .line 84
    .restart local v1    # "zipFile":Lorg/apache/commons/compress/archivers/zip/ZipFile;
    .restart local v2    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;>;"
    .restart local v3    # "entry":Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;
    .restart local v4    # "file":Ljava/io/File;
    :cond_31
    invoke-virtual {v3}, Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;->isUnixSymlink()Z

    move-result v5

    if-eqz v5, :cond_43

    .line 85
    invoke-virtual {v1, v3}, Lorg/apache/commons/compress/archivers/zip/ZipFile;->getUnixSymlink(Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/winlator/core/FileUtils;->symlink(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6c

    .line 88
    :cond_43
    invoke-virtual {v1, v3}, Lorg/apache/commons/compress/archivers/zip/ZipFile;->getInputStream(Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;)Ljava/io/InputStream;

    move-result-object v5
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_47} :catch_2f

    .line 89
    .local v5, "inStream":Ljava/io/InputStream;
    :try_start_47
    new-instance v6, Ljava/io/BufferedOutputStream;

    new-instance v7, Ljava/io/FileOutputStream;

    invoke-direct {v7, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/high16 v8, 0x10000

    invoke-direct {v6, v7, v8}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_53
    .catchall {:try_start_47 .. :try_end_53} :catchall_62

    .line 90
    .local v6, "outStream":Ljava/io/BufferedOutputStream;
    :try_start_53
    invoke-static {v5, v6}, Lcom/winlator/core/StreamUtils;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)Z

    move-result v7
    :try_end_57
    .catchall {:try_start_53 .. :try_end_57} :catchall_72

    if-nez v7, :cond_64

    .line 91
    :try_start_59
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V
    :try_end_5c
    .catchall {:try_start_59 .. :try_end_5c} :catchall_62

    if-eqz v5, :cond_61

    :try_start_5e
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_61
    .catch Ljava/lang/Exception; {:try_start_5e .. :try_end_61} :catch_2f

    .line 90
    :cond_61
    return v0

    .line 88
    .end local v6    # "outStream":Ljava/io/BufferedOutputStream;
    :catchall_62
    move-exception v6

    goto :goto_7c

    .line 91
    .restart local v6    # "outStream":Ljava/io/BufferedOutputStream;
    :cond_64
    :try_start_64
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V
    :try_end_67
    .catchall {:try_start_64 .. :try_end_67} :catchall_62

    .end local v6    # "outStream":Ljava/io/BufferedOutputStream;
    if-eqz v5, :cond_6c

    :try_start_69
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 95
    .end local v5    # "inStream":Ljava/io/InputStream;
    :cond_6c
    :goto_6c
    const/16 v5, 0x1f9

    invoke-static {v4, v5}, Lcom/winlator/core/FileUtils;->chmod(Ljava/io/File;I)V
    :try_end_71
    .catch Ljava/lang/Exception; {:try_start_69 .. :try_end_71} :catch_2f

    .line 96
    .end local v3    # "entry":Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;
    .end local v4    # "file":Ljava/io/File;
    goto :goto_a

    .line 88
    .restart local v3    # "entry":Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;
    .restart local v4    # "file":Ljava/io/File;
    .restart local v5    # "inStream":Ljava/io/InputStream;
    .restart local v6    # "outStream":Ljava/io/BufferedOutputStream;
    :catchall_72
    move-exception v7

    :try_start_73
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V
    :try_end_76
    .catchall {:try_start_73 .. :try_end_76} :catchall_77

    goto :goto_7b

    :catchall_77
    move-exception v8

    :try_start_78
    invoke-virtual {v7, v8}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "zipFile":Lorg/apache/commons/compress/archivers/zip/ZipFile;
    .end local v2    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;>;"
    .end local v3    # "entry":Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;
    .end local v4    # "file":Ljava/io/File;
    .end local v5    # "inStream":Ljava/io/InputStream;
    .end local p0    # "source":Ljava/io/File;
    .end local p1    # "destination":Ljava/io/File;
    :goto_7b
    throw v7
    :try_end_7c
    .catchall {:try_start_78 .. :try_end_7c} :catchall_62

    .end local v6    # "outStream":Ljava/io/BufferedOutputStream;
    .restart local v1    # "zipFile":Lorg/apache/commons/compress/archivers/zip/ZipFile;
    .restart local v2    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;>;"
    .restart local v3    # "entry":Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;
    .restart local v4    # "file":Ljava/io/File;
    .restart local v5    # "inStream":Ljava/io/InputStream;
    .restart local p0    # "source":Ljava/io/File;
    .restart local p1    # "destination":Ljava/io/File;
    :goto_7c
    if-eqz v5, :cond_86

    :try_start_7e
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_81
    .catchall {:try_start_7e .. :try_end_81} :catchall_82

    goto :goto_86

    :catchall_82
    move-exception v7

    :try_start_83
    invoke-virtual {v6, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_86
    :goto_86
    nop

    .end local p0    # "source":Ljava/io/File;
    .end local p1    # "destination":Ljava/io/File;
    throw v6

    .line 98
    .end local v3    # "entry":Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;
    .end local v4    # "file":Ljava/io/File;
    .end local v5    # "inStream":Ljava/io/InputStream;
    .restart local p0    # "source":Ljava/io/File;
    .restart local p1    # "destination":Ljava/io/File;
    :cond_88
    invoke-virtual {v1}, Lorg/apache/commons/compress/archivers/zip/ZipFile;->close()V
    :try_end_8b
    .catch Ljava/lang/Exception; {:try_start_83 .. :try_end_8b} :catch_2f

    .line 99
    const/4 v0, 0x1

    return v0

    .line 101
    .end local v1    # "zipFile":Lorg/apache/commons/compress/archivers/zip/ZipFile;
    .end local v2    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;>;"
    :goto_8d
    nop

    .line 102
    .local v1, "e":Ljava/lang/Exception;
    return v0
.end method

.method public static read(Ljava/io/File;Ljava/lang/String;)[B
    .registers 15
    .param p0, "source"    # Ljava/io/File;
    .param p1, "localPath"    # Ljava/lang/String;

    .line 132
    const-string v0, "*"

    const/4 v1, 0x0

    .line 133
    .local v1, "pathIsPrefix":Z
    const/4 v2, 0x0

    .line 135
    .local v2, "pathIsSuffix":Z
    const/4 v3, 0x0

    :try_start_5
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 136
    const/4 v2, 0x1

    goto :goto_14

    .line 138
    :cond_d
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_14

    .line 139
    const/4 v1, 0x1

    .line 142
    :cond_14
    :goto_14
    const-string v4, ""

    invoke-virtual {p1, v0, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    move-object p1, v0

    .line 143
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 145
    .local v0, "dataOutputStream":Ljava/io/ByteArrayOutputStream;
    new-instance v4, Lorg/apache/commons/compress/archivers/zip/ZipFile;

    invoke-direct {v4, p0}, Lorg/apache/commons/compress/archivers/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 146
    .local v4, "zipFile":Lorg/apache/commons/compress/archivers/zip/ZipFile;
    invoke-virtual {v4}, Lorg/apache/commons/compress/archivers/zip/ZipFile;->getEntries()Ljava/util/Enumeration;

    move-result-object v5

    .line 147
    .local v5, "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;>;"
    :goto_29
    invoke-interface {v5}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v6

    if-eqz v6, :cond_9e

    .line 148
    invoke-interface {v5}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;

    .line 149
    .local v6, "entry":Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;
    invoke-virtual {v6}, Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;->getName()Ljava/lang/String;

    move-result-object v7

    .line 150
    .local v7, "entryName":Ljava/lang/String;
    if-eqz v2, :cond_42

    invoke-virtual {v7, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    goto :goto_4f

    .line 165
    .end local v0    # "dataOutputStream":Ljava/io/ByteArrayOutputStream;
    .end local v1    # "pathIsPrefix":Z
    .end local v2    # "pathIsSuffix":Z
    .end local v4    # "zipFile":Lorg/apache/commons/compress/archivers/zip/ZipFile;
    .end local v5    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;>;"
    .end local v6    # "entry":Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;
    .end local v7    # "entryName":Ljava/lang/String;
    :catch_40
    move-exception v0

    goto :goto_a2

    .line 150
    .restart local v0    # "dataOutputStream":Ljava/io/ByteArrayOutputStream;
    .restart local v1    # "pathIsPrefix":Z
    .restart local v2    # "pathIsSuffix":Z
    .restart local v4    # "zipFile":Lorg/apache/commons/compress/archivers/zip/ZipFile;
    .restart local v5    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;>;"
    .restart local v6    # "entry":Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;
    .restart local v7    # "entryName":Ljava/lang/String;
    :cond_42
    nop

    nop

    if-eqz v1, :cond_4b

    invoke-virtual {v7, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    goto :goto_4f

    :cond_4b
    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    :goto_4f
    nop

    .line 152
    .local v8, "match":Z
    if-eqz v8, :cond_9d

    invoke-virtual {v6}, Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;->isDirectory()Z

    move-result v9

    if-nez v9, :cond_9d

    invoke-virtual {v6}, Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;->isUnixSymlink()Z

    move-result v9

    if-nez v9, :cond_9d

    .line 153
    invoke-virtual {v4, v6}, Lorg/apache/commons/compress/archivers/zip/ZipFile;->getInputStream(Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;)Ljava/io/InputStream;

    move-result-object v9
    :try_end_62
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_62} :catch_40

    .line 154
    .local v9, "inStream":Ljava/io/InputStream;
    :try_start_62
    new-instance v10, Ljava/io/BufferedOutputStream;

    const/high16 v11, 0x10000

    invoke-direct {v10, v0, v11}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_69
    .catchall {:try_start_62 .. :try_end_69} :catchall_78

    .line 155
    .local v10, "outStream":Ljava/io/BufferedOutputStream;
    :try_start_69
    invoke-static {v9, v10}, Lcom/winlator/core/StreamUtils;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)Z

    move-result v11
    :try_end_6d
    .catchall {:try_start_69 .. :try_end_6d} :catchall_87

    if-nez v11, :cond_7a

    .line 156
    :try_start_6f
    invoke-virtual {v10}, Ljava/io/OutputStream;->close()V
    :try_end_72
    .catchall {:try_start_6f .. :try_end_72} :catchall_78

    if-eqz v9, :cond_77

    :try_start_74
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_77
    .catch Ljava/lang/Exception; {:try_start_74 .. :try_end_77} :catch_40

    .line 155
    :cond_77
    return-object v3

    .line 153
    .end local v10    # "outStream":Ljava/io/BufferedOutputStream;
    :catchall_78
    move-exception v10

    goto :goto_91

    .line 156
    .restart local v10    # "outStream":Ljava/io/BufferedOutputStream;
    :cond_7a
    :try_start_7a
    invoke-virtual {v10}, Ljava/io/OutputStream;->close()V
    :try_end_7d
    .catchall {:try_start_7a .. :try_end_7d} :catchall_78

    .end local v10    # "outStream":Ljava/io/BufferedOutputStream;
    if-eqz v9, :cond_82

    :try_start_7f
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V

    .line 158
    .end local v9    # "inStream":Ljava/io/InputStream;
    :cond_82
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3
    :try_end_86
    .catch Ljava/lang/Exception; {:try_start_7f .. :try_end_86} :catch_40

    return-object v3

    .line 153
    .restart local v9    # "inStream":Ljava/io/InputStream;
    .restart local v10    # "outStream":Ljava/io/BufferedOutputStream;
    :catchall_87
    move-exception v11

    :try_start_88
    invoke-virtual {v10}, Ljava/io/OutputStream;->close()V
    :try_end_8b
    .catchall {:try_start_88 .. :try_end_8b} :catchall_8c

    goto :goto_90

    :catchall_8c
    move-exception v12

    :try_start_8d
    invoke-virtual {v11, v12}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "dataOutputStream":Ljava/io/ByteArrayOutputStream;
    .end local v1    # "pathIsPrefix":Z
    .end local v2    # "pathIsSuffix":Z
    .end local v4    # "zipFile":Lorg/apache/commons/compress/archivers/zip/ZipFile;
    .end local v5    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;>;"
    .end local v6    # "entry":Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;
    .end local v7    # "entryName":Ljava/lang/String;
    .end local v8    # "match":Z
    .end local v9    # "inStream":Ljava/io/InputStream;
    .end local p0    # "source":Ljava/io/File;
    .end local p1    # "localPath":Ljava/lang/String;
    :goto_90
    throw v11
    :try_end_91
    .catchall {:try_start_8d .. :try_end_91} :catchall_78

    .end local v10    # "outStream":Ljava/io/BufferedOutputStream;
    .restart local v0    # "dataOutputStream":Ljava/io/ByteArrayOutputStream;
    .restart local v1    # "pathIsPrefix":Z
    .restart local v2    # "pathIsSuffix":Z
    .restart local v4    # "zipFile":Lorg/apache/commons/compress/archivers/zip/ZipFile;
    .restart local v5    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;>;"
    .restart local v6    # "entry":Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;
    .restart local v7    # "entryName":Ljava/lang/String;
    .restart local v8    # "match":Z
    .restart local v9    # "inStream":Ljava/io/InputStream;
    .restart local p0    # "source":Ljava/io/File;
    .restart local p1    # "localPath":Ljava/lang/String;
    :goto_91
    if-eqz v9, :cond_9b

    :try_start_93
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_96
    .catchall {:try_start_93 .. :try_end_96} :catchall_97

    goto :goto_9b

    :catchall_97
    move-exception v11

    :try_start_98
    invoke-virtual {v10, v11}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9b
    :goto_9b
    nop

    .end local p0    # "source":Ljava/io/File;
    .end local p1    # "localPath":Ljava/lang/String;
    throw v10

    .line 160
    .end local v6    # "entry":Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;
    .end local v7    # "entryName":Ljava/lang/String;
    .end local v8    # "match":Z
    .end local v9    # "inStream":Ljava/io/InputStream;
    .restart local p0    # "source":Ljava/io/File;
    .restart local p1    # "localPath":Ljava/lang/String;
    :cond_9d
    goto :goto_29

    .line 162
    :cond_9e
    invoke-virtual {v4}, Lorg/apache/commons/compress/archivers/zip/ZipFile;->close()V
    :try_end_a1
    .catch Ljava/lang/Exception; {:try_start_98 .. :try_end_a1} :catch_40

    .line 163
    return-object v3

    .line 165
    .end local v0    # "dataOutputStream":Ljava/io/ByteArrayOutputStream;
    .end local v1    # "pathIsPrefix":Z
    .end local v2    # "pathIsSuffix":Z
    .end local v4    # "zipFile":Lorg/apache/commons/compress/archivers/zip/ZipFile;
    .end local v5    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lorg/apache/commons/compress/archivers/zip/ZipArchiveEntry;>;"
    :goto_a2
    nop

    .line 166
    .local v0, "e":Ljava/lang/Exception;
    return-object v3
.end method
