.class public final synthetic Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/io/File;

.field public final synthetic f$1:Lcom/winlator/core/GeneralComponents$Type;

.field public final synthetic f$2:Landroid/widget/Spinner;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/io/File;Lcom/winlator/core/GeneralComponents$Type;Landroid/widget/Spinner;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda3;->f$0:Ljava/io/File;

    iput-object p2, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda3;->f$1:Lcom/winlator/core/GeneralComponents$Type;

    iput-object p3, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda3;->f$2:Landroid/widget/Spinner;

    iput-object p4, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda3;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda3;->f$0:Ljava/io/File;

    iget-object v1, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda3;->f$1:Lcom/winlator/core/GeneralComponents$Type;

    iget-object v2, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda3;->f$2:Landroid/widget/Spinner;

    iget-object v3, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda3;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/winlator/core/GeneralComponents$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/winlator/core/GeneralComponents;->$r8$lambda$60wtTeOrbfYNe8N4mBZxpQt0LaA(Ljava/io/File;Lcom/winlator/core/GeneralComponents$Type;Landroid/widget/Spinner;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
