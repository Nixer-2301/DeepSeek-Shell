.class public Lorg/mozilla/geckoview/Autofill$NodeData;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autofill;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NodeData"
.end annotation


# instance fields
.field callback:Lorg/mozilla/gecko/util/EventCallback;

.field final id:I

.field node:Lorg/mozilla/geckoview/Autofill$Node;

.field value:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILorg/mozilla/geckoview/Autofill$Node;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, Lorg/mozilla/geckoview/Autofill$NodeData;->id:I

    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/Autofill$NodeData;->node:Lorg/mozilla/geckoview/Autofill$Node;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public getId()I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/Autofill$NodeData;->id:I

    .line 2
    .line 3
    return p0
.end method

.method public getValue()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$NodeData;->value:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method
