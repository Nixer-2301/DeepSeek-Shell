.class public final Lcom/local/deepseekshell/ApkUpdatePolicy$Release;
.super Ljava/lang/Object;
.source "ApkUpdatePolicy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/local/deepseekshell/ApkUpdatePolicy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Release"
.end annotation


# instance fields
.field public final packageName:Ljava/lang/String;

.field public final sha256:Ljava/lang/String;

.field public final size:J

.field public final url:Ljava/lang/String;

.field public final versionCode:J

.field public final versionName:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;->url:Ljava/lang/String;

    iput-object p2, p0, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;->sha256:Ljava/lang/String;

    iput-object p3, p0, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;->packageName:Ljava/lang/String;

    iput-object p4, p0, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;->versionName:Ljava/lang/String;

    .line 20
    iput-wide p5, p0, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;->size:J

    iput-wide p7, p0, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;->versionCode:J

    .line 21
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLcom/local/deepseekshell/ApkUpdatePolicy$1;)V
    .locals 0

    .line 15
    invoke-direct/range {p0 .. p8}, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)V

    return-void
.end method
