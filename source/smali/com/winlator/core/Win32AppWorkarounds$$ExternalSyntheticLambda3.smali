.class public final synthetic Lcom/winlator/core/Win32AppWorkarounds$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/winlator/core/Win32AppWorkarounds$EnvVarsWorkaround;


# instance fields
.field public final synthetic f$0:Lcom/winlator/core/Win32AppWorkarounds;


# direct methods
.method public synthetic constructor <init>(Lcom/winlator/core/Win32AppWorkarounds;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/winlator/core/Win32AppWorkarounds$$ExternalSyntheticLambda3;->f$0:Lcom/winlator/core/Win32AppWorkarounds;

    return-void
.end method


# virtual methods
.method public final apply(Lcom/winlator/core/EnvVars;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/winlator/core/Win32AppWorkarounds$$ExternalSyntheticLambda3;->f$0:Lcom/winlator/core/Win32AppWorkarounds;

    invoke-static {v0, p1}, Lcom/winlator/core/Win32AppWorkarounds;->$r8$lambda$pDLNheibrjpi9V3vIMae4w1jgXY(Lcom/winlator/core/Win32AppWorkarounds;Lcom/winlator/core/EnvVars;)V

    return-void
.end method
