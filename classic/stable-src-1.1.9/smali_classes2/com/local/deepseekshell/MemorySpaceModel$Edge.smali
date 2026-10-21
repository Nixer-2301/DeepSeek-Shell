.class final Lcom/local/deepseekshell/MemorySpaceModel$Edge;
.super Ljava/lang/Object;
.source "MemorySpaceModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/local/deepseekshell/MemorySpaceModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Edge"
.end annotation


# instance fields
.field final from:I

.field final predicate:Ljava/lang/String;

.field final sourceFact:Ljava/lang/String;

.field final to:I


# direct methods
.method constructor <init>(IILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/local/deepseekshell/MemorySpaceModel$Edge;->from:I

    iput p2, p0, Lcom/local/deepseekshell/MemorySpaceModel$Edge;->to:I

    iput-object p3, p0, Lcom/local/deepseekshell/MemorySpaceModel$Edge;->predicate:Ljava/lang/String;

    iput-object p4, p0, Lcom/local/deepseekshell/MemorySpaceModel$Edge;->sourceFact:Ljava/lang/String;

    return-void
.end method
