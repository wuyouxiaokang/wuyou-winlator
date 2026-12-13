.class public Lcom/winlator/win32/PEParser;
.super Ljava/lang/Object;
.source "PEParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/winlator/win32/PEParser$ImageResourceDirectory;,
        Lcom/winlator/win32/PEParser$ImageResourceEntry;,
        Lcom/winlator/win32/PEParser$ImageResourceDirectoryEntry;,
        Lcom/winlator/win32/PEParser$ImageResourceDataEntry;,
        Lcom/winlator/win32/PEParser$VSVersionInfo;,
        Lcom/winlator/win32/PEParser$StringFileInfo;,
        Lcom/winlator/win32/PEParser$FileVersionInfo;,
        Lcom/winlator/win32/PEParser$StringTable;,
        Lcom/winlator/win32/PEParser$StringHdr;,
        Lcom/winlator/win32/PEParser$VSFixedFileInfo;
    }
.end annotation


# instance fields
.field private final peFile:Ljava/io/File;

.field private resourcesOffset:I

.field private resourcesRVA:I


# direct methods
.method private constructor <init>(Ljava/io/File;)V
    .registers 3
    .param p1, "peFile"    # Ljava/io/File;

    .line 265
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    const/4 v0, 0x0

    iput v0, p0, Lcom/winlator/win32/PEParser;->resourcesRVA:I

    .line 27
    iput v0, p0, Lcom/winlator/win32/PEParser;->resourcesOffset:I

    .line 266
    iput-object p1, p0, Lcom/winlator/win32/PEParser;->peFile:Ljava/io/File;

    .line 267
    return-void
.end method

