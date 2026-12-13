.class public abstract Lcom/winlator/xserver/DesktopHelper;
.super Ljava/lang/Object;
.source "DesktopHelper.java"


# direct methods
.method static synthetic access$000(Lcom/winlator/xserver/XServer;)V
    .registers 1
    .param p0, "x0"    # Lcom/winlator/xserver/XServer;

    .line 10
    invoke-static {p0}, Lcom/winlator/xserver/DesktopHelper;->updateFocusedWindow(Lcom/winlator/xserver/XServer;)V

    return-void
.end method

.method static synthetic access$100(Lcom/winlator/xserver/XServer;Lcom/winlator/xserver/Window;)V
    .registers 2
    .param p0, "x0"    # Lcom/winlator/xserver/XServer;
    .param p1, "x1"    # Lcom/winlator/xserver/Window;

    .line 10
    invoke-static {p0, p1}, Lcom/winlator/xserver/DesktopHelper;->setFocusedWindow(Lcom/winlator/xserver/XServer;Lcom/winlator/xserver/Window;)V

    return-void
.end method

.method public static attachTo(Lcom/winlator/xserver/XServer;)V
    .registers 3
    .param p0, "xServer"    # Lcom/winlator/xserver/XServer;

    .line 12
    invoke-static {p0}, Lcom/winlator/xserver/DesktopHelper;->setupXResources(Lcom/winlator/xserver/XServer;)V

    .line 14
    iget-object v0, p0, Lcom/winlator/xserver/XServer;->pointer:Lcom/winlator/xserver/Pointer;

    new-instance v1, Lcom/winlator/xserver/DesktopHelper$1;

    invoke-direct {v1, p0}, Lcom/winlator/xserver/DesktopHelper$1;-><init>(Lcom/winlator/xserver/XServer;)V

    invoke-virtual {v0, v1}, Lcom/winlator/xserver/Pointer;->addOnPointerMotionListener(Lcom/winlator/xserver/Pointer$OnPointerMotionListener;)V

    .line 21
    iget-object v0, p0, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    new-instance v1, Lcom/winlator/xserver/DesktopHelper$2;

    invoke-direct {v1, p0}, Lcom/winlator/xserver/DesktopHelper$2;-><init>(Lcom/winlator/xserver/XServer;)V

    invoke-virtual {v0, v1}, Lcom/winlator/xserver/WindowManager;->addOnWindowModificationListener(Lcom/winlator/xserver/WindowManager$OnWindowModificationListener;)V

    .line 27
    return-void
.end method

