.class public Lcom/winlator/xserver/CursorManager;
.super Lcom/winlator/xserver/XResourceManager;
.source "CursorManager.java"


# instance fields
.field private final cursors:Landroid/util/SparseArray;

.field private final drawableManager:Lcom/winlator/xserver/DrawableManager;


# direct methods
.method public constructor <init>(Lcom/winlator/xserver/DrawableManager;)V
    .registers 3
    .param p1, "drawableManager"    # Lcom/winlator/xserver/DrawableManager;

    .line 11
    invoke-direct {p0}, Lcom/winlator/xserver/XResourceManager;-><init>()V

    .line 8
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/winlator/xserver/CursorManager;->cursors:Landroid/util/SparseArray;

    .line 12
    iput-object p1, p0, Lcom/winlator/xserver/CursorManager;->drawableManager:Lcom/winlator/xserver/DrawableManager;

    .line 13
    return-void
.end method

.method private static isEmptyMaskImage(Lcom/winlator/xserver/Drawable;)Z
    .registers 5
    .param p0, "maskImage"    # Lcom/winlator/xserver/Drawable;

    .line 34
    invoke-virtual {p0}, Lcom/winlator/xserver/Drawable;->getData()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;

    move-result-object v0

    .line 35
    .local v0, "maskData":Ljava/nio/IntBuffer;
    const/4 v1, 0x1

    .line 36
    .local v1, "result":Z
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a
    invoke-virtual {v0}, Ljava/nio/Buffer;->capacity()I

    move-result v3

    if-ge v2, v3, :cond_1b

    .line 37
    invoke-virtual {v0, v2}, Ljava/nio/IntBuffer;->get(I)I

    move-result v3

    if-eqz v3, :cond_18

    .line 38
    const/4 v1, 0x0

    .line 39
    goto :goto_1b

    .line 36
    :cond_18
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 42
    .end local v2    # "i":I
    :cond_1b
    :goto_1b
    return v1
.end method


