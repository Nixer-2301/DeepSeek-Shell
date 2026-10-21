.class public abstract Lorg/mozilla/geckoview/Autocomplete$SaveOption;
.super Lorg/mozilla/geckoview/Autocomplete$Option;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "SaveOption"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/Autocomplete$SaveOption$Hint;,
        Lorg/mozilla/geckoview/Autocomplete$SaveOption$SaveOptionHint;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lorg/mozilla/geckoview/Autocomplete$Option<",
        "TT;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/Object;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/Autocomplete$Option;-><init>(Ljava/lang/Object;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method
