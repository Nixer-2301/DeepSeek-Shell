.class public final synthetic Lyn0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic c:Lkotlin/text/Regex;

.field public final synthetic j:Ljava/lang/CharSequence;

.field public final synthetic k:I


# direct methods
.method public synthetic constructor <init>(Lkotlin/text/Regex;Ljava/lang/CharSequence;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lyn0;->c:Lkotlin/text/Regex;

    .line 5
    .line 6
    iput-object p2, p0, Lyn0;->j:Ljava/lang/CharSequence;

    .line 7
    .line 8
    iput p3, p0, Lyn0;->k:I

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    .line 1
    iget-object v0, p0, Lyn0;->j:Ljava/lang/CharSequence;

    .line 2
    .line 3
    iget v1, p0, Lyn0;->k:I

    .line 4
    .line 5
    iget-object p0, p0, Lyn0;->c:Lkotlin/text/Regex;

    .line 6
    .line 7
    invoke-static {p0, v0, v1}, Lkotlin/text/Regex;->a(Lkotlin/text/Regex;Ljava/lang/CharSequence;I)Lkotlin/text/MatchResult;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method