# virtual methods
.method public createCursor(ISSLcom/winlator/xserver/Pixmap;Lcom/winlator/xserver/Pixmap;)Lcom/winlator/xserver/Cursor;
    .registers 19
    .param p1, "id"    # I
    .param p2, "x"    # S
    .param p3, "y"    # S
    .param p4, "sourcePixmap"    # Lcom/winlator/xserver/Pixmap;
    .param p5, "maskPixmap"    # Lcom/winlator/xserver/Pixmap;

    .line 20
    move-object v0, p0

    move v8, p1

    move-object/from16 v9, p4

    move-object/from16 v10, p5

    iget-object v1, v0, Lcom/winlator/xserver/CursorManager;->cursors:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v1

    const/4 v2, 0x0

    if-ltz v1, :cond_10

    return-object v2

    .line 21
    :cond_10
    iget-object v1, v0, Lcom/winlator/xserver/CursorManager;->drawableManager:Lcom/winlator/xserver/DrawableManager;

    iget-object v3, v9, Lcom/winlator/xserver/Pixmap;->drawable:Lcom/winlator/xserver/Drawable;

    iget-short v3, v3, Lcom/winlator/xserver/Drawable;->width:S

    iget-object v4, v9, Lcom/winlator/xserver/Pixmap;->drawable:Lcom/winlator/xserver/Drawable;

    iget-short v4, v4, Lcom/winlator/xserver/Drawable;->height:S

    iget-object v5, v9, Lcom/winlator/xserver/Pixmap;->drawable:Lcom/winlator/xserver/Drawable;

    iget-object v5, v5, Lcom/winlator/xserver/Drawable;->visual:Lcom/winlator/xserver/Visual;

    const/4 v6, 0x0

    invoke-virtual {v1, v6, v3, v4, v5}, Lcom/winlator/xserver/DrawableManager;->createDrawable(ISSLcom/winlator/xserver/Visual;)Lcom/winlator/xserver/Drawable;

    move-result-object v11

    .line 22
    .local v11, "drawable":Lcom/winlator/xserver/Drawable;
    new-instance v12, Lcom/winlator/xserver/Cursor;

    iget-object v6, v9, Lcom/winlator/xserver/Pixmap;->drawable:Lcom/winlator/xserver/Drawable;

    if-eqz v10, :cond_2d

    iget-object v1, v10, Lcom/winlator/xserver/Pixmap;->drawable:Lcom/winlator/xserver/Drawable;

    move-object v7, v1

    goto :goto_2e

    :cond_2d
    move-object v7, v2

    :goto_2e
    move-object v1, v12

    move v2, p1

    move v3, p2

    move/from16 v4, p3

    move-object v5, v11

    invoke-direct/range {v1 .. v7}, Lcom/winlator/xserver/Cursor;-><init>(IIILcom/winlator/xserver/Drawable;Lcom/winlator/xserver/Drawable;Lcom/winlator/xserver/Drawable;)V

    .line 23
    .local v1, "cursor":Lcom/winlator/xserver/Cursor;
    iget-object v2, v0, Lcom/winlator/xserver/CursorManager;->cursors:Landroid/util/SparseArray;

    invoke-virtual {v2, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 24
    invoke-virtual {p0, v1}, Lcom/winlator/xserver/XResourceManager;->triggerOnCreateResourceListener(Lcom/winlator/xserver/XResource;)V

    .line 25
    return-object v1
.end method

.method public freeCursor(I)V
    .registers 3
    .param p1, "id"    # I

    .line 29
    iget-object v0, p0, Lcom/winlator/xserver/CursorManager;->cursors:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/winlator/xserver/XResource;

    invoke-virtual {p0, v0}, Lcom/winlator/xserver/XResourceManager;->triggerOnFreeResourceListener(Lcom/winlator/xserver/XResource;)V

    .line 30
    iget-object v0, p0, Lcom/winlator/xserver/CursorManager;->cursors:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 31
    return-void
.end method

.method public getCursor(I)Lcom/winlator/xserver/Cursor;
    .registers 3
    .param p1, "id"    # I

    .line 16
    iget-object v0, p0, Lcom/winlator/xserver/CursorManager;->cursors:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/winlator/xserver/Cursor;

    return-object v0
.end method

.method public recolorCursor(Lcom/winlator/xserver/Cursor;BBBBBB)V
    .registers 19
    .param p1, "cursor"    # Lcom/winlator/xserver/Cursor;
    .param p2, "foreRed"    # B
    .param p3, "foreGreen"    # B
    .param p4, "foreBlue"    # B
    .param p5, "backRed"    # B
    .param p6, "backGreen"    # B
    .param p7, "backBlue"    # B

    .line 46
    move-object v0, p1

    iget-object v1, v0, Lcom/winlator/xserver/Cursor;->maskImage:Lcom/winlator/xserver/Drawable;

    if-eqz v1, :cond_24

    .line 47
    iget-object v1, v0, Lcom/winlator/xserver/Cursor;->maskImage:Lcom/winlator/xserver/Drawable;

    invoke-static {v1}, Lcom/winlator/xserver/CursorManager;->isEmptyMaskImage(Lcom/winlator/xserver/Drawable;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    .line 48
    .local v1, "visible":Z
    invoke-virtual {p1, v1}, Lcom/winlator/xserver/Cursor;->setVisible(Z)V

    .line 49
    if-eqz v1, :cond_24

    iget-object v2, v0, Lcom/winlator/xserver/Cursor;->cursorImage:Lcom/winlator/xserver/Drawable;

    iget-object v9, v0, Lcom/winlator/xserver/Cursor;->sourceImage:Lcom/winlator/xserver/Drawable;

    iget-object v10, v0, Lcom/winlator/xserver/Cursor;->maskImage:Lcom/winlator/xserver/Drawable;

    move v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-virtual/range {v2 .. v10}, Lcom/winlator/xserver/Drawable;->drawAlphaMaskedBitmap(BBBBBBLcom/winlator/xserver/Drawable;Lcom/winlator/xserver/Drawable;)V

    .line 51
    .end local v1    # "visible":Z
    :cond_24
    return-void
.end method
