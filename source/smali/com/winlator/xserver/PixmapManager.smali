.class public Lcom/winlator/xserver/PixmapManager;
.super Lcom/winlator/xserver/XResourceManager;
.source "PixmapManager.java"


# instance fields
.field private final pixmaps:Landroid/util/SparseArray;

.field public final supportedPixmapFormats:[Lcom/winlator/xserver/PixmapFormat;

.field public final supportedVisuals:[Lcom/winlator/xserver/Visual;

.field public final visual:Lcom/winlator/xserver/Visual;


# direct methods
.method public constructor <init>()V
    .registers 11

    .line 12
    invoke-direct {p0}, Lcom/winlator/xserver/XResourceManager;-><init>()V

    .line 10
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/winlator/xserver/PixmapManager;->pixmaps:Landroid/util/SparseArray;

    .line 13
    new-instance v0, Lcom/winlator/xserver/Visual;

    invoke-static {}, Lcom/winlator/xserver/IDGenerator;->generate()I

    move-result v2

    const v7, 0xff00

    const/16 v8, 0xff

    const/4 v3, 0x1

    const/16 v4, 0x20

    const/16 v5, 0x18

    const/high16 v6, 0xff0000

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Lcom/winlator/xserver/Visual;-><init>(IZIIIII)V

    iput-object v0, p0, Lcom/winlator/xserver/PixmapManager;->visual:Lcom/winlator/xserver/Visual;

    .line 14
    iget-object v0, p0, Lcom/winlator/xserver/PixmapManager;->visual:Lcom/winlator/xserver/Visual;

    new-instance v9, Lcom/winlator/xserver/Visual;

    invoke-static {}, Lcom/winlator/xserver/IDGenerator;->generate()I

    move-result v2

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, Lcom/winlator/xserver/Visual;-><init>(IZIIIII)V

    filled-new-array {v0, v9}, [Lcom/winlator/xserver/Visual;

    move-result-object v0

    iput-object v0, p0, Lcom/winlator/xserver/PixmapManager;->supportedVisuals:[Lcom/winlator/xserver/Visual;

    .line 16
    new-instance v0, Lcom/winlator/xserver/PixmapFormat;

    const/4 v1, 0x1

    const/16 v2, 0x20

    invoke-direct {v0, v1, v1, v2}, Lcom/winlator/xserver/PixmapFormat;-><init>(III)V

    new-instance v1, Lcom/winlator/xserver/PixmapFormat;

    const/16 v3, 0x18

    invoke-direct {v1, v3, v2, v2}, Lcom/winlator/xserver/PixmapFormat;-><init>(III)V

    new-instance v3, Lcom/winlator/xserver/PixmapFormat;

    invoke-direct {v3, v2, v2, v2}, Lcom/winlator/xserver/PixmapFormat;-><init>(III)V

    filled-new-array {v0, v1, v3}, [Lcom/winlator/xserver/PixmapFormat;

    move-result-object v0

    iput-object v0, p0, Lcom/winlator/xserver/PixmapManager;->supportedPixmapFormats:[Lcom/winlator/xserver/PixmapFormat;

    .line 21
    return-void
.end method


# virtual methods
.method public createPixmap(Lcom/winlator/xserver/Drawable;)Lcom/winlator/xserver/Pixmap;
    .registers 5
    .param p1, "drawable"    # Lcom/winlator/xserver/Drawable;

    .line 28
    iget-object v0, p0, Lcom/winlator/xserver/PixmapManager;->pixmaps:Landroid/util/SparseArray;

    iget v1, p1, Lcom/winlator/xserver/XResource;->id:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v0

    if-ltz v0, :cond_c

    const/4 v0, 0x0

    return-object v0

    .line 29
    :cond_c
    new-instance v0, Lcom/winlator/xserver/Pixmap;

    invoke-direct {v0, p1}, Lcom/winlator/xserver/Pixmap;-><init>(Lcom/winlator/xserver/Drawable;)V

    .line 30
    .local v0, "pixmap":Lcom/winlator/xserver/Pixmap;
    iget-object v1, p0, Lcom/winlator/xserver/PixmapManager;->pixmaps:Landroid/util/SparseArray;

    iget v2, p1, Lcom/winlator/xserver/XResource;->id:I

    invoke-virtual {v1, v2, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 31
    invoke-virtual {p0, v0}, Lcom/winlator/xserver/XResourceManager;->triggerOnCreateResourceListener(Lcom/winlator/xserver/XResource;)V

    .line 32
    return-object v0
.end method

.method public freePixmap(I)V
    .registers 3
    .param p1, "id"    # I

    .line 36
    iget-object v0, p0, Lcom/winlator/xserver/PixmapManager;->pixmaps:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/winlator/xserver/XResource;

    invoke-virtual {p0, v0}, Lcom/winlator/xserver/XResourceManager;->triggerOnFreeResourceListener(Lcom/winlator/xserver/XResource;)V

    .line 37
    iget-object v0, p0, Lcom/winlator/xserver/PixmapManager;->pixmaps:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 38
    return-void
.end method

.method public getPixmap(I)Lcom/winlator/xserver/Pixmap;
    .registers 3
    .param p1, "id"    # I

    .line 24
    iget-object v0, p0, Lcom/winlator/xserver/PixmapManager;->pixmaps:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/winlator/xserver/Pixmap;

    return-object v0
.end method

.method public getVisual(I)Lcom/winlator/xserver/Visual;
    .registers 7
    .param p1, "id"    # I

    .line 49
    iget-object v0, p0, Lcom/winlator/xserver/PixmapManager;->visual:Lcom/winlator/xserver/Visual;

    iget v0, v0, Lcom/winlator/xserver/Visual;->id:I

    if-ne p1, v0, :cond_9

    iget-object v0, p0, Lcom/winlator/xserver/PixmapManager;->visual:Lcom/winlator/xserver/Visual;

    return-object v0

    .line 50
    :cond_9
    iget-object v0, p0, Lcom/winlator/xserver/PixmapManager;->supportedVisuals:[Lcom/winlator/xserver/Visual;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_1d

    aget-object v3, v0, v2

    .line 51
    .local v3, "visual":Lcom/winlator/xserver/Visual;
    iget v4, v3, Lcom/winlator/xserver/Visual;->id:I

    if-ne p1, v4, :cond_1a

    iget-boolean v4, v3, Lcom/winlator/xserver/Visual;->displayable:Z

    if-eqz v4, :cond_1a

    return-object v3

    .line 50
    .end local v3    # "visual":Lcom/winlator/xserver/Visual;
    :cond_1a
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 53
    :cond_1d
    const/4 v0, 0x0

    return-object v0
.end method

.method public getVisualForDepth(B)Lcom/winlator/xserver/Visual;
    .registers 7
    .param p1, "depth"    # B

    .line 41
    iget-object v0, p0, Lcom/winlator/xserver/PixmapManager;->visual:Lcom/winlator/xserver/Visual;

    iget-byte v0, v0, Lcom/winlator/xserver/Visual;->depth:B

    if-ne p1, v0, :cond_9

    iget-object v0, p0, Lcom/winlator/xserver/PixmapManager;->visual:Lcom/winlator/xserver/Visual;

    return-object v0

    .line 42
    :cond_9
    iget-object v0, p0, Lcom/winlator/xserver/PixmapManager;->supportedVisuals:[Lcom/winlator/xserver/Visual;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_19

    aget-object v3, v0, v2

    .line 43
    .local v3, "visual":Lcom/winlator/xserver/Visual;
    iget-byte v4, v3, Lcom/winlator/xserver/Visual;->depth:B

    if-ne p1, v4, :cond_16

    return-object v3

    .line 42
    .end local v3    # "visual":Lcom/winlator/xserver/Visual;
    :cond_16
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 45
    :cond_19
    const/4 v0, 0x0

    return-object v0
.end method

.method public getWindowIcon(Lcom/winlator/xserver/Window;)Landroid/graphics/Bitmap;
    .registers 7
    .param p1, "window"    # Lcom/winlator/xserver/Window;

    .line 57
    sget-object v0, Lcom/winlator/xserver/Window$WMHints;->ICON_PIXMAP:Lcom/winlator/xserver/Window$WMHints;

    invoke-virtual {p1, v0}, Lcom/winlator/xserver/Window;->getWMHintsValue(Lcom/winlator/xserver/Window$WMHints;)I

    move-result v0

    .line 58
    .local v0, "colorPixmapId":I
    sget-object v1, Lcom/winlator/xserver/Window$WMHints;->ICON_MASK:Lcom/winlator/xserver/Window$WMHints;

    invoke-virtual {p1, v1}, Lcom/winlator/xserver/Window;->getWMHintsValue(Lcom/winlator/xserver/Window$WMHints;)I

    move-result v1

    .line 59
    .local v1, "maskPixmapId":I
    const/4 v2, 0x0

    if-eqz v0, :cond_14

    invoke-virtual {p0, v0}, Lcom/winlator/xserver/PixmapManager;->getPixmap(I)Lcom/winlator/xserver/Pixmap;

    move-result-object v3

    goto :goto_15

    :cond_14
    move-object v3, v2

    .line 60
    .local v3, "colorPixmap":Lcom/winlator/xserver/Pixmap;
    :goto_15
    if-eqz v1, :cond_1c

    invoke-virtual {p0, v1}, Lcom/winlator/xserver/PixmapManager;->getPixmap(I)Lcom/winlator/xserver/Pixmap;

    move-result-object v4

    goto :goto_1d

    :cond_1c
    move-object v4, v2

    .line 61
    .local v4, "maskPixmap":Lcom/winlator/xserver/Pixmap;
    :goto_1d
    if-eqz v3, :cond_23

    invoke-virtual {v3, v4}, Lcom/winlator/xserver/Pixmap;->toBitmap(Lcom/winlator/xserver/Pixmap;)Landroid/graphics/Bitmap;

    move-result-object v2

    :cond_23
    return-object v2
.end method
