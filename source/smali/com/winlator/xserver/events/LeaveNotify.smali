.class public Lcom/winlator/xserver/events/LeaveNotify;
.super Lcom/winlator/xserver/events/PointerWindowEvent;
.source "LeaveNotify.java"


# direct methods
.method public constructor <init>(Lcom/winlator/xserver/events/PointerWindowEvent$Detail;Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;SSSSLcom/winlator/core/Bitmask;Lcom/winlator/xserver/events/PointerWindowEvent$Mode;Z)V
    .registers 25
    .param p1, "detail"    # Lcom/winlator/xserver/events/PointerWindowEvent$Detail;
    .param p2, "root"    # Lcom/winlator/xserver/Window;
    .param p3, "event"    # Lcom/winlator/xserver/Window;
    .param p4, "child"    # Lcom/winlator/xserver/Window;
    .param p5, "rootX"    # S
    .param p6, "rootY"    # S
    .param p7, "eventX"    # S
    .param p8, "eventY"    # S
    .param p9, "state"    # Lcom/winlator/core/Bitmask;
    .param p10, "mode"    # Lcom/winlator/xserver/events/PointerWindowEvent$Mode;
    .param p11, "sameScreenAndFocus"    # Z

    .line 8
    const/16 v1, 0x8

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    move/from16 v12, p11

    invoke-direct/range {v0 .. v12}, Lcom/winlator/xserver/events/PointerWindowEvent;-><init>(ILcom/winlator/xserver/events/PointerWindowEvent$Detail;Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;Lcom/winlator/xserver/Window;SSSSLcom/winlator/core/Bitmask;Lcom/winlator/xserver/events/PointerWindowEvent$Mode;Z)V

    .line 9
    return-void
.end method
