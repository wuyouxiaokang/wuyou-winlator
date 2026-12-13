.class public final synthetic Lcom/winlator/core/ProcessHelper$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/io/InputStream;


# direct methods
.method public synthetic constructor <init>(Ljava/io/InputStream;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/core/ProcessHelper$$ExternalSyntheticLambda1;->f$0:Ljava/io/InputStream;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/winlator/core/ProcessHelper$$ExternalSyntheticLambda1;->f$0:Ljava/io/InputStream;

    invoke-static {v0}, Lcom/winlator/core/ProcessHelper;->$r8$lambda$5Z46QKzM08ejExfPIOoQLnh9h_A(Ljava/io/InputStream;)V

    return-void
.end method
