.class public final synthetic Lcom/winlator/inputcontrols/ControlElement$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/winlator/inputcontrols/ControlElement;

.field public final synthetic f$1:Lcom/winlator/inputcontrols/Binding;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/inputcontrols/ControlElement;Lcom/winlator/inputcontrols/Binding;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/inputcontrols/ControlElement$$ExternalSyntheticLambda0;->f$0:Lcom/winlator/inputcontrols/ControlElement;

    iput-object p2, p0, Lcom/winlator/inputcontrols/ControlElement$$ExternalSyntheticLambda0;->f$1:Lcom/winlator/inputcontrols/Binding;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/winlator/inputcontrols/ControlElement$$ExternalSyntheticLambda0;->f$0:Lcom/winlator/inputcontrols/ControlElement;

    iget-object v1, p0, Lcom/winlator/inputcontrols/ControlElement$$ExternalSyntheticLambda0;->f$1:Lcom/winlator/inputcontrols/Binding;

    invoke-static {v0, v1}, Lcom/winlator/inputcontrols/ControlElement;->$r8$lambda$uYcI0pebAVB95QzMkttgfDqzX0w(Lcom/winlator/inputcontrols/ControlElement;Lcom/winlator/inputcontrols/Binding;)V

    return-void
.end method
