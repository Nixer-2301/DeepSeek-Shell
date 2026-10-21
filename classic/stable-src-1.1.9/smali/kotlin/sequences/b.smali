.class public final synthetic Lkotlin/sequences/b;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p2, p0, Lkotlin/sequences/b;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lkotlin/sequences/b;->j:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    iget v0, p0, Lkotlin/sequences/b;->c:I

    .line 2
    .line 3
    iget-object p0, p0, Lkotlin/sequences/b;->j:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p0, Lkotlin/jvm/functions/Function1;

    .line 9
    .line 10
    invoke-static {p0, p1}, Lkotlin/sequences/SequencesKt___SequencesKt;->l(Lkotlin/jvm/functions/Function1;Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0

    .line 15
    :pswitch_0
    check-cast p0, Lkotlin/jvm/functions/Function2;

    .line 16
    .line 17
    check-cast p1, Lkotlin/collections/IndexedValue;

    .line 18
    .line 19
    invoke-static {p0, p1}, Lkotlin/sequences/SequencesKt___SequencesKt;->k(Lkotlin/jvm/functions/Function2;Lkotlin/collections/IndexedValue;)Z

    .line 20
    .line 21
    .line 22
    move-result p0

    .line 23
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    return-object p0

    .line 28
    :pswitch_1
    check-cast p0, Lkotlin/sequences/Sequence;

    .line 29
    .line 30
    invoke-static {p0, p1}, Lkotlin/sequences/SequencesKt___SequencesKt;->g(Lkotlin/sequences/Sequence;Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    return-object p0

    .line 35
    :pswitch_2
    check-cast p0, Ljava/lang/Class;

    .line 36
    .line 37
    invoke-static {p0, p1}, Lkotlin/sequences/SequencesKt___SequencesJvmKt;->f(Ljava/lang/Class;Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result p0

    .line 41
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    return-object p0

    .line 46
    :pswitch_3
    check-cast p0, Lkotlin/jvm/functions/Function0;

    .line 47
    .line 48
    invoke-static {p0, p1}, Lkotlin/sequences/SequencesKt__SequencesKt;->a(Lkotlin/jvm/functions/Function0;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    return-object p0

    .line 53
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
