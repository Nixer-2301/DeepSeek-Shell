.class Lcom/local/deepseekshell/b1$a;
.super Landroid/widget/ArrayAdapter;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/b1;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic c:Lcom/local/deepseekshell/b1;


# direct methods
.method public constructor <init>(Lcom/local/deepseekshell/b1;Landroid/content/Context;I[Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/local/deepseekshell/b1$a;->c:Lcom/local/deepseekshell/b1;

    .line 2
    .line 3
    invoke-direct {p0, p2, p3, p4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    .line 1
    new-instance p2, Landroid/widget/TextView;

    .line 2
    .line 3
    iget-object p3, p0, Lcom/local/deepseekshell/b1$a;->c:Lcom/local/deepseekshell/b1;

    .line 4
    .line 5
    invoke-static {p3}, Lcom/local/deepseekshell/b1;->d(Lcom/local/deepseekshell/b1;)Lcom/local/deepseekshell/MainActivity;

    .line 6
    .line 7
    .line 8
    move-result-object p3

    .line 9
    invoke-direct {p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 10
    .line 11
    .line 12
    new-instance p3, Ljava/lang/StringBuilder;

    .line 13
    .line 14
    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    .line 15
    .line 16
    .line 17
    invoke-interface {p0, p1}, Landroid/widget/Adapter;->getItem(I)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    check-cast v0, Ljava/lang/String;

    .line 22
    .line 23
    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    iget-object v0, p0, Lcom/local/deepseekshell/b1$a;->c:Lcom/local/deepseekshell/b1;

    .line 27
    .line 28
    invoke-static {v0}, Lcom/local/deepseekshell/b1;->e(Lcom/local/deepseekshell/b1;)Lcom/local/deepseekshell/b1$b;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    iget v0, v0, Lcom/local/deepseekshell/b1$b;->l:I

    .line 33
    .line 34
    if-ne p1, v0, :cond_0

    .line 35
    .line 36
    const-string v0, "  \u2713"

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_0
    const-string v0, ""

    .line 40
    .line 41
    :goto_0
    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object p3

    .line 48
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 49
    .line 50
    .line 51
    const/high16 p3, 0x41800000    # 16.0f

    .line 52
    .line 53
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 54
    .line 55
    .line 56
    const/16 p3, 0x10

    .line 57
    .line 58
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setGravity(I)V

    .line 59
    .line 60
    .line 61
    iget-object v0, p0, Lcom/local/deepseekshell/b1$a;->c:Lcom/local/deepseekshell/b1;

    .line 62
    .line 63
    invoke-static {v0}, Lcom/local/deepseekshell/b1;->e(Lcom/local/deepseekshell/b1;)Lcom/local/deepseekshell/b1$b;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    iget v0, v0, Lcom/local/deepseekshell/b1$b;->l:I

    .line 68
    .line 69
    iget-object v1, p0, Lcom/local/deepseekshell/b1$a;->c:Lcom/local/deepseekshell/b1;

    .line 70
    .line 71
    if-ne p1, v0, :cond_1

    .line 72
    .line 73
    invoke-static {v1}, Lcom/local/deepseekshell/b1;->d(Lcom/local/deepseekshell/b1;)Lcom/local/deepseekshell/MainActivity;

    .line 74
    .line 75
    .line 76
    move-result-object v0

    .line 77
    invoke-static {v0}, Lcom/local/deepseekshell/k1;->a(Landroid/content/Context;)I

    .line 78
    .line 79
    .line 80
    move-result v0

    .line 81
    goto :goto_1

    .line 82
    :cond_1
    invoke-static {v1}, Lcom/local/deepseekshell/b1;->d(Lcom/local/deepseekshell/b1;)Lcom/local/deepseekshell/MainActivity;

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    invoke-static {v0}, Lcom/local/deepseekshell/k1;->j(Landroid/content/Context;)I

    .line 87
    .line 88
    .line 89
    move-result v0

    .line 90
    :goto_1
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 91
    .line 92
    .line 93
    iget-object v0, p0, Lcom/local/deepseekshell/b1$a;->c:Lcom/local/deepseekshell/b1;

    .line 94
    .line 95
    invoke-static {v0, p3}, Lcom/local/deepseekshell/b1;->f(Lcom/local/deepseekshell/b1;I)I

    .line 96
    .line 97
    .line 98
    move-result v0

    .line 99
    iget-object v1, p0, Lcom/local/deepseekshell/b1$a;->c:Lcom/local/deepseekshell/b1;

    .line 100
    .line 101
    const/16 v2, 0xc

    .line 102
    .line 103
    invoke-static {v1, v2}, Lcom/local/deepseekshell/b1;->f(Lcom/local/deepseekshell/b1;I)I

    .line 104
    .line 105
    .line 106
    move-result v1

    .line 107
    iget-object v3, p0, Lcom/local/deepseekshell/b1$a;->c:Lcom/local/deepseekshell/b1;

    .line 108
    .line 109
    invoke-static {v3, p3}, Lcom/local/deepseekshell/b1;->f(Lcom/local/deepseekshell/b1;I)I

    .line 110
    .line 111
    .line 112
    move-result p3

    .line 113
    iget-object v3, p0, Lcom/local/deepseekshell/b1$a;->c:Lcom/local/deepseekshell/b1;

    .line 114
    .line 115
    invoke-static {v3, v2}, Lcom/local/deepseekshell/b1;->f(Lcom/local/deepseekshell/b1;I)I

    .line 116
    .line 117
    .line 118
    move-result v2

    .line 119
    invoke-virtual {p2, v0, v1, p3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 120
    .line 121
    .line 122
    iget-object p3, p0, Lcom/local/deepseekshell/b1$a;->c:Lcom/local/deepseekshell/b1;

    .line 123
    .line 124
    const/16 v0, 0x34

    .line 125
    .line 126
    invoke-static {p3, v0}, Lcom/local/deepseekshell/b1;->f(Lcom/local/deepseekshell/b1;I)I

    .line 127
    .line 128
    .line 129
    move-result p3

    .line 130
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 131
    .line 132
    .line 133
    iget-object p3, p0, Lcom/local/deepseekshell/b1$a;->c:Lcom/local/deepseekshell/b1;

    .line 134
    .line 135
    invoke-static {p3}, Lcom/local/deepseekshell/b1;->d(Lcom/local/deepseekshell/b1;)Lcom/local/deepseekshell/MainActivity;

    .line 136
    .line 137
    .line 138
    move-result-object p3

    .line 139
    iget-object v0, p0, Lcom/local/deepseekshell/b1$a;->c:Lcom/local/deepseekshell/b1;

    .line 140
    .line 141
    invoke-static {v0}, Lcom/local/deepseekshell/b1;->e(Lcom/local/deepseekshell/b1;)Lcom/local/deepseekshell/b1$b;

    .line 142
    .line 143
    .line 144
    move-result-object v0

    .line 145
    iget v0, v0, Lcom/local/deepseekshell/b1$b;->l:I

    .line 146
    .line 147
    if-ne p1, v0, :cond_2

    .line 148
    .line 149
    iget-object p0, p0, Lcom/local/deepseekshell/b1$a;->c:Lcom/local/deepseekshell/b1;

    .line 150
    .line 151
    invoke-static {p0}, Lcom/local/deepseekshell/b1;->d(Lcom/local/deepseekshell/b1;)Lcom/local/deepseekshell/MainActivity;

    .line 152
    .line 153
    .line 154
    move-result-object p0

    .line 155
    invoke-static {p0}, Lcom/local/deepseekshell/k1;->o(Landroid/content/Context;)I

    .line 156
    .line 157
    .line 158
    move-result p0

    .line 159
    goto :goto_2

    .line 160
    :cond_2
    const/4 p0, 0x0

    .line 161
    :goto_2
    const/16 p1, 0xe

    .line 162
    .line 163
    invoke-static {p3, p0, p1}, Lcom/local/deepseekshell/k1;->m(Landroid/content/Context;II)Landroid/graphics/drawable/RippleDrawable;

    .line 164
    .line 165
    .line 166
    move-result-object p0

    .line 167
    invoke-virtual {p2, p0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 168
    .line 169
    .line 170
    return-object p2
.end method
