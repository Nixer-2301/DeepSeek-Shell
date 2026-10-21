.class public abstract Lsv1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final a:Lm5;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Lbh;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Lm61;

    .line 7
    .line 8
    const/4 v2, 0x4

    .line 9
    invoke-direct {v1, v2}, Lm61;-><init>(I)V

    .line 10
    .line 11
    .line 12
    new-instance v2, Lm5;

    .line 13
    .line 14
    const-string v3, "Phenotype.API"

    .line 15
    .line 16
    invoke-direct {v2, v3, v1, v0}, Lm5;-><init>(Ljava/lang/String;Lm61;Lbh;)V

    .line 17
    .line 18
    .line 19
    sput-object v2, Lsv1;->a:Lm5;

    .line 20
    .line 21
    return-void
.end method
