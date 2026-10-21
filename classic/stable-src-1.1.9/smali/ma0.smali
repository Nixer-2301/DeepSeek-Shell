.class public final synthetic Lma0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic a:Lcom/local/deepseekshell/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lma0;->a:Lcom/local/deepseekshell/MainActivity;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lma0;->a:Lcom/local/deepseekshell/MainActivity;

    .line 2
    .line 3
    check-cast p1, Lorg/json/JSONObject;

    .line 4
    .line 5
    invoke-static {p0, p1}, Lcom/local/deepseekshell/MainActivity;->Z0(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method