.method private static setFocusedWindow(Lcom/winlator/xserver/XServer;Lcom/winlator/xserver/Window;)V
    .registers 10
    .param p0, "xServer"    # Lcom/winlator/xserver/XServer;
    .param p1, "window"    # Lcom/winlator/xserver/Window;

    .line 43
    invoke-virtual {p0}, Lcom/winlator/xserver/XServer;->getWinHandler()Lcom/winlator/winhandler/WinHandler;

    move-result-object v0

    .line 44
    .local v0, "winHandler":Lcom/winlator/winhandler/WinHandler;
    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->isApplicationWindow()Z

    move-result v1

    if-eqz v1, :cond_78

    .line 45
    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getParent()Lcom/winlator/xserver/Window;

    move-result-object v1

    iget-object v2, p0, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    iget-object v2, v2, Lcom/winlator/xserver/WindowManager;->rootWindow:Lcom/winlator/xserver/Window;

    const/4 v3, 0x0

    if-ne v1, v2, :cond_17

    const/4 v1, 0x1

    goto :goto_18

    :cond_17
    move v1, v3

    .line 46
    .local v1, "parentIsRoot":Z
    :goto_18
    iget-object v2, p0, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    if-eqz v1, :cond_1f

    sget-object v4, Lcom/winlator/xserver/WindowManager$FocusRevertTo;->POINTER_ROOT:Lcom/winlator/xserver/WindowManager$FocusRevertTo;

    goto :goto_21

    :cond_1f
    sget-object v4, Lcom/winlator/xserver/WindowManager$FocusRevertTo;->PARENT:Lcom/winlator/xserver/WindowManager$FocusRevertTo;

    :goto_21
    invoke-virtual {v2, p1, v4}, Lcom/winlator/xserver/WindowManager;->setFocus(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/WindowManager$FocusRevertTo;)V

    .line 48
    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->isSurface()Z

    move-result v2

    if-eqz v2, :cond_60

    .line 49
    iget-object v2, p0, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    iget v3, p1, Lcom/winlator/xserver/XResource;->id:I

    invoke-virtual {v2, v3}, Lcom/winlator/xserver/WindowManager;->findDialogWindows(I)Ljava/util/ArrayList;

    move-result-object v2

    .line 50
    .local v2, "dialogWindows":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/winlator/xserver/Window;>;"
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_54

    .line 51
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/winlator/xserver/Window;

    .local v4, "dialogWindow":Lcom/winlator/xserver/Window;
    invoke-virtual {v4}, Lcom/winlator/xserver/Window;->getClassName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Lcom/winlator/xserver/Window;->getHandle()J

    move-result-wide v6

    invoke-virtual {v0, v5, v6, v7}, Lcom/winlator/winhandler/WinHandler;->bringToFront(Ljava/lang/String;J)V

    .end local v4    # "dialogWindow":Lcom/winlator/xserver/Window;
    goto :goto_3c

    .line 53
    :cond_54
    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getClassName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getHandle()J

    move-result-wide v4

    invoke-virtual {v0, v3, v4, v5}, Lcom/winlator/winhandler/WinHandler;->bringToFront(Ljava/lang/String;J)V

    .line 54
    .end local v2    # "dialogWindows":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/winlator/xserver/Window;>;"
    :cond_5f
    goto :goto_77

    .line 56
    :cond_60
    invoke-virtual {p1, v3}, Lcom/winlator/xserver/Window;->getChildAt(I)Lcom/winlator/xserver/Window;

    move-result-object v2

    .line 57
    .local v2, "child":Lcom/winlator/xserver/Window;
    if-eqz v2, :cond_77

    invoke-virtual {v2}, Lcom/winlator/xserver/Window;->isSurface()Z

    move-result v3

    if-eqz v3, :cond_77

    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getClassName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getHandle()J

    move-result-wide v4

    invoke-virtual {v0, v3, v4, v5}, Lcom/winlator/winhandler/WinHandler;->bringToFront(Ljava/lang/String;J)V

    .line 59
    .end local v1    # "parentIsRoot":Z
    .end local v2    # "child":Lcom/winlator/xserver/Window;
    :cond_77
    :goto_77
    goto :goto_89

    .line 60
    :cond_78
    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->isDialogBox()Z

    move-result v1

    if-eqz v1, :cond_89

    .line 61
    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/winlator/xserver/Window;->getHandle()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/winlator/winhandler/WinHandler;->bringToFront(Ljava/lang/String;J)V

    .line 63
    :cond_89
    :goto_89
    return-void
.end method

