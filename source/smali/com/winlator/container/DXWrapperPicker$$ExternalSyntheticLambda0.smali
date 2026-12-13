.class public final synthetic Lcom/winlator/container/DXWrapperPicker$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/winlator/widget/TaggedSelectionBox$OnItemSelectedListener;


# instance fields
.field public final synthetic f$0:[Ljava/lang/String;

.field public final synthetic f$1:Lcom/winlator/widget/TaggedSelectionBox;


# direct methods
.method public synthetic constructor <init>([Ljava/lang/String;Lcom/winlator/widget/TaggedSelectionBox;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/container/DXWrapperPicker$$ExternalSyntheticLambda0;->f$0:[Ljava/lang/String;

    iput-object p2, p0, Lcom/winlator/container/DXWrapperPicker$$ExternalSyntheticLambda0;->f$1:Lcom/winlator/widget/TaggedSelectionBox;

    return-void
.end method


# virtual methods
.method public final onItemSelected(Ljava/lang/String;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/winlator/container/DXWrapperPicker$$ExternalSyntheticLambda0;->f$0:[Ljava/lang/String;

    iget-object v1, p0, Lcom/winlator/container/DXWrapperPicker$$ExternalSyntheticLambda0;->f$1:Lcom/winlator/widget/TaggedSelectionBox;

    invoke-static {v0, v1, p1}, Lcom/winlator/container/DXWrapperPicker;->$r8$lambda$Ff3ysgYpoIFPLi5aZ4EfWj4k-fU([Ljava/lang/String;Lcom/winlator/widget/TaggedSelectionBox;Ljava/lang/String;)V

    return-void
.end method
