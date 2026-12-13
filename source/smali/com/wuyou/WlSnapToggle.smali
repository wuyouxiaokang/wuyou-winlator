.class public final Lcom/wuyou/WlSnapToggle;
.super Ljava/lang/Object;
.source "WlSnapToggle.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field private final preferences:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>(Landroid/content/SharedPreferences;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/wuyou/WlSnapToggle;->preferences:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 6

    :try_start_0
    iget-object v0, p0, Lcom/wuyou/WlSnapToggle;->preferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "wl_snap_to_touch"

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    sput-boolean p2, Lcom/winlator/widget/InputControlsView;->wlSnapEnabled:Z
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    goto :goto_16

    :catchall_15
    move-exception v0

    :goto_16
    return-void
.end method
