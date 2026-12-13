.class public final Lcom/wuyou/WlTextInjector;
.super Ljava/lang/Object;
.source "WlTextInjector.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static collect(Lcom/winlator/xserver/Window;Ljava/lang/StringBuilder;I)V
    .registers 5

    .line 132
    if-eqz p0, :cond_3e

    const/4 v0, 0x3

    if-le p2, v0, :cond_6

    goto :goto_3e

    .line 134
    :cond_6
    :try_start_6
    invoke-virtual {p0}, Lcom/winlator/xserver/Window;->isApplicationWindow()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 135
    const-string v0, " ["

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/wuyou/WlTextInjector;->name(Lcom/winlator/xserver/Window;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 137
    :cond_1f
    invoke-virtual {p0}, Lcom/winlator/xserver/Window;->getChildren()Ljava/util/List;

    move-result-object p0

    .line 138
    if-eqz p0, :cond_3c

    .line 139
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_29
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/winlator/xserver/Window;

    add-int/lit8 v1, p2, 0x1

    invoke-static {v0, p1, v1}, Lcom/wuyou/WlTextInjector;->collect(Lcom/winlator/xserver/Window;Ljava/lang/StringBuilder;I)V
    :try_end_3a
    .catchall {:try_start_6 .. :try_end_3a} :catchall_3b

    goto :goto_29

    .line 142
    :catchall_3b
    move-exception p0

    :cond_3c
    nop

    .line 143
    return-void

    .line 132
    :cond_3e
    :goto_3e
    return-void
.end method

.method public static dumpWindows(Lcom/winlator/xserver/XServer;)V
    .registers 3

    .line 119
    if-eqz p0, :cond_33

    iget-object v0, p0, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    if-nez v0, :cond_7

    goto :goto_33

    .line 120
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "windows:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 122
    :try_start_e
    iget-object p0, p0, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    iget-object p0, p0, Lcom/winlator/xserver/WindowManager;->rootWindow:Lcom/winlator/xserver/Window;

    .line 123
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/wuyou/WlTextInjector;->collect(Lcom/winlator/xserver/Window;Ljava/lang/StringBuilder;I)V
    :try_end_16
    .catchall {:try_start_e .. :try_end_16} :catchall_17

    .line 127
    goto :goto_29

    .line 125
    :catchall_17
    move-exception p0

    .line 126
    const-string v1, " EX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    :goto_29
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "wuyou_windows.txt"

    invoke-static {v0, p0}, Lcom/wuyou/WlLog;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    return-void

    .line 119
    :cond_33
    :goto_33
    return-void
.end method

.method public static inject(Lcom/winlator/xserver/XServer;Ljava/lang/String;)V
    .registers 11

    .line 28
    const-string v0, "wuyou_inject.txt"

    if-eqz p0, :cond_124

    if-eqz p1, :cond_124

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto/16 :goto_124

    .line 30
    :cond_e
    invoke-static {p0}, Lcom/wuyou/WlTextInjector;->dumpWindows(Lcom/winlator/xserver/XServer;)V

    .line 32
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "inject "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 35
    :try_start_18
    iget-object v2, p0, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    .line 36
    if-nez v2, :cond_2a

    .line 37
    const-string p0, "ABORT:no-wm"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/wuyou/WlLog;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    return-void

    .line 41
    :cond_2a
    invoke-virtual {v2}, Lcom/winlator/xserver/WindowManager;->getFocusedWindow()Lcom/winlator/xserver/Window;

    move-result-object v3

    .line 42
    const-string v4, "focus="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Lcom/wuyou/WlTextInjector;->name(Lcom/winlator/xserver/Window;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_3b
    .catchall {:try_start_18 .. :try_end_3b} :catchall_10a

    .line 44
    const/4 v4, 0x0

    .line 46
    :try_start_3c
    iget-object v5, p0, Lcom/winlator/xserver/XServer;->inputDeviceManager:Lcom/winlator/xserver/InputDeviceManager;

    if-eqz v5, :cond_48

    .line 47
    iget-object v5, p0, Lcom/winlator/xserver/XServer;->inputDeviceManager:Lcom/winlator/xserver/InputDeviceManager;

    invoke-virtual {v5}, Lcom/winlator/xserver/InputDeviceManager;->getPointWindow()Lcom/winlator/xserver/Window;

    move-result-object v4
    :try_end_46
    .catchall {:try_start_3c .. :try_end_46} :catchall_47

    goto :goto_48

    .line 50
    :catchall_47
    move-exception v5

    :cond_48
    :goto_48
    nop

    .line 51
    :try_start_49
    const-string v5, " point="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v4}, Lcom/wuyou/WlTextInjector;->name(Lcom/winlator/xserver/Window;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    nop

    .line 55
    if-eqz v4, :cond_8a

    invoke-virtual {v4}, Lcom/winlator/xserver/Window;->isApplicationWindow()Z

    move-result v5
    :try_end_5d
    .catchall {:try_start_49 .. :try_end_5d} :catchall_10a

    if-eqz v5, :cond_8a

    if-eq v4, v3, :cond_8a

    .line 57
    :try_start_61
    sget-object v5, Lcom/winlator/xserver/WindowManager;->POINTER_ROOT:Lcom/winlator/xserver/WindowManager$FocusRevertTo;

    invoke-virtual {v2, v4, v5}, Lcom/winlator/xserver/WindowManager;->setFocus(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/WindowManager$FocusRevertTo;)V

    .line 58
    invoke-virtual {v2}, Lcom/winlator/xserver/WindowManager;->getFocusedWindow()Lcom/winlator/xserver/Window;

    move-result-object v3

    .line 59
    const-string v2, " ->refocus="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v3}, Lcom/wuyou/WlTextInjector;->name(Lcom/winlator/xserver/Window;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_77
    .catchall {:try_start_61 .. :try_end_77} :catchall_78

    .line 63
    goto :goto_8a

    .line 61
    :catchall_78
    move-exception v2

    .line 62
    :try_start_79
    const-string v4, " focusFail="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    :cond_8a
    :goto_8a
    if-nez v3, :cond_9a

    .line 67
    const-string p0, " ABORT:no-target"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/wuyou/WlLog;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    return-void

    .line 71
    :cond_9a
    const-string v2, " listens="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/winlator/xserver/Window;->hasEventListenerFor(I)Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 73
    iget-object v2, p0, Lcom/winlator/xserver/XServer;->keyboard:Lcom/winlator/xserver/Keyboard;

    .line 74
    sget-object v3, Lcom/winlator/xserver/XKeycode;->KEY_CUSTOM_1:Lcom/winlator/xserver/XKeycode;

    .line 75
    if-eqz v2, :cond_fc

    if-nez v3, :cond_b1

    goto :goto_fc

    .line 79
    :cond_b1
    iget-byte v4, v3, Lcom/winlator/xserver/XKeycode;->id:B

    .line 91
    const/4 v5, 0x0

    move v6, v5

    const-wide/16 v7, 0x32

    invoke-static {v7, v8}, Lcom/wuyou/WlTextInjector;->sleepQuiet(J)V

    .line 95
    :goto_ba
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v6, v7, :cond_e4

    .line 96
    invoke-virtual {p1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v7

    .line 97
    invoke-static {v7}, Lcom/wuyou/WlTextInjector;->toKeysym(C)I

    move-result v7

    .line 98
    if-nez v7, :cond_cb

    goto :goto_e1

    .line 100
    :cond_cb
    const/4 v8, 0x0

    invoke-virtual {v2, v4, v8, v8}, Lcom/winlator/xserver/Keyboard;->setKeysyms(BII)V

    .line 101
    invoke-virtual {p0, v3, v7}, Lcom/winlator/xserver/XServer;->injectKeyPress(Lcom/winlator/xserver/XKeycode;I)V

    .line 102
    const-wide/16 v7, 0x8

    invoke-static {v7, v8}, Lcom/wuyou/WlTextInjector;->sleepQuiet(J)V

    .line 103
    invoke-virtual {p0, v3}, Lcom/winlator/xserver/XServer;->injectKeyRelease(Lcom/winlator/xserver/XKeycode;)V

    .line 104
    const-wide/16 v7, 0x12

    invoke-static {v7, v8}, Lcom/wuyou/WlTextInjector;->sleepQuiet(J)V

    .line 105
    add-int/lit8 v5, v5, 0x1

    .line 95
    :goto_e1
    add-int/lit8 v6, v6, 0x1

    goto :goto_ba

    .line 108
    :cond_e4
    const-string p0, " sent="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "/"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 112
    goto :goto_11c

    .line 76
    :cond_fc
    :goto_fc
    const-string p0, " ABORT:no-kb"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/wuyou/WlLog;->w(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_109
    .catchall {:try_start_79 .. :try_end_109} :catchall_10a

    .line 77
    return-void

    .line 110
    :catchall_10a
    move-exception p0

    .line 111
    const-string p1, " EX="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    :goto_11c
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/wuyou/WlLog;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    return-void

    .line 28
    :cond_124
    :goto_124
    return-void
.end method

.method private static name(Lcom/winlator/xserver/Window;)Ljava/lang/String;
    .registers 1

    .line 150
    if-nez p0, :cond_5

    const-string p0, "null"

    return-object p0

    .line 152
    :cond_5
    :try_start_5
    invoke-virtual {p0}, Lcom/winlator/xserver/Window;->getClassName()Ljava/lang/String;

    move-result-object p0

    .line 153
    if-nez p0, :cond_d

    const-string p0, "?"
    :try_end_d
    .catchall {:try_start_5 .. :try_end_d} :catchall_e

    :cond_d
    return-object p0

    .line 155
    :catchall_e
    move-exception p0

    .line 156
    const-string p0, "err"

    return-object p0
.end method

.method private static sleepQuiet(J)V
    .registers 2

    .line 146
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception p0

    .line 147
    :goto_5
    return-void
.end method

.method private static toKeysym(C)I
    .registers 2

    .line 161
    const/16 v0, 0x8

    if-ne p0, v0, :cond_8

    const p0, 0xff08

    return p0

    .line 162
    :cond_8
    const/16 v0, 0xa

    if-eq p0, v0, :cond_26

    const/16 v0, 0xd

    if-ne p0, v0, :cond_11

    goto :goto_26

    .line 163
    :cond_11
    const/16 v0, 0x9

    if-ne p0, v0, :cond_19

    const p0, 0xff09

    return p0

    .line 164
    :cond_19
    const/16 v0, 0x20

    if-lt p0, v0, :cond_22

    const/16 v0, 0x7f

    if-ge p0, v0, :cond_22

    return p0

    .line 165
    :cond_22
    const/high16 v0, 0x1000000

    or-int/2addr p0, v0

    return p0

    .line 162
    :cond_26
    :goto_26
    const p0, 0xff0d

    return p0
.end method
