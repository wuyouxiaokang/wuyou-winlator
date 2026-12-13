.class public Lcom/winlator/xserver/GraphicsContextManager;
.super Lcom/winlator/xserver/XResourceManager;
.source "GraphicsContextManager.java"


# instance fields
.field private final graphicsContexts:Landroid/util/SparseArray;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 8
    invoke-direct {p0}, Lcom/winlator/xserver/XResourceManager;-><init>()V

    .line 9
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/winlator/xserver/GraphicsContextManager;->graphicsContexts:Landroid/util/SparseArray;

    return-void
.end method


# virtual methods
.method public createGraphicsContext(ILcom/winlator/xserver/Drawable;)Lcom/winlator/xserver/GraphicsContext;
    .registers 5
    .param p1, "id"    # I
    .param p2, "drawable"    # Lcom/winlator/xserver/Drawable;

    .line 16
    iget-object v0, p0, Lcom/winlator/xserver/GraphicsContextManager;->graphicsContexts:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v0

    if-ltz v0, :cond_a

    const/4 v0, 0x0

    return-object v0

    .line 17
    :cond_a
    new-instance v0, Lcom/winlator/xserver/GraphicsContext;

    invoke-direct {v0, p1, p2}, Lcom/winlator/xserver/GraphicsContext;-><init>(ILcom/winlator/xserver/Drawable;)V

    .line 18
    .local v0, "graphicsContext":Lcom/winlator/xserver/GraphicsContext;
    iget-object v1, p0, Lcom/winlator/xserver/GraphicsContextManager;->graphicsContexts:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 19
    invoke-virtual {p0, v0}, Lcom/winlator/xserver/XResourceManager;->triggerOnCreateResourceListener(Lcom/winlator/xserver/XResource;)V

    .line 20
    return-object v0
.end method

.method public freeGraphicsContext(I)V
    .registers 3
    .param p1, "id"    # I

    .line 24
    iget-object v0, p0, Lcom/winlator/xserver/GraphicsContextManager;->graphicsContexts:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/winlator/xserver/XResource;

    invoke-virtual {p0, v0}, Lcom/winlator/xserver/XResourceManager;->triggerOnFreeResourceListener(Lcom/winlator/xserver/XResource;)V

    .line 25
    iget-object v0, p0, Lcom/winlator/xserver/GraphicsContextManager;->graphicsContexts:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 26
    return-void
.end method

.method public getGraphicsContext(I)Lcom/winlator/xserver/GraphicsContext;
    .registers 3
    .param p1, "id"    # I

    .line 12
    iget-object v0, p0, Lcom/winlator/xserver/GraphicsContextManager;->graphicsContexts:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/winlator/xserver/GraphicsContext;

    return-object v0
.end method

.method public updateGraphicsContext(Lcom/winlator/xserver/GraphicsContext;Lcom/winlator/core/Bitmask;Lcom/winlator/xconnector/XInputStream;)V
    .registers 8
    .param p1, "graphicsContext"    # Lcom/winlator/xserver/GraphicsContext;
    .param p2, "valueMask"    # Lcom/winlator/core/Bitmask;
    .param p3, "inputStream"    # Lcom/winlator/xconnector/XInputStream;

    .line 29
    invoke-virtual {p2}, Lcom/winlator/core/Bitmask;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 30
    .local v1, "index":I
    sparse-switch v1, :sswitch_data_5c

    goto :goto_59

    .line 47
    :sswitch_18
    invoke-static {}, Lcom/winlator/xserver/GraphicsContext$SubwindowMode;->values()[Lcom/winlator/xserver/GraphicsContext$SubwindowMode;

    move-result-object v2

    invoke-virtual {p3}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v3

    aget-object v2, v2, v3

    invoke-virtual {p1, v2}, Lcom/winlator/xserver/GraphicsContext;->setSubwindowMode(Lcom/winlator/xserver/GraphicsContext$SubwindowMode;)V

    .line 48
    goto :goto_59

    .line 66
    :sswitch_26
    const/4 v2, 0x4

    invoke-virtual {p3, v2}, Lcom/winlator/xconnector/XInputStream;->skip(I)V

    goto :goto_59

    .line 44
    :sswitch_2b
    invoke-virtual {p3}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/winlator/xserver/GraphicsContext;->setLineWidth(I)V

    .line 45
    goto :goto_59

    .line 41
    :sswitch_33
    invoke-virtual {p3}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/winlator/xserver/GraphicsContext;->setBackground(I)V

    .line 42
    goto :goto_59

    .line 38
    :sswitch_3b
    invoke-virtual {p3}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/winlator/xserver/GraphicsContext;->setForeground(I)V

    .line 39
    goto :goto_59

    .line 35
    :sswitch_43
    invoke-virtual {p3}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/winlator/xserver/GraphicsContext;->setPlaneMask(I)V

    .line 36
    goto :goto_59

    .line 32
    :sswitch_4b
    invoke-static {}, Lcom/winlator/xserver/GraphicsContext$Function;->values()[Lcom/winlator/xserver/GraphicsContext$Function;

    move-result-object v2

    invoke-virtual {p3}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v3

    aget-object v2, v2, v3

    invoke-virtual {p1, v2}, Lcom/winlator/xserver/GraphicsContext;->setFunction(Lcom/winlator/xserver/GraphicsContext$Function;)V

    .line 33
    nop

    .line 69
    .end local v1    # "index":I
    :goto_59
    goto :goto_4

    .line 70
    :cond_5a
    return-void

    nop

    :sswitch_data_5c
    .sparse-switch
        0x1 -> :sswitch_4b
        0x2 -> :sswitch_43
        0x4 -> :sswitch_3b
        0x8 -> :sswitch_33
        0x10 -> :sswitch_2b
        0x20 -> :sswitch_26
        0x40 -> :sswitch_26
        0x80 -> :sswitch_26
        0x100 -> :sswitch_26
        0x200 -> :sswitch_26
        0x400 -> :sswitch_26
        0x800 -> :sswitch_26
        0x1000 -> :sswitch_26
        0x2000 -> :sswitch_26
        0x4000 -> :sswitch_26
        0x8000 -> :sswitch_18
        0x10000 -> :sswitch_26
        0x20000 -> :sswitch_26
        0x40000 -> :sswitch_26
        0x80000 -> :sswitch_26
        0x100000 -> :sswitch_26
        0x200000 -> :sswitch_26
        0x400000 -> :sswitch_26
    .end sparse-switch
.end method
