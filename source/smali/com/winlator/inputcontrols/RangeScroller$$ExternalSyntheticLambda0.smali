.class public final synthetic Lcom/winlator/inputcontrols/RangeScroller$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/winlator/inputcontrols/RangeScroller;

.field public final synthetic f$1:Lcom/winlator/inputcontrols/Binding;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/inputcontrols/RangeScroller;Lcom/winlator/inputcontrols/Binding;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/inputcontrols/RangeScroller$$ExternalSyntheticLambda0;->f$0:Lcom/winlator/inputcontrols/RangeScroller;

    iput-object p2, p0, Lcom/winlator/inputcontrols/RangeScroller$$ExternalSyntheticLambda0;->f$1:Lcom/winlator/inputcontrols/Binding;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/winlator/inputcontrols/RangeScroller$$ExternalSyntheticLambda0;->f$0:Lcom/winlator/inputcontrols/RangeScroller;

    iget-object v1, p0, Lcom/winlator/inputcontrols/RangeScroller$$ExternalSyntheticLambda0;->f$1:Lcom/winlator/inputcontrols/Binding;

    invoke-static {v0, v1}, Lcom/winlator/inputcontrols/RangeScroller;->$r8$lambda$WjozeK6p8AiXNqcU5J3Qxw7BrDg(Lcom/winlator/inputcontrols/RangeScroller;Lcom/winlator/inputcontrols/Binding;)V

    return-void
.end method
