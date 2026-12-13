.class public final synthetic Lcom/winlator/winhandler/WinHandler$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/winlator/winhandler/WinHandler;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/winhandler/WinHandler;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/winhandler/WinHandler$$ExternalSyntheticLambda8;->f$0:Lcom/winlator/winhandler/WinHandler;

    iput-object p2, p0, Lcom/winlator/winhandler/WinHandler$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/winlator/winhandler/WinHandler$$ExternalSyntheticLambda8;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/winlator/winhandler/WinHandler$$ExternalSyntheticLambda8;->f$0:Lcom/winlator/winhandler/WinHandler;

    iget-object v1, p0, Lcom/winlator/winhandler/WinHandler$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/winlator/winhandler/WinHandler$$ExternalSyntheticLambda8;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/winlator/winhandler/WinHandler;->$r8$lambda$X9JiBWmwR0zIekWA-buFhy7Lmx0(Lcom/winlator/winhandler/WinHandler;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
