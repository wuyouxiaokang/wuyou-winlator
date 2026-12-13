.class public final synthetic Lcom/winlator/win32/WinVersions$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/Spinner;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:[Lcom/winlator/win32/WinVersions$WinVersion;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/Spinner;Ljava/io/File;[Lcom/winlator/win32/WinVersions$WinVersion;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/win32/WinVersions$$ExternalSyntheticLambda0;->f$0:Landroid/widget/Spinner;

    iput-object p2, p0, Lcom/winlator/win32/WinVersions$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/winlator/win32/WinVersions$$ExternalSyntheticLambda0;->f$2:[Lcom/winlator/win32/WinVersions$WinVersion;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/winlator/win32/WinVersions$$ExternalSyntheticLambda0;->f$0:Landroid/widget/Spinner;

    iget-object v1, p0, Lcom/winlator/win32/WinVersions$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/winlator/win32/WinVersions$$ExternalSyntheticLambda0;->f$2:[Lcom/winlator/win32/WinVersions$WinVersion;

    invoke-static {v0, v1, v2}, Lcom/winlator/win32/WinVersions;->$r8$lambda$i9nrlFntCdL1U16U-PFty7VGrtM(Landroid/widget/Spinner;Ljava/io/File;[Lcom/winlator/win32/WinVersions$WinVersion;)V

    return-void
.end method
