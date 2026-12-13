.class public final Lcom/wuyou/WlLog;
.super Ljava/lang/Object;
.source "WlLog.java"


# static fields
.field private static final DIR:Ljava/lang/String; = "/storage/emulated/0/Download"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static w(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 16
    nop

    .line 18
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Ljava/io/File;

    const-string v2, "/storage/emulated/0/Download"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 19
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_12

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 21
    :cond_12
    new-instance v2, Ljava/io/FileOutputStream;

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-direct {v2, v3, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_1d
    .catchall {:try_start_2 .. :try_end_1d} :catchall_43

    .line 22
    :try_start_1d
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "UTF-8"

    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 23
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V
    :try_end_3c
    .catchall {:try_start_1d .. :try_end_3c} :catchall_40

    .line 27
    :try_start_3c
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    goto :goto_4b

    .line 25
    :catchall_40
    move-exception p0

    move-object v0, v2

    goto :goto_44

    :catchall_43
    move-exception p0

    .line 27
    :goto_44
    if-eqz v0, :cond_4b

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_49
    .catchall {:try_start_3c .. :try_end_49} :catchall_4a

    goto :goto_4b

    :catchall_4a
    move-exception p0

    .line 29
    :cond_4b
    :goto_4b
    return-void
.end method
