.class public final synthetic Lcom/winlator/winhandler/WinHandler$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/winlator/winhandler/WinHandler;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/winhandler/WinHandler;Ljava/lang/String;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/winhandler/WinHandler$$ExternalSyntheticLambda6;->f$0:Lcom/winlator/winhandler/WinHandler;

    iput-object p2, p0, Lcom/winlator/winhandler/WinHandler$$ExternalSyntheticLambda6;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/winlator/winhandler/WinHandler$$ExternalSyntheticLambda6;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/winlator/winhandler/WinHandler$$ExternalSyntheticLambda6;->f$0:Lcom/winlator/winhandler/WinHandler;

    iget-object v1, p0, Lcom/winlator/winhandler/WinHandler$$ExternalSyntheticLambda6;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/winlator/winhandler/WinHandler$$ExternalSyntheticLambda6;->f$2:I

    invoke-static {v0, v1, v2}, Lcom/winlator/winhandler/WinHandler;->$r8$lambda$EDhA3EcC7sfg-rHW4YdjRYT9_uM(Lcom/winlator/winhandler/WinHandler;Ljava/lang/String;I)V

    return-void
.end method
