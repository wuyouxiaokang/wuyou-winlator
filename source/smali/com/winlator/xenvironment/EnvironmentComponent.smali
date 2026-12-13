.class public abstract Lcom/winlator/xenvironment/EnvironmentComponent;
.super Ljava/lang/Object;
.source "EnvironmentComponent.java"


# instance fields
.field protected environment:Lcom/winlator/xenvironment/XEnvironment;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPause()V
    .registers 1

    .line 10
    return-void
.end method

.method public onResume()V
    .registers 1

    .line 12
    return-void
.end method

.method public abstract start()V
.end method

.method public abstract stop()V
.end method
