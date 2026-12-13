.class public final synthetic Lcom/winlator/core/FileUtils$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/io/File;

.field public final synthetic f$1:Lcom/winlator/core/Callback;


# direct methods
.method public synthetic constructor <init>(Ljava/io/File;Lcom/winlator/core/Callback;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/core/FileUtils$$ExternalSyntheticLambda0;->f$0:Ljava/io/File;

    iput-object p2, p0, Lcom/winlator/core/FileUtils$$ExternalSyntheticLambda0;->f$1:Lcom/winlator/core/Callback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/winlator/core/FileUtils$$ExternalSyntheticLambda0;->f$0:Ljava/io/File;

    iget-object v1, p0, Lcom/winlator/core/FileUtils$$ExternalSyntheticLambda0;->f$1:Lcom/winlator/core/Callback;

    invoke-static {v0, v1}, Lcom/winlator/core/FileUtils;->$r8$lambda$SjulmbBZrxYbhXFjuQfz3YRNzIY(Ljava/io/File;Lcom/winlator/core/Callback;)V

    return-void
.end method
