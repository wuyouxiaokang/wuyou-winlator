.class Lcom/winlator/core/KeyValueSet$1;
.super Ljava/lang/Object;
.source "KeyValueSet.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/winlator/core/KeyValueSet;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/winlator/core/KeyValueSet;

.field final synthetic val$end:[I

.field final synthetic val$item:[Ljava/lang/String;

.field final synthetic val$start:[I


# direct methods
.method constructor <init>(Lcom/winlator/core/KeyValueSet;[I[I[Ljava/lang/String;)V
    .registers 5
    .param p1, "this$0"    # Lcom/winlator/core/KeyValueSet;

    .line 112
    iput-object p1, p0, Lcom/winlator/core/KeyValueSet$1;->this$0:Lcom/winlator/core/KeyValueSet;

    iput-object p2, p0, Lcom/winlator/core/KeyValueSet$1;->val$start:[I

    iput-object p3, p0, Lcom/winlator/core/KeyValueSet$1;->val$end:[I

    iput-object p4, p0, Lcom/winlator/core/KeyValueSet$1;->val$item:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 4

    .line 115
    iget-object v0, p0, Lcom/winlator/core/KeyValueSet$1;->val$start:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iget-object v2, p0, Lcom/winlator/core/KeyValueSet$1;->val$end:[I

    aget v2, v2, v1

    if-ge v0, v2, :cond_c

    const/4 v1, 0x1

    :cond_c
    return v1
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 112
    invoke-virtual {p0}, Lcom/winlator/core/KeyValueSet$1;->next()[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public next()[Ljava/lang/String;
    .registers 7

    .line 120
    iget-object v0, p0, Lcom/winlator/core/KeyValueSet$1;->this$0:Lcom/winlator/core/KeyValueSet;

    # getter for: Lcom/winlator/core/KeyValueSet;->data:Ljava/lang/String;
    invoke-static {v0}, Lcom/winlator/core/KeyValueSet;->access$000(Lcom/winlator/core/KeyValueSet;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/winlator/core/KeyValueSet$1;->val$start:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    const-string v3, "="

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    .line 121
    .local v0, "index":I
    iget-object v1, p0, Lcom/winlator/core/KeyValueSet$1;->val$item:[Ljava/lang/String;

    iget-object v3, p0, Lcom/winlator/core/KeyValueSet$1;->this$0:Lcom/winlator/core/KeyValueSet;

    # getter for: Lcom/winlator/core/KeyValueSet;->data:Ljava/lang/String;
    invoke-static {v3}, Lcom/winlator/core/KeyValueSet;->access$000(Lcom/winlator/core/KeyValueSet;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/winlator/core/KeyValueSet$1;->val$start:[I

    aget v4, v4, v2

    invoke-virtual {v3, v4, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 122
    iget-object v1, p0, Lcom/winlator/core/KeyValueSet$1;->val$item:[Ljava/lang/String;

    iget-object v3, p0, Lcom/winlator/core/KeyValueSet$1;->this$0:Lcom/winlator/core/KeyValueSet;

    # getter for: Lcom/winlator/core/KeyValueSet;->data:Ljava/lang/String;
    invoke-static {v3}, Lcom/winlator/core/KeyValueSet;->access$000(Lcom/winlator/core/KeyValueSet;)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v4, v0, 0x1

    iget-object v5, p0, Lcom/winlator/core/KeyValueSet$1;->val$end:[I

    aget v5, v5, v2

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v1, v4

    .line 123
    iget-object v1, p0, Lcom/winlator/core/KeyValueSet$1;->val$start:[I

    iget-object v3, p0, Lcom/winlator/core/KeyValueSet$1;->val$end:[I

    aget v3, v3, v2

    add-int/2addr v3, v4

    aput v3, v1, v2

    .line 124
    iget-object v1, p0, Lcom/winlator/core/KeyValueSet$1;->val$end:[I

    iget-object v3, p0, Lcom/winlator/core/KeyValueSet$1;->this$0:Lcom/winlator/core/KeyValueSet;

    # getter for: Lcom/winlator/core/KeyValueSet;->data:Ljava/lang/String;
    invoke-static {v3}, Lcom/winlator/core/KeyValueSet;->access$000(Lcom/winlator/core/KeyValueSet;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/winlator/core/KeyValueSet$1;->val$start:[I

    aget v4, v4, v2

    const-string v5, ","

    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v3

    aput v3, v1, v2

    .line 125
    iget-object v1, p0, Lcom/winlator/core/KeyValueSet$1;->val$end:[I

    aget v1, v1, v2

    const/4 v3, -0x1

    if-ne v1, v3, :cond_6a

    iget-object v1, p0, Lcom/winlator/core/KeyValueSet$1;->val$end:[I

    iget-object v3, p0, Lcom/winlator/core/KeyValueSet$1;->this$0:Lcom/winlator/core/KeyValueSet;

    # getter for: Lcom/winlator/core/KeyValueSet;->data:Ljava/lang/String;
    invoke-static {v3}, Lcom/winlator/core/KeyValueSet;->access$000(Lcom/winlator/core/KeyValueSet;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    aput v3, v1, v2

    .line 126
    :cond_6a
    iget-object v1, p0, Lcom/winlator/core/KeyValueSet$1;->val$item:[Ljava/lang/String;

    return-object v1
.end method
