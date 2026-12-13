.class public final synthetic Lcom/winlator/XServerDisplayActivity$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/winlator/core/Callback;


# instance fields
.field public final synthetic f$0:Lcom/winlator/renderer/GLRenderer;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/renderer/GLRenderer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/XServerDisplayActivity$$ExternalSyntheticLambda8;->f$0:Lcom/winlator/renderer/GLRenderer;

    return-void
.end method


# virtual methods
.method public final call(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/winlator/XServerDisplayActivity$$ExternalSyntheticLambda8;->f$0:Lcom/winlator/renderer/GLRenderer;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/winlator/renderer/GLRenderer;->setScreenOffsetYRelativeToCursor(Z)V

    return-void
.end method
