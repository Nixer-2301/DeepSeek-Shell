.class final Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;
.super Landroid/view/accessibility/AccessibilityNodeProvider;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/SessionAccessibility;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "NodeProvider"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/SessionAccessibility;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/SessionAccessibility;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/view/accessibility/AccessibilityNodeProvider;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private getNodeFromGecko(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 3

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 5
    .line 6
    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->f(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-static {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain(Landroid/view/View;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    iget-object v1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 15
    .line 16
    iget-object v1, v1, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 17
    .line 18
    invoke-virtual {v1, p1, v0}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->getNodeInfo(ILandroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 19
    .line 20
    .line 21
    new-instance p1, Landroid/graphics/Rect;

    .line 22
    .line 23
    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInParent(Landroid/graphics/Rect;)V

    .line 27
    .line 28
    .line 29
    new-instance v1, Landroid/graphics/Matrix;

    .line 30
    .line 31
    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    .line 32
    .line 33
    .line 34
    iget-object p0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 35
    .line 36
    iget-object p0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 37
    .line 38
    invoke-virtual {p0, v1}, Lorg/mozilla/geckoview/GeckoSession;->getClientToScreenMatrix(Landroid/graphics/Matrix;)V

    .line 39
    .line 40
    .line 41
    const/4 p0, 0x2

    .line 42
    new-array p0, p0, [F

    .line 43
    .line 44
    invoke-virtual {v1, p0}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 45
    .line 46
    .line 47
    const/4 v1, 0x0

    .line 48
    aget v1, p0, v1

    .line 49
    .line 50
    float-to-int v1, v1

    .line 51
    const/4 v2, 0x1

    .line 52
    aget p0, p0, v2

    .line 53
    .line 54
    float-to-int p0, p0

    .line 55
    invoke-virtual {p1, v1, p0}, Landroid/graphics/Rect;->offset(II)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInScreen(Landroid/graphics/Rect;)V

    .line 59
    .line 60
    .line 61
    return-object v0
.end method


# virtual methods
.method public createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->b(Lorg/mozilla/geckoview/SessionAccessibility;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->getNodeFromGecko(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const/4 v0, 0x0

    .line 15
    :goto_0
    if-nez v0, :cond_2

    .line 16
    .line 17
    const-string v0, "Failed to retrieve accessible node virtualDescendantId="

    .line 18
    .line 19
    const-string v1, " mAttached="

    .line 20
    .line 21
    invoke-static {p1, v0, v1}, Lyh;->n(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 26
    .line 27
    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->b(Lorg/mozilla/geckoview/SessionAccessibility;)Z

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    const-string v0, "GeckoAccessibility"

    .line 39
    .line 40
    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    .line 42
    .line 43
    iget-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 44
    .line 45
    invoke-static {p1}, Lorg/mozilla/geckoview/SessionAccessibility;->f(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    .line 46
    .line 47
    .line 48
    move-result-object p1

    .line 49
    const/4 v0, -0x1

    .line 50
    invoke-static {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain(Landroid/view/View;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 55
    .line 56
    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->f(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    invoke-virtual {v0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    if-eqz v0, :cond_1

    .line 65
    .line 66
    iget-object p0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 67
    .line 68
    invoke-static {p0}, Lorg/mozilla/geckoview/SessionAccessibility;->f(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    invoke-virtual {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 73
    .line 74
    .line 75
    :cond_1
    const-string p0, "android.webkit.WebView"

    .line 76
    .line 77
    invoke-virtual {p1, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 78
    .line 79
    .line 80
    return-object p1

    .line 81
    :cond_2
    return-object v0
.end method

.method public findFocus(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    if-eq p1, v0, :cond_1

    .line 3
    .line 4
    const/4 v0, 0x2

    .line 5
    if-eq p1, v0, :cond_0

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 9
    .line 10
    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->a(Lorg/mozilla/geckoview/SessionAccessibility;)I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    if-eqz v0, :cond_2

    .line 15
    .line 16
    iget-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 17
    .line 18
    invoke-static {p1}, Lorg/mozilla/geckoview/SessionAccessibility;->a(Lorg/mozilla/geckoview/SessionAccessibility;)I

    .line 19
    .line 20
    .line 21
    move-result p1

    .line 22
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    return-object p0

    .line 27
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 28
    .line 29
    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->d(Lorg/mozilla/geckoview/SessionAccessibility;)I

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    if-eqz v0, :cond_2

    .line 34
    .line 35
    iget-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 36
    .line 37
    invoke-static {p1}, Lorg/mozilla/geckoview/SessionAccessibility;->d(Lorg/mozilla/geckoview/SessionAccessibility;)I

    .line 38
    .line 39
    .line 40
    move-result p1

    .line 41
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    return-object p0

    .line 46
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroid/view/accessibility/AccessibilityNodeProvider;->findFocus(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    return-object p0
.end method

.method public performAction(IILandroid/os/Bundle;)Z
    .locals 10

    .line 1
    const/4 v4, 0x0

    .line 2
    const-string v5, ""

    .line 3
    .line 4
    const-string v6, "ACTION_ARGUMENT_HTML_ELEMENT_STRING"

    .line 5
    .line 6
    const/4 v7, -0x1

    .line 7
    const/4 v8, 0x0

    .line 8
    const/4 v9, 0x1

    .line 9
    sparse-switch p2, :sswitch_data_0

    .line 10
    .line 11
    .line 12
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 13
    .line 14
    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->f(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-virtual {v0, p2, p3}, Landroid/view/View;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    return v0

    .line 23
    :sswitch_0
    if-nez p3, :cond_0

    .line 24
    .line 25
    goto/16 :goto_0

    .line 26
    .line 27
    :cond_0
    const-string v2, "ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE"

    .line 28
    .line 29
    invoke-virtual {p3, v2}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v2

    .line 33
    iget-object v3, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 34
    .line 35
    invoke-static {v3}, Lorg/mozilla/geckoview/SessionAccessibility;->b(Lorg/mozilla/geckoview/SessionAccessibility;)Z

    .line 36
    .line 37
    .line 38
    move-result v3

    .line 39
    if-eqz v3, :cond_8

    .line 40
    .line 41
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 42
    .line 43
    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 44
    .line 45
    invoke-virtual {v0, p1, v2}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->setText(ILjava/lang/String;)V

    .line 46
    .line 47
    .line 48
    return v9

    .line 49
    :sswitch_1
    if-nez p3, :cond_1

    .line 50
    .line 51
    goto/16 :goto_0

    .line 52
    .line 53
    :cond_1
    const-string v2, "ACTION_ARGUMENT_SELECTION_START_INT"

    .line 54
    .line 55
    invoke-virtual {p3, v2}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    .line 56
    .line 57
    .line 58
    move-result v2

    .line 59
    const-string v4, "ACTION_ARGUMENT_SELECTION_END_INT"

    .line 60
    .line 61
    invoke-virtual {p3, v4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    .line 62
    .line 63
    .line 64
    move-result v3

    .line 65
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 66
    .line 67
    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 68
    .line 69
    invoke-virtual {v0, p1, v2, v3}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->setSelection(III)V

    .line 70
    .line 71
    .line 72
    return v9

    .line 73
    :sswitch_2
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 74
    .line 75
    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 76
    .line 77
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->cut(I)V

    .line 78
    .line 79
    .line 80
    return v9

    .line 81
    :sswitch_3
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 82
    .line 83
    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 84
    .line 85
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->paste(I)V

    .line 86
    .line 87
    .line 88
    return v9

    .line 89
    :sswitch_4
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 90
    .line 91
    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 92
    .line 93
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->copy(I)V

    .line 94
    .line 95
    .line 96
    return v9

    .line 97
    :sswitch_5
    if-ne p1, v7, :cond_8

    .line 98
    .line 99
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 100
    .line 101
    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 102
    .line 103
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    invoke-static {}, Lorg/mozilla/geckoview/ScreenLength;->zero()Lorg/mozilla/geckoview/ScreenLength;

    .line 108
    .line 109
    .line 110
    move-result-object v1

    .line 111
    const-wide v2, -0x4016666666666666L    # -0.8

    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    invoke-static {v2, v3}, Lorg/mozilla/geckoview/ScreenLength;->fromVisualViewportHeight(D)Lorg/mozilla/geckoview/ScreenLength;

    .line 117
    .line 118
    .line 119
    move-result-object v2

    .line 120
    invoke-virtual {v0, v1, v2, v9}, Lorg/mozilla/geckoview/PanZoomController;->scrollBy(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V

    .line 121
    .line 122
    .line 123
    return v9

    .line 124
    :sswitch_6
    if-ne p1, v7, :cond_8

    .line 125
    .line 126
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 127
    .line 128
    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 129
    .line 130
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    .line 131
    .line 132
    .line 133
    move-result-object v0

    .line 134
    invoke-static {}, Lorg/mozilla/geckoview/ScreenLength;->zero()Lorg/mozilla/geckoview/ScreenLength;

    .line 135
    .line 136
    .line 137
    move-result-object v1

    .line 138
    const-wide v2, 0x3fe999999999999aL    # 0.8

    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    invoke-static {v2, v3}, Lorg/mozilla/geckoview/ScreenLength;->fromVisualViewportHeight(D)Lorg/mozilla/geckoview/ScreenLength;

    .line 144
    .line 145
    .line 146
    move-result-object v2

    .line 147
    invoke-virtual {v0, v1, v2, v9}, Lorg/mozilla/geckoview/PanZoomController;->scrollBy(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V

    .line 148
    .line 149
    .line 150
    return v9

    .line 151
    :sswitch_7
    iget-object v2, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 152
    .line 153
    invoke-static {v2}, Lorg/mozilla/geckoview/SessionAccessibility;->i(Lorg/mozilla/geckoview/SessionAccessibility;)V

    .line 154
    .line 155
    .line 156
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 157
    .line 158
    if-eqz p3, :cond_2

    .line 159
    .line 160
    invoke-virtual {p3, v6}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object v5

    .line 164
    :cond_2
    invoke-static {v0, p1, v5, v8}, Lorg/mozilla/geckoview/SessionAccessibility;->h(Lorg/mozilla/geckoview/SessionAccessibility;ILjava/lang/String;Z)Z

    .line 165
    .line 166
    .line 167
    move-result v0

    .line 168
    return v0

    .line 169
    :sswitch_8
    iget-object v2, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 170
    .line 171
    invoke-static {v2}, Lorg/mozilla/geckoview/SessionAccessibility;->i(Lorg/mozilla/geckoview/SessionAccessibility;)V

    .line 172
    .line 173
    .line 174
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 175
    .line 176
    if-eqz p3, :cond_3

    .line 177
    .line 178
    invoke-virtual {p3, v6}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 179
    .line 180
    .line 181
    move-result-object v5

    .line 182
    :cond_3
    invoke-static {v0, p1, v5, v9}, Lorg/mozilla/geckoview/SessionAccessibility;->h(Lorg/mozilla/geckoview/SessionAccessibility;ILjava/lang/String;Z)Z

    .line 183
    .line 184
    .line 185
    move-result v0

    .line 186
    return v0

    .line 187
    :sswitch_9
    if-nez p3, :cond_4

    .line 188
    .line 189
    :goto_0
    return v8

    .line 190
    :cond_4
    const-string v4, "ACTION_ARGUMENT_MOVEMENT_GRANULARITY_INT"

    .line 191
    .line 192
    invoke-virtual {p3, v4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    .line 193
    .line 194
    .line 195
    move-result v4

    .line 196
    const v5, -0x10642ac0

    .line 197
    .line 198
    .line 199
    if-gt v4, v5, :cond_5

    .line 200
    .line 201
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 202
    .line 203
    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 204
    .line 205
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->click(I)V

    .line 206
    .line 207
    .line 208
    return v9

    .line 209
    :cond_5
    if-lez v4, :cond_8

    .line 210
    .line 211
    const-string v5, "ACTION_ARGUMENT_EXTEND_SELECTION_BOOLEAN"

    .line 212
    .line 213
    invoke-virtual {p3, v5}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    .line 214
    .line 215
    .line 216
    move-result v6

    .line 217
    const/16 v3, 0x100

    .line 218
    .line 219
    if-ne p2, v3, :cond_6

    .line 220
    .line 221
    move v5, v9

    .line 222
    goto :goto_1

    .line 223
    :cond_6
    move v5, v8

    .line 224
    :goto_1
    iget-object v2, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 225
    .line 226
    iget-object v3, v2, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 227
    .line 228
    invoke-static {v2}, Lorg/mozilla/geckoview/SessionAccessibility;->e(Lorg/mozilla/geckoview/SessionAccessibility;)I

    .line 229
    .line 230
    .line 231
    move-result v2

    .line 232
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 233
    .line 234
    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->c(Lorg/mozilla/geckoview/SessionAccessibility;)I

    .line 235
    .line 236
    .line 237
    move-result v0

    .line 238
    move v1, v4

    .line 239
    move v4, v0

    .line 240
    move-object v0, v3

    .line 241
    move v3, v2

    .line 242
    move v2, v1

    .line 243
    move v1, p1

    .line 244
    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->navigateText(IIIIZZ)Z

    .line 245
    .line 246
    .line 247
    move-result v0

    .line 248
    return v0

    .line 249
    :sswitch_a
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 250
    .line 251
    const/high16 v2, 0x10000

    .line 252
    .line 253
    invoke-virtual {v0, v2, p1, v7, v4}, Lorg/mozilla/geckoview/SessionAccessibility;->sendEvent(IIILorg/mozilla/gecko/util/GeckoBundle;)V

    .line 254
    .line 255
    .line 256
    return v9

    .line 257
    :sswitch_b
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 258
    .line 259
    if-ne p1, v7, :cond_7

    .line 260
    .line 261
    const/16 v7, 0xf

    .line 262
    .line 263
    :cond_7
    const v2, 0x8000

    .line 264
    .line 265
    .line 266
    invoke-virtual {v0, v2, p1, v7, v4}, Lorg/mozilla/geckoview/SessionAccessibility;->sendEvent(IIILorg/mozilla/gecko/util/GeckoBundle;)V

    .line 267
    .line 268
    .line 269
    :cond_8
    :sswitch_c
    return v9

    .line 270
    :sswitch_d
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 271
    .line 272
    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 273
    .line 274
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->click(I)V

    .line 275
    .line 276
    .line 277
    return v9

    .line 278
    :sswitch_e
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 279
    .line 280
    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 281
    .line 282
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->click(I)V

    .line 283
    .line 284
    .line 285
    return v9

    .line 286
    nop

    .line 287
    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_e
        0x10 -> :sswitch_d
        0x20 -> :sswitch_c
        0x40 -> :sswitch_b
        0x80 -> :sswitch_a
        0x100 -> :sswitch_9
        0x200 -> :sswitch_9
        0x400 -> :sswitch_8
        0x800 -> :sswitch_7
        0x1000 -> :sswitch_6
        0x2000 -> :sswitch_5
        0x4000 -> :sswitch_4
        0x8000 -> :sswitch_3
        0x10000 -> :sswitch_2
        0x20000 -> :sswitch_1
        0x40000 -> :sswitch_d
        0x80000 -> :sswitch_d
        0x200000 -> :sswitch_0
    .end sparse-switch
.end method
