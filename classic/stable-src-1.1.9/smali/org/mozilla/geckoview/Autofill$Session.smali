.class public final Lorg/mozilla/geckoview/Autofill$Session;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autofill;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Session"
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "AutofillSession"


# instance fields
.field private mCurrentIndex:I

.field private mFocusedUuid:Ljava/lang/String;

.field private final mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

.field private mId:Ljava/lang/String;

.field private mIdToNode:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/geckoview/Autofill$Node;",
            ">;"
        }
    .end annotation
.end field

.field private mRoot:Lorg/mozilla/geckoview/Autofill$Node;

.field private mUuidToNodeData:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/Autofill$NodeData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mCurrentIndex:I

    .line 6
    .line 7
    const/4 v0, 0x0

    .line 8
    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mId:Ljava/lang/String;

    .line 9
    .line 10
    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mFocusedUuid:Ljava/lang/String;

    .line 11
    .line 12
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 13
    .line 14
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    invoke-virtual {p1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->clear(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    return-void
.end method


# virtual methods
.method public addNode(Lorg/mozilla/geckoview/Autofill$Node;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mUuidToNodeData:Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    check-cast v0, Lorg/mozilla/geckoview/Autofill$NodeData;

    .line 12
    .line 13
    if-nez v0, :cond_0

    .line 14
    .line 15
    iget v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mCurrentIndex:I

    .line 16
    .line 17
    add-int/lit8 v1, v0, 0x1

    .line 18
    .line 19
    iput v1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mCurrentIndex:I

    .line 20
    .line 21
    new-instance v1, Lorg/mozilla/geckoview/Autofill$NodeData;

    .line 22
    .line 23
    invoke-direct {v1, v0, p1}, Lorg/mozilla/geckoview/Autofill$NodeData;-><init>(ILorg/mozilla/geckoview/Autofill$Node;)V

    .line 24
    .line 25
    .line 26
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mUuidToNodeData:Ljava/util/HashMap;

    .line 27
    .line 28
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-object v0, v1

    .line 36
    goto :goto_0

    .line 37
    :cond_0
    iput-object p1, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->node:Lorg/mozilla/geckoview/Autofill$Node;

    .line 38
    .line 39
    :goto_0
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mIdToNode:Landroid/util/SparseArray;

    .line 40
    .line 41
    iget v0, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->id:I

    .line 42
    .line 43
    invoke-virtual {v1, v0, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getChildren()Ljava/util/Collection;

    .line 47
    .line 48
    .line 49
    move-result-object p1

    .line 50
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 55
    .line 56
    .line 57
    move-result v0

    .line 58
    if-eqz v0, :cond_1

    .line 59
    .line 60
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    check-cast v0, Lorg/mozilla/geckoview/Autofill$Node;

    .line 65
    .line 66
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/Autofill$Session;->addNode(Lorg/mozilla/geckoview/Autofill$Node;)V

    .line 67
    .line 68
    .line 69
    goto :goto_1

    .line 70
    :cond_1
    return-void
.end method

.method public addRoot(Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/Autofill$Node;->addChild(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$Node;

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->addNode(Lorg/mozilla/geckoview/Autofill$Node;)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    iput-object p2, p0, Lorg/mozilla/geckoview/Autofill$NodeData;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 14
    .line 15
    return-void
.end method

.method public autofill(Landroid/util/SparseArray;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Ljava/lang/CharSequence;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->isEmpty()Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    goto/16 :goto_3

    .line 11
    .line 12
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    .line 13
    .line 14
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 15
    .line 16
    .line 17
    const/4 v1, 0x0

    .line 18
    :goto_0
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    if-ge v1, v2, :cond_4

    .line 23
    .line 24
    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->keyAt(I)I

    .line 25
    .line 26
    .line 27
    move-result v2

    .line 28
    invoke-virtual {p0, v2}, Lorg/mozilla/geckoview/Autofill$Session;->getNode(I)Lorg/mozilla/geckoview/Autofill$Node;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    const-string v4, "AutofillSession"

    .line 33
    .line 34
    if-nez v3, :cond_1

    .line 35
    .line 36
    new-instance v3, Ljava/lang/StringBuilder;

    .line 37
    .line 38
    const-string v5, "Could not find node id="

    .line 39
    .line 40
    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    invoke-static {v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    .line 52
    .line 53
    goto :goto_1

    .line 54
    :cond_1
    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v2

    .line 58
    check-cast v2, Ljava/lang/CharSequence;

    .line 59
    .line 60
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    .line 61
    .line 62
    .line 63
    move-result-object v5

    .line 64
    if-ne v3, v5, :cond_2

    .line 65
    .line 66
    const-string v2, "Ignoring autofill on session root."

    .line 67
    .line 68
    invoke-static {v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    .line 70
    .line 71
    goto :goto_1

    .line 72
    :cond_2
    invoke-virtual {v3}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    .line 73
    .line 74
    .line 75
    move-result-object v4

    .line 76
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 77
    .line 78
    .line 79
    move-result v5

    .line 80
    if-nez v5, :cond_3

    .line 81
    .line 82
    new-instance v5, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 83
    .line 84
    invoke-direct {v5}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 85
    .line 86
    .line 87
    invoke-virtual {v0, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    :cond_3
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    move-result-object v4

    .line 94
    check-cast v4, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 95
    .line 96
    invoke-virtual {v3}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object v3

    .line 100
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object v2

    .line 104
    invoke-virtual {v4, v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    .line 106
    .line 107
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 108
    .line 109
    goto :goto_0

    .line 110
    :cond_4
    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    .line 111
    .line 112
    .line 113
    move-result-object p1

    .line 114
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 115
    .line 116
    .line 117
    move-result-object p1

    .line 118
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 119
    .line 120
    .line 121
    move-result v1

    .line 122
    if-eqz v1, :cond_5

    .line 123
    .line 124
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 125
    .line 126
    .line 127
    move-result-object v1

    .line 128
    check-cast v1, Lorg/mozilla/geckoview/Autofill$Node;

    .line 129
    .line 130
    invoke-virtual {p0, v1}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    .line 131
    .line 132
    .line 133
    move-result-object v2

    .line 134
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 135
    .line 136
    .line 137
    iget-object v2, v2, Lorg/mozilla/geckoview/Autofill$NodeData;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 138
    .line 139
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    .line 141
    .line 142
    move-result-object v1

    .line 143
    invoke-interface {v2, v1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 144
    .line 145
    .line 146
    goto :goto_2

    .line 147
    :cond_5
    :goto_3
    return-void
.end method

.method public clear(Ljava/lang/String;)V
    .locals 1

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mId:Ljava/lang/String;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mFocusedUuid:Ljava/lang/String;

    .line 5
    .line 6
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getDefaultDimensions()Landroid/graphics/Rect;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-static {v0, p1}, Lorg/mozilla/geckoview/Autofill$Node;->newDummyRoot(Landroid/graphics/Rect;Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    .line 15
    .line 16
    new-instance p1, Landroid/util/SparseArray;

    .line 17
    .line 18
    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    .line 19
    .line 20
    .line 21
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mIdToNode:Landroid/util/SparseArray;

    .line 22
    .line 23
    new-instance p1, Ljava/util/HashMap;

    .line 24
    .line 25
    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 26
    .line 27
    .line 28
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mUuidToNodeData:Ljava/util/HashMap;

    .line 29
    .line 30
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    .line 31
    .line 32
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->addNode(Lorg/mozilla/geckoview/Autofill$Node;)V

    .line 33
    .line 34
    .line 35
    return-void
.end method

.method public dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mUuidToNodeData:Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    check-cast p0, Lorg/mozilla/geckoview/Autofill$NodeData;

    .line 12
    .line 13
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    return-object p0
.end method

.method public fillViewStructure(Landroid/view/View;Landroid/view/ViewStructure;I)V
    .locals 1

    .line 378
    invoke-static {}, Lux0;->c()V

    .line 379
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v0

    invoke-virtual {p0, v0, p1, p2, p3}, Lorg/mozilla/geckoview/Autofill$Session;->fillViewStructure(Lorg/mozilla/geckoview/Autofill$Node;Landroid/view/View;Landroid/view/ViewStructure;I)V

    return-void
.end method

.method public fillViewStructure(Lorg/mozilla/geckoview/Autofill$Node;Landroid/view/View;Landroid/view/ViewStructure;I)V
    .locals 8

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    goto/16 :goto_5

    .line 11
    .line 12
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getAutofillId()Landroid/view/autofill/AutofillId;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    iget v2, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->id:I

    .line 17
    .line 18
    invoke-virtual {p3, v1, v2}, Landroid/view/ViewStructure;->setAutofillId(Landroid/view/autofill/AutofillId;I)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getDomain()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-virtual {p3, v1}, Landroid/view/ViewStructure;->setWebDomain(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    iget-object v1, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->value:Ljava/lang/String;

    .line 29
    .line 30
    invoke-static {v1}, Landroid/view/autofill/AutofillValue;->forText(Ljava/lang/CharSequence;)Landroid/view/autofill/AutofillValue;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    invoke-virtual {p3, v1}, Landroid/view/ViewStructure;->setAutofillValue(Landroid/view/autofill/AutofillValue;)V

    .line 35
    .line 36
    .line 37
    iget v0, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->id:I

    .line 38
    .line 39
    const/4 v1, 0x0

    .line 40
    invoke-virtual {p3, v0, v1, v1, v1}, Landroid/view/ViewStructure;->setId(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getDimensions()Landroid/graphics/Rect;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    .line 48
    .line 49
    .line 50
    move-result v6

    .line 51
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getDimensions()Landroid/graphics/Rect;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    .line 56
    .line 57
    .line 58
    move-result v7

    .line 59
    const/4 v2, 0x0

    .line 60
    const/4 v3, 0x0

    .line 61
    const/4 v4, 0x0

    .line 62
    const/4 v5, 0x0

    .line 63
    move-object v1, p3

    .line 64
    invoke-virtual/range {v1 .. v7}, Landroid/view/ViewStructure;->setDimens(IIIIII)V

    .line 65
    .line 66
    .line 67
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getTag()Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object p3

    .line 71
    invoke-virtual {v1, p3}, Landroid/view/ViewStructure;->newHtmlInfoBuilder(Ljava/lang/String;)Landroid/view/ViewStructure$HtmlInfo$Builder;

    .line 72
    .line 73
    .line 74
    move-result-object p3

    .line 75
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getAttributes()Ljava/util/Map;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 80
    .line 81
    .line 82
    move-result-object v0

    .line 83
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 88
    .line 89
    .line 90
    move-result v2

    .line 91
    if-eqz v2, :cond_1

    .line 92
    .line 93
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    move-result-object v2

    .line 97
    check-cast v2, Ljava/lang/String;

    .line 98
    .line 99
    invoke-virtual {p1, v2}, Lorg/mozilla/geckoview/Autofill$Node;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v3

    .line 103
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 104
    .line 105
    .line 106
    move-result-object v3

    .line 107
    invoke-virtual {p3, v2, v3}, Landroid/view/ViewStructure$HtmlInfo$Builder;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Landroid/view/ViewStructure$HtmlInfo$Builder;

    .line 108
    .line 109
    .line 110
    goto :goto_0

    .line 111
    :cond_1
    invoke-virtual {p3}, Landroid/view/ViewStructure$HtmlInfo$Builder;->build()Landroid/view/ViewStructure$HtmlInfo;

    .line 112
    .line 113
    .line 114
    move-result-object p3

    .line 115
    invoke-virtual {v1, p3}, Landroid/view/ViewStructure;->setHtmlInfo(Landroid/view/ViewStructure$HtmlInfo;)V

    .line 116
    .line 117
    .line 118
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getChildren()Ljava/util/Collection;

    .line 119
    .line 120
    .line 121
    move-result-object p3

    .line 122
    invoke-interface {p3}, Ljava/util/Collection;->size()I

    .line 123
    .line 124
    .line 125
    move-result p3

    .line 126
    invoke-virtual {v1, p3}, Landroid/view/ViewStructure;->setChildCount(I)V

    .line 127
    .line 128
    .line 129
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getChildren()Ljava/util/Collection;

    .line 130
    .line 131
    .line 132
    move-result-object p3

    .line 133
    invoke-interface {p3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 134
    .line 135
    .line 136
    move-result-object p3

    .line 137
    const/4 v0, 0x0

    .line 138
    move v2, v0

    .line 139
    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    .line 140
    .line 141
    .line 142
    move-result v3

    .line 143
    if-eqz v3, :cond_2

    .line 144
    .line 145
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 146
    .line 147
    .line 148
    move-result-object v3

    .line 149
    check-cast v3, Lorg/mozilla/geckoview/Autofill$Node;

    .line 150
    .line 151
    invoke-virtual {v1, v2}, Landroid/view/ViewStructure;->newChild(I)Landroid/view/ViewStructure;

    .line 152
    .line 153
    .line 154
    move-result-object v4

    .line 155
    invoke-virtual {p0, v3, p2, v4, p4}, Lorg/mozilla/geckoview/Autofill$Session;->fillViewStructure(Lorg/mozilla/geckoview/Autofill$Node;Landroid/view/View;Landroid/view/ViewStructure;I)V

    .line 156
    .line 157
    .line 158
    add-int/lit8 v2, v2, 0x1

    .line 159
    .line 160
    goto :goto_1

    .line 161
    :cond_2
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getTag()Ljava/lang/String;

    .line 162
    .line 163
    .line 164
    move-result-object p2

    .line 165
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 166
    .line 167
    .line 168
    const-string p3, "textarea"

    .line 169
    .line 170
    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 171
    .line 172
    .line 173
    move-result p3

    .line 174
    const-string p4, "input"

    .line 175
    .line 176
    const/4 v3, 0x1

    .line 177
    if-nez p3, :cond_4

    .line 178
    .line 179
    invoke-virtual {p2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 180
    .line 181
    .line 182
    move-result p2

    .line 183
    if-nez p2, :cond_4

    .line 184
    .line 185
    if-lez v2, :cond_3

    .line 186
    .line 187
    const-string p0, "android.view.ViewGroup"

    .line 188
    .line 189
    invoke-virtual {v1, p0}, Landroid/view/ViewStructure;->setClassName(Ljava/lang/String;)V

    .line 190
    .line 191
    .line 192
    goto :goto_4

    .line 193
    :cond_3
    const-string p0, "android.view.View"

    .line 194
    .line 195
    invoke-virtual {v1, p0}, Landroid/view/ViewStructure;->setClassName(Ljava/lang/String;)V

    .line 196
    .line 197
    .line 198
    goto :goto_4

    .line 199
    :cond_4
    const-string p2, "android.widget.EditText"

    .line 200
    .line 201
    invoke-virtual {v1, p2}, Landroid/view/ViewStructure;->setClassName(Ljava/lang/String;)V

    .line 202
    .line 203
    .line 204
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getEnabled()Z

    .line 205
    .line 206
    .line 207
    move-result p2

    .line 208
    invoke-virtual {v1, p2}, Landroid/view/ViewStructure;->setEnabled(Z)V

    .line 209
    .line 210
    .line 211
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getFocusable()Z

    .line 212
    .line 213
    .line 214
    move-result p2

    .line 215
    invoke-virtual {v1, p2}, Landroid/view/ViewStructure;->setFocusable(Z)V

    .line 216
    .line 217
    .line 218
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    .line 219
    .line 220
    .line 221
    move-result-object p2

    .line 222
    if-eq p1, p2, :cond_5

    .line 223
    .line 224
    move p2, v0

    .line 225
    goto :goto_2

    .line 226
    :cond_5
    move p2, v3

    .line 227
    :goto_2
    invoke-virtual {v1, p2}, Landroid/view/ViewStructure;->setFocused(Z)V

    .line 228
    .line 229
    .line 230
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->isVisible(Lorg/mozilla/geckoview/Autofill$Node;)Z

    .line 231
    .line 232
    .line 233
    move-result p0

    .line 234
    if-eqz p0, :cond_6

    .line 235
    .line 236
    goto :goto_3

    .line 237
    :cond_6
    const/4 v0, 0x4

    .line 238
    :goto_3
    invoke-virtual {v1, v0}, Landroid/view/ViewStructure;->setVisibility(I)V

    .line 239
    .line 240
    .line 241
    invoke-virtual {v1, v3}, Landroid/view/ViewStructure;->setAutofillType(I)V

    .line 242
    .line 243
    .line 244
    :goto_4
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getTag()Ljava/lang/String;

    .line 245
    .line 246
    .line 247
    move-result-object p0

    .line 248
    invoke-virtual {p4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 249
    .line 250
    .line 251
    move-result p0

    .line 252
    if-nez p0, :cond_7

    .line 253
    .line 254
    goto :goto_5

    .line 255
    :cond_7
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getHint()I

    .line 256
    .line 257
    .line 258
    move-result p0

    .line 259
    if-eqz p0, :cond_10

    .line 260
    .line 261
    if-eq p0, v3, :cond_f

    .line 262
    .line 263
    const/4 p2, 0x2

    .line 264
    if-eq p0, p2, :cond_e

    .line 265
    .line 266
    const/4 p3, 0x3

    .line 267
    if-eq p0, p3, :cond_d

    .line 268
    .line 269
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getInputType()I

    .line 270
    .line 271
    .line 272
    move-result p0

    .line 273
    if-eqz p0, :cond_a

    .line 274
    .line 275
    if-eq p0, v3, :cond_9

    .line 276
    .line 277
    if-eq p0, p2, :cond_8

    .line 278
    .line 279
    goto :goto_5

    .line 280
    :cond_8
    const-string p0, "phone"

    .line 281
    .line 282
    filled-new-array {p0}, [Ljava/lang/String;

    .line 283
    .line 284
    .line 285
    move-result-object p0

    .line 286
    invoke-virtual {v1, p0}, Landroid/view/ViewStructure;->setAutofillHints([Ljava/lang/String;)V

    .line 287
    .line 288
    .line 289
    invoke-virtual {v1, p3}, Landroid/view/ViewStructure;->setInputType(I)V

    .line 290
    .line 291
    .line 292
    return-void

    .line 293
    :cond_9
    invoke-virtual {v1, p2}, Landroid/view/ViewStructure;->setInputType(I)V

    .line 294
    .line 295
    .line 296
    return-void

    .line 297
    :cond_a
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 298
    .line 299
    const/16 p2, 0x1b

    .line 300
    .line 301
    if-lt p0, p2, :cond_c

    .line 302
    .line 303
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getHint()I

    .line 304
    .line 305
    .line 306
    move-result p0

    .line 307
    const/4 p2, -0x1

    .line 308
    if-eq p0, p2, :cond_b

    .line 309
    .line 310
    goto :goto_5

    .line 311
    :cond_b
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getDatalist()[Ljava/lang/String;

    .line 312
    .line 313
    .line 314
    move-result-object p0

    .line 315
    if-eqz p0, :cond_c

    .line 316
    .line 317
    array-length p1, p0

    .line 318
    if-lez p1, :cond_c

    .line 319
    .line 320
    invoke-virtual {v1, v3}, Landroid/view/ViewStructure;->setInputType(I)V

    .line 321
    .line 322
    .line 323
    invoke-virtual {v1, p0}, Landroid/view/ViewStructure;->setAutofillOptions([Ljava/lang/CharSequence;)V

    .line 324
    .line 325
    .line 326
    :cond_c
    :goto_5
    return-void

    .line 327
    :cond_d
    const-string p0, "username"

    .line 328
    .line 329
    filled-new-array {p0}, [Ljava/lang/String;

    .line 330
    .line 331
    .line 332
    move-result-object p0

    .line 333
    invoke-virtual {v1, p0}, Landroid/view/ViewStructure;->setAutofillHints([Ljava/lang/String;)V

    .line 334
    .line 335
    .line 336
    const/16 p0, 0xa1

    .line 337
    .line 338
    invoke-virtual {v1, p0}, Landroid/view/ViewStructure;->setInputType(I)V

    .line 339
    .line 340
    .line 341
    return-void

    .line 342
    :cond_e
    const/16 p0, 0x11

    .line 343
    .line 344
    invoke-virtual {v1, p0}, Landroid/view/ViewStructure;->setInputType(I)V

    .line 345
    .line 346
    .line 347
    return-void

    .line 348
    :cond_f
    const-string p0, "password"

    .line 349
    .line 350
    filled-new-array {p0}, [Ljava/lang/String;

    .line 351
    .line 352
    .line 353
    move-result-object p0

    .line 354
    invoke-virtual {v1, p0}, Landroid/view/ViewStructure;->setAutofillHints([Ljava/lang/String;)V

    .line 355
    .line 356
    .line 357
    const/16 p0, 0xe1

    .line 358
    .line 359
    invoke-virtual {v1, p0}, Landroid/view/ViewStructure;->setInputType(I)V

    .line 360
    .line 361
    .line 362
    return-void

    .line 363
    :cond_10
    const-string p0, "emailAddress"

    .line 364
    .line 365
    filled-new-array {p0}, [Ljava/lang/String;

    .line 366
    .line 367
    .line 368
    move-result-object p0

    .line 369
    invoke-virtual {v1, p0}, Landroid/view/ViewStructure;->setAutofillHints([Ljava/lang/String;)V

    .line 370
    .line 371
    .line 372
    const/16 p0, 0x21

    .line 373
    .line 374
    invoke-virtual {v1, p0}, Landroid/view/ViewStructure;->setInputType(I)V

    .line 375
    .line 376
    .line 377
    return-void
.end method

.method public getDefaultDimensions()Landroid/graphics/Rect;
    .locals 1

    .line 1
    new-instance v0, Landroid/graphics/Rect;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 7
    .line 8
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    .line 9
    .line 10
    .line 11
    return-object v0
.end method

.method public getFocused()Lorg/mozilla/geckoview/Autofill$Node;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mFocusedUuid:Ljava/lang/String;

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/Autofill$Session;->getNode(Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public getFocusedData()Lorg/mozilla/geckoview/Autofill$NodeData;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0

    .line 12
    :cond_0
    const/4 p0, 0x0

    .line 13
    return-object p0
.end method

.method public getId()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mId:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getNode(I)Lorg/mozilla/geckoview/Autofill$Node;
    .locals 0

    .line 19
    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mIdToNode:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/mozilla/geckoview/Autofill$Node;

    return-object p0
.end method

.method public getNode(Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p1, :cond_0

    .line 3
    .line 4
    return-object v0

    .line 5
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mUuidToNodeData:Ljava/util/HashMap;

    .line 6
    .line 7
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    check-cast p0, Lorg/mozilla/geckoview/Autofill$NodeData;

    .line 12
    .line 13
    if-nez p0, :cond_1

    .line 14
    .line 15
    return-object v0

    .line 16
    :cond_1
    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$NodeData;->node:Lorg/mozilla/geckoview/Autofill$Node;

    .line 17
    .line 18
    return-object p0
.end method

.method public getRoot()Lorg/mozilla/geckoview/Autofill$Node;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    .line 2
    .line 3
    return-object p0
.end method

.method public isEmpty()Z
    .locals 1

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mUuidToNodeData:Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/HashMap;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    const/4 v0, 0x1

    .line 8
    if-ne p0, v0, :cond_0

    .line 9
    .line 10
    return v0

    .line 11
    :cond_0
    const/4 p0, 0x0

    .line 12
    return p0
.end method

.method public isVisible(Lorg/mozilla/geckoview/Autofill$Node;)Z
    .locals 6

    .line 1
    invoke-static {p1}, Lorg/mozilla/geckoview/Autofill$Node;->a(Lorg/mozilla/geckoview/Autofill$Node;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mId:Ljava/lang/String;

    .line 6
    .line 7
    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    const/4 v1, 0x0

    .line 12
    if-nez v0, :cond_0

    .line 13
    .line 14
    new-instance p0, Ljava/lang/StringBuilder;

    .line 15
    .line 16
    const-string v0, "Requesting visibility for older session "

    .line 17
    .line 18
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    invoke-static {p1}, Lorg/mozilla/geckoview/Autofill$Node;->a(Lorg/mozilla/geckoview/Autofill$Node;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    const-string p1, "AutofillSession"

    .line 33
    .line 34
    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 35
    .line 36
    .line 37
    return v1

    .line 38
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    .line 39
    .line 40
    const/4 v2, 0x1

    .line 41
    if-ne v0, p1, :cond_1

    .line 42
    .line 43
    return v2

    .line 44
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    if-nez p0, :cond_2

    .line 49
    .line 50
    return v1

    .line 51
    :cond_2
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Node;->getParent()Lorg/mozilla/geckoview/Autofill$Node;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getParent()Lorg/mozilla/geckoview/Autofill$Node;

    .line 60
    .line 61
    .line 62
    move-result-object v3

    .line 63
    const/4 v4, 0x0

    .line 64
    if-eqz v3, :cond_3

    .line 65
    .line 66
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getParent()Lorg/mozilla/geckoview/Autofill$Node;

    .line 67
    .line 68
    .line 69
    move-result-object v3

    .line 70
    invoke-virtual {v3}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object v3

    .line 74
    goto :goto_0

    .line 75
    :cond_3
    move-object v3, v4

    .line 76
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    .line 77
    .line 78
    .line 79
    move-result-object v5

    .line 80
    if-eqz v5, :cond_4

    .line 81
    .line 82
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    .line 83
    .line 84
    .line 85
    move-result-object p1

    .line 86
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object v4

    .line 90
    :cond_4
    if-eqz p0, :cond_5

    .line 91
    .line 92
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 97
    .line 98
    .line 99
    move-result p0

    .line 100
    if-nez p0, :cond_6

    .line 101
    .line 102
    :cond_5
    if-eqz v0, :cond_7

    .line 103
    .line 104
    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 109
    .line 110
    .line 111
    move-result p0

    .line 112
    if-eqz p0, :cond_7

    .line 113
    .line 114
    :cond_6
    return v2

    .line 115
    :cond_7
    return v1
.end method

.method public setFocus(Lorg/mozilla/geckoview/Autofill$Node;)V
    .locals 0

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    goto :goto_0

    .line 8
    :cond_0
    const/4 p1, 0x0

    .line 9
    :goto_0
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mFocusedUuid:Ljava/lang/String;

    .line 10
    .line 11
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "Session {id="

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    iget-object v2, p0, Lorg/mozilla/geckoview/Autofill$Session;->mId:Ljava/lang/String;

    .line 13
    .line 14
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    const-string v2, ", focused="

    .line 18
    .line 19
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    iget-object v2, p0, Lorg/mozilla/geckoview/Autofill$Session;->mFocusedUuid:Ljava/lang/String;

    .line 23
    .line 24
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    const-string v2, ", focusedRoot="

    .line 28
    .line 29
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    if-eqz v1, :cond_0

    .line 33
    .line 34
    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    if-eqz v2, :cond_0

    .line 39
    .line 40
    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    .line 41
    .line 42
    .line 43
    move-result-object v1

    .line 44
    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v1

    .line 48
    goto :goto_0

    .line 49
    :cond_0
    const/4 v1, 0x0

    .line 50
    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    const-string v1, ", root="

    .line 54
    .line 55
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    const-string p0, "}"

    .line 66
    .line 67
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object p0

    .line 74
    return-object p0
.end method