.method private static setupXResources(Lcom/winlator/xserver/XServer;)V
    .registers 11
    .param p0, "xServer"    # Lcom/winlator/xserver/XServer;

    .line 66
    new-instance v0, Landroidx/collection/ArrayMap;

    invoke-direct {v0}, Landroidx/collection/ArrayMap;-><init>()V

    .line 67
    .local v0, "values":Landroidx/collection/ArrayMap;, "Landroidx/collection/ArrayMap<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v1, "size"

    const-string v2, "20"

    invoke-virtual {v0, v1, v2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    const-string v1, "theme"

    const-string v2, "dmz"

    invoke-virtual {v0, v1, v2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    const-string v1, "theme_core"

    const-string v2, "true"

    invoke-virtual {v0, v1, v2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 72
    .local v1, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Landroidx/collection/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_27
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 73
    .local v3, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v4, "Xcursor"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    const/16 v4, 0x2e

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 75
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    const/16 v4, 0x3a

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 77
    const/16 v4, 0x9

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 78
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    const/16 v4, 0xa

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 80
    .end local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_27

    .line 82
    :cond_5f
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/winlator/xserver/XServer;->LATIN1_CHARSET:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    .line 83
    .local v2, "data":[B
    iget-object v3, p0, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    iget-object v4, v3, Lcom/winlator/xserver/WindowManager;->rootWindow:Lcom/winlator/xserver/Window;

    sget-object v7, Lcom/winlator/xserver/Property$Format;->BYTE_ARRAY:Lcom/winlator/xserver/Property$Format;

    sget-object v8, Lcom/winlator/xserver/Property$Mode;->APPEND:Lcom/winlator/xserver/Property$Mode;

    const/16 v5, 0x17

    const/16 v6, 0x1f

    move-object v9, v2

    invoke-virtual/range {v4 .. v9}, Lcom/winlator/xserver/Window;->modifyProperty(IILcom/winlator/xserver/Property$Format;Lcom/winlator/xserver/Property$Mode;[B)Lcom/winlator/xserver/Property;

    .line 84
    return-void
.end method

.method private static updateFocusedWindow(Lcom/winlator/xserver/XServer;)V
    .registers 7
    .param p0, "xServer"    # Lcom/winlator/xserver/XServer;

    .line 30
    sget-object v0, Lcom/winlator/xserver/XServer$Lockable;->WINDOW_MANAGER:Lcom/winlator/xserver/XServer$Lockable;

    sget-object v1, Lcom/winlator/xserver/XServer$Lockable;->INPUT_DEVICE:Lcom/winlator/xserver/XServer$Lockable;

    filled-new-array {v0, v1}, [Lcom/winlator/xserver/XServer$Lockable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/winlator/xserver/XServer;->lock([Lcom/winlator/xserver/XServer$Lockable;)Lcom/winlator/xserver/XLock;

    move-result-object v0

    .line 31
    .local v0, "lock":Lcom/winlator/xserver/XLock;
    :try_start_c
    iget-object v1, p0, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    invoke-virtual {v1}, Lcom/winlator/xserver/WindowManager;->getFocusedWindow()Lcom/winlator/xserver/Window;

    move-result-object v1

    .line 32
    .local v1, "focusedWindow":Lcom/winlator/xserver/Window;
    iget-object v2, p0, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    iget-object v3, p0, Lcom/winlator/xserver/XServer;->pointer:Lcom/winlator/xserver/Pointer;

    invoke-virtual {v3}, Lcom/winlator/xserver/Pointer;->getClampedX()S

    move-result v3

    iget-object v4, p0, Lcom/winlator/xserver/XServer;->pointer:Lcom/winlator/xserver/Pointer;

    invoke-virtual {v4}, Lcom/winlator/xserver/Pointer;->getClampedY()S

    move-result v4

    invoke-virtual {v2, v3, v4}, Lcom/winlator/xserver/WindowManager;->findPointWindow(SS)Lcom/winlator/xserver/Window;

    move-result-object v2

    .line 33
    .local v2, "child":Lcom/winlator/xserver/Window;
    if-nez v2, :cond_3a

    iget-object v3, p0, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    iget-object v3, v3, Lcom/winlator/xserver/WindowManager;->rootWindow:Lcom/winlator/xserver/Window;

    if-eq v1, v3, :cond_3a

    .line 34
    iget-object v3, p0, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    iget-object v4, p0, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    iget-object v4, v4, Lcom/winlator/xserver/WindowManager;->rootWindow:Lcom/winlator/xserver/Window;

    sget-object v5, Lcom/winlator/xserver/WindowManager$FocusRevertTo;->NONE:Lcom/winlator/xserver/WindowManager$FocusRevertTo;

    invoke-virtual {v3, v4, v5}, Lcom/winlator/xserver/WindowManager;->setFocus(Lcom/winlator/xserver/Window;Lcom/winlator/xserver/WindowManager$FocusRevertTo;)V

    goto :goto_41

    .line 30
    .end local v1    # "focusedWindow":Lcom/winlator/xserver/Window;
    .end local v2    # "child":Lcom/winlator/xserver/Window;
    :catchall_38
    move-exception v1

    goto :goto_47

    .line 36
    .restart local v1    # "focusedWindow":Lcom/winlator/xserver/Window;
    .restart local v2    # "child":Lcom/winlator/xserver/Window;
    :cond_3a
    if-eqz v2, :cond_41

    if-eq v2, v1, :cond_41

    .line 37
    invoke-static {p0, v2}, Lcom/winlator/xserver/DesktopHelper;->setFocusedWindow(Lcom/winlator/xserver/XServer;Lcom/winlator/xserver/Window;)V
    :try_end_41
    .catchall {:try_start_c .. :try_end_41} :catchall_38

    .line 39
    .end local v1    # "focusedWindow":Lcom/winlator/xserver/Window;
    .end local v2    # "child":Lcom/winlator/xserver/Window;
    :cond_41
    :goto_41
    if-eqz v0, :cond_46

    invoke-interface {v0}, Lcom/winlator/xserver/XLock;->close()V

    .line 40
    .end local v0    # "lock":Lcom/winlator/xserver/XLock;
    :cond_46
    return-void

    .line 30
    .restart local v0    # "lock":Lcom/winlator/xserver/XLock;
    :goto_47
    if-eqz v0, :cond_51

    :try_start_49
    invoke-interface {v0}, Lcom/winlator/xserver/XLock;->close()V
    :try_end_4c
    .catchall {:try_start_49 .. :try_end_4c} :catchall_4d

    goto :goto_51

    :catchall_4d
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_51
    :goto_51
    throw v1
.end method
