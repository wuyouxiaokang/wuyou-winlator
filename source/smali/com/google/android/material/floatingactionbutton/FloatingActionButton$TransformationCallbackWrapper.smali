.class Lcom/google/android/material/floatingactionbutton/FloatingActionButton$TransformationCallbackWrapper;
.super Ljava/lang/Object;
.source "FloatingActionButton.java"

# interfaces
.implements Lcom/google/android/material/floatingactionbutton/FloatingActionButtonImpl$InternalTransformationCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/material/floatingactionbutton/FloatingActionButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "TransformationCallbackWrapper"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;


# direct methods
.method constructor <init>(Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Lcom/google/android/material/animation/TransformationCallback;)V
    .registers 3
    .param p1, "this$0"    # Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    .line 1376
    .local p0, "this":Lcom/google/android/material/floatingactionbutton/FloatingActionButton$TransformationCallbackWrapper;, "Lcom/google/android/material/floatingactionbutton/FloatingActionButton$TransformationCallbackWrapper<TT;>;"
    .local p2, "listener":Lcom/google/android/material/animation/TransformationCallback;, "Lcom/google/android/material/animation/TransformationCallback<TT;>;"
    iput-object p1, p0, Lcom/google/android/material/floatingactionbutton/FloatingActionButton$TransformationCallbackWrapper;->this$0:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1377
    nop

    .line 1378
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3
    .param p1, "obj"    # Ljava/lang/Object;

    .line 1392
    .local p0, "this":Lcom/google/android/material/floatingactionbutton/FloatingActionButton$TransformationCallbackWrapper;, "Lcom/google/android/material/floatingactionbutton/FloatingActionButton$TransformationCallbackWrapper<TT;>;"
    instance-of v0, p1, Lcom/google/android/material/floatingactionbutton/FloatingActionButton$TransformationCallbackWrapper;

    if-nez v0, :cond_7

    .line 1393
    nop

    .line 1392
    const/4 v0, 0x0

    return v0

    .end local p0    # "this":Lcom/google/android/material/floatingactionbutton/FloatingActionButton$TransformationCallbackWrapper;, "Lcom/google/android/material/floatingactionbutton/FloatingActionButton$TransformationCallbackWrapper<TT;>;"
    .end local p1    # "obj":Ljava/lang/Object;
    :cond_7
    check-cast p1, Lcom/google/android/material/floatingactionbutton/FloatingActionButton$TransformationCallbackWrapper;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1393
    const/4 p1, 0x0

    invoke-virtual {p1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    throw p1
.end method

.method public hashCode()I
    .registers 2

    .line 1398
    .local p0, "this":Lcom/google/android/material/floatingactionbutton/FloatingActionButton$TransformationCallbackWrapper;, "Lcom/google/android/material/floatingactionbutton/FloatingActionButton$TransformationCallbackWrapper<TT;>;"
    const/4 v0, 0x0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    throw v0
.end method

.method public onScaleChanged()V
    .registers 3

    .line 1387
    .local p0, "this":Lcom/google/android/material/floatingactionbutton/FloatingActionButton$TransformationCallbackWrapper;, "Lcom/google/android/material/floatingactionbutton/FloatingActionButton$TransformationCallbackWrapper<TT;>;"
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/FloatingActionButton$TransformationCallbackWrapper;->this$0:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    const/4 v1, 0x0

    invoke-interface {v1, v0}, Lcom/google/android/material/animation/TransformationCallback;->onScaleChanged(Landroid/view/View;)V

    .line 1388
    throw v1
.end method

.method public onTranslationChanged()V
    .registers 3

    .line 1382
    .local p0, "this":Lcom/google/android/material/floatingactionbutton/FloatingActionButton$TransformationCallbackWrapper;, "Lcom/google/android/material/floatingactionbutton/FloatingActionButton$TransformationCallbackWrapper<TT;>;"
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/FloatingActionButton$TransformationCallbackWrapper;->this$0:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    const/4 v1, 0x0

    invoke-interface {v1, v0}, Lcom/google/android/material/animation/TransformationCallback;->onTranslationChanged(Landroid/view/View;)V

    .line 1383
    throw v1
.end method
