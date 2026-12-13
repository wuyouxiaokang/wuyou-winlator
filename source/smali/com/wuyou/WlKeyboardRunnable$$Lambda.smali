.class public final Lcom/wuyou/WlKeyboardRunnable$$Lambda;
.super Ljava/lang/Object;
.source "WlKeyboardRunnable.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static wlDialogShowing:Z


# instance fields
.field private final activity:Lcom/winlator/XServerDisplayActivity;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/wuyou/WlKeyboardRunnable$$Lambda;->wlDialogShowing:Z

    return-void
.end method

.method public constructor <init>(Lcom/wuyou/WlKeyboardRunnable;Lcom/winlator/XServerDisplayActivity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/wuyou/WlKeyboardRunnable$$Lambda;->activity:Lcom/winlator/XServerDisplayActivity;

    return-void
.end method

.method public static setDialogShowing(Z)V
    .registers 1
    .param p0, "showing"    # Z

    sput-boolean p0, Lcom/wuyou/WlKeyboardRunnable$$Lambda;->wlDialogShowing:Z

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    sget-boolean v0, Lcom/wuyou/WlKeyboardRunnable$$Lambda;->wlDialogShowing:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lcom/wuyou/WlKeyboardRunnable$$Lambda;->activity:Lcom/winlator/XServerDisplayActivity;

    invoke-static {v0}, Lcom/wuyou/WlKeyboardPrompt;->show(Lcom/winlator/XServerDisplayActivity;)V

    return-void
.end method
