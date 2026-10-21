.class Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;,
        Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$TextAlign;
    }
.end annotation


# instance fields
.field public final a:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceStyle;

.field public final b:Z

.field public final c:F

.field public final d:Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;

.field public final e:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText;

.field public final f:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$TextAlign;

.field public g:F

.field public h:F


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;->b:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceStyle;

    .line 5
    .line 6
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;->a:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceStyle;

    .line 7
    .line 8
    iget-boolean v0, p1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;->c:Z

    .line 9
    .line 10
    iput-boolean v0, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;->b:Z

    .line 11
    .line 12
    iget v0, p1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;->d:F

    .line 13
    .line 14
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;->c:F

    .line 15
    .line 16
    iget-object v0, p1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;->a:Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;

    .line 17
    .line 18
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;->d:Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;

    .line 19
    .line 20
    iget-object v0, p1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;->e:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText;

    .line 21
    .line 22
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;->e:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText;

    .line 23
    .line 24
    iget-object v0, p1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;->f:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$TextAlign;

    .line 25
    .line 26
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;->f:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$TextAlign;

    .line 27
    .line 28
    iget v0, p1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;->g:F

    .line 29
    .line 30
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;->g:F

    .line 31
    .line 32
    iget p1, p1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;->h:F

    .line 33
    .line 34
    iput p1, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;->h:F

    .line 35
    .line 36
    return-void
.end method
