.class public Lcom/winlator/container/DXWrapperPicker;
.super Ljava/lang/Object;
.source "DXWrapperPicker.java"


# instance fields
.field private final container:Landroid/widget/LinearLayout;


# direct methods
.method public static synthetic $r8$lambda$Ff3ysgYpoIFPLi5aZ4EfWj4k-fU([Ljava/lang/String;Lcom/winlator/widget/TaggedSelectionBox;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/winlator/container/DXWrapperPicker;->lambda$new$0([Ljava/lang/String;Lcom/winlator/widget/TaggedSelectionBox;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$l9lQCvHf7voI_GRIdVQxW-UT62w(Lcom/winlator/widget/TaggedSelectionBox;Lcom/winlator/container/GraphicsDriverPicker;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/winlator/container/DXWrapperPicker;->lambda$new$1(Lcom/winlator/widget/TaggedSelectionBox;Lcom/winlator/container/GraphicsDriverPicker;)V

    return-void
.end method

.method public constructor <init>(Landroid/widget/LinearLayout;Lcom/winlator/container/GraphicsDriverPicker;Ljava/lang/String;Ljava/lang/String;)V
    .registers 14
    .param p1, "container"    # Landroid/widget/LinearLayout;
    .param p2, "graphicsDriverPicker"    # Lcom/winlator/container/GraphicsDriverPicker;
    .param p3, "selectedDXWrapper"    # Ljava/lang/String;
    .param p4, "dxwrapperConfig"    # Ljava/lang/String;

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/winlator/container/DXWrapperPicker;->container:Landroid/widget/LinearLayout;

    .line 19
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 20
    .local v0, "context":Landroid/content/Context;
    invoke-virtual {p1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 21
    invoke-static {p3, p4}, Lcom/winlator/container/DXWrappers;->parseConfigs(Ljava/lang/String;Ljava/lang/String;)[Lcom/winlator/core/KeyValueSet;

    move-result-object v1

    .line 22
    .local v1, "configs":[Lcom/winlator/core/KeyValueSet;
    invoke-static {p3}, Lcom/winlator/container/DXWrappers;->parseIdentifier(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 24
    const-string v2, "Direct3D"

    const-string v3, "DirectX 12"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 25
    .local v2, "apiNames":[Ljava/lang/String;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1d
    array-length v4, v2

    if-ge v3, v4, :cond_96

    .line 26
    new-instance v4, Lcom/winlator/widget/TaggedSelectionBox;

    invoke-direct {v4, v0}, Lcom/winlator/widget/TaggedSelectionBox;-><init>(Landroid/content/Context;)V

    .line 27
    .local v4, "taggedSelectionBox":Lcom/winlator/widget/TaggedSelectionBox;
    aget-object v5, v2, v3

    invoke-virtual {v4, v5}, Lcom/winlator/widget/TaggedSelectionBox;->setLabel(Ljava/lang/String;)V

    .line 28
    aget-object v5, v1, v3

    invoke-virtual {v5}, Lcom/winlator/core/KeyValueSet;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 30
    if-nez v3, :cond_71

    .line 31
    const-string v5, "wined3d"

    invoke-static {v5}, Lcom/winlator/container/DXWrappers;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "dxvk"

    invoke-static {v7}, Lcom/winlator/container/DXWrappers;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    filled-new-array {v6, v8}, [Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/winlator/widget/TaggedSelectionBox;->setItems([Ljava/lang/String;)V

    .line 32
    invoke-virtual {p3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_54

    invoke-virtual {p3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_55

    :cond_54
    goto :goto_5d

    .line 35
    :cond_55
    invoke-static {v7}, Lcom/winlator/container/DXWrappers;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/winlator/widget/TaggedSelectionBox;->setSelectedItem(Ljava/lang/String;)V

    goto :goto_64

    .line 33
    :goto_5d
    invoke-static {p3}, Lcom/winlator/container/DXWrappers;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/winlator/widget/TaggedSelectionBox;->setSelectedItem(Ljava/lang/String;)V

    .line 37
    :goto_64
    filled-new-array {p3}, [Ljava/lang/String;

    move-result-object v5

    .line 38
    .local v5, "oldDXWrapper":[Ljava/lang/String;
    new-instance v6, Lcom/winlator/container/DXWrapperPicker$$ExternalSyntheticLambda0;

    invoke-direct {v6, v5, v4}, Lcom/winlator/container/DXWrapperPicker$$ExternalSyntheticLambda0;-><init>([Ljava/lang/String;Lcom/winlator/widget/TaggedSelectionBox;)V

    invoke-virtual {v4, v6}, Lcom/winlator/widget/TaggedSelectionBox;->setOnItemSelectedListener(Lcom/winlator/widget/TaggedSelectionBox$OnItemSelectedListener;)V

    .line 43
    .end local v5    # "oldDXWrapper":[Ljava/lang/String;
    goto :goto_88

    .line 45
    :cond_71
    const-string v5, "vkd3d"

    invoke-static {v5}, Lcom/winlator/container/DXWrappers;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/winlator/widget/TaggedSelectionBox;->setItems([Ljava/lang/String;)V

    .line 46
    invoke-virtual {v4}, Lcom/winlator/widget/TaggedSelectionBox;->getItems()[Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    aget-object v5, v5, v6

    invoke-virtual {v4, v5}, Lcom/winlator/widget/TaggedSelectionBox;->setSelectedItem(Ljava/lang/String;)V

    .line 49
    :goto_88
    new-instance v5, Lcom/winlator/container/DXWrapperPicker$$ExternalSyntheticLambda1;

    invoke-direct {v5, v4, p2}, Lcom/winlator/container/DXWrapperPicker$$ExternalSyntheticLambda1;-><init>(Lcom/winlator/widget/TaggedSelectionBox;Lcom/winlator/container/GraphicsDriverPicker;)V

    invoke-virtual {v4, v5}, Lcom/winlator/widget/TaggedSelectionBox;->setOnButtonClickListener(Lcom/winlator/widget/TaggedSelectionBox$OnButtonClickListener;)V

    .line 54
    invoke-virtual {p1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 25
    .end local v4    # "taggedSelectionBox":Lcom/winlator/widget/TaggedSelectionBox;
    add-int/lit8 v3, v3, 0x1

    goto :goto_1d

    :cond_96
    nop

    .line 56
    .end local v3    # "i":I
    return-void
.end method

.method private static synthetic lambda$new$0([Ljava/lang/String;Lcom/winlator/widget/TaggedSelectionBox;Ljava/lang/String;)V
    .registers 6
    .param p0, "oldDXWrapper"    # [Ljava/lang/String;
    .param p1, "taggedSelectionBox"    # Lcom/winlator/widget/TaggedSelectionBox;
    .param p2, "item"    # Ljava/lang/String;

    .line 39
    invoke-static {p2}, Lcom/winlator/core/StringUtils;->parseIdentifier(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 40
    .local v0, "dxwrapper":Ljava/lang/String;
    const/4 v1, 0x0

    aget-object v2, p0, v1

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12

    const-string v2, ""

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 41
    :cond_12
    aput-object v0, p0, v1

    .line 42
    return-void
.end method

.method private static synthetic lambda$new$1(Lcom/winlator/widget/TaggedSelectionBox;Lcom/winlator/container/GraphicsDriverPicker;)V
    .registers 5
    .param p0, "taggedSelectionBox"    # Lcom/winlator/widget/TaggedSelectionBox;
    .param p1, "graphicsDriverPicker"    # Lcom/winlator/container/GraphicsDriverPicker;

    .line 50
    invoke-virtual {p0}, Lcom/winlator/widget/TaggedSelectionBox;->getSelectedItem()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/winlator/core/StringUtils;->parseIdentifier(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 51
    .local v0, "dxwrapper":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/winlator/container/GraphicsDriverPicker;->getGraphicsDriver()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/winlator/container/GraphicsDrivers;->parseIdentifiers(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v1, v1, v2

    .line 52
    .local v1, "graphicsDriver":Ljava/lang/String;
    invoke-static {v0, v1, p0}, Lcom/winlator/container/DXWrapperPicker;->showDXWrapperConfigDialog(Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V

    .line 53
    return-void
.end method

.method private static showDXWrapperConfigDialog(Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .registers 4
    .param p0, "dxwrapper"    # Ljava/lang/String;
    .param p1, "graphicsDriver"    # Ljava/lang/String;
    .param p2, "anchor"    # Landroid/view/View;

    .line 74
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_48

    :cond_7
    goto :goto_26

    :sswitch_8
    const-string v0, "wined3d"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x2

    goto :goto_27

    :sswitch_12
    const-string v0, "vkd3d"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_27

    :sswitch_1c
    const-string v0, "dxvk"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    goto :goto_27

    :goto_26
    const/4 v0, -0x1

    :goto_27
    packed-switch v0, :pswitch_data_56

    goto :goto_46

    .line 82
    :pswitch_2b
    new-instance v0, Lcom/winlator/contentdialog/WineD3DConfigDialog;

    invoke-direct {v0, p2}, Lcom/winlator/contentdialog/WineD3DConfigDialog;-><init>(Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    goto :goto_46

    .line 79
    :pswitch_34
    new-instance v0, Lcom/winlator/contentdialog/VKD3DConfigDialog;

    invoke-direct {v0, p2}, Lcom/winlator/contentdialog/VKD3DConfigDialog;-><init>(Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 80
    goto :goto_46

    .line 76
    :pswitch_3d
    new-instance v0, Lcom/winlator/contentdialog/DXVKConfigDialog;

    invoke-direct {v0, p1, p2}, Lcom/winlator/contentdialog/DXVKConfigDialog;-><init>(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 77
    nop

    .line 85
    :goto_46
    return-void

    nop

    :sswitch_data_48
    .sparse-switch
        0x2f4649 -> :sswitch_1c
        0x6b0f720 -> :sswitch_12
        0x506fe54c -> :sswitch_8
    .end sparse-switch

    :pswitch_data_56
    .packed-switch 0x0
        :pswitch_3d
        :pswitch_34
        :pswitch_2b
    .end packed-switch
.end method


# virtual methods
.method public getDXWrapper()Ljava/lang/String;
    .registers 3

    .line 59
    iget-object v0, p0, Lcom/winlator/container/DXWrapperPicker;->container:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/winlator/widget/TaggedSelectionBox;

    .line 60
    .local v0, "taggedSelectionBox":Lcom/winlator/widget/TaggedSelectionBox;
    invoke-virtual {v0}, Lcom/winlator/widget/TaggedSelectionBox;->getSelectedItem()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/winlator/core/StringUtils;->parseIdentifier(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public getDXWrapperConfig()Ljava/lang/String;
    .registers 5

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 65
    .local v0, "dxwrapperConfig":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    iget-object v2, p0, Lcom/winlator/container/DXWrapperPicker;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2f

    .line 66
    iget-object v2, p0, Lcom/winlator/container/DXWrapperPicker;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/winlator/widget/TaggedSelectionBox;

    .line 67
    .local v2, "taggedSelectionBox":Lcom/winlator/widget/TaggedSelectionBox;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_21

    const/16 v3, 0x7c

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 68
    :cond_21
    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    .end local v2    # "taggedSelectionBox":Lcom/winlator/widget/TaggedSelectionBox;
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_2f
    nop

    .line 70
    .end local v1    # "i":I
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
