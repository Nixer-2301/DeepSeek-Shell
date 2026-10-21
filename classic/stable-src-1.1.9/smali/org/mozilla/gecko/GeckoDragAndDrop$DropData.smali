.class public Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoDragAndDrop;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DropData"
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# instance fields
.field public final mimeType:Ljava/lang/String;

.field public final text:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "application/x-moz-draganddrop"

    .line 5
    .line 6
    iput-object v0, p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;->mimeType:Ljava/lang/String;

    .line 7
    .line 8
    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;->text:Ljava/lang/String;

    .line 10
    .line 11
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;->mimeType:Ljava/lang/String;

    .line 14
    const-string p1, ""

    iput-object p1, p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;->text:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;->mimeType:Ljava/lang/String;

    .line 17
    iput-object p2, p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;->text:Ljava/lang/String;

    return-void
.end method
