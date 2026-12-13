.class public abstract Lcom/winlator/xserver/requests/SelectionRequests;
.super Ljava/lang/Object;
.source "SelectionRequests.java"


# direct methods
.method public static getSelectionOwner(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 8
    .param p0, "client"    # Lcom/winlator/xserver/XClient;
    .param p1, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p2, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 31
    invoke-virtual {p1}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v0

    .line 32
    .local v0, "atom":I
    invoke-static {v0}, Lcom/winlator/xserver/Atom;->isValid(I)Z

    move-result v1

    if-eqz v1, :cond_4a

    .line 33
    iget-object v1, p0, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v1, v1, Lcom/winlator/xserver/XServer;->selectionManager:Lcom/winlator/xserver/SelectionManager;

    invoke-virtual {v1, v0}, Lcom/winlator/xserver/SelectionManager;->getSelection(I)Lcom/winlator/xserver/SelectionManager$Selection;

    move-result-object v1

    iget-object v1, v1, Lcom/winlator/xserver/SelectionManager$Selection;->owner:Lcom/winlator/xserver/Window;

    .line 35
    .local v1, "owner":Lcom/winlator/xserver/Window;
    invoke-virtual {p2}, Lcom/winlator/xconnector/XOutputStream;->lock()Lcom/winlator/xconnector/XStreamLock;

    move-result-object v2

    .line 36
    .local v2, "lock":Lcom/winlator/xconnector/XStreamLock;
    const/4 v3, 0x1

    :try_start_19
    invoke-virtual {p2, v3}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 37
    const/4 v3, 0x0

    invoke-virtual {p2, v3}, Lcom/winlator/xconnector/XOutputStream;->writeByte(B)V

    .line 38
    invoke-virtual {p0}, Lcom/winlator/xserver/XClient;->getSequenceNumber()S

    move-result v4

    invoke-virtual {p2, v4}, Lcom/winlator/xconnector/XOutputStream;->writeShort(S)V

    .line 39
    invoke-virtual {p2, v3}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 40
    if-eqz v1, :cond_31

    iget v3, v1, Lcom/winlator/xserver/XResource;->id:I

    goto :goto_31

    .line 35
    :catchall_2f
    move-exception v3

    goto :goto_3f

    .line 40
    :cond_31
    :goto_31
    invoke-virtual {p2, v3}, Lcom/winlator/xconnector/XOutputStream;->writeInt(I)V

    .line 41
    const/16 v3, 0x14

    invoke-virtual {p2, v3}, Lcom/winlator/xconnector/XOutputStream;->writePad(I)V
    :try_end_39
    .catchall {:try_start_19 .. :try_end_39} :catchall_2f

    .line 42
    if-eqz v2, :cond_3e

    invoke-interface {v2}, Lcom/winlator/xconnector/XStreamLock;->close()V

    .line 43
    .end local v2    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_3e
    return-void

    .line 35
    .restart local v2    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :goto_3f
    if-eqz v2, :cond_49

    :try_start_41
    invoke-interface {v2}, Lcom/winlator/xconnector/XStreamLock;->close()V
    :try_end_44
    .catchall {:try_start_41 .. :try_end_44} :catchall_45

    goto :goto_49

    :catchall_45
    move-exception v4

    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_49
    :goto_49
    throw v3

    .line 32
    .end local v1    # "owner":Lcom/winlator/xserver/Window;
    .end local v2    # "lock":Lcom/winlator/xconnector/XStreamLock;
    :cond_4a
    new-instance v1, Lcom/winlator/xserver/errors/BadAtom;

    invoke-direct {v1, v0}, Lcom/winlator/xserver/errors/BadAtom;-><init>(I)V

    throw v1
.end method

.method public static setSelectionOwner(Lcom/winlator/xserver/XClient;Lcom/winlator/xconnector/XInputStream;Lcom/winlator/xconnector/XOutputStream;)V
    .registers 8
    .param p0, "client"    # Lcom/winlator/xserver/XClient;
    .param p1, "inputStream"    # Lcom/winlator/xconnector/XInputStream;
    .param p2, "outputStream"    # Lcom/winlator/xconnector/XOutputStream;

    .line 19
    invoke-virtual {p1}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v0

    .line 20
    .local v0, "windowId":I
    invoke-virtual {p1}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v1

    .line 21
    .local v1, "atom":I
    invoke-virtual {p1}, Lcom/winlator/xconnector/XInputStream;->readInt()I

    move-result v2

    .line 23
    .local v2, "timestamp":I
    iget-object v3, p0, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v3, v3, Lcom/winlator/xserver/XServer;->windowManager:Lcom/winlator/xserver/WindowManager;

    invoke-virtual {v3, v0}, Lcom/winlator/xserver/WindowManager;->getWindow(I)Lcom/winlator/xserver/Window;

    move-result-object v3

    .line 24
    .local v3, "owner":Lcom/winlator/xserver/Window;
    if-eqz v3, :cond_2a

    .line 25
    invoke-static {v1}, Lcom/winlator/xserver/Atom;->isValid(I)Z

    move-result v4

    if-eqz v4, :cond_24

    .line 27
    iget-object v4, p0, Lcom/winlator/xserver/XClient;->xServer:Lcom/winlator/xserver/XServer;

    iget-object v4, v4, Lcom/winlator/xserver/XServer;->selectionManager:Lcom/winlator/xserver/SelectionManager;

    invoke-virtual {v4, v1, v3, p0, v2}, Lcom/winlator/xserver/SelectionManager;->setSelection(ILcom/winlator/xserver/Window;Lcom/winlator/xserver/XClient;I)V

    .line 28
    return-void

    .line 25
    :cond_24
    new-instance v4, Lcom/winlator/xserver/errors/BadAtom;

    invoke-direct {v4, v1}, Lcom/winlator/xserver/errors/BadAtom;-><init>(I)V

    throw v4

    .line 24
    :cond_2a
    new-instance v4, Lcom/winlator/xserver/errors/BadWindow;

    invoke-direct {v4, v0}, Lcom/winlator/xserver/errors/BadWindow;-><init>(I)V

    throw v4
.end method
