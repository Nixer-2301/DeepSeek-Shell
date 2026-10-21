.class public final synthetic Lorg/mozilla/geckoview/m;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lorg/mozilla/gecko/util/GeckoBundle;


# direct methods
.method public synthetic constructor <init>(ILorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 1
    iput p1, p0, Lorg/mozilla/geckoview/m;->a:I

    .line 2
    .line 3
    iput-object p2, p0, Lorg/mozilla/geckoview/m;->b:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget v0, p0, Lorg/mozilla/geckoview/m;->a:I

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/geckoview/m;->b:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 4
    .line 5
    check-cast p1, Lorg/mozilla/geckoview/IPProtectionController$Delegate;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->c(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/IPProtectionController$Delegate;)V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_0
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->d(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/IPProtectionController$Delegate;)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :pswitch_1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->f(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/IPProtectionController$Delegate;)V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :pswitch_2
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->a(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/IPProtectionController$Delegate;)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    nop

    .line 27
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
