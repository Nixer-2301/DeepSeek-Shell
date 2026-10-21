.class public final Lf8;
.super Landroid/database/ContentObserver;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Landroid/content/ContentResolver;

.field public final b:Landroid/net/Uri;

.field public final synthetic c:Lg8;


# direct methods
.method public constructor <init>(Lg8;Landroid/os/Handler;Landroid/content/ContentResolver;Landroid/net/Uri;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lf8;->c:Lg8;

    .line 2
    .line 3
    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 4
    .line 5
    .line 6
    iput-object p3, p0, Lf8;->a:Landroid/content/ContentResolver;

    .line 7
    .line 8
    iput-object p4, p0, Lf8;->b:Landroid/net/Uri;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final onChange(Z)V
    .locals 0

    .line 1
    iget-object p0, p0, Lf8;->c:Lg8;

    .line 2
    .line 3
    invoke-virtual {p0}, Lg8;->c()V

    .line 4
    .line 5
    .line 6
    return-void
.end method