.method static synthetic access$600(Ljava/nio/ByteBuffer;)Ljava/lang/String;
    .registers 2
    .param p0, "x0"    # Ljava/nio/ByteBuffer;

    .line 22
    invoke-static {p0}, Lcom/winlator/win32/PEParser;->readUnicodeString(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private decodeIcon(IZLjava/util/ArrayList;)Landroid/graphics/Bitmap;
    .registers 25
    .param p1, "iconIndex"    # I
    .param p2, "largeIcon"    # Z

    .line 367
    .local p3, "dataEntries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/winlator/win32/PEParser$ImageResourceDataEntry;>;"
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    const/4 v3, 0x0

    .local v3, "i":I
    :goto_7
    invoke-virtual/range {p3 .. p3}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_bb

    .line 368
    move-object/from16 v4, p3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/winlator/win32/PEParser$ImageResourceDataEntry;

    .line 369
    .local v5, "dataEntry":Lcom/winlator/win32/PEParser$ImageResourceDataEntry;
    # getter for: Lcom/winlator/win32/PEParser$ImageResourceDataEntry;->offsetToData:I
    invoke-static {v5}, Lcom/winlator/win32/PEParser$ImageResourceDataEntry;->access$1600(Lcom/winlator/win32/PEParser$ImageResourceDataEntry;)I

    move-result v6

    iget v7, v0, Lcom/winlator/win32/PEParser;->resourcesRVA:I

    sub-int/2addr v6, v7

    iget v7, v0, Lcom/winlator/win32/PEParser;->resourcesOffset:I

    add-int/2addr v6, v7

    .line 371
    .local v6, "fileOffset":I
    # getter for: Lcom/winlator/win32/PEParser$ImageResourceDataEntry;->size:I
    invoke-static {v5}, Lcom/winlator/win32/PEParser$ImageResourceDataEntry;->access$1700(Lcom/winlator/win32/PEParser$ImageResourceDataEntry;)I

    move-result v7

    invoke-direct {v0, v6, v7}, Lcom/winlator/win32/PEParser;->readResourceData(II)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 372
    .local v7, "iconData":Ljava/nio/ByteBuffer;
    if-eqz v7, :cond_b7

    .line 373
    invoke-static {v7}, Lcom/winlator/core/ImageUtils;->isPNGData(Ljava/nio/ByteBuffer;)Z

    move-result v8

    const/16 v9, 0x20

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-eqz v8, :cond_67

    .line 374
    new-instance v8, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v8}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 375
    .local v8, "options":Landroid/graphics/BitmapFactory$Options;
    iput-boolean v11, v8, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 376
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v12

    invoke-virtual {v7}, Ljava/nio/Buffer;->limit()I

    move-result v13

    invoke-static {v12, v10, v13, v8}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 378
    if-ltz v1, :cond_4c

    if-ne v3, v1, :cond_4a

    :goto_49
    goto :goto_56

    :cond_4a
    move v11, v10

    goto :goto_56

    :cond_4c
    iget v12, v8, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lt v12, v9, :cond_52

    move v9, v11

    goto :goto_53

    :cond_52
    move v9, v10

    :goto_53
    if-ne v2, v9, :cond_4a

    goto :goto_49

    :goto_56
    move v9, v11

    .line 379
    .local v9, "success":Z
    if-eqz v9, :cond_66

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v11

    invoke-virtual {v7}, Ljava/nio/Buffer;->limit()I

    move-result v12

    invoke-static {v11, v10, v12}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v10

    return-object v10

    .line 380
    .end local v8    # "options":Landroid/graphics/BitmapFactory$Options;
    .end local v9    # "success":Z
    :cond_66
    goto :goto_b7

    .line 382
    :cond_67
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v8

    .line 383
    .local v8, "bitmapOffset":I
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v12

    .line 384
    .local v12, "bmpWidth":I
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v13

    .line 385
    .local v13, "bmpHeight":I
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v14

    .line 386
    .local v14, "colorPlanes":S
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v15

    .line 387
    .local v15, "bitCount":S
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v16

    .line 388
    .local v16, "compression":I
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v17

    .line 389
    .local v17, "sizeImage":I
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v18

    .line 390
    .local v18, "xPelsPerMeter":I
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v19

    .line 391
    .local v19, "yPelsPerMeter":I
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v20

    .line 393
    .local v20, "clrUsed":I
    const/16 v10, 0x8

    if-ne v15, v10, :cond_98

    if-nez v16, :cond_97

    if-eqz v20, :cond_98

    :cond_97
    goto :goto_b7

    .line 395
    :cond_98
    if-ltz v1, :cond_9d

    if-ne v3, v1, :cond_a9

    :goto_9c
    goto :goto_a5

    :cond_9d
    if-lt v12, v9, :cond_a1

    move v9, v11

    goto :goto_a2

    :cond_a1
    const/4 v9, 0x0

    :goto_a2
    if-ne v2, v9, :cond_a9

    goto :goto_9c

    :goto_a5
    if-lt v15, v10, :cond_a9

    move v10, v11

    goto :goto_aa

    :cond_a9
    const/4 v10, 0x0

    :goto_aa
    move v9, v10

    .line 396
    .restart local v9    # "success":Z
    if-eqz v9, :cond_b7

    .line 397
    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 398
    invoke-static {v12, v12, v15, v7}, Lcom/winlator/win32/MSBitmap;->decodeBuffer(IIILjava/nio/ByteBuffer;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 399
    .local v10, "bitmap":Landroid/graphics/Bitmap;
    if-eqz v10, :cond_b7

    return-object v10

    .line 367
    .end local v5    # "dataEntry":Lcom/winlator/win32/PEParser$ImageResourceDataEntry;
    .end local v6    # "fileOffset":I
    .end local v7    # "iconData":Ljava/nio/ByteBuffer;
    .end local v8    # "bitmapOffset":I
    .end local v9    # "success":Z
    .end local v10    # "bitmap":Landroid/graphics/Bitmap;
    .end local v12    # "bmpWidth":I
    .end local v13    # "bmpHeight":I
    .end local v14    # "colorPlanes":S
    .end local v15    # "bitCount":S
    .end local v16    # "compression":I
    .end local v17    # "sizeImage":I
    .end local v18    # "xPelsPerMeter":I
    .end local v19    # "yPelsPerMeter":I
    .end local v20    # "clrUsed":I
    :cond_b7
    :goto_b7
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_7

    :cond_bb
    move-object/from16 v4, p3

    .line 405
    .end local v3    # "i":I
    const/4 v3, 0x0

    return-object v3
.end method

.method private extractIcon(I)Landroid/graphics/Bitmap;
    .registers 8
    .param p1, "iconIndex"    # I

    .line 409
    iget-object v0, p0, Lcom/winlator/win32/PEParser;->peFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return-object v1

    .line 411
    :cond_a
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/winlator/win32/PEParser;->readImageResourceDirectory(B)Lcom/winlator/win32/PEParser$ImageResourceDirectory;

    move-result-object v0

    .line 412
    .local v0, "rootDirectory":Lcom/winlator/win32/PEParser$ImageResourceDirectory;
    if-nez v0, :cond_12

    return-object v1

    .line 413
    :cond_12
    invoke-direct {p0, v0}, Lcom/winlator/win32/PEParser;->readImageResourceDataEntries(Lcom/winlator/win32/PEParser$ImageResourceDirectory;)Ljava/util/ArrayList;

    move-result-object v2

    .line 415
    .local v2, "dataEntries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/winlator/win32/PEParser$ImageResourceDataEntry;>;"
    const/4 v3, 0x1

    if-ltz p1, :cond_1e

    .line 416
    invoke-direct {p0, p1, v3, v2}, Lcom/winlator/win32/PEParser;->decodeIcon(IZLjava/util/ArrayList;)Landroid/graphics/Bitmap;

    move-result-object v1

    return-object v1

    .line 419
    :cond_1e
    const/4 v4, -0x1

    invoke-direct {p0, v4, v3, v2}, Lcom/winlator/win32/PEParser;->decodeIcon(IZLjava/util/ArrayList;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 420
    .local v3, "bitmap":Landroid/graphics/Bitmap;
    if-eqz v3, :cond_26

    return-object v3

    .line 422
    :cond_26
    const/4 v5, 0x0

    invoke-direct {p0, v4, v5, v2}, Lcom/winlator/win32/PEParser;->decodeIcon(IZLjava/util/ArrayList;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 423
    if-eqz v3, :cond_2e

    return-object v3

    .line 426
    .end local v3    # "bitmap":Landroid/graphics/Bitmap;
    :cond_2e
    return-object v1
.end method

.method public static extractIcon(Ljava/io/File;)Landroid/graphics/Bitmap;
    .registers 2
    .param p0, "peFile"    # Ljava/io/File;

    .line 498
    const/4 v0, -0x1

    invoke-static {p0, v0}, Lcom/winlator/win32/PEParser;->extractIcon(Ljava/io/File;I)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public static extractIcon(Ljava/io/File;I)Landroid/graphics/Bitmap;
    .registers 3
    .param p0, "peFile"    # Ljava/io/File;
    .param p1, "iconIndex"    # I

    .line 502
    new-instance v0, Lcom/winlator/win32/PEParser;

    invoke-direct {v0, p0}, Lcom/winlator/win32/PEParser;-><init>(Ljava/io/File;)V

    invoke-direct {v0, p1}, Lcom/winlator/win32/PEParser;->extractIcon(I)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public static getFileVersionInfo(Ljava/io/File;)Lcom/winlator/win32/PEParser$FileVersionInfo;
    .registers 18
    .param p0, "peFile"    # Ljava/io/File;

    .line 430
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 432
    :cond_8
    new-instance v0, Lcom/winlator/win32/PEParser;

    move-object/from16 v2, p0

    invoke-direct {v0, v2}, Lcom/winlator/win32/PEParser;-><init>(Ljava/io/File;)V

    .line 433
    .local v0, "peParser":Lcom/winlator/win32/PEParser;
    const/16 v3, 0x10

    invoke-direct {v0, v3}, Lcom/winlator/win32/PEParser;->readImageResourceDirectory(B)Lcom/winlator/win32/PEParser$ImageResourceDirectory;

    move-result-object v3

    .line 434
    .local v3, "rootDirectory":Lcom/winlator/win32/PEParser$ImageResourceDirectory;
    if-nez v3, :cond_18

    return-object v1

    .line 435
    :cond_18
    invoke-direct {v0, v3}, Lcom/winlator/win32/PEParser;->readImageResourceDataEntries(Lcom/winlator/win32/PEParser$ImageResourceDirectory;)Ljava/util/ArrayList;

    move-result-object v4

    .line 436
    .local v4, "dataEntries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/winlator/win32/PEParser$ImageResourceDataEntry;>;"
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x1

    if-eq v5, v6, :cond_24

    return-object v1

    .line 438
    :cond_24
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/winlator/win32/PEParser$ImageResourceDataEntry;

    .line 439
    .local v7, "dataEntry":Lcom/winlator/win32/PEParser$ImageResourceDataEntry;
    # getter for: Lcom/winlator/win32/PEParser$ImageResourceDataEntry;->offsetToData:I
    invoke-static {v7}, Lcom/winlator/win32/PEParser$ImageResourceDataEntry;->access$1600(Lcom/winlator/win32/PEParser$ImageResourceDataEntry;)I

    move-result v8

    iget v9, v0, Lcom/winlator/win32/PEParser;->resourcesRVA:I

    sub-int/2addr v8, v9

    iget v9, v0, Lcom/winlator/win32/PEParser;->resourcesOffset:I

    add-int/2addr v8, v9

    .line 440
    .local v8, "fileOffset":I
    # getter for: Lcom/winlator/win32/PEParser$ImageResourceDataEntry;->size:I
    invoke-static {v7}, Lcom/winlator/win32/PEParser$ImageResourceDataEntry;->access$1700(Lcom/winlator/win32/PEParser$ImageResourceDataEntry;)I

    move-result v9

    invoke-direct {v0, v8, v9}, Lcom/winlator/win32/PEParser;->readResourceData(II)Ljava/nio/ByteBuffer;

    move-result-object v9

    .line 441
    .local v9, "resourceData":Ljava/nio/ByteBuffer;
    if-nez v9, :cond_40

    return-object v1

    .line 443
    :cond_40
    new-instance v10, Lcom/winlator/win32/PEParser$VSVersionInfo;

    invoke-direct {v10, v9, v1}, Lcom/winlator/win32/PEParser$VSVersionInfo;-><init>(Ljava/nio/ByteBuffer;Lcom/winlator/win32/PEParser$1;)V

    .line 445
    .local v10, "versionInfo":Lcom/winlator/win32/PEParser$VSVersionInfo;
    # getter for: Lcom/winlator/win32/PEParser$VSVersionInfo;->stringFileInfo:Lcom/winlator/win32/PEParser$StringFileInfo;
    invoke-static {v10}, Lcom/winlator/win32/PEParser$VSVersionInfo;->access$1900(Lcom/winlator/win32/PEParser$VSVersionInfo;)Lcom/winlator/win32/PEParser$StringFileInfo;

    move-result-object v11

    if-eqz v11, :cond_190

    .line 446
    const-string v1, "0409"

    .line 447
    .local v1, "englishLangID":Ljava/lang/String;
    new-instance v11, Lcom/winlator/win32/PEParser$FileVersionInfo;

    invoke-direct {v11}, Lcom/winlator/win32/PEParser$FileVersionInfo;-><init>()V

    .line 448
    .local v11, "fileVersionInfo":Lcom/winlator/win32/PEParser$FileVersionInfo;
    # getter for: Lcom/winlator/win32/PEParser$VSVersionInfo;->stringFileInfo:Lcom/winlator/win32/PEParser$StringFileInfo;
    invoke-static {v10}, Lcom/winlator/win32/PEParser$VSVersionInfo;->access$1900(Lcom/winlator/win32/PEParser$VSVersionInfo;)Lcom/winlator/win32/PEParser$StringFileInfo;

    move-result-object v12

    # getter for: Lcom/winlator/win32/PEParser$StringFileInfo;->stringTables:Ljava/util/ArrayList;
    invoke-static {v12}, Lcom/winlator/win32/PEParser$StringFileInfo;->access$2000(Lcom/winlator/win32/PEParser$StringFileInfo;)Ljava/util/ArrayList;

    move-result-object v12

    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_5e
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_18f

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/winlator/win32/PEParser$StringTable;

    .line 449
    .local v13, "stringTable":Lcom/winlator/win32/PEParser$StringTable;
    # getter for: Lcom/winlator/win32/PEParser$StringTable;->key:Ljava/lang/String;
    invoke-static {v13}, Lcom/winlator/win32/PEParser$StringTable;->access$2100(Lcom/winlator/win32/PEParser$StringTable;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "0409"

    invoke-virtual {v14, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_8e

    # getter for: Lcom/winlator/win32/PEParser$StringTable;->key:Ljava/lang/String;
    invoke-static {v13}, Lcom/winlator/win32/PEParser$StringTable;->access$2100(Lcom/winlator/win32/PEParser$StringTable;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "0000"

    invoke-virtual {v14, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_8e

    # getter for: Lcom/winlator/win32/PEParser$StringTable;->key:Ljava/lang/String;
    invoke-static {v13}, Lcom/winlator/win32/PEParser$StringTable;->access$2100(Lcom/winlator/win32/PEParser$StringTable;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "ffff"

    invoke-virtual {v14, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_18b

    .line 450
    :cond_8e
    # getter for: Lcom/winlator/win32/PEParser$StringTable;->stringHdrs:Ljava/util/ArrayList;
    invoke-static {v13}, Lcom/winlator/win32/PEParser$StringTable;->access$2200(Lcom/winlator/win32/PEParser$StringTable;)Ljava/util/ArrayList;

    move-result-object v14

    invoke-virtual {v14}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_96
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    nop

    if-eqz v15, :cond_18b

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/winlator/win32/PEParser$StringHdr;

    .line 451
    .local v15, "stringHdr":Lcom/winlator/win32/PEParser$StringHdr;
    # getter for: Lcom/winlator/win32/PEParser$StringHdr;->key:Ljava/lang/String;
    invoke-static {v15}, Lcom/winlator/win32/PEParser$StringHdr;->access$2300(Lcom/winlator/win32/PEParser$StringHdr;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v16

    sparse-switch v16, :sswitch_data_192

    :cond_ae
    goto/16 :goto_12e

    :sswitch_b0
    const-string v6, "LegalTrademarks"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ae

    const/4 v5, 0x6

    goto/16 :goto_12f

    :sswitch_bb
    const-string v6, "OriginalFilename"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ae

    const/4 v5, 0x7

    goto/16 :goto_12f

    :sswitch_c6
    const-string v6, "CompanyName"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ae

    const/4 v5, 0x1

    goto :goto_12f

    :sswitch_d0
    const-string v6, "PrivateBuild"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ae

    const/16 v5, 0x8

    goto :goto_12f

    :sswitch_db
    const-string v6, "SpecialBuildprivate"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ae

    const/16 v5, 0xb

    goto :goto_12f

    :sswitch_e6
    const-string v6, "ProductName"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ae

    const/16 v5, 0x9

    goto :goto_12f

    :sswitch_f1
    const-string v6, "InternalName"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ae

    const/4 v5, 0x4

    goto :goto_12f

    :sswitch_fb
    const-string v6, "FileVersion"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ae

    const/4 v5, 0x3

    goto :goto_12f

    :sswitch_105
    const-string v6, "Comments"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ae

    const/4 v5, 0x0

    goto :goto_12f

    :sswitch_10f
    const-string v6, "FileDescription"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ae

    const/4 v5, 0x2

    goto :goto_12f

    :sswitch_119
    const-string v6, "ProductVersion"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ae

    const/16 v5, 0xa

    goto :goto_12f

    :sswitch_124
    const-string v6, "LegalCopyright"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ae

    const/4 v5, 0x5

    goto :goto_12f

    :goto_12e
    const/4 v5, -0x1

    :goto_12f
    packed-switch v5, :pswitch_data_1c4

    goto :goto_187

    .line 486
    :pswitch_133
    # getter for: Lcom/winlator/win32/PEParser$StringHdr;->value:Ljava/lang/String;
    invoke-static {v15}, Lcom/winlator/win32/PEParser$StringHdr;->access$2400(Lcom/winlator/win32/PEParser$StringHdr;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v11, Lcom/winlator/win32/PEParser$FileVersionInfo;->SpecialBuildprivate:Ljava/lang/String;

    goto :goto_187

    .line 483
    :pswitch_13a
    # getter for: Lcom/winlator/win32/PEParser$StringHdr;->value:Ljava/lang/String;
    invoke-static {v15}, Lcom/winlator/win32/PEParser$StringHdr;->access$2400(Lcom/winlator/win32/PEParser$StringHdr;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v11, Lcom/winlator/win32/PEParser$FileVersionInfo;->ProductVersion:Ljava/lang/String;

    .line 484
    goto :goto_187

    .line 480
    :pswitch_141
    # getter for: Lcom/winlator/win32/PEParser$StringHdr;->value:Ljava/lang/String;
    invoke-static {v15}, Lcom/winlator/win32/PEParser$StringHdr;->access$2400(Lcom/winlator/win32/PEParser$StringHdr;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v11, Lcom/winlator/win32/PEParser$FileVersionInfo;->ProductName:Ljava/lang/String;

    .line 481
    goto :goto_187

    .line 477
    :pswitch_148
    # getter for: Lcom/winlator/win32/PEParser$StringHdr;->value:Ljava/lang/String;
    invoke-static {v15}, Lcom/winlator/win32/PEParser$StringHdr;->access$2400(Lcom/winlator/win32/PEParser$StringHdr;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v11, Lcom/winlator/win32/PEParser$FileVersionInfo;->PrivateBuild:Ljava/lang/String;

    .line 478
    goto :goto_187

    .line 474
    :pswitch_14f
    # getter for: Lcom/winlator/win32/PEParser$StringHdr;->value:Ljava/lang/String;
    invoke-static {v15}, Lcom/winlator/win32/PEParser$StringHdr;->access$2400(Lcom/winlator/win32/PEParser$StringHdr;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v11, Lcom/winlator/win32/PEParser$FileVersionInfo;->OriginalFilename:Ljava/lang/String;

    .line 475
    goto :goto_187

    .line 471
    :pswitch_156
    # getter for: Lcom/winlator/win32/PEParser$StringHdr;->value:Ljava/lang/String;
    invoke-static {v15}, Lcom/winlator/win32/PEParser$StringHdr;->access$2400(Lcom/winlator/win32/PEParser$StringHdr;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v11, Lcom/winlator/win32/PEParser$FileVersionInfo;->LegalTrademarks:Ljava/lang/String;

    .line 472
    goto :goto_187

    .line 468
    :pswitch_15d
    # getter for: Lcom/winlator/win32/PEParser$StringHdr;->value:Ljava/lang/String;
    invoke-static {v15}, Lcom/winlator/win32/PEParser$StringHdr;->access$2400(Lcom/winlator/win32/PEParser$StringHdr;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v11, Lcom/winlator/win32/PEParser$FileVersionInfo;->LegalCopyright:Ljava/lang/String;

    .line 469
    goto :goto_187

    .line 465
    :pswitch_164
    # getter for: Lcom/winlator/win32/PEParser$StringHdr;->value:Ljava/lang/String;
    invoke-static {v15}, Lcom/winlator/win32/PEParser$StringHdr;->access$2400(Lcom/winlator/win32/PEParser$StringHdr;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v11, Lcom/winlator/win32/PEParser$FileVersionInfo;->InternalName:Ljava/lang/String;

    .line 466
    goto :goto_187

    .line 462
    :pswitch_16b
    # getter for: Lcom/winlator/win32/PEParser$StringHdr;->value:Ljava/lang/String;
    invoke-static {v15}, Lcom/winlator/win32/PEParser$StringHdr;->access$2400(Lcom/winlator/win32/PEParser$StringHdr;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v11, Lcom/winlator/win32/PEParser$FileVersionInfo;->FileVersion:Ljava/lang/String;

    .line 463
    goto :goto_187

    .line 459
    :pswitch_172
    # getter for: Lcom/winlator/win32/PEParser$StringHdr;->value:Ljava/lang/String;
    invoke-static {v15}, Lcom/winlator/win32/PEParser$StringHdr;->access$2400(Lcom/winlator/win32/PEParser$StringHdr;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v11, Lcom/winlator/win32/PEParser$FileVersionInfo;->FileDescription:Ljava/lang/String;

    .line 460
    goto :goto_187

    .line 456
    :pswitch_179
    # getter for: Lcom/winlator/win32/PEParser$StringHdr;->value:Ljava/lang/String;
    invoke-static {v15}, Lcom/winlator/win32/PEParser$StringHdr;->access$2400(Lcom/winlator/win32/PEParser$StringHdr;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v11, Lcom/winlator/win32/PEParser$FileVersionInfo;->CompanyName:Ljava/lang/String;

    .line 457
    goto :goto_187

    .line 453
    :pswitch_180
    # getter for: Lcom/winlator/win32/PEParser$StringHdr;->value:Ljava/lang/String;
    invoke-static {v15}, Lcom/winlator/win32/PEParser$StringHdr;->access$2400(Lcom/winlator/win32/PEParser$StringHdr;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v11, Lcom/winlator/win32/PEParser$FileVersionInfo;->Comments:Ljava/lang/String;

    .line 454
    nop

    .line 489
    .end local v15    # "stringHdr":Lcom/winlator/win32/PEParser$StringHdr;
    :goto_187
    const/4 v5, 0x0

    const/4 v6, 0x1

    goto/16 :goto_96

    .line 491
    .end local v13    # "stringTable":Lcom/winlator/win32/PEParser$StringTable;
    :cond_18b
    const/4 v5, 0x0

    const/4 v6, 0x1

    goto/16 :goto_5e

    .line 492
    :cond_18f
    return-object v11

    .line 494
    .end local v1    # "englishLangID":Ljava/lang/String;
    .end local v11    # "fileVersionInfo":Lcom/winlator/win32/PEParser$FileVersionInfo;
    :cond_190
    return-object v1

    nop

    :sswitch_data_192
    .sparse-switch
        -0x742202d2 -> :sswitch_124
        -0x2ebde6f7 -> :sswitch_119
        -0x250d1740 -> :sswitch_10f
        -0x200dbdec -> :sswitch_105
        -0x16747c64 -> :sswitch_fb
        0x5046308 -> :sswitch_f1
        0xa7e53fa -> :sswitch_e6
        0x1453f68e -> :sswitch_db
        0x43dcfecb -> :sswitch_d0
        0x45194c88 -> :sswitch_c6
        0x514b2318 -> :sswitch_bb
        0x6281c3db -> :sswitch_b0
    .end sparse-switch

    :pswitch_data_1c4
    .packed-switch 0x0
        :pswitch_180
        :pswitch_179
        :pswitch_172
        :pswitch_16b
        :pswitch_164
        :pswitch_15d
        :pswitch_156
        :pswitch_14f
        :pswitch_148
        :pswitch_141
        :pswitch_13a
        :pswitch_133
    .end packed-switch
.end method

.method private readImageResourceDataEntries(Lcom/winlator/win32/PEParser$ImageResourceDirectory;)Ljava/util/ArrayList;
    .registers 8
    .param p1, "rootDirectory"    # Lcom/winlator/win32/PEParser$ImageResourceDirectory;

    .line 348
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 349
    .local v0, "dataEntries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/winlator/win32/PEParser$ImageResourceDataEntry;>;"
    new-instance v1, Ljava/util/Stack;

    invoke-direct {v1}, Ljava/util/Stack;-><init>()V

    .line 350
    .local v1, "stack":Ljava/util/Stack;, "Ljava/util/Stack<Lcom/winlator/win32/PEParser$ImageResourceDirectory;>;"
    invoke-virtual {v1, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 351
    :goto_d
    invoke-virtual {v1}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_49

    .line 352
    invoke-virtual {v1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/winlator/win32/PEParser$ImageResourceDirectory;

    .line 354
    .local v2, "directory":Lcom/winlator/win32/PEParser$ImageResourceDirectory;
    # getter for: Lcom/winlator/win32/PEParser$ImageResourceDirectory;->entries:Ljava/util/ArrayList;
    invoke-static {v2}, Lcom/winlator/win32/PEParser$ImageResourceDirectory;->access$1500(Lcom/winlator/win32/PEParser$ImageResourceDirectory;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_21
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    nop

    if-eqz v4, :cond_48

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/winlator/win32/PEParser$ImageResourceEntry;

    .line 355
    .local v4, "entry":Lcom/winlator/win32/PEParser$ImageResourceEntry;
    instance-of v5, v4, Lcom/winlator/win32/PEParser$ImageResourceDirectoryEntry;

    if-eqz v5, :cond_3d

    .line 356
    move-object v5, v4

    check-cast v5, Lcom/winlator/win32/PEParser$ImageResourceDirectoryEntry;

    # getter for: Lcom/winlator/win32/PEParser$ImageResourceDirectoryEntry;->directory:Lcom/winlator/win32/PEParser$ImageResourceDirectory;
    invoke-static {v5}, Lcom/winlator/win32/PEParser$ImageResourceDirectoryEntry;->access$400(Lcom/winlator/win32/PEParser$ImageResourceDirectoryEntry;)Lcom/winlator/win32/PEParser$ImageResourceDirectory;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_47

    .line 358
    :cond_3d
    instance-of v5, v4, Lcom/winlator/win32/PEParser$ImageResourceDataEntry;

    if-eqz v5, :cond_47

    .line 359
    move-object v5, v4

    check-cast v5, Lcom/winlator/win32/PEParser$ImageResourceDataEntry;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 361
    .end local v4    # "entry":Lcom/winlator/win32/PEParser$ImageResourceEntry;
    :cond_47
    :goto_47
    goto :goto_21

    .line 362
    .end local v2    # "directory":Lcom/winlator/win32/PEParser$ImageResourceDirectory;
    :cond_48
    goto :goto_d

    .line 363
    :cond_49
    return-object v0
.end method

.method private readImageResourceDirectory(B)Lcom/winlator/win32/PEParser$ImageResourceDirectory;
    .registers 19
    .param p1, "type"    # B

    .line 283
    move-object/from16 v1, p0

    const/4 v2, 0x0

    :try_start_3
    new-instance v0, Ljava/io/BufferedInputStream;

    new-instance v3, Ljava/io/FileInputStream;

    iget-object v4, v1, Lcom/winlator/win32/PEParser;->peFile:Ljava/io/File;

    invoke-direct {v3, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 v4, 0x10000

    invoke-direct {v0, v3, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_11} :catch_34

    move-object v3, v0

    .line 284
    .local v3, "inStream":Ljava/io/InputStream;
    const/4 v0, 0x0

    .line 286
    .local v0, "filePosition":I
    const/16 v4, 0x40

    :try_start_15
    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    sget-object v5, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 287
    .local v4, "dosHeader":Ljava/nio/ByteBuffer;
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/io/InputStream;->read([B)I

    move-result v5

    add-int/2addr v0, v5

    .line 289
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v5
    :try_end_2c
    .catchall {:try_start_15 .. :try_end_2c} :catchall_c7

    .line 290
    .local v5, "magicNumber":S
    const/16 v6, 0x5a4d

    if-eq v5, v6, :cond_39

    .line 341
    :try_start_30
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_30 .. :try_end_33} :catch_34

    .line 290
    return-object v2

    .line 342
    .end local v0    # "filePosition":I
    .end local v3    # "inStream":Ljava/io/InputStream;
    .end local v4    # "dosHeader":Ljava/nio/ByteBuffer;
    .end local v5    # "magicNumber":S
    :catch_34
    move-exception v0

    move/from16 v15, p1

    goto/16 :goto_118

    .line 292
    .restart local v0    # "filePosition":I
    .restart local v3    # "inStream":Ljava/io/InputStream;
    .restart local v4    # "dosHeader":Ljava/nio/ByteBuffer;
    .restart local v5    # "magicNumber":S
    :cond_39
    const/16 v6, 0x3c

    :try_start_3b
    invoke-virtual {v4, v6}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 293
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v6

    add-int/lit8 v6, v6, 0x4

    .line 295
    .local v6, "fileHeaderOffset":I
    sub-int v7, v6, v0

    invoke-static {v3, v7}, Lcom/winlator/core/StreamUtils;->skip(Ljava/io/InputStream;I)I

    move-result v7

    add-int/2addr v0, v7

    .line 297
    const/16 v7, 0x14

    invoke-static {v7}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    sget-object v8, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 298
    .local v7, "fileHeader":Ljava/nio/ByteBuffer;
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/io/InputStream;->read([B)I

    move-result v8

    add-int/2addr v0, v8

    .line 300
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v8

    invoke-static {v8}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v8

    .line 301
    .local v8, "machine":I
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v9

    .line 303
    .local v9, "numberOfSections":S
    invoke-virtual {v7}, Ljava/nio/Buffer;->position()I

    move-result v10

    add-int/lit8 v10, v10, 0xc

    invoke-virtual {v7, v10}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 304
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v10

    .line 306
    .local v10, "sizeofOptionalHeader":S
    invoke-static {v3, v10}, Lcom/winlator/core/StreamUtils;->skip(Ljava/io/InputStream;I)I

    move-result v11

    add-int/2addr v0, v11

    .line 308
    const/4 v11, 0x0

    iput v11, v1, Lcom/winlator/win32/PEParser;->resourcesRVA:I

    .line 309
    iput v11, v1, Lcom/winlator/win32/PEParser;->resourcesOffset:I

    .line 310
    const/4 v12, 0x0

    .line 312
    .local v12, "resourcesSize":I
    const/16 v13, 0x28

    invoke-static {v13}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v13

    sget-object v14, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v13, v14}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v13

    .line 313
    .local v13, "sectionHeader":Ljava/nio/ByteBuffer;
    const/16 v14, 0x8

    new-array v14, v14, [B

    .line 315
    .local v14, "nameBytes":[B
    const/4 v15, 0x0

    .local v15, "i":B
    :goto_95
    if-ge v15, v9, :cond_d3

    .line 316
    invoke-virtual {v13, v11}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 317
    invoke-virtual {v13}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/io/InputStream;->read([B)I

    move-result v2

    add-int/2addr v0, v2

    .line 319
    invoke-virtual {v13, v14}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 320
    invoke-static {v14}, Lcom/winlator/core/StringUtils;->fromANSIString([B)Ljava/lang/String;

    move-result-object v2

    .line 322
    .local v2, "name":Ljava/lang/String;
    const-string v11, ".rsrc"

    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_cc

    .line 323
    invoke-virtual {v13}, Ljava/nio/ByteBuffer;->getInt()I

    .line 324
    invoke-virtual {v13}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v11

    iput v11, v1, Lcom/winlator/win32/PEParser;->resourcesRVA:I

    .line 325
    invoke-virtual {v13}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v11

    move v12, v11

    .line 326
    invoke-virtual {v13}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v11

    iput v11, v1, Lcom/winlator/win32/PEParser;->resourcesOffset:I

    .line 327
    goto :goto_d3

    .line 283
    .end local v0    # "filePosition":I
    .end local v2    # "name":Ljava/lang/String;
    .end local v4    # "dosHeader":Ljava/nio/ByteBuffer;
    .end local v5    # "magicNumber":S
    .end local v6    # "fileHeaderOffset":I
    .end local v7    # "fileHeader":Ljava/nio/ByteBuffer;
    .end local v8    # "machine":I
    .end local v9    # "numberOfSections":S
    .end local v10    # "sizeofOptionalHeader":S
    .end local v12    # "resourcesSize":I
    .end local v13    # "sectionHeader":Ljava/nio/ByteBuffer;
    .end local v14    # "nameBytes":[B
    .end local v15    # "i":B
    :catchall_c7
    move-exception v0

    move/from16 v15, p1

    :goto_ca
    move-object v1, v0

    goto :goto_10e

    .line 322
    .restart local v0    # "filePosition":I
    .restart local v2    # "name":Ljava/lang/String;
    .restart local v4    # "dosHeader":Ljava/nio/ByteBuffer;
    .restart local v5    # "magicNumber":S
    .restart local v6    # "fileHeaderOffset":I
    .restart local v7    # "fileHeader":Ljava/nio/ByteBuffer;
    .restart local v8    # "machine":I
    .restart local v9    # "numberOfSections":S
    .restart local v10    # "sizeofOptionalHeader":S
    .restart local v12    # "resourcesSize":I
    .restart local v13    # "sectionHeader":Ljava/nio/ByteBuffer;
    .restart local v14    # "nameBytes":[B
    .restart local v15    # "i":B
    :cond_cc
    nop

    .line 315
    .end local v2    # "name":Ljava/lang/String;
    add-int/lit8 v2, v15, 0x1

    int-to-byte v15, v2

    const/4 v2, 0x0

    const/4 v11, 0x0

    goto :goto_95

    .line 331
    .end local v15    # "i":B
    :cond_d3
    :goto_d3
    iget v2, v1, Lcom/winlator/win32/PEParser;->resourcesOffset:I

    if-lez v2, :cond_107

    .line 332
    iget v2, v1, Lcom/winlator/win32/PEParser;->resourcesOffset:I

    sub-int/2addr v2, v0

    invoke-static {v3, v2}, Lcom/winlator/core/StreamUtils;->skip(Ljava/io/InputStream;I)I

    move-result v2

    add-int/2addr v0, v2

    .line 334
    invoke-static {v12}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v11, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v11}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 335
    .local v2, "resourcesBuffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v11

    invoke-virtual {v2}, Ljava/nio/Buffer;->limit()I

    move-result v15

    move/from16 v16, v0

    const/4 v0, 0x0

    .end local v0    # "filePosition":I
    .local v16, "filePosition":I
    invoke-virtual {v3, v11, v0, v15}, Ljava/io/InputStream;->read([BII)I

    .line 337
    new-instance v11, Lcom/winlator/win32/PEParser$ImageResourceDirectory;
    :try_end_f9
    .catchall {:try_start_3b .. :try_end_f9} :catchall_c7

    move/from16 v15, p1

    const/4 v1, 0x0

    :try_start_fc
    invoke-direct {v11, v15, v2, v0, v1}, Lcom/winlator/win32/PEParser$ImageResourceDirectory;-><init>(BLjava/nio/ByteBuffer;ILcom/winlator/win32/PEParser$1;)V
    :try_end_ff
    .catchall {:try_start_fc .. :try_end_ff} :catchall_105

    .line 341
    :try_start_ff
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 337
    return-object v11

    .line 342
    .end local v2    # "resourcesBuffer":Ljava/nio/ByteBuffer;
    .end local v3    # "inStream":Ljava/io/InputStream;
    .end local v4    # "dosHeader":Ljava/nio/ByteBuffer;
    .end local v5    # "magicNumber":S
    .end local v6    # "fileHeaderOffset":I
    .end local v7    # "fileHeader":Ljava/nio/ByteBuffer;
    .end local v8    # "machine":I
    .end local v9    # "numberOfSections":S
    .end local v10    # "sizeofOptionalHeader":S
    .end local v12    # "resourcesSize":I
    .end local v13    # "sectionHeader":Ljava/nio/ByteBuffer;
    .end local v14    # "nameBytes":[B
    .end local v16    # "filePosition":I
    :catch_103
    move-exception v0

    goto :goto_118

    .line 283
    .restart local v3    # "inStream":Ljava/io/InputStream;
    :catchall_105
    move-exception v0

    goto :goto_ca

    .line 340
    .restart local v0    # "filePosition":I
    .restart local v4    # "dosHeader":Ljava/nio/ByteBuffer;
    .restart local v5    # "magicNumber":S
    .restart local v6    # "fileHeaderOffset":I
    .restart local v7    # "fileHeader":Ljava/nio/ByteBuffer;
    .restart local v8    # "machine":I
    .restart local v9    # "numberOfSections":S
    .restart local v10    # "sizeofOptionalHeader":S
    .restart local v12    # "resourcesSize":I
    .restart local v13    # "sectionHeader":Ljava/nio/ByteBuffer;
    .restart local v14    # "nameBytes":[B
    :cond_107
    move/from16 v15, p1

    .line 341
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_10c
    .catch Ljava/io/IOException; {:try_start_ff .. :try_end_10c} :catch_103

    .line 340
    const/4 v1, 0x0

    return-object v1

    .line 283
    .end local v0    # "filePosition":I
    .end local v4    # "dosHeader":Ljava/nio/ByteBuffer;
    .end local v5    # "magicNumber":S
    .end local v6    # "fileHeaderOffset":I
    .end local v7    # "fileHeader":Ljava/nio/ByteBuffer;
    .end local v8    # "machine":I
    .end local v9    # "numberOfSections":S
    .end local v10    # "sizeofOptionalHeader":S
    .end local v12    # "resourcesSize":I
    .end local v13    # "sectionHeader":Ljava/nio/ByteBuffer;
    .end local v14    # "nameBytes":[B
    :goto_10e
    :try_start_10e
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_111
    .catchall {:try_start_10e .. :try_end_111} :catchall_112

    goto :goto_117

    :catchall_112
    move-exception v0

    move-object v2, v0

    :try_start_114
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p1    # "type":B
    :goto_117
    throw v1
    :try_end_118
    .catch Ljava/io/IOException; {:try_start_114 .. :try_end_118} :catch_103

    .line 342
    .end local v3    # "inStream":Ljava/io/InputStream;
    .restart local p1    # "type":B
    :goto_118
    nop

    .line 343
    .local v0, "e":Ljava/io/IOException;
    const/4 v1, 0x0

    return-object v1
.end method

.method private readResourceData(II)Ljava/nio/ByteBuffer;
    .registers 9
    .param p1, "dataOffset"    # I
    .param p2, "dataSize"    # I

    .line 270
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/io/BufferedInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    iget-object v3, p0, Lcom/winlator/win32/PEParser;->peFile:Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 v3, 0x10000

    invoke-direct {v1, v2, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_f} :catch_2d

    .line 271
    .local v1, "inStream":Ljava/io/InputStream;
    :try_start_f
    new-array v2, p2, [B

    .line 272
    .local v2, "bytes":[B
    invoke-static {v1, p1}, Lcom/winlator/core/StreamUtils;->skip(Ljava/io/InputStream;I)I

    .line 273
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    .line 275
    .local v3, "bytesRead":I
    const/4 v4, -0x1

    if-eq v3, v4, :cond_28

    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v4

    sget-object v5, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v4
    :try_end_25
    .catchall {:try_start_f .. :try_end_25} :catchall_26

    goto :goto_29

    .line 270
    .end local v2    # "bytes":[B
    .end local v3    # "bytesRead":I
    :catchall_26
    move-exception v2

    goto :goto_2f

    .line 275
    .restart local v2    # "bytes":[B
    .restart local v3    # "bytesRead":I
    :cond_28
    move-object v4, v0

    .line 276
    :goto_29
    :try_start_29
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2c
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_2c} :catch_2d

    .line 275
    return-object v4

    .line 277
    .end local v1    # "inStream":Ljava/io/InputStream;
    .end local v2    # "bytes":[B
    .end local v3    # "bytesRead":I
    :catch_2d
    move-exception v1

    goto :goto_38

    .line 270
    .restart local v1    # "inStream":Ljava/io/InputStream;
    :goto_2f
    :try_start_2f
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_33

    goto :goto_37

    :catchall_33
    move-exception v3

    :try_start_34
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p1    # "dataOffset":I
    .end local p2    # "dataSize":I
    :goto_37
    throw v2
    :try_end_38
    .catch Ljava/io/IOException; {:try_start_34 .. :try_end_38} :catch_2d

    .line 277
    .end local v1    # "inStream":Ljava/io/InputStream;
    .restart local p1    # "dataOffset":I
    .restart local p2    # "dataSize":I
    :goto_38
    nop

    .line 278
    .local v1, "e":Ljava/io/IOException;
    return-object v0
.end method

.method private static readUnicodeString(Ljava/nio/ByteBuffer;)Ljava/lang/String;
    .registers 6
    .param p0, "data"    # Ljava/nio/ByteBuffer;

    .line 152
    const/16 v0, 0x200

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 154
    .local v0, "stringBuf":Ljava/nio/ByteBuffer;
    :goto_c
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    move v2, v1

    .local v2, "value":S
    if-eqz v1, :cond_17

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    goto :goto_c

    .line 155
    :cond_17
    new-instance v1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v3

    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v4

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-direct {v1, v3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v1
.end method
