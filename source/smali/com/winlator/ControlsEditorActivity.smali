.class public Lcom/winlator/ControlsEditorActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "ControlsEditorActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private inputControlsView:Lcom/winlator/widget/InputControlsView;

.field private profile:Lcom/winlator/inputcontrols/ControlsProfile;

.field private toolbox:Landroid/view/View;


# direct methods
.method public static synthetic $r8$lambda$09ahHnIvBRKU0Gss11NqBOugE6A(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/CompoundButton;Z)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/ControlsEditorActivity;->lambda$showControlElementSettings$8(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$4DiBAt554LOXBlCdbHh1mE6FioE(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/RadioGroup;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/ControlsEditorActivity;->lambda$showControlElementSettings$2(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/RadioGroup;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$7-8wq9s-ZjOEx2O16cwrlN0y6_U(Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/view/View;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/winlator/ControlsEditorActivity;->lambda$loadIcons$12(Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$9uCsc3q7mVr3TKtMvwCllrYz1Ac(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/LinearLayout;Landroid/widget/EditText;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/ControlsEditorActivity;->lambda$showControlElementSettings$9(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/LinearLayout;Landroid/widget/EditText;)V

    return-void
.end method

.method public static synthetic $r8$lambda$E9Y0mx-QWdYgulglCk2y89Jrbl4(Lcom/winlator/ControlsEditorActivity;Landroid/widget/LinearLayout;Lcom/winlator/inputcontrols/ControlElement;Landroid/view/View;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/ControlsEditorActivity;->lambda$loadBindingSpinner$10(Landroid/widget/LinearLayout;Lcom/winlator/inputcontrols/ControlElement;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$JUPjiAkTMur9KwVKb3kwrxFuKFY(Lcom/winlator/ControlsEditorActivity;Landroid/widget/Spinner;Landroid/widget/Spinner;Lcom/winlator/inputcontrols/ControlElement;I)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/winlator/ControlsEditorActivity;->lambda$loadBindingSpinner$11(Landroid/widget/Spinner;Landroid/widget/Spinner;Lcom/winlator/inputcontrols/ControlElement;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$OeZpSsCZvKmxoApV4mJuSX-MRq0(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;Landroid/view/View;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/winlator/ControlsEditorActivity;->lambda$showControlElementSettings$1(Lcom/winlator/inputcontrols/ControlElement;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$SM3NvSNQuJUGMOR3stf-SAhj-UU(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;Landroid/view/View;Lcom/winlator/widget/NumberPicker;I)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/winlator/ControlsEditorActivity;->lambda$showControlElementSettings$4(Lcom/winlator/inputcontrols/ControlElement;Landroid/view/View;Lcom/winlator/widget/NumberPicker;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$UFTXVCWzTLxKNW7tR2rDyQLCnc4(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/CompoundButton;Z)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/ControlsEditorActivity;->lambda$showControlElementSettings$7(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$W6NgmXL8xVv_XzD6sX8XTgoKgCc(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;Lcom/winlator/widget/SeekBar;F)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/ControlsEditorActivity;->lambda$showControlElementSettings$5(Lcom/winlator/inputcontrols/ControlElement;Lcom/winlator/widget/SeekBar;F)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZJJsMVuKPZnzl0WI4rQQSrBvCuM(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;Lcom/winlator/widget/SeekBar;F)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/ControlsEditorActivity;->lambda$showControlElementSettings$6(Lcom/winlator/inputcontrols/ControlElement;Lcom/winlator/widget/SeekBar;F)V

    return-void
.end method

.method public static synthetic $r8$lambda$pjVFtvDp_MNseCX4dM0LQxUY9Ag(Lcom/winlator/ControlsEditorActivity;Landroid/graphics/PointF;[ZLandroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/winlator/ControlsEditorActivity;->lambda$onCreate$0(Landroid/graphics/PointF;[ZLandroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$zvyokPXQcFy1nXJpzBF3soWNZRQ(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;Lcom/winlator/widget/NumberPicker;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/winlator/ControlsEditorActivity;->lambda$showControlElementSettings$3(Lcom/winlator/inputcontrols/ControlElement;Lcom/winlator/widget/NumberPicker;I)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 44
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/winlator/ControlsEditorActivity;)Lcom/winlator/inputcontrols/ControlsProfile;
    .registers 2
    .param p0, "x0"    # Lcom/winlator/ControlsEditorActivity;

    .line 44
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity;->profile:Lcom/winlator/inputcontrols/ControlsProfile;

    return-object v0
.end method

.method static synthetic access$100(Lcom/winlator/ControlsEditorActivity;)Lcom/winlator/widget/InputControlsView;
    .registers 2
    .param p0, "x0"    # Lcom/winlator/ControlsEditorActivity;

    .line 44
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity;->inputControlsView:Lcom/winlator/widget/InputControlsView;

    return-object v0
.end method

.method private synthetic lambda$loadBindingSpinner$10(Landroid/widget/LinearLayout;Lcom/winlator/inputcontrols/ControlElement;Landroid/view/View;)V
    .registers 6
    .param p1, "container"    # Landroid/widget/LinearLayout;
    .param p2, "element"    # Lcom/winlator/inputcontrols/ControlElement;
    .param p3, "v"    # Landroid/view/View;

    .line 340
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 341
    .local v0, "nextIndex":I
    invoke-virtual {p2}, Lcom/winlator/inputcontrols/ControlElement;->getBindingCount()B

    move-result v1

    if-ge v0, v1, :cond_e

    const/4 v1, 0x0

    invoke-direct {p0, p2, p1, v0, v1}, Lcom/winlator/ControlsEditorActivity;->loadBindingSpinner(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/LinearLayout;II)V

    .line 342
    :cond_e
    return-void
.end method

.method private synthetic lambda$loadBindingSpinner$11(Landroid/widget/Spinner;Landroid/widget/Spinner;Lcom/winlator/inputcontrols/ControlElement;I)V
    .registers 8
    .param p1, "sBindingType"    # Landroid/widget/Spinner;
    .param p2, "sBinding"    # Landroid/widget/Spinner;
    .param p3, "element"    # Lcom/winlator/inputcontrols/ControlElement;
    .param p4, "index"    # I

    .line 346
    const/4 v0, 0x0

    .line 347
    .local v0, "bindingEntries":[Ljava/lang/String;
    invoke-virtual {p1}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    move-result v1

    packed-switch v1, :pswitch_data_30

    goto :goto_18

    .line 355
    :pswitch_9
    invoke-static {}, Lcom/winlator/inputcontrols/Binding;->gamepadBindingLabels()[Ljava/lang/String;

    move-result-object v0

    goto :goto_18

    .line 352
    :pswitch_e
    invoke-static {}, Lcom/winlator/inputcontrols/Binding;->mouseBindingLabels()[Ljava/lang/String;

    move-result-object v0

    .line 353
    goto :goto_18

    .line 349
    :pswitch_13
    invoke-static {}, Lcom/winlator/inputcontrols/Binding;->keyboardBindingLabels()[Ljava/lang/String;

    move-result-object v0

    .line 350
    nop

    .line 359
    :goto_18
    new-instance v1, Landroid/widget/ArrayAdapter;

    const v2, 0x1090009

    invoke-direct {v1, p0, v2, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {p2, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 360
    invoke-virtual {p3, p4}, Lcom/winlator/inputcontrols/ControlElement;->getBindingAt(I)Lcom/winlator/inputcontrols/Binding;

    move-result-object v1

    invoke-virtual {v1}, Lcom/winlator/inputcontrols/Binding;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Lcom/winlator/core/AppUtils;->setSpinnerSelectionFromValue(Landroid/widget/Spinner;Ljava/lang/String;)Z

    .line 361
    return-void

    nop

    :pswitch_data_30
    .packed-switch 0x0
        :pswitch_13
        :pswitch_e
        :pswitch_9
    .end packed-switch
.end method

.method private static synthetic lambda$loadIcons$12(Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/view/View;)V
    .registers 6
    .param p0, "parent"    # Landroid/widget/LinearLayout;
    .param p1, "imageView"    # Landroid/widget/ImageView;
    .param p2, "v"    # Landroid/view/View;

    .line 475
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_12

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setSelected(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 476
    .end local v0    # "i":I
    :cond_12
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setSelected(Z)V

    .line 477
    return-void
.end method

.method private synthetic lambda$onCreate$0(Landroid/graphics/PointF;[ZLandroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 10
    .param p1, "startPoint"    # Landroid/graphics/PointF;
    .param p2, "isActionDown"    # [Z
    .param p3, "v"    # Landroid/view/View;
    .param p4, "event"    # Landroid/view/MotionEvent;

    .line 76
    invoke-virtual {p4}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_42

    goto :goto_40

    .line 83
    :pswitch_a
    aget-boolean v0, p2, v2

    if-eqz v0, :cond_40

    .line 84
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity;->toolbox:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getX()F

    move-result v0

    invoke-virtual {p4}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget v3, p1, Landroid/graphics/PointF;->x:F

    sub-float/2addr v2, v3

    add-float/2addr v0, v2

    .line 85
    .local v0, "newX":F
    iget-object v2, p0, Lcom/winlator/ControlsEditorActivity;->toolbox:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getY()F

    move-result v2

    invoke-virtual {p4}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget v4, p1, Landroid/graphics/PointF;->y:F

    sub-float/2addr v3, v4

    add-float/2addr v2, v3

    .line 86
    .local v2, "newY":F
    invoke-direct {p0, v0, v2}, Lcom/winlator/ControlsEditorActivity;->moveToolbox(FF)V

    .line 87
    .end local v0    # "newX":F
    .end local v2    # "newY":F
    goto :goto_40

    .line 90
    :pswitch_2e
    aput-boolean v2, p2, v2

    goto :goto_40

    .line 78
    :pswitch_31
    invoke-virtual {p4}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p1, Landroid/graphics/PointF;->x:F

    .line 79
    invoke-virtual {p4}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p1, Landroid/graphics/PointF;->y:F

    .line 80
    aput-boolean v1, p2, v2

    .line 81
    nop

    .line 93
    :cond_40
    :goto_40
    return v1

    nop

    :pswitch_data_42
    .packed-switch 0x0
        :pswitch_31
        :pswitch_2e
        :pswitch_a
    .end packed-switch
.end method

.method private synthetic lambda$showControlElementSettings$1(Lcom/winlator/inputcontrols/ControlElement;Landroid/view/View;)V
    .registers 13
    .param p1, "element"    # Lcom/winlator/inputcontrols/ControlElement;
    .param p2, "view"    # Landroid/view/View;

    .line 143
    invoke-virtual {p1}, Lcom/winlator/inputcontrols/ControlElement;->getType()Lcom/winlator/inputcontrols/ControlElement$Type;

    move-result-object v0

    .line 144
    .local v0, "type":Lcom/winlator/inputcontrols/ControlElement$Type;
    const v1, 0x7f090081

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 145
    const v2, 0x7f090047

    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/view/View;->setVisibility(I)V

    .line 146
    const v4, 0x7f09003f

    invoke-virtual {p2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/view/View;->setVisibility(I)V

    .line 147
    const v5, 0x7f09006f

    invoke-virtual {p2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6, v3}, Landroid/view/View;->setVisibility(I)V

    .line 148
    const v6, 0x7f090080

    invoke-virtual {p2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7, v3}, Landroid/view/View;->setVisibility(I)V

    .line 149
    const v7, 0x7f09007b

    invoke-virtual {p2, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v8, v3}, Landroid/view/View;->setVisibility(I)V

    .line 150
    const v8, 0x7f09007f

    invoke-virtual {p2, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v3}, Landroid/view/View;->setVisibility(I)V

    .line 152
    sget-object v3, Lcom/winlator/ControlsEditorActivity$7;->$SwitchMap$com$winlator$inputcontrols$ControlElement$Type:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v9

    aget v3, v3, v9

    const/4 v9, 0x0

    packed-switch v3, :pswitch_data_a2

    goto :goto_9e

    .line 166
    :pswitch_59
    const v1, 0x7f090095

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/winlator/widget/NumberPicker;

    invoke-virtual {p1}, Lcom/winlator/inputcontrols/ControlElement;->getBindingCount()B

    move-result v2

    invoke-virtual {v1, v2}, Lcom/winlator/widget/NumberPicker;->setValue(I)V

    .line 167
    invoke-virtual {p2, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v9}, Landroid/view/View;->setVisibility(I)V

    goto :goto_9e

    .line 163
    :pswitch_71
    invoke-virtual {p2, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v9}, Landroid/view/View;->setVisibility(I)V

    .line 164
    goto :goto_9e

    .line 160
    :pswitch_79
    invoke-virtual {p2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v9}, Landroid/view/View;->setVisibility(I)V

    .line 161
    goto :goto_9e

    .line 154
    :pswitch_81
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v9}, Landroid/view/View;->setVisibility(I)V

    .line 155
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v9}, Landroid/view/View;->setVisibility(I)V

    .line 156
    invoke-virtual {p2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v9}, Landroid/view/View;->setVisibility(I)V

    .line 157
    invoke-virtual {p2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v9}, Landroid/view/View;->setVisibility(I)V

    .line 158
    nop

    .line 171
    :goto_9e
    invoke-direct {p0, p1, p2}, Lcom/winlator/ControlsEditorActivity;->loadBindingSpinners(Lcom/winlator/inputcontrols/ControlElement;Landroid/view/View;)V

    .line 172
    return-void

    :pswitch_data_a2
    .packed-switch 0x1
        :pswitch_81
        :pswitch_79
        :pswitch_71
        :pswitch_59
    .end packed-switch
.end method

.method private synthetic lambda$showControlElementSettings$2(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/RadioGroup;I)V
    .registers 5
    .param p1, "element"    # Lcom/winlator/inputcontrols/ControlElement;
    .param p2, "group"    # Landroid/widget/RadioGroup;
    .param p3, "checkedId"    # I

    .line 182
    const v0, 0x7f09009d

    if-ne p3, v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    int-to-byte v0, v0

    invoke-virtual {p1, v0}, Lcom/winlator/inputcontrols/ControlElement;->setOrientation(B)V

    .line 183
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity;->profile:Lcom/winlator/inputcontrols/ControlsProfile;

    invoke-virtual {v0}, Lcom/winlator/inputcontrols/ControlsProfile;->save()V

    .line 184
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity;->inputControlsView:Lcom/winlator/widget/InputControlsView;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 185
    return-void
.end method

.method private synthetic lambda$showControlElementSettings$3(Lcom/winlator/inputcontrols/ControlElement;Lcom/winlator/widget/NumberPicker;I)V
    .registers 5
    .param p1, "element"    # Lcom/winlator/inputcontrols/ControlElement;
    .param p2, "numberPicker"    # Lcom/winlator/widget/NumberPicker;
    .param p3, "value"    # I

    .line 190
    invoke-virtual {p1, p3}, Lcom/winlator/inputcontrols/ControlElement;->setBindingCount(I)V

    .line 191
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity;->profile:Lcom/winlator/inputcontrols/ControlsProfile;

    invoke-virtual {v0}, Lcom/winlator/inputcontrols/ControlsProfile;->save()V

    .line 192
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity;->inputControlsView:Lcom/winlator/widget/InputControlsView;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 193
    return-void
.end method

.method private synthetic lambda$showControlElementSettings$4(Lcom/winlator/inputcontrols/ControlElement;Landroid/view/View;Lcom/winlator/widget/NumberPicker;I)V
    .registers 6
    .param p1, "element"    # Lcom/winlator/inputcontrols/ControlElement;
    .param p2, "view"    # Landroid/view/View;
    .param p3, "numberPicker"    # Lcom/winlator/widget/NumberPicker;
    .param p4, "value"    # I

    .line 198
    invoke-virtual {p1, p4}, Lcom/winlator/inputcontrols/ControlElement;->setBindingCount(I)V

    .line 199
    invoke-direct {p0, p1, p2}, Lcom/winlator/ControlsEditorActivity;->loadBindingSpinners(Lcom/winlator/inputcontrols/ControlElement;Landroid/view/View;)V

    .line 200
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity;->profile:Lcom/winlator/inputcontrols/ControlsProfile;

    invoke-virtual {v0}, Lcom/winlator/inputcontrols/ControlsProfile;->save()V

    .line 201
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity;->inputControlsView:Lcom/winlator/widget/InputControlsView;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 202
    return-void
.end method

.method private synthetic lambda$showControlElementSettings$5(Lcom/winlator/inputcontrols/ControlElement;Lcom/winlator/widget/SeekBar;F)V
    .registers 5
    .param p1, "element"    # Lcom/winlator/inputcontrols/ControlElement;
    .param p2, "seekBar"    # Lcom/winlator/widget/SeekBar;
    .param p3, "value"    # F

    .line 206
    const/high16 v0, 0x42c80000    # 100.0f

    div-float v0, p3, v0

    invoke-virtual {p1, v0}, Lcom/winlator/inputcontrols/ControlElement;->setScale(F)V

    .line 207
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity;->profile:Lcom/winlator/inputcontrols/ControlsProfile;

    invoke-virtual {v0}, Lcom/winlator/inputcontrols/ControlsProfile;->save()V

    .line 208
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity;->inputControlsView:Lcom/winlator/widget/InputControlsView;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 209
    return-void
.end method

.method private synthetic lambda$showControlElementSettings$6(Lcom/winlator/inputcontrols/ControlElement;Lcom/winlator/widget/SeekBar;F)V
    .registers 5
    .param p1, "element"    # Lcom/winlator/inputcontrols/ControlElement;
    .param p2, "seekBar"    # Lcom/winlator/widget/SeekBar;
    .param p3, "value"    # F

    .line 214
    const/high16 v0, 0x42c80000    # 100.0f

    div-float v0, p3, v0

    invoke-virtual {p1, v0}, Lcom/winlator/inputcontrols/ControlElement;->setOpacity(F)V

    .line 215
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity;->profile:Lcom/winlator/inputcontrols/ControlsProfile;

    invoke-virtual {v0}, Lcom/winlator/inputcontrols/ControlsProfile;->save()V

    .line 216
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity;->inputControlsView:Lcom/winlator/widget/InputControlsView;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 217
    return-void
.end method

.method private synthetic lambda$showControlElementSettings$7(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/CompoundButton;Z)V
    .registers 5
    .param p1, "element"    # Lcom/winlator/inputcontrols/ControlElement;
    .param p2, "buttonView"    # Landroid/widget/CompoundButton;
    .param p3, "isChecked"    # Z

    .line 223
    invoke-virtual {p1, p3}, Lcom/winlator/inputcontrols/ControlElement;->setToggleSwitch(Z)V

    .line 224
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity;->profile:Lcom/winlator/inputcontrols/ControlsProfile;

    invoke-virtual {v0}, Lcom/winlator/inputcontrols/ControlsProfile;->save()V

    .line 225
    return-void
.end method

.method private synthetic lambda$showControlElementSettings$8(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/CompoundButton;Z)V
    .registers 5
    .param p1, "element"    # Lcom/winlator/inputcontrols/ControlElement;
    .param p2, "buttonView"    # Landroid/widget/CompoundButton;
    .param p3, "isChecked"    # Z

    .line 230
    invoke-virtual {p1, p3}, Lcom/winlator/inputcontrols/ControlElement;->setMouseMoveMode(Z)V

    .line 231
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity;->profile:Lcom/winlator/inputcontrols/ControlsProfile;

    invoke-virtual {v0}, Lcom/winlator/inputcontrols/ControlsProfile;->save()V

    .line 232
    return-void
.end method

.method private synthetic lambda$showControlElementSettings$9(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/LinearLayout;Landroid/widget/EditText;)V
    .registers 8
    .param p1, "element"    # Lcom/winlator/inputcontrols/ControlElement;
    .param p2, "llIconList"    # Landroid/widget/LinearLayout;
    .param p3, "etCustomText"    # Landroid/widget/EditText;

    .line 243
    const/4 v0, 0x0

    .line 244
    .local v0, "iconId":B
    invoke-virtual {p1}, Lcom/winlator/inputcontrols/ControlElement;->getType()Lcom/winlator/inputcontrols/ControlElement$Type;

    move-result-object v1

    sget-object v2, Lcom/winlator/inputcontrols/ControlElement$Type;->BUTTON:Lcom/winlator/inputcontrols/ControlElement$Type;

    if-ne v1, v2, :cond_38

    .line 245
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_29

    .line 246
    invoke-virtual {p2, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 247
    .local v2, "child":Landroid/view/View;
    invoke-virtual {v2}, Landroid/view/View;->isSelected()Z

    move-result v3

    if-eqz v3, :cond_25

    .line 248
    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Byte;

    invoke-virtual {v3}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    .line 249
    goto :goto_29

    .line 247
    :cond_25
    nop

    .line 245
    .end local v2    # "child":Landroid/view/View;
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 253
    .end local v1    # "i":I
    :cond_29
    :goto_29
    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 254
    .local v1, "text":Ljava/lang/String;
    invoke-virtual {p1, v1}, Lcom/winlator/inputcontrols/ControlElement;->setText(Ljava/lang/String;)V

    .line 257
    .end local v1    # "text":Ljava/lang/String;
    :cond_38
    invoke-virtual {p1, v0}, Lcom/winlator/inputcontrols/ControlElement;->setIconId(I)V

    .line 258
    iget-object v1, p0, Lcom/winlator/ControlsEditorActivity;->profile:Lcom/winlator/inputcontrols/ControlsProfile;

    invoke-virtual {v1}, Lcom/winlator/inputcontrols/ControlsProfile;->save()V

    .line 259
    iget-object v1, p0, Lcom/winlator/ControlsEditorActivity;->inputControlsView:Lcom/winlator/widget/InputControlsView;

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    .line 260
    return-void
.end method

.method private loadBindingSpinner(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/LinearLayout;II)V
    .registers 23
    .param p1, "element"    # Lcom/winlator/inputcontrols/ControlElement;
    .param p2, "container"    # Landroid/widget/LinearLayout;
    .param p3, "index"    # I
    .param p4, "titleResId"    # I

    .line 323
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move/from16 v9, p3

    move/from16 v10, p4

    invoke-static/range {p0 .. p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0022

    const/4 v11, 0x0

    invoke-virtual {v0, v1, v8, v11}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v12

    .line 325
    .local v12, "view":Landroid/view/View;
    const v0, 0x7f090088

    invoke-virtual {v12, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Landroid/widget/LinearLayout;

    .line 326
    .local v13, "titleBar":Landroid/widget/LinearLayout;
    if-lez v10, :cond_32

    .line 327
    invoke-virtual {v13, v11}, Landroid/view/View;->setVisibility(I)V

    .line 328
    const v0, 0x7f0900f4

    invoke-virtual {v12, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setText(I)V

    goto :goto_37

    .line 330
    :cond_32
    const/16 v0, 0x8

    invoke-virtual {v13, v0}, Landroid/view/View;->setVisibility(I)V

    .line 332
    :goto_37
    const v0, 0x7f0900b1

    invoke-virtual {v12, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Landroid/widget/Spinner;

    .line 333
    .local v14, "sBindingType":Landroid/widget/Spinner;
    const v0, 0x7f0900b0

    invoke-virtual {v12, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Landroid/widget/Spinner;

    .line 335
    .local v15, "sBinding":Landroid/widget/Spinner;
    invoke-virtual/range {p1 .. p1}, Lcom/winlator/inputcontrols/ControlElement;->getType()Lcom/winlator/inputcontrols/ControlElement$Type;

    move-result-object v5

    .line 336
    .local v5, "type":Lcom/winlator/inputcontrols/ControlElement$Type;
    sget-object v0, Lcom/winlator/inputcontrols/ControlElement$Type;->BUTTON:Lcom/winlator/inputcontrols/ControlElement$Type;

    if-eq v5, v0, :cond_57

    sget-object v0, Lcom/winlator/inputcontrols/ControlElement$Type;->RADIAL_MENU:Lcom/winlator/inputcontrols/ControlElement$Type;

    if-ne v5, v0, :cond_6b

    .line 337
    :cond_57
    const v0, 0x7f090004

    invoke-virtual {v12, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    .line 338
    .local v0, "addButton":Landroid/widget/ImageButton;
    invoke-virtual {v0, v11}, Landroid/view/View;->setVisibility(I)V

    .line 339
    new-instance v1, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1, v6, v8, v7}, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda11;-><init>(Lcom/winlator/ControlsEditorActivity;Landroid/widget/LinearLayout;Lcom/winlator/inputcontrols/ControlElement;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 345
    .end local v0    # "addButton":Landroid/widget/ImageButton;
    :cond_6b
    new-instance v16, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda12;

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    move-object v2, v14

    move-object v3, v15

    move-object/from16 v4, p1

    move-object/from16 v17, v5

    .end local v5    # "type":Lcom/winlator/inputcontrols/ControlElement$Type;
    .local v17, "type":Lcom/winlator/inputcontrols/ControlElement$Type;
    move/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda12;-><init>(Lcom/winlator/ControlsEditorActivity;Landroid/widget/Spinner;Landroid/widget/Spinner;Lcom/winlator/inputcontrols/ControlElement;I)V

    .line 363
    .local v0, "update":Ljava/lang/Runnable;
    new-instance v1, Lcom/winlator/ControlsEditorActivity$3;

    invoke-direct {v1, v6, v0}, Lcom/winlator/ControlsEditorActivity$3;-><init>(Lcom/winlator/ControlsEditorActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v14, v1}, Landroid/widget/AdapterView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 373
    invoke-virtual {v7, v9}, Lcom/winlator/inputcontrols/ControlElement;->getBindingAt(I)Lcom/winlator/inputcontrols/Binding;

    move-result-object v1

    .line 374
    .local v1, "selectedBinding":Lcom/winlator/inputcontrols/Binding;
    invoke-virtual {v1}, Lcom/winlator/inputcontrols/Binding;->isKeyboard()Z

    move-result v2

    if-eqz v2, :cond_92

    .line 375
    invoke-virtual {v14, v11, v11}, Landroid/widget/AbsSpinner;->setSelection(IZ)V

    goto :goto_a7

    .line 377
    :cond_92
    invoke-virtual {v1}, Lcom/winlator/inputcontrols/Binding;->isMouse()Z

    move-result v2

    if-eqz v2, :cond_9d

    .line 378
    const/4 v2, 0x1

    invoke-virtual {v14, v2, v11}, Landroid/widget/AbsSpinner;->setSelection(IZ)V

    goto :goto_a7

    .line 380
    :cond_9d
    invoke-virtual {v1}, Lcom/winlator/inputcontrols/Binding;->isGamepad()Z

    move-result v2

    if-eqz v2, :cond_a7

    .line 381
    const/4 v2, 0x2

    invoke-virtual {v14, v2, v11}, Landroid/widget/AbsSpinner;->setSelection(IZ)V

    .line 384
    :cond_a7
    :goto_a7
    new-instance v2, Lcom/winlator/ControlsEditorActivity$4;

    invoke-direct {v2, v6, v14, v7, v9}, Lcom/winlator/ControlsEditorActivity$4;-><init>(Lcom/winlator/ControlsEditorActivity;Landroid/widget/Spinner;Lcom/winlator/inputcontrols/ControlElement;I)V

    invoke-virtual {v15, v2}, Landroid/widget/AdapterView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 411
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 412
    invoke-virtual {v8, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 413
    return-void
.end method

.method private loadBindingSpinners(Lcom/winlator/inputcontrols/ControlElement;Landroid/view/View;)V
    .registers 11
    .param p1, "element"    # Lcom/winlator/inputcontrols/ControlElement;
    .param p2, "view"    # Landroid/view/View;

    .line 299
    const v0, 0x7f090069

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 300
    .local v0, "container":Landroid/widget/LinearLayout;
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 302
    invoke-virtual {p1}, Lcom/winlator/inputcontrols/ControlElement;->getType()Lcom/winlator/inputcontrols/ControlElement$Type;

    move-result-object v1

    .line 303
    .local v1, "type":Lcom/winlator/inputcontrols/ControlElement$Type;
    sget-object v2, Lcom/winlator/inputcontrols/ControlElement$Type;->BUTTON:Lcom/winlator/inputcontrols/ControlElement$Type;

    const/4 v3, 0x0

    if-ne v1, v2, :cond_3f

    .line 304
    invoke-virtual {p1}, Lcom/winlator/inputcontrols/ControlElement;->getFirstBindingIndex()B

    move-result v2

    .line 305
    .local v2, "first":B
    const/4 v4, 0x0

    .local v4, "i":B
    const/4 v5, 0x0

    .local v5, "count":B
    :goto_1b
    invoke-virtual {p1}, Lcom/winlator/inputcontrols/ControlElement;->getBindingCount()B

    move-result v6

    if-ge v4, v6, :cond_3d

    .line 306
    if-le v4, v2, :cond_2b

    invoke-virtual {p1, v4}, Lcom/winlator/inputcontrols/ControlElement;->getBindingAt(I)Lcom/winlator/inputcontrols/Binding;

    move-result-object v6

    sget-object v7, Lcom/winlator/inputcontrols/Binding;->NONE:Lcom/winlator/inputcontrols/Binding;

    if-eq v6, v7, :cond_39

    .line 307
    :cond_2b
    add-int/lit8 v6, v5, 0x1

    int-to-byte v6, v6

    .end local v5    # "count":B
    .local v6, "count":B
    if-nez v5, :cond_34

    const v5, 0x7f10002c

    goto :goto_35

    :cond_34
    move v5, v3

    :goto_35
    invoke-direct {p0, p1, v0, v4, v5}, Lcom/winlator/ControlsEditorActivity;->loadBindingSpinner(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/LinearLayout;II)V

    move v5, v6

    .line 305
    .end local v6    # "count":B
    .restart local v5    # "count":B
    :cond_39
    add-int/lit8 v6, v4, 0x1

    int-to-byte v4, v6

    goto :goto_1b

    :cond_3d
    nop

    .line 310
    .end local v2    # "first":B
    .end local v4    # "i":B
    .end local v5    # "count":B
    goto :goto_79

    .line 311
    :cond_3f
    sget-object v2, Lcom/winlator/inputcontrols/ControlElement$Type;->D_PAD:Lcom/winlator/inputcontrols/ControlElement$Type;

    if-eq v1, v2, :cond_4b

    sget-object v2, Lcom/winlator/inputcontrols/ControlElement$Type;->STICK:Lcom/winlator/inputcontrols/ControlElement$Type;

    if-eq v1, v2, :cond_4b

    sget-object v2, Lcom/winlator/inputcontrols/ControlElement$Type;->TRACKPAD:Lcom/winlator/inputcontrols/ControlElement$Type;

    if-ne v1, v2, :cond_4c

    :cond_4b
    goto :goto_5e

    .line 317
    :cond_4c
    sget-object v2, Lcom/winlator/inputcontrols/ControlElement$Type;->RADIAL_MENU:Lcom/winlator/inputcontrols/ControlElement$Type;

    if-ne v1, v2, :cond_79

    .line 318
    const/4 v2, 0x0

    .local v2, "i":B
    :goto_51
    invoke-virtual {p1}, Lcom/winlator/inputcontrols/ControlElement;->getBindingCount()B

    move-result v4

    if-ge v2, v4, :cond_79

    invoke-direct {p0, p1, v0, v2, v3}, Lcom/winlator/ControlsEditorActivity;->loadBindingSpinner(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/LinearLayout;II)V

    add-int/lit8 v4, v2, 0x1

    int-to-byte v2, v4

    goto :goto_51

    .line 312
    .end local v2    # "i":B
    :goto_5e
    const v2, 0x7f100030

    invoke-direct {p0, p1, v0, v3, v2}, Lcom/winlator/ControlsEditorActivity;->loadBindingSpinner(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/LinearLayout;II)V

    .line 313
    const v2, 0x7f10002f

    const/4 v3, 0x1

    invoke-direct {p0, p1, v0, v3, v2}, Lcom/winlator/ControlsEditorActivity;->loadBindingSpinner(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/LinearLayout;II)V

    .line 314
    const/4 v2, 0x2

    const v3, 0x7f10002d

    invoke-direct {p0, p1, v0, v2, v3}, Lcom/winlator/ControlsEditorActivity;->loadBindingSpinner(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/LinearLayout;II)V

    .line 315
    const/4 v2, 0x3

    const v3, 0x7f10002e

    invoke-direct {p0, p1, v0, v2, v3}, Lcom/winlator/ControlsEditorActivity;->loadBindingSpinner(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/LinearLayout;II)V

    .line 320
    :cond_79
    :goto_79
    return-void
.end method

.method private loadIcons(Landroid/widget/LinearLayout;B)V
    .registers 20
    .param p1, "parent"    # Landroid/widget/LinearLayout;
    .param p2, "selectedId"    # B

    .line 449
    move-object/from16 v1, p1

    const-string v2, "inputcontrols/icons/"

    const/4 v3, 0x0

    new-array v4, v3, [B

    .line 451
    .local v4, "iconIds":[B
    :try_start_7
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 452
    .local v0, "filenames":[Ljava/lang/String;
    array-length v5, v0

    new-array v5, v5, [B

    move-object v4, v5

    .line 453
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_14
    array-length v6, v0

    if-ge v5, v6, :cond_28

    .line 454
    aget-object v6, v0, v5

    invoke-static {v6}, Lcom/winlator/core/FileUtils;->getBasename(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Byte;->parseByte(Ljava/lang/String;)B

    move-result v6

    aput-byte v6, v4, v5
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_23} :catch_26

    .line 453
    add-int/lit8 v5, v5, 0x1

    goto :goto_14

    .line 457
    .end local v0    # "filenames":[Ljava/lang/String;
    .end local v5    # "i":I
    :catch_26
    move-exception v0

    goto :goto_29

    .line 453
    .restart local v0    # "filenames":[Ljava/lang/String;
    .restart local v5    # "i":I
    :cond_28
    nop

    .line 457
    .end local v0    # "filenames":[Ljava/lang/String;
    .end local v5    # "i":I
    :goto_29
    nop

    .line 459
    invoke-static {v4}, Ljava/util/Arrays;->sort([B)V

    .line 461
    const/high16 v0, 0x42200000    # 40.0f

    invoke-static {v0}, Lcom/winlator/core/UnitUtils;->dpToPx(F)F

    move-result v0

    float-to-int v5, v0

    .line 462
    .local v5, "size":I
    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {v0}, Lcom/winlator/core/UnitUtils;->dpToPx(F)F

    move-result v0

    float-to-int v6, v0

    .line 463
    .local v6, "margin":I
    const/high16 v0, 0x40800000    # 4.0f

    invoke-static {v0}, Lcom/winlator/core/UnitUtils;->dpToPx(F)F

    move-result v0

    float-to-int v7, v0

    .line 464
    .local v7, "padding":I
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v8, v0

    .line 465
    .local v8, "params":Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual {v8, v6, v3, v6, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 467
    array-length v9, v4

    move v10, v3

    :goto_4d
    if-ge v10, v9, :cond_d1

    aget-byte v11, v4, v10

    .line 468
    .local v11, "id":B
    new-instance v0, Landroid/widget/ImageView;

    move-object/from16 v12, p0

    invoke-direct {v0, v12}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    move-object v13, v0

    .line 469
    .local v13, "imageView":Landroid/widget/ImageView;
    invoke-virtual {v13, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 470
    invoke-virtual {v13, v7, v7, v7, v7}, Landroid/view/View;->setPadding(IIII)V

    .line 471
    const v0, 0x7f08009a

    invoke-virtual {v13, v0}, Landroid/view/View;->setBackgroundResource(I)V

    .line 472
    invoke-static {v11}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 473
    move/from16 v14, p2

    if-ne v11, v14, :cond_72

    const/4 v0, 0x1

    goto :goto_73

    :cond_72
    move v0, v3

    :goto_73
    invoke-virtual {v13, v0}, Landroid/widget/ImageView;->setSelected(Z)V

    .line 474
    new-instance v0, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda10;

    invoke-direct {v0, v1, v13}, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda10;-><init>(Landroid/widget/LinearLayout;Landroid/widget/ImageView;)V

    invoke-virtual {v13, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 479
    :try_start_7e
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ".png"

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_9a
    .catch Ljava/io/IOException; {:try_start_7e .. :try_end_9a} :catch_a8

    move-object v3, v0

    .line 480
    .local v3, "is":Ljava/io/InputStream;
    :try_start_9b
    invoke-static {v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_a2
    .catchall {:try_start_9b .. :try_end_a2} :catchall_af

    .line 481
    if-eqz v3, :cond_ac

    :try_start_a4
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_a7
    .catch Ljava/io/IOException; {:try_start_a4 .. :try_end_a7} :catch_a8

    goto :goto_ac

    .line 482
    .end local v3    # "is":Ljava/io/InputStream;
    :catch_a8
    move-exception v0

    move-object/from16 v16, v2

    goto :goto_c7

    :cond_ac
    :goto_ac
    move-object/from16 v16, v2

    goto :goto_c7

    .line 479
    .restart local v3    # "is":Ljava/io/InputStream;
    :catchall_af
    move-exception v0

    move-object v15, v0

    if-eqz v3, :cond_c3

    :try_start_b3
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_b6
    .catchall {:try_start_b3 .. :try_end_b6} :catchall_b9

    move-object/from16 v16, v2

    goto :goto_c5

    :catchall_b9
    move-exception v0

    move-object/from16 v16, v2

    move-object v2, v0

    :try_start_bd
    invoke-virtual {v15, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_c5

    .line 482
    .end local v3    # "is":Ljava/io/InputStream;
    :catch_c1
    move-exception v0

    goto :goto_c7

    .line 479
    .restart local v3    # "is":Ljava/io/InputStream;
    :cond_c3
    move-object/from16 v16, v2

    :goto_c5
    nop

    .end local v4    # "iconIds":[B
    .end local v5    # "size":I
    .end local v6    # "margin":I
    .end local v7    # "padding":I
    .end local v8    # "params":Landroid/widget/LinearLayout$LayoutParams;
    .end local v11    # "id":B
    .end local v13    # "imageView":Landroid/widget/ImageView;
    .end local p1    # "parent":Landroid/widget/LinearLayout;
    .end local p2    # "selectedId":B
    throw v15
    :try_end_c7
    .catch Ljava/io/IOException; {:try_start_bd .. :try_end_c7} :catch_c1

    .line 484
    .end local v3    # "is":Ljava/io/InputStream;
    .restart local v4    # "iconIds":[B
    .restart local v5    # "size":I
    .restart local v6    # "margin":I
    .restart local v7    # "padding":I
    .restart local v8    # "params":Landroid/widget/LinearLayout$LayoutParams;
    .restart local v11    # "id":B
    .restart local v13    # "imageView":Landroid/widget/ImageView;
    .restart local p1    # "parent":Landroid/widget/LinearLayout;
    .restart local p2    # "selectedId":B
    :goto_c7
    invoke-virtual {v1, v13}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 467
    .end local v11    # "id":B
    .end local v13    # "imageView":Landroid/widget/ImageView;
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v2, v16

    const/4 v3, 0x0

    goto/16 :goto_4d

    .line 486
    :cond_d1
    move-object/from16 v12, p0

    move/from16 v14, p2

    return-void
.end method

.method private loadNoteSpinner(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/Spinner;)V
    .registers 6
    .param p1, "element"    # Lcom/winlator/inputcontrols/ControlElement;
    .param p2, "spinner"    # Landroid/widget/Spinner;

    .line 432
    invoke-static {}, Lcom/winlator/winhandler/MIDIHandler;->getNotes()[Ljava/lang/String;

    move-result-object v0

    .line 433
    .local v0, "notes":[Ljava/lang/String;
    new-instance v1, Landroid/widget/ArrayAdapter;

    const v2, 0x1090009

    invoke-direct {v1, p0, v2, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {p2, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 434
    invoke-virtual {p1}, Lcom/winlator/inputcontrols/ControlElement;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Lcom/winlator/core/AppUtils;->setSpinnerSelectionFromValue(Landroid/widget/Spinner;Ljava/lang/String;)Z

    .line 435
    new-instance v1, Lcom/winlator/ControlsEditorActivity$6;

    invoke-direct {v1, p0, p1, v0}, Lcom/winlator/ControlsEditorActivity$6;-><init>(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;[Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Landroid/widget/AdapterView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 446
    return-void
.end method

.method private loadRangeSpinner(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/Spinner;)V
    .registers 6
    .param p1, "element"    # Lcom/winlator/inputcontrols/ControlElement;
    .param p2, "spinner"    # Landroid/widget/Spinner;

    .line 416
    new-instance v0, Landroid/widget/ArrayAdapter;

    const v1, 0x1090009

    invoke-static {}, Lcom/winlator/inputcontrols/ControlElement$Range;->names()[Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, p0, v1, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {p2, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 417
    invoke-virtual {p1}, Lcom/winlator/inputcontrols/ControlElement;->getRange()Lcom/winlator/inputcontrols/ControlElement$Range;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/widget/AbsSpinner;->setSelection(IZ)V

    .line 418
    new-instance v0, Lcom/winlator/ControlsEditorActivity$5;

    invoke-direct {v0, p0, p1}, Lcom/winlator/ControlsEditorActivity$5;-><init>(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;)V

    invoke-virtual {p2, v0}, Landroid/widget/AdapterView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 429
    return-void
.end method

.method private loadShapeSpinner(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/Spinner;)V
    .registers 6
    .param p1, "element"    # Lcom/winlator/inputcontrols/ControlElement;
    .param p2, "spinner"    # Landroid/widget/Spinner;

    .line 283
    new-instance v0, Landroid/widget/ArrayAdapter;

    const v1, 0x1090009

    invoke-static {}, Lcom/winlator/inputcontrols/ControlElement$Shape;->names()[Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, p0, v1, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {p2, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 284
    invoke-virtual {p1}, Lcom/winlator/inputcontrols/ControlElement;->getShape()Lcom/winlator/inputcontrols/ControlElement$Shape;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/widget/AbsSpinner;->setSelection(IZ)V

    .line 285
    new-instance v0, Lcom/winlator/ControlsEditorActivity$2;

    invoke-direct {v0, p0, p1}, Lcom/winlator/ControlsEditorActivity$2;-><init>(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;)V

    invoke-virtual {p2, v0}, Landroid/widget/AdapterView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 296
    return-void
.end method

.method private loadTypeSpinner(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/Spinner;Ljava/lang/Runnable;)V
    .registers 7
    .param p1, "element"    # Lcom/winlator/inputcontrols/ControlElement;
    .param p2, "spinner"    # Landroid/widget/Spinner;
    .param p3, "callback"    # Ljava/lang/Runnable;

    .line 264
    new-instance v0, Landroid/widget/ArrayAdapter;

    const v1, 0x1090009

    invoke-static {}, Lcom/winlator/inputcontrols/ControlElement$Type;->names()[Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, p0, v1, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {p2, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 265
    invoke-virtual {p1}, Lcom/winlator/inputcontrols/ControlElement;->getType()Lcom/winlator/inputcontrols/ControlElement$Type;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/widget/AbsSpinner;->setSelection(IZ)V

    .line 266
    new-instance v0, Lcom/winlator/ControlsEditorActivity$1;

    invoke-direct {v0, p0, p1, p3}, Lcom/winlator/ControlsEditorActivity$1;-><init>(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;Ljava/lang/Runnable;)V

    invoke-virtual {p2, v0}, Landroid/widget/AdapterView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 280
    return-void
.end method

.method private moveToolbox(FF)V
    .registers 11
    .param p1, "x"    # F
    .param p2, "y"    # F

    .line 103
    const/high16 v0, 0x41000000    # 8.0f

    invoke-static {v0}, Lcom/winlator/core/UnitUtils;->dpToPx(F)F

    move-result v0

    float-to-int v0, v0

    .line 104
    .local v0, "padding":I
    iget-object v1, p0, Lcom/winlator/ControlsEditorActivity;->toolbox:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 105
    .local v1, "parent":Landroid/view/ViewGroup;
    iget-object v2, p0, Lcom/winlator/ControlsEditorActivity;->toolbox:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    .line 106
    .local v2, "width":I
    iget-object v3, p0, Lcom/winlator/ControlsEditorActivity;->toolbox:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    .line 107
    .local v3, "height":I
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v4

    .line 108
    .local v4, "parentWidth":I
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v5

    .line 109
    .local v5, "parentHeight":I
    int-to-float v6, v0

    sub-int v7, v4, v0

    sub-int/2addr v7, v2

    int-to-float v7, v7

    invoke-static {p1, v6, v7}, Lcom/winlator/math/Mathf;->clamp(FFF)F

    move-result p1

    .line 110
    int-to-float v6, v0

    sub-int v7, v5, v0

    sub-int/2addr v7, v3

    int-to-float v7, v7

    invoke-static {p2, v6, v7}, Lcom/winlator/math/Mathf;->clamp(FFF)F

    move-result p2

    .line 111
    iget-object v6, p0, Lcom/winlator/ControlsEditorActivity;->toolbox:Landroid/view/View;

    invoke-virtual {v6, p1}, Landroid/view/View;->setX(F)V

    .line 112
    iget-object v6, p0, Lcom/winlator/ControlsEditorActivity;->toolbox:Landroid/view/View;

    invoke-virtual {v6, p2}, Landroid/view/View;->setY(F)V

    .line 113
    return-void
.end method

.method private showControlElementSettings(Landroid/view/View;)V
    .registers 16
    .param p1, "anchorView"    # Landroid/view/View;

    .line 139
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity;->inputControlsView:Lcom/winlator/widget/InputControlsView;

    invoke-virtual {v0}, Lcom/winlator/widget/InputControlsView;->getSelectedElement()Lcom/winlator/inputcontrols/ControlElement;

    move-result-object v0

    .line 140
    .local v0, "element":Lcom/winlator/inputcontrols/ControlElement;
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0c002a

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 142
    .local v1, "view":Landroid/view/View;
    new-instance v2, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0, v1}, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda1;-><init>(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;Landroid/view/View;)V

    .line 174
    .local v2, "updateLayout":Ljava/lang/Runnable;
    const v3, 0x7f0900d9

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Spinner;

    invoke-direct {p0, v0, v3, v2}, Lcom/winlator/ControlsEditorActivity;->loadTypeSpinner(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/Spinner;Ljava/lang/Runnable;)V

    .line 175
    const v3, 0x7f0900d4

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Spinner;

    invoke-direct {p0, v0, v3}, Lcom/winlator/ControlsEditorActivity;->loadShapeSpinner(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/Spinner;)V

    .line 176
    const v3, 0x7f0900d0

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Spinner;

    invoke-direct {p0, v0, v3}, Lcom/winlator/ControlsEditorActivity;->loadRangeSpinner(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/Spinner;)V

    .line 177
    const v3, 0x7f0900cb

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Spinner;

    invoke-direct {p0, v0, v3}, Lcom/winlator/ControlsEditorActivity;->loadNoteSpinner(Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/Spinner;)V

    .line 179
    const v3, 0x7f0900a1

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/RadioGroup;

    .line 180
    .local v3, "rgOrientation":Landroid/widget/RadioGroup;
    invoke-virtual {v0}, Lcom/winlator/inputcontrols/ControlElement;->getOrientation()B

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_5b

    const v4, 0x7f09009d

    goto :goto_5e

    :cond_5b
    const v4, 0x7f09009b

    :goto_5e
    invoke-virtual {v3, v4}, Landroid/widget/RadioGroup;->check(I)V

    .line 181
    new-instance v4, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0, v0}, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda2;-><init>(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;)V

    invoke-virtual {v3, v4}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 187
    const v4, 0x7f090096

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/winlator/widget/NumberPicker;

    .line 188
    .local v4, "npColumns":Lcom/winlator/widget/NumberPicker;
    invoke-virtual {v0}, Lcom/winlator/inputcontrols/ControlElement;->getBindingCount()B

    move-result v5

    invoke-virtual {v4, v5}, Lcom/winlator/widget/NumberPicker;->setValue(I)V

    .line 189
    new-instance v5, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda3;

    invoke-direct {v5, p0, v0}, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda3;-><init>(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;)V

    invoke-virtual {v4, v5}, Lcom/winlator/widget/NumberPicker;->setOnValueChangeListener(Lcom/winlator/widget/NumberPicker$OnValueChangeListener;)V

    .line 195
    const v5, 0x7f090095

    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/winlator/widget/NumberPicker;

    .line 196
    .local v5, "npBindings":Lcom/winlator/widget/NumberPicker;
    invoke-virtual {v0}, Lcom/winlator/inputcontrols/ControlElement;->getBindingCount()B

    move-result v6

    invoke-virtual {v5, v6}, Lcom/winlator/widget/NumberPicker;->setValue(I)V

    .line 197
    new-instance v6, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda4;

    invoke-direct {v6, p0, v0, v1}, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda4;-><init>(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;Landroid/view/View;)V

    invoke-virtual {v5, v6}, Lcom/winlator/widget/NumberPicker;->setOnValueChangeListener(Lcom/winlator/widget/NumberPicker$OnValueChangeListener;)V

    .line 204
    const v6, 0x7f0900ae

    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lcom/winlator/widget/SeekBar;

    .line 205
    .local v6, "sbScale":Lcom/winlator/widget/SeekBar;
    new-instance v7, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda5;

    invoke-direct {v7, p0, v0}, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda5;-><init>(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;)V

    invoke-virtual {v6, v7}, Lcom/winlator/widget/SeekBar;->setOnValueChangeListener(Lcom/winlator/widget/SeekBar$OnValueChangeListener;)V

    .line 210
    invoke-virtual {v0}, Lcom/winlator/inputcontrols/ControlElement;->getScale()F

    move-result v7

    const/high16 v8, 0x42c80000    # 100.0f

    mul-float/2addr v7, v8

    invoke-virtual {v6, v7}, Lcom/winlator/widget/SeekBar;->setValue(F)V

    .line 212
    const v7, 0x7f0900ac

    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/winlator/widget/SeekBar;

    .line 213
    .local v7, "sbOpacity":Lcom/winlator/widget/SeekBar;
    new-instance v9, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda6;

    invoke-direct {v9, p0, v0}, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda6;-><init>(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;)V

    invoke-virtual {v7, v9}, Lcom/winlator/widget/SeekBar;->setOnValueChangeListener(Lcom/winlator/widget/SeekBar$OnValueChangeListener;)V

    .line 218
    invoke-virtual {v0}, Lcom/winlator/inputcontrols/ControlElement;->getOpacity()F

    move-result v9

    mul-float/2addr v9, v8

    invoke-virtual {v7, v9}, Lcom/winlator/widget/SeekBar;->setValue(F)V

    .line 220
    const v8, 0x7f090047

    invoke-virtual {v1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/CheckBox;

    .line 221
    .local v8, "cbToggleSwitch":Landroid/widget/CheckBox;
    invoke-virtual {v0}, Lcom/winlator/inputcontrols/ControlElement;->isToggleSwitch()Z

    move-result v9

    invoke-virtual {v8, v9}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 222
    new-instance v9, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda7;

    invoke-direct {v9, p0, v0}, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda7;-><init>(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;)V

    invoke-virtual {v8, v9}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 227
    const v9, 0x7f09003f

    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/CheckBox;

    .line 228
    .local v9, "cbMouseMoveMode":Landroid/widget/CheckBox;
    invoke-virtual {v0}, Lcom/winlator/inputcontrols/ControlElement;->isMouseMoveMode()Z

    move-result v10

    invoke-virtual {v9, v10}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 229
    new-instance v10, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda8;

    invoke-direct {v10, p0, v0}, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda8;-><init>(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;)V

    invoke-virtual {v9, v10}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 234
    const v10, 0x7f090052

    invoke-virtual {v1, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/EditText;

    .line 235
    .local v10, "etCustomText":Landroid/widget/EditText;
    invoke-virtual {v0}, Lcom/winlator/inputcontrols/ControlElement;->getText()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 236
    const v11, 0x7f090078

    invoke-virtual {v1, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/LinearLayout;

    .line 237
    .local v11, "llIconList":Landroid/widget/LinearLayout;
    invoke-virtual {v0}, Lcom/winlator/inputcontrols/ControlElement;->getIconId()B

    move-result v12

    invoke-direct {p0, v11, v12}, Lcom/winlator/ControlsEditorActivity;->loadIcons(Landroid/widget/LinearLayout;B)V

    .line 239
    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    .line 241
    const/16 v12, 0x154

    const/4 v13, 0x0

    invoke-static {p1, v1, v12, v13}, Lcom/winlator/core/AppUtils;->showPopupWindow(Landroid/view/View;Landroid/view/View;II)Landroid/widget/PopupWindow;

    move-result-object v12

    .line 242
    .local v12, "popupWindow":Landroid/widget/PopupWindow;
    new-instance v13, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda9;

    invoke-direct {v13, p0, v0, v11, v10}, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda9;-><init>(Lcom/winlator/ControlsEditorActivity;Lcom/winlator/inputcontrols/ControlElement;Landroid/widget/LinearLayout;Landroid/widget/EditText;)V

    invoke-virtual {v12, v13}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 261
    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .registers 3
    .param p1, "newBase"    # Landroid/content/Context;

    .line 99
    invoke-static {p1}, Lcom/winlator/core/LocaleHelper;->setSystemLocale(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-super {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->attachBaseContext(Landroid/content/Context;)V

    .line 100
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4
    .param p1, "v"    # Landroid/view/View;

    .line 117
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f100130

    sparse-switch v0, :sswitch_data_36

    goto :goto_35

    .line 124
    :sswitch_b
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity;->inputControlsView:Lcom/winlator/widget/InputControlsView;

    invoke-virtual {v0}, Lcom/winlator/widget/InputControlsView;->removeElement()Z

    move-result v0

    if-nez v0, :cond_35

    .line 125
    invoke-static {p0, v1}, Lcom/winlator/core/AppUtils;->showToast(Landroid/content/Context;I)Landroid/widget/Toast;

    goto :goto_35

    .line 129
    :sswitch_17
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity;->inputControlsView:Lcom/winlator/widget/InputControlsView;

    invoke-virtual {v0}, Lcom/winlator/widget/InputControlsView;->getSelectedElement()Lcom/winlator/inputcontrols/ControlElement;

    move-result-object v0

    .line 130
    .local v0, "selectedElement":Lcom/winlator/inputcontrols/ControlElement;
    if-eqz v0, :cond_23

    .line 131
    invoke-direct {p0, p1}, Lcom/winlator/ControlsEditorActivity;->showControlElementSettings(Landroid/view/View;)V

    goto :goto_35

    .line 133
    :cond_23
    invoke-static {p0, v1}, Lcom/winlator/core/AppUtils;->showToast(Landroid/content/Context;I)Landroid/widget/Toast;

    goto :goto_35

    .line 119
    .end local v0    # "selectedElement":Lcom/winlator/inputcontrols/ControlElement;
    :sswitch_27
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity;->inputControlsView:Lcom/winlator/widget/InputControlsView;

    invoke-virtual {v0}, Lcom/winlator/widget/InputControlsView;->addElement()Z

    move-result v0

    if-nez v0, :cond_35

    .line 120
    const v0, 0x7f100133

    invoke-static {p0, v0}, Lcom/winlator/core/AppUtils;->showToast(Landroid/content/Context;I)Landroid/widget/Toast;

    .line 136
    :cond_35
    :goto_35
    return-void

    :sswitch_data_36
    .sparse-switch
        0x7f090007 -> :sswitch_27
        0x7f090015 -> :sswitch_17
        0x7f090027 -> :sswitch_b
    .end sparse-switch
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 7
    .param p1, "bundle"    # Landroid/os/Bundle;

    .line 51
    invoke-static {p0}, Lcom/winlator/core/AppUtils;->setActivityFullscreenTheme(Landroid/app/Activity;)V

    .line 52
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 53
    invoke-static {p0}, Lcom/winlator/core/AppUtils;->hideSystemUI(Landroid/app/Activity;)V

    .line 54
    const v0, 0x7f0c002b

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->setContentView(I)V

    .line 56
    new-instance v0, Lcom/winlator/widget/InputControlsView;

    invoke-direct {v0, p0}, Lcom/winlator/widget/InputControlsView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/winlator/ControlsEditorActivity;->inputControlsView:Lcom/winlator/widget/InputControlsView;

    .line 57
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity;->inputControlsView:Lcom/winlator/widget/InputControlsView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/winlator/widget/InputControlsView;->setEditMode(Z)V

    .line 58
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity;->inputControlsView:Lcom/winlator/widget/InputControlsView;

    const v2, 0x3f19999a    # 0.6f

    invoke-virtual {v0, v2}, Lcom/winlator/widget/InputControlsView;->setOverlayOpacity(F)V

    .line 60
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "profile_id"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    invoke-static {p0, v0}, Lcom/winlator/inputcontrols/ControlsProfile;->getProfileFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/winlator/inputcontrols/InputControlsManager;->loadProfile(Landroid/content/Context;Ljava/io/File;)Lcom/winlator/inputcontrols/ControlsProfile;

    move-result-object v0

    iput-object v0, p0, Lcom/winlator/ControlsEditorActivity;->profile:Lcom/winlator/inputcontrols/ControlsProfile;

    .line 61
    const v0, 0x7f0900f1

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/winlator/ControlsEditorActivity;->profile:Lcom/winlator/inputcontrols/ControlsProfile;

    invoke-virtual {v2}, Lcom/winlator/inputcontrols/ControlsProfile;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 62
    iget-object v0, p0, Lcom/winlator/ControlsEditorActivity;->inputControlsView:Lcom/winlator/widget/InputControlsView;

    iget-object v2, p0, Lcom/winlator/ControlsEditorActivity;->profile:Lcom/winlator/inputcontrols/ControlsProfile;

    invoke-virtual {v0, v2}, Lcom/winlator/widget/InputControlsView;->setProfile(Lcom/winlator/inputcontrols/ControlsProfile;)V

    .line 64
    const v0, 0x7f09005d

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 65
    .local v0, "container":Landroid/widget/FrameLayout;
    iget-object v2, p0, Lcom/winlator/ControlsEditorActivity;->inputControlsView:Lcom/winlator/widget/InputControlsView;

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 67
    const v2, 0x7f090007

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 68
    const v2, 0x7f090027

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 69
    const v2, 0x7f090015

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 71
    const v2, 0x7f0900fc

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lcom/winlator/ControlsEditorActivity;->toolbox:Landroid/view/View;

    .line 73
    new-instance v2, Landroid/graphics/PointF;

    invoke-direct {v2}, Landroid/graphics/PointF;-><init>()V

    .line 74
    .local v2, "startPoint":Landroid/graphics/PointF;
    new-array v1, v1, [Z

    aput-boolean v3, v1, v3

    .line 75
    .local v1, "isActionDown":[Z
    const v3, 0x7f090020

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    new-instance v4, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, v2, v1}, Lcom/winlator/ControlsEditorActivity$$ExternalSyntheticLambda0;-><init>(Lcom/winlator/ControlsEditorActivity;Landroid/graphics/PointF;[Z)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 95
    return-void
.end method
