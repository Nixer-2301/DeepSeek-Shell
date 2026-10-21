.class public final Lcom/local/deepseekshell/LocalToolsActivity;
.super Landroid/app/Activity;
.source "LocalToolsActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/LocalToolsActivity$InfoIcon;,
        Lcom/local/deepseekshell/LocalToolsActivity$SwitchThumb;,
        Lcom/local/deepseekshell/LocalToolsActivity$SwitchTrack;,
        Lcom/local/deepseekshell/LocalToolsActivity$Binding;
    }
.end annotation


# static fields
.field private static final BG:I = -0xb0906

.field private static final BLUE:I = -0xbe901b

.field private static final INK:I = -0xddd3c2

.field private static final MUTED:I = -0x857b6a


# instance fields
.field private backendLabel:Landroid/widget/TextView;

.field private final bindings:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/local/deepseekshell/LocalToolsActivity$Binding;",
            ">;"
        }
    .end annotation
.end field

.field private changingSwitch:Z

.field private content:Landroid/widget/LinearLayout;

.field private counts:Landroid/widget/TextView;

.field private final filter:Ljava/lang/Runnable;

.field private final groupCounts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private final handler:Landroid/os/Handler;

.field private leaving:Z

.field private listenerDeadline:J

.field private final listenerPoll:Ljava/lang/Runnable;

.field private pendingListener:Z

.field private query:Ljava/lang/String;

.field private ready:Z

.field private returningFromAuthorization:Z

.field private root:Landroid/widget/LinearLayout;

.field private scroll:Landroid/widget/ScrollView;

.field private search:Landroid/widget/EditText;

.field private searchCount:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 21
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 26
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->bindings:Ljava/util/Map;

    .line 27
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->groupCounts:Ljava/util/Map;

    .line 28
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->handler:Landroid/os/Handler;

    .line 29
    new-instance v0, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda25;

    invoke-direct {v0, p0}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda25;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;)V

    iput-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->filter:Ljava/lang/Runnable;

    .line 30
    const-string v0, ""

    iput-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->query:Ljava/lang/String;

    .line 33
    new-instance v0, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda26;

    invoke-direct {v0, p0}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda26;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;)V

    iput-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->listenerPoll:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$002(Lcom/local/deepseekshell/LocalToolsActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/local/deepseekshell/LocalToolsActivity;->query:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$100(Lcom/local/deepseekshell/LocalToolsActivity;)Ljava/lang/Runnable;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->filter:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$200(Lcom/local/deepseekshell/LocalToolsActivity;)Landroid/os/Handler;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method private activate(Lcom/local/deepseekshell/LocalToolModules$Module;)V
    .locals 1

    .line 168
    iget-boolean v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->leaving:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x1

    :try_start_0
    invoke-static {p0, p1, v0}, Lcom/local/deepseekshell/LocalToolModules;->set(Landroid/content/Context;Lcom/local/deepseekshell/LocalToolModules$Module;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    invoke-direct {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->refresh()V

    :cond_1
    :goto_1
    return-void
.end method

.method private addTool(Landroid/widget/LinearLayout;Lcom/local/deepseekshell/LocalToolModules$Module;)V
    .locals 17

    .line 146
    move-object/from16 v6, p2

    invoke-direct/range {p0 .. p0}, Lcom/local/deepseekshell/LocalToolsActivity;->vertical()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v4, 0xc

    const/16 v5, 0xc

    const/16 v2, 0x12

    const/16 v3, 0xc

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/LocalToolsActivity;->padding(Landroid/view/View;IIII)V

    move-object v7, v1

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v9, 0x10

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 147
    invoke-direct {v0}, Lcom/local/deepseekshell/LocalToolsActivity;->vertical()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v4, 0xa

    const/4 v5, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/LocalToolsActivity;->padding(Landroid/view/View;IIII)V

    move-object v10, v1

    iget-object v1, v6, Lcom/local/deepseekshell/LocalToolModules$Module;->title:Ljava/lang/String;

    const/high16 v2, 0x41700000    # 15.0f

    const v3, -0xddd3c2

    invoke-direct {v0, v1, v2, v3}, Lcom/local/deepseekshell/LocalToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    const/4 v11, 0x0

    const/4 v12, 0x1

    invoke-virtual {v1, v11, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 148
    iget-object v1, v6, Lcom/local/deepseekshell/LocalToolModules$Module;->description:Ljava/lang/String;

    const/high16 v13, 0x41400000    # 12.0f

    const v14, -0x857b6a

    invoke-direct {v0, v1, v13, v14}, Lcom/local/deepseekshell/LocalToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x6

    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/LocalToolsActivity;->padding(Landroid/view/View;IIII)V

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, 0x0

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v15, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 149
    new-instance v1, Landroid/widget/Switch;

    invoke-direct {v1, v0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u542f\u7528 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v6, Lcom/local/deepseekshell/LocalToolModules$Module;->title:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/Switch;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v15}, Landroid/widget/Switch;->setShowText(Z)V

    const/16 v4, 0x30

    invoke-direct {v0, v4}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/widget/Switch;->setMinHeight(I)V

    invoke-direct {v0, v4}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/Switch;->setMinWidth(I)V

    const/16 v4, 0x26

    invoke-direct {v0, v4}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/Switch;->setSwitchMinWidth(I)V

    invoke-virtual {v1, v15}, Landroid/widget/Switch;->setSplitTrack(Z)V

    .line 150
    new-instance v4, Lcom/local/deepseekshell/LocalToolsActivity$SwitchThumb;

    invoke-direct {v4, v0}, Lcom/local/deepseekshell/LocalToolsActivity$SwitchThumb;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v4}, Landroid/widget/Switch;->setThumbDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Lcom/local/deepseekshell/LocalToolsActivity$SwitchTrack;

    invoke-direct {v4, v0}, Lcom/local/deepseekshell/LocalToolsActivity$SwitchTrack;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v4}, Landroid/widget/Switch;->setTrackDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v4, -0x1

    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/Switch;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    invoke-virtual {v1, v11}, Landroid/widget/Switch;->setTrackTintList(Landroid/content/res/ColorStateList;)V

    invoke-virtual {v6, v0}, Lcom/local/deepseekshell/LocalToolModules$Module;->enabled(Landroid/content/Context;)I

    move-result v5

    if-lez v5, :cond_0

    goto :goto_0

    :cond_0
    move v12, v15

    :goto_0
    invoke-virtual {v1, v12}, Landroid/widget/Switch;->setChecked(Z)V

    move v5, v4

    const/4 v4, 0x4

    move v11, v5

    const/4 v5, 0x0

    move v12, v2

    const/4 v2, 0x4

    move/from16 v16, v3

    const/4 v3, 0x0

    move/from16 v11, v16

    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/LocalToolsActivity;->padding(Landroid/view/View;IIII)V

    .line 151
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x34

    invoke-direct {v0, v3}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result v3

    invoke-direct {v2, v3, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 152
    const-string v2, ""

    const/high16 v3, 0x41300000    # 11.0f

    invoke-direct {v0, v2, v3, v14}, Lcom/local/deepseekshell/LocalToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    const/16 v4, 0x8

    move-object v3, v1

    move-object v1, v2

    const/4 v2, 0x0

    move-object v9, v3

    const/16 v3, 0x8

    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/LocalToolsActivity;->padding(Landroid/view/View;IIII)V

    move-object v14, v1

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v15, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    const-string v1, "\u914d\u7f6e"

    const v2, -0xbe901b

    invoke-direct {v0, v1, v13, v2}, Lcom/local/deepseekshell/LocalToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v2, 0x2c

    invoke-direct {v0, v2}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMinHeight(I)V

    const/16 v2, 0xc

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/LocalToolsActivity;->padding(Landroid/view/View;IIII)V

    invoke-static {v1, v15, v2}, Lcom/local/deepseekshell/MarketUi;->clickable(Landroid/view/View;II)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u914d\u7f6e "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v6, Lcom/local/deepseekshell/LocalToolModules$Module;->title:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v2, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda3;

    invoke-direct {v2, v0, v6}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda3;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;Lcom/local/deepseekshell/LocalToolModules$Module;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {v0, v1}, Lcom/local/deepseekshell/LocalToolsActivity;->feedback(Landroid/view/View;)V

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 154
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v1, p1

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->bindings:Ljava/util/Map;

    iget-object v2, v6, Lcom/local/deepseekshell/LocalToolModules$Module;->id:Ljava/lang/String;

    new-instance v3, Lcom/local/deepseekshell/LocalToolsActivity$Binding;

    invoke-direct {v3, v6, v7, v9, v14}, Lcom/local/deepseekshell/LocalToolsActivity$Binding;-><init>(Lcom/local/deepseekshell/LocalToolModules$Module;Landroid/view/View;Landroid/widget/Switch;Landroid/widget/TextView;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0xa

    const/4 v5, -0x1

    invoke-static {v10, v5, v1}, Lcom/local/deepseekshell/MarketUi;->clickable(Landroid/view/View;II)V

    new-instance v1, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, v9}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda4;-><init>(Landroid/widget/Switch;)V

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 155
    new-instance v1, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, v0, v6}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda5;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;Lcom/local/deepseekshell/LocalToolModules$Module;)V

    invoke-virtual {v9, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 160
    return-void
.end method

.method private backend()V
    .locals 5

    .line 248
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u8de8\u5e94\u7528\u786e\u8ba4\u60ac\u6d6e\u7a97\uff08"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/local/deepseekshell/LocalToolOverlay;->allowed(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "\u5df2\u6388\u6743"

    goto :goto_0

    :cond_0
    const-string v1, "\u672a\u6388\u6743"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u901a\u8fc7 Shizuku \u63a7\u5236"

    const-string v2, "\u7533\u8bf7 Shizuku \u6388\u6743"

    const-string v3, "\u6253\u5f00 Shizuku"

    const-string v4, "\u901a\u8fc7 Root \u63a7\u5236\uff08\u6267\u884c\u65f6\u7533\u8bf7\u6388\u6743\uff09"

    filled-new-array {v1, v2, v3, v4, v0}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Root / Shizuku"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u4e0d\u81ea\u52a8\u63d0\u6743\uff0c\u4e0d\u56de\u9000\u5230\u5176\u4ed6\u540e\u7aef\u3002\u5207\u6362\u540e\u4ecd\u9700\u9010\u4e2a\u5f00\u542f\u5de5\u5177\uff0c\u4e14\u6bcf\u6b21\u63a7\u5236\u52a8\u4f5c\u90fd\u8981\u786e\u8ba4\u3002\u64cd\u4f5c\u5176\u4ed6\u5e94\u7528\u65f6\uff0c\u9700\u5355\u72ec\u5141\u8bb8\u663e\u793a\u5355\u6b21\u786e\u8ba4\u60ac\u6d6e\u7a97\uff1b\u672a\u5141\u8bb8\u5219\u987b\u8fd4\u56de Shell \u786e\u8ba4\u3002"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0, v0}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda13;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;[Ljava/lang/String;)V

    const-string v0, "\u914d\u7f6e"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u5173\u95ed"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-static {v0}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    return-void
.end method

.method private beginListener()V
    .locals 4

    .line 170
    iget-boolean v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->leaving:Z

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 171
    :cond_0
    invoke-static {p0}, Lcom/local/deepseekshell/LocalToolNotifications;->state(Landroid/content/Context;)Lcom/local/deepseekshell/LocalToolNotifications$State;

    move-result-object v0

    .line 172
    sget-object v1, Lcom/local/deepseekshell/LocalToolNotifications$State;->READY:Lcom/local/deepseekshell/LocalToolNotifications$State;

    if-ne v0, v1, :cond_1

    sget-object v0, Lcom/local/deepseekshell/LocalToolModules;->ALL:Ljava/util/LinkedHashMap;

    const-string v1, "notifications_media"

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/local/deepseekshell/LocalToolModules$Module;

    invoke-direct {p0, v0}, Lcom/local/deepseekshell/LocalToolsActivity;->activate(Lcom/local/deepseekshell/LocalToolModules$Module;)V

    return-void

    .line 173
    :cond_1
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/local/deepseekshell/LocalToolsActivity;->pendingListener:Z

    iput-boolean v1, p0, Lcom/local/deepseekshell/LocalToolsActivity;->returningFromAuthorization:Z

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/local/deepseekshell/LocalToolsActivity;->listenerDeadline:J

    .line 174
    :try_start_0
    sget-object v2, Lcom/local/deepseekshell/LocalToolNotifications$State;->WAITING_FOR_SERVICE:Lcom/local/deepseekshell/LocalToolNotifications$State;

    if-ne v0, v2, :cond_2

    invoke-static {p0}, Lcom/local/deepseekshell/LocalToolNotifications;->rebind(Landroid/content/Context;)V

    :cond_2
    invoke-static {p0}, Lcom/local/deepseekshell/LocalToolNotifications;->authorizationIntent(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/LocalToolsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 175
    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->pendingListener:Z

    const-string v0, "\u7cfb\u7edf\u672a\u80fd\u6253\u5f00\u6388\u6743\u6216\u91cd\u8fde\u670d\u52a1\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_0
    invoke-direct {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->refresh()V

    .line 176
    return-void

    .line 170
    :cond_3
    :goto_1
    return-void
.end method

.method private build()V
    .locals 16

    .line 79
    move-object/from16 v0, p0

    invoke-direct {v0}, Lcom/local/deepseekshell/LocalToolsActivity;->vertical()Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->root:Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->root:Landroid/widget/LinearLayout;

    const v2, -0xb0906

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 80
    invoke-virtual {v0}, Lcom/local/deepseekshell/LocalToolsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    invoke-virtual {v0}, Lcom/local/deepseekshell/LocalToolsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v1, v2

    float-to-int v1, v1

    .line 81
    add-int/lit16 v1, v1, -0x2d0

    const/4 v6, 0x2

    div-int/2addr v1, v6

    const/16 v7, 0x12

    invoke-static {v7, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 82
    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->root:Landroid/widget/LinearLayout;

    new-instance v3, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda7;

    invoke-direct {v3, v0, v2}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda7;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;I)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 85
    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->root:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    const/4 v5, 0x0

    move v4, v2

    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/LocalToolsActivity;->padding(Landroid/view/View;IIII)V

    .line 86
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v8, 0x10

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v4, 0x0

    const/4 v5, 0x6

    const/4 v2, 0x0

    const/4 v3, 0x6

    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/LocalToolsActivity;->padding(Landroid/view/View;IIII)V

    .line 87
    move-object v9, v1

    const-string v1, "back"

    const-string v2, "\u8fd4\u56de"

    invoke-direct {v0, v1, v2}, Lcom/local/deepseekshell/LocalToolsActivity;->icon(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageButton;

    move-result-object v1

    new-instance v2, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda8;

    invoke-direct {v2, v0}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda8;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {v0, v1}, Lcom/local/deepseekshell/LocalToolsActivity;->feedback(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x30

    invoke-direct {v0, v10}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v10}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 88
    const-string v1, "\u672c\u5730\u5de5\u5177"

    const/high16 v2, 0x41a80000    # 21.0f

    const v11, -0xddd3c2

    invoke-direct {v0, v1, v2, v11}, Lcom/local/deepseekshell/LocalToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v12, 0x1

    invoke-virtual {v1, v2, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v2, 0x8

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/LocalToolsActivity;->padding(Landroid/view/View;IIII)V

    .line 89
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, 0x0

    const/4 v3, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v2, v13, v3, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    const-string v1, "info"

    const-string v2, "\u672c\u5730\u5de5\u5177\u4f7f\u7528\u8bf4\u660e"

    invoke-direct {v0, v1, v2}, Lcom/local/deepseekshell/LocalToolsActivity;->icon(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageButton;

    move-result-object v1

    new-instance v2, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda9;

    invoke-direct {v2, v0}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda9;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {v0, v1}, Lcom/local/deepseekshell/LocalToolsActivity;->feedback(Landroid/view/View;)V

    .line 92
    new-instance v2, Lcom/local/deepseekshell/LocalToolsActivity$InfoIcon;

    invoke-direct {v2, v0}, Lcom/local/deepseekshell/LocalToolsActivity$InfoIcon;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v10}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v10}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 93
    const-string v1, "\u8ba9\u6a21\u578b\u4f7f\u7528\u624b\u673a\u80fd\u529b\uff0c\u7531\u4f60\u51b3\u5b9a\u6bcf\u4e00\u9879\u6743\u9650\u3002"

    const/high16 v2, 0x41400000    # 12.0f

    const v9, -0x857b6a

    invoke-direct {v0, v1, v2, v9}, Lcom/local/deepseekshell/LocalToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    const/4 v4, 0x0

    const/16 v5, 0xe

    const/16 v2, 0x8

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/LocalToolsActivity;->padding(Landroid/view/View;IIII)V

    iget-object v2, v0, Lcom/local/deepseekshell/LocalToolsActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 94
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/16 v2, 0x8

    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/LocalToolsActivity;->padding(Landroid/view/View;IIII)V

    move-object v8, v1

    const/4 v15, -0x1

    invoke-static {v0, v15, v7}, Lcom/local/deepseekshell/MarketUi;->shape(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 95
    const-string v1, "search"

    const-string v2, "\u641c\u7d22\u5de5\u5177"

    invoke-direct {v0, v1, v2}, Lcom/local/deepseekshell/LocalToolsActivity;->icon(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageButton;

    move-result-object v7

    invoke-virtual {v7, v13}, Landroid/widget/ImageButton;->setFocusable(Z)V

    invoke-virtual {v7, v6}, Landroid/widget/ImageButton;->setImportantForAccessibility(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x24

    invoke-direct {v0, v2}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v10}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->search:Landroid/widget/EditText;

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v1, v12}, Landroid/widget/EditText;->setSingleLine(Z)V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->search:Landroid/widget/EditText;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextSize(F)V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v1, v11}, Landroid/widget/EditText;->setTextColor(I)V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v1, v9}, Landroid/widget/EditText;->setHintTextColor(I)V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->search:Landroid/widget/EditText;

    const-string v2, "\u641c\u7d22\u5de5\u5177\u6216\u529f\u80fd"

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v1, v13}, Landroid/widget/EditText;->setBackgroundColor(I)V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->search:Landroid/widget/EditText;

    const/4 v4, 0x4

    const/4 v2, 0x4

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/LocalToolsActivity;->padding(Landroid/view/View;IIII)V

    .line 97
    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->search:Landroid/widget/EditText;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 98
    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->search:Landroid/widget/EditText;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x32

    invoke-direct {v0, v3}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result v3

    invoke-direct {v2, v13, v3, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    const-string v1, "clear"

    const-string v2, "\u6e05\u9664\u641c\u7d22"

    invoke-direct {v0, v1, v2}, Lcom/local/deepseekshell/LocalToolsActivity;->icon(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageButton;

    move-result-object v6

    const/16 v11, 0x8

    invoke-virtual {v6, v11}, Landroid/widget/ImageButton;->setVisibility(I)V

    new-instance v1, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1, v0}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda10;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;)V

    invoke-virtual {v6, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x2c

    invoke-direct {v0, v2}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v10}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    new-instance v1, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1, v0}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda11;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;)V

    invoke-virtual {v7, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 101
    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 102
    const-string v1, ""

    const/high16 v2, 0x41300000    # 11.0f

    invoke-direct {v0, v1, v2, v9}, Lcom/local/deepseekshell/LocalToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->searchCount:Landroid/widget/TextView;

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->searchCount:Landroid/widget/TextView;

    const/16 v4, 0x8

    const/16 v2, 0x8

    const/16 v3, 0xa

    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/LocalToolsActivity;->padding(Landroid/view/View;IIII)V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->searchCount:Landroid/widget/TextView;

    invoke-virtual {v1, v11}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->root:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/local/deepseekshell/LocalToolsActivity;->searchCount:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 103
    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->search:Landroid/widget/EditText;

    new-instance v2, Lcom/local/deepseekshell/LocalToolsActivity$1;

    invoke-direct {v2, v0, v6}, Lcom/local/deepseekshell/LocalToolsActivity$1;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;Landroid/widget/ImageButton;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 108
    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->search:Landroid/widget/EditText;

    new-instance v2, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda12;

    invoke-direct {v2, v0}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda12;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 109
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->scroll:Landroid/widget/ScrollView;

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, v12}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, v13}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, v12}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->scroll:Landroid/widget/ScrollView;

    const/4 v4, 0x0

    const/16 v5, 0x18

    const/4 v2, 0x0

    const/16 v3, 0xe

    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/LocalToolsActivity;->padding(Landroid/view/View;IIII)V

    .line 110
    invoke-direct {v0}, Lcom/local/deepseekshell/LocalToolsActivity;->vertical()Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->content:Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->scroll:Landroid/widget/ScrollView;

    iget-object v2, v0, Lcom/local/deepseekshell/LocalToolsActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->root:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/local/deepseekshell/LocalToolsActivity;->scroll:Landroid/widget/ScrollView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v15, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Lcom/local/deepseekshell/LocalToolsActivity;->setContentView(Landroid/view/View;)V

    .line 111
    invoke-direct {v0}, Lcom/local/deepseekshell/LocalToolsActivity;->render()V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->requestFocus()Z

    .line 112
    return-void
.end method

.method private closePage()V
    .locals 0

    .line 64
    invoke-super {p0}, Landroid/app/Activity;->finish()V

    invoke-static {p0}, Lcom/local/deepseekshell/UiMotion;->noSystemTransition(Landroid/app/Activity;)V

    return-void
.end method

.method private confirmModule(Lcom/local/deepseekshell/LocalToolModules$Module;)V
    .locals 9

    .line 162
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p1, Lcom/local/deepseekshell/LocalToolModules$Module;->description:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\n\u5c06\u540c\u65f6\u5f00\u542f\u4ee5\u4e0b "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Lcom/local/deepseekshell/LocalToolModules$Module;->tools:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u9879\u80fd\u529b\uff1a\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/local/deepseekshell/LocalToolModules$Module;->contents()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u5de5\u5177\u7ed3\u679c\u4f1a\u4ea4\u7ed9\u4f60\u5f53\u524d\u914d\u7f6e\u7684\u6a21\u578b\u670d\u52a1\u3002\u6d89\u53ca\u53d1\u9001\u3001\u4fee\u6539\u3001\u5220\u9664\u6216\u8bbe\u5907\u63a7\u5236\u65f6\uff0c\u6bcf\u6b21\u6267\u884c\u4ecd\u4f1a\u518d\u6b21\u786e\u8ba4\u3002"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 163
    invoke-virtual {p1}, Lcom/local/deepseekshell/LocalToolModules$Module;->listener()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\n\u901a\u77e5\u548c\u5a92\u4f53\u5171\u7528\u7cfb\u7edf\u76d1\u542c\u670d\u52a1\u3002\u786e\u8ba4\u540e\u68c0\u67e5\u7cfb\u7edf\u6388\u6743\u53ca\u771f\u5b9e\u8fde\u63a5\uff1b\u5c1a\u672a\u8fde\u63a5\u65f6\u4e0d\u4f1a\u63d0\u524d\u5f00\u542f\u3002"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 164
    :cond_0
    const/high16 v1, 0x41500000    # 13.0f

    const v2, -0xddd3c2

    invoke-direct {p0, v0, v1, v2}, Lcom/local/deepseekshell/LocalToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v4

    const/16 v7, 0x18

    const/16 v8, 0xc

    const/16 v5, 0x18

    const/16 v6, 0xc

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lcom/local/deepseekshell/LocalToolsActivity;->padding(Landroid/view/View;IIII)V

    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 165
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/local/deepseekshell/LocalToolModules$Module;->dangerous()Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v4, "\u26a0\ufe0f "

    goto :goto_0

    :cond_1
    const-string v4, ""

    :goto_0
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\u5f00\u542f"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p1, Lcom/local/deepseekshell/LocalToolModules$Module;->title:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\uff1f"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/local/deepseekshell/LocalToolModules$Module;->listener()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "\u540c\u610f\u5e76\u7ee7\u7eed"

    goto :goto_1

    :cond_2
    const-string v2, "\u5f00\u542f\u6574\u4e2a\u6a21\u5757"

    :goto_1
    new-instance v4, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda14;

    invoke-direct {v4, p0, p1}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda14;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;Lcom/local/deepseekshell/LocalToolModules$Module;)V

    invoke-virtual {v1, v2, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u53d6\u6d88"

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v1

    .line 166
    invoke-virtual {v0}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const/16 v2, 0x154

    invoke-direct {p0, v2}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result v2

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    div-int/lit8 v4, v4, 0x2

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p1}, Lcom/local/deepseekshell/LocalToolModules$Module;->dangerous()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p1}, Lcom/local/deepseekshell/LocalToolModules$Module;->listener()Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    invoke-static {v1}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    goto :goto_3

    :cond_4
    :goto_2
    invoke-static {v1}, Lcom/local/deepseekshell/LocalToolBridge;->warning(Landroid/app/AlertDialog;)V

    .line 167
    :goto_3
    return-void
.end method

.method private continueListener()V
    .locals 5

    .line 178
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolsActivity;->listenerPoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-boolean v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->pendingListener:Z

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->leaving:Z

    if-nez v0, :cond_6

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 179
    :cond_0
    invoke-static {p0}, Lcom/local/deepseekshell/LocalToolNotifications;->state(Landroid/content/Context;)Lcom/local/deepseekshell/LocalToolNotifications$State;

    move-result-object v0

    .line 180
    sget-object v1, Lcom/local/deepseekshell/LocalToolNotifications$State;->READY:Lcom/local/deepseekshell/LocalToolNotifications$State;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    iput-boolean v2, p0, Lcom/local/deepseekshell/LocalToolsActivity;->pendingListener:Z

    iput-boolean v2, p0, Lcom/local/deepseekshell/LocalToolsActivity;->returningFromAuthorization:Z

    sget-object v0, Lcom/local/deepseekshell/LocalToolModules;->ALL:Ljava/util/LinkedHashMap;

    const-string v1, "notifications_media"

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/local/deepseekshell/LocalToolModules$Module;

    invoke-direct {p0, v0}, Lcom/local/deepseekshell/LocalToolsActivity;->activate(Lcom/local/deepseekshell/LocalToolModules$Module;)V

    return-void

    .line 181
    :cond_1
    iget-boolean v1, p0, Lcom/local/deepseekshell/LocalToolsActivity;->returningFromAuthorization:Z

    if-eqz v1, :cond_3

    iput-boolean v2, p0, Lcom/local/deepseekshell/LocalToolsActivity;->returningFromAuthorization:Z

    sget-object v1, Lcom/local/deepseekshell/LocalToolNotifications$State;->NEEDS_AUTHORIZATION:Lcom/local/deepseekshell/LocalToolNotifications$State;

    if-ne v0, v1, :cond_2

    iput-boolean v2, p0, Lcom/local/deepseekshell/LocalToolsActivity;->pendingListener:Z

    const-string v0, "\u672a\u83b7\u5f97\u901a\u77e5\u8bbf\u95ee\u6388\u6743\uff0c\u76d1\u542c\u529f\u80fd\u6682\u4e0d\u53ef\u7528"

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-direct {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->refresh()V

    return-void

    :cond_2
    invoke-static {p0}, Lcom/local/deepseekshell/LocalToolNotifications;->rebind(Landroid/content/Context;)V

    .line 182
    :cond_3
    iget-wide v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->listenerDeadline:J

    const-wide/16 v3, 0x0

    cmp-long v0, v0, v3

    if-nez v0, :cond_4

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v3, 0x3a98

    add-long/2addr v0, v3

    iput-wide v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->listenerDeadline:J

    .line 183
    :cond_4
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v3, p0, Lcom/local/deepseekshell/LocalToolsActivity;->listenerDeadline:J

    cmp-long v0, v0, v3

    if-ltz v0, :cond_5

    iput-boolean v2, p0, Lcom/local/deepseekshell/LocalToolsActivity;->pendingListener:Z

    const-string v0, "\u76d1\u542c\u670d\u52a1\u4ecd\u672a\u8fde\u63a5\uff0c\u529f\u80fd\u6682\u4e0d\u53ef\u7528\uff1b\u53ef\u70b9\u51fb\u914d\u7f6e\u91cd\u8fde"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-direct {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->refresh()V

    return-void

    .line 184
    :cond_5
    invoke-direct {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->refresh()V

    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolsActivity;->listenerPoll:Ljava/lang/Runnable;

    const-wide/16 v2, 0x190

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 185
    return-void

    .line 178
    :cond_6
    :goto_0
    return-void
.end method

.method private dp(I)I
    .locals 0

    .line 39
    invoke-static {p0, p1}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result p1

    return p1
.end method

.method private feedback(Landroid/view/View;)V
    .locals 1

    .line 69
    new-instance v0, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 77
    return-void
.end method

.method private icon(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageButton;
    .locals 1

    .line 66
    invoke-static {p0, p1, p2}, Lcom/local/deepseekshell/MarketUi;->icon(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageButton;

    move-result-object p1

    const/4 p2, 0x0

    const/16 v0, 0x18

    invoke-static {p1, p2, v0}, Lcom/local/deepseekshell/MarketUi;->clickable(Landroid/view/View;II)V

    return-object p1
.end method

.method private instructions()V
    .locals 3

    .line 114
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u7531\u4f60\u7ba1\u7406\u5de5\u5177\u6743\u9650"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 115
    const-string v1, "\u76f8\u5173\u5de5\u5177\u5171\u7528\u6a21\u5757\u603b\u5f00\u5173\uff0c\u5217\u8868\u59cb\u7ec8\u5c55\u5f00\u3002\u6253\u5f00\u6a21\u5757\u4f1a\u5141\u8bb8\u5176\u5217\u51fa\u7684\u5168\u90e8\u80fd\u529b\uff1b\u6d4f\u89c8\u4e0d\u4f1a\u5f00\u542f\u529f\u80fd\uff0c\u4e5f\u4e0d\u4f1a\u96c6\u4e2d\u7533\u8bf7\u7cfb\u7edf\u6743\u9650\u3002\n\n\u5de5\u5177\u7ed3\u679c\u4f1a\u53d1\u9001\u7ed9\u4f60\u5f53\u524d\u914d\u7f6e\u7684\u6a21\u578b\u670d\u52a1\uff0c\u800c\u4e0d\u662f Shell \u670d\u52a1\u5668\u3002\u8bf7\u786e\u8ba4\u4f60\u4fe1\u4efb\u8be5\u670d\u52a1\u5546\u3002\n\n\u5173\u95ed\u5de5\u5177\u540e\uff0c\u5373\u4f7f\u7cfb\u7edf\u6388\u6743\u4ecd\u4fdd\u7559\uff0c\u6a21\u578b\u4e5f\u4e0d\u80fd\u7ee7\u7eed\u8c03\u7528\u5b83\u3002\u53d1\u9001\u3001\u4fee\u6539\u3001\u5220\u9664\u4e0e\u8bbe\u5907\u63a7\u5236\u4ecd\u4f1a\u5728\u6bcf\u6b21\u6267\u884c\u524d\u5c55\u793a\u53c2\u6570\u5e76\u8be2\u95ee\u4f60\u3002\n\n\u64cd\u4f5c\u5931\u8d25\u6216\u8d85\u65f6\u53ef\u80fd\u5df2\u4ea7\u751f\u90e8\u5206\u6548\u679c\uff0c\u4e0d\u4f1a\u81ea\u52a8\u91cd\u8bd5\u3002Root\u3001Shizuku\u3001SIM \u5361\u4e0e\u4f20\u611f\u5668\u7b49\u80fd\u529b\u53d6\u51b3\u4e8e\u5f53\u524d\u8bbe\u5907\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 116
    const-string v1, "\u77e5\u9053\u4e86"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-static {v0}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    .line 117
    return-void
.end method

.method static synthetic lambda$addTool$1(Landroid/widget/Switch;Landroid/view/View;)V
    .locals 0

    .line 154
    invoke-virtual {p0}, Landroid/widget/Switch;->isChecked()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Landroid/widget/Switch;->setChecked(Z)V

    return-void
.end method

.method static synthetic lambda$feedback$0(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 70
    invoke-static {}, Lcom/local/deepseekshell/LocalToolsActivity;->motionAllowed()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 71
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    .line 72
    const/4 v0, 0x1

    if-nez p1, :cond_0

    invoke-static {p0, v0}, Lcom/local/deepseekshell/UiMotion;->press(Landroid/view/View;Z)V

    goto :goto_0

    .line 73
    :cond_0
    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    :cond_1
    invoke-static {p0, v1}, Lcom/local/deepseekshell/UiMotion;->press(Landroid/view/View;Z)V

    .line 75
    :cond_2
    :goto_0
    return v1
.end method

.method private manage(Lcom/local/deepseekshell/LocalToolCatalog$Entry;)V
    .locals 3

    .line 240
    :try_start_0
    iget-object v0, p1, Lcom/local/deepseekshell/LocalToolCatalog$Entry;->group:Ljava/lang/String;

    const-string v1, "control"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->backend()V

    return-void

    .line 241
    :cond_0
    iget-object v0, p1, Lcom/local/deepseekshell/LocalToolCatalog$Entry;->group:Ljava/lang/String;

    const-string v1, "notifications"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, p1, Lcom/local/deepseekshell/LocalToolCatalog$Entry;->group:Ljava/lang/String;

    const-string v1, "media"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_1

    .line 242
    :cond_1
    iget-object v0, p1, Lcom/local/deepseekshell/LocalToolCatalog$Entry;->group:Ljava/lang/String;

    const-string v1, "usage"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.USAGE_ACCESS_SETTINGS"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/LocalToolsActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 243
    :cond_2
    iget-object v0, p1, Lcom/local/deepseekshell/LocalToolCatalog$Entry;->group:Ljava/lang/String;

    const-string v1, "files"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.OPEN_DOCUMENT_TREE"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/16 v0, 0xc3

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/16 v0, 0x3a3

    invoke-virtual {p0, p1, v0}, Lcom/local/deepseekshell/LocalToolsActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    .line 244
    :cond_3
    iget-object v0, p1, Lcom/local/deepseekshell/LocalToolCatalog$Entry;->group:Ljava/lang/String;

    const-string v1, "library"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "\u9009\u62e9\u5a92\u4f53\u6388\u6743"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u7167\u7247"

    const-string v1, "\u89c6\u9891"

    const-string v2, "\u97f3\u9891"

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda24;

    invoke-direct {v1, p0}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda24;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;)V

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-static {p1}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    return-void

    .line 245
    :cond_4
    invoke-static {p1}, Lcom/local/deepseekshell/LocalToolsActivity;->permissions(Lcom/local/deepseekshell/LocalToolCatalog$Entry;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    if-lez v0, :cond_5

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/LocalToolsActivity;->request([Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    const-string p1, "\u672c\u5de5\u5177\u4e0d\u9700\u8981\u989d\u5916 Android \u8fd0\u884c\u65f6\u6743\u9650\uff1b\u6267\u884c\u65f6\u4ecd\u68c0\u67e5\u5f00\u5173"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 246
    :goto_0
    goto :goto_2

    .line 241
    :cond_6
    :goto_1
    sget-object p1, Lcom/local/deepseekshell/LocalToolModules;->ALL:Ljava/util/LinkedHashMap;

    const-string v0, "notifications_media"

    invoke-virtual {p1, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/local/deepseekshell/LocalToolModules$Module;

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/LocalToolsActivity;->confirmModule(Lcom/local/deepseekshell/LocalToolModules$Module;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 246
    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7cfb\u7edf\u65e0\u6cd5\u6253\u5f00\u8be5\u8bbe\u7f6e\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_2
    return-void
.end method

.method private manageModule(Lcom/local/deepseekshell/LocalToolModules$Module;)V
    .locals 9

    .line 187
    invoke-virtual {p1}, Lcom/local/deepseekshell/LocalToolModules$Module;->listener()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->pendingListener:Z

    if-eqz v0, :cond_0

    iput-boolean v1, p0, Lcom/local/deepseekshell/LocalToolsActivity;->pendingListener:Z

    iget-object p1, p0, Lcom/local/deepseekshell/LocalToolsActivity;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->listenerPoll:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->refresh()V

    const-string p1, "\u5df2\u53d6\u6d88\u7b49\u5f85\uff0c\u672a\u7ee7\u7eed\u5f00\u542f"

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/LocalToolsActivity;->confirmModule(Lcom/local/deepseekshell/LocalToolModules$Module;)V

    :goto_0
    return-void

    .line 188
    :cond_1
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 189
    iget-object v2, p1, Lcom/local/deepseekshell/LocalToolModules$Module;->tools:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/local/deepseekshell/LocalToolCatalog$Entry;

    .line 190
    iget-object v4, v3, Lcom/local/deepseekshell/LocalToolCatalog$Entry;->group:Ljava/lang/String;

    const-string v5, "control"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    new-instance v3, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda17;

    invoke-direct {v3, p0}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda17;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;)V

    const-string v4, "Root / Shizuku \u4e0e\u786e\u8ba4\u60ac\u6d6e\u7a97"

    invoke-virtual {v0, v4, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 191
    :cond_2
    iget-object v4, v3, Lcom/local/deepseekshell/LocalToolCatalog$Entry;->group:Ljava/lang/String;

    const-string v5, "usage"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    new-instance v4, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda18;

    invoke-direct {v4, p0, v3}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda18;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;Lcom/local/deepseekshell/LocalToolCatalog$Entry;)V

    const-string v3, "\u4f7f\u7528\u60c5\u51b5\u8bbf\u95ee"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 192
    :cond_3
    iget-object v4, v3, Lcom/local/deepseekshell/LocalToolCatalog$Entry;->group:Ljava/lang/String;

    const-string v5, "files"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    new-instance v4, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda19;

    invoke-direct {v4, p0, v3}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda19;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;Lcom/local/deepseekshell/LocalToolCatalog$Entry;)V

    const-string v3, "\u6388\u6743\u6587\u4ef6\u5939"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 193
    :cond_4
    iget-object v4, v3, Lcom/local/deepseekshell/LocalToolCatalog$Entry;->group:Ljava/lang/String;

    const-string v5, "library"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    new-instance v4, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda20;

    invoke-direct {v4, p0, v3}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda20;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;Lcom/local/deepseekshell/LocalToolCatalog$Entry;)V

    const-string v3, "\u7167\u7247\u3001\u89c6\u9891\u4e0e\u97f3\u9891"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 194
    :cond_5
    invoke-static {v3}, Lcom/local/deepseekshell/LocalToolsActivity;->permissions(Lcom/local/deepseekshell/LocalToolCatalog$Entry;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    move v5, v1

    :goto_2
    if-ge v5, v4, :cond_6

    aget-object v6, v3, v5

    invoke-direct {p0, v6}, Lcom/local/deepseekshell/LocalToolsActivity;->permissionTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda21;

    invoke-direct {v8, p0, v6}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda21;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v7, v8}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 195
    :cond_6
    :goto_3
    goto :goto_1

    .line 196
    :cond_7
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_8

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Lcom/local/deepseekshell/LocalToolModules$Module;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u5305\u542b\u7684\u80fd\u529b"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/local/deepseekshell/LocalToolModules$Module;->contents()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\n\u8fd9\u4e9b\u529f\u80fd\u65e0\u9700\u989d\u5916\u7cfb\u7edf\u6388\u6743\uff1b\u5371\u9669\u64cd\u4f5c\u4ecd\u987b\u6bcf\u6b21\u786e\u8ba4\u3002"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u77e5\u9053\u4e86"

    invoke-virtual {p1, v0, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-static {p1}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    return-void

    .line 197
    :cond_8
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v2, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u914d\u7f6e"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object p1, p1, Lcom/local/deepseekshell/LocalToolModules$Module;->title:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v2, "\u7cfb\u7edf\u6388\u6743\u6309\u9700\u9009\u62e9\uff0c\u603b\u5f00\u5173\u63a7\u5236\u6574\u4e2a\u6a21\u5757\u3002"

    invoke-virtual {p1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v2, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda22;

    invoke-direct {v2, p0, v1, v0}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda22;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;[Ljava/lang/String;Ljava/util/LinkedHashMap;)V

    const-string v0, "\u9009\u62e9\u6388\u6743"

    invoke-virtual {p1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u5173\u95ed"

    invoke-virtual {p1, v0, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-static {p1}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    .line 198
    return-void
.end method

.method static motionAllowed()Z
    .locals 1

    .line 43
    invoke-static {}, Lcom/local/deepseekshell/UiMotion;->enabled()Z

    move-result v0

    return v0
.end method

.method private padding(Landroid/view/View;IIII)V
    .locals 0

    .line 41
    invoke-direct {p0, p2}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result p2

    invoke-direct {p0, p3}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result p3

    invoke-direct {p0, p4}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result p4

    invoke-direct {p0, p5}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result p5

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method private permissionTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 200
    const-string v0, "READ_CONTACTS"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "\u8bfb\u53d6\u8054\u7cfb\u4eba"

    return-object p1

    :cond_0
    const-string v0, "WRITE_CONTACTS"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "\u4fee\u6539\u8054\u7cfb\u4eba"

    return-object p1

    :cond_1
    const-string v0, "READ_CALENDAR"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p1, "\u8bfb\u53d6\u65e5\u5386"

    return-object p1

    :cond_2
    const-string v0, "WRITE_CALENDAR"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p1, "\u4fee\u6539\u65e5\u5386"

    return-object p1

    .line 201
    :cond_3
    const-string v0, "READ_SMS"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p1, "\u8bfb\u53d6\u77ed\u4fe1"

    return-object p1

    :cond_4
    const-string v0, "SEND_SMS"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p1, "\u53d1\u9001\u77ed\u4fe1"

    return-object p1

    :cond_5
    const-string v0, "CALL_PHONE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string p1, "\u76f4\u63a5\u62e8\u6253\u7535\u8bdd"

    return-object p1

    :cond_6
    const-string v0, "ACCESS_FINE_LOCATION"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string p1, "\u7cbe\u786e\u4f4d\u7f6e"

    return-object p1

    :cond_7
    const-string v0, "ACCESS_COARSE_LOCATION"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_8

    const-string p1, "\u5927\u81f4\u4f4d\u7f6e"

    return-object p1

    :cond_8
    const-string p1, "\u8fd0\u52a8\u4e0e\u6d3b\u52a8\u8bc6\u522b"

    return-object p1
.end method

.method static permissions(Lcom/local/deepseekshell/LocalToolCatalog$Entry;)[Ljava/lang/String;
    .locals 4

    .line 237
    iget-object p0, p0, Lcom/local/deepseekshell/LocalToolCatalog$Entry;->name:Ljava/lang/String;

    const-string v0, "query_contacts"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "android.permission.READ_CONTACTS"

    if-eqz v0, :cond_0

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string v0, "contact_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    const-string v0, "contact_update"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const-string v0, "android.permission.WRITE_CONTACTS"

    const/4 v3, 0x1

    if-eqz p0, :cond_1

    const/4 p0, 0x2

    new-array p0, p0, [Ljava/lang/String;

    aput-object v1, p0, v2

    aput-object v0, p0, v3

    goto :goto_0

    :cond_1
    new-array p0, v3, [Ljava/lang/String;

    aput-object v0, p0, v2

    :goto_0
    return-object p0

    :cond_2
    const-string v0, "calendar_query"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "calendar_list"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    const-string v0, "calendar_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p0, "android.permission.WRITE_CALENDAR"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    const-string v0, "get_device_location"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p0, "android.permission.ACCESS_COARSE_LOCATION"

    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    const-string v0, "sms_query"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string p0, "android.permission.READ_SMS"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_6
    const-string v0, "sms_send"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string p0, "android.permission.SEND_SMS"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7
    const-string v0, "phone_call"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string p0, "android.permission.CALL_PHONE"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_8
    const-string v0, "read_device_sensor"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1d

    if-lt p0, v0, :cond_9

    const-string p0, "android.permission.ACTIVITY_RECOGNITION"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_9
    new-array p0, v2, [Ljava/lang/String;

    return-object p0

    :cond_a
    :goto_1
    const-string p0, "android.permission.READ_CALENDAR"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private refresh()V
    .locals 9

    .line 204
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->counts:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/local/deepseekshell/LocalToolCatalog;->ENTRIES:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {p0, v3}, Lcom/local/deepseekshell/LocalToolCatalog;->enabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 205
    :cond_2
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->counts:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/local/deepseekshell/LocalToolModules;->ALL:Ljava/util/LinkedHashMap;

    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u4e2a\u6a21\u5757 \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/local/deepseekshell/LocalToolCatalog;->ENTRIES:Ljava/util/LinkedHashMap;

    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u9879\u5de5\u5177\uff0c\u5df2\u5f00 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u9879"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 206
    invoke-static {p0}, Lcom/local/deepseekshell/LocalToolControl;->backend(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/local/deepseekshell/LocalToolsActivity;->backendLabel:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u8bbe\u5907\u63a7\u5236\u670d\u52a1   "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "root"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const-string v7, "Root"

    const-string v8, "Shizuku"

    if-eqz v6, :cond_3

    move-object v6, v7

    goto :goto_1

    :cond_3
    move-object v6, v8

    :goto_1
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "   \u00b7   \u914d\u7f6e"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Lcom/local/deepseekshell/LocalToolsActivity;->backendLabel:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u914d\u7f6e\u8bbe\u5907\u63a7\u5236\u670d\u52a1\uff0c\u5f53\u524d"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_2

    :cond_4
    move-object v7, v8

    :goto_2
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->changingSwitch:Z

    .line 207
    iget-object v2, p0, Lcom/local/deepseekshell/LocalToolsActivity;->bindings:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/local/deepseekshell/LocalToolsActivity$Binding;

    iget-object v5, v4, Lcom/local/deepseekshell/LocalToolsActivity$Binding;->module:Lcom/local/deepseekshell/LocalToolModules$Module;

    invoke-virtual {v5, p0}, Lcom/local/deepseekshell/LocalToolModules$Module;->enabled(Landroid/content/Context;)I

    move-result v5

    iget-object v6, v4, Lcom/local/deepseekshell/LocalToolsActivity$Binding;->module:Lcom/local/deepseekshell/LocalToolModules$Module;

    iget-object v6, v6, Lcom/local/deepseekshell/LocalToolModules$Module;->tools:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    iget-object v7, v4, Lcom/local/deepseekshell/LocalToolsActivity$Binding;->toggle:Landroid/widget/Switch;

    if-lez v5, :cond_5

    move v8, v0

    goto :goto_4

    :cond_5
    move v8, v1

    :goto_4
    invoke-virtual {v7, v8}, Landroid/widget/Switch;->setChecked(Z)V

    if-nez v5, :cond_6

    const-string v5, "\u672a\u5f00\u542f"

    goto :goto_6

    :cond_6
    if-ne v5, v6, :cond_7

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u5df2\u5f00\u542f\u5168\u90e8 "

    goto :goto_5

    :cond_7
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u4fdd\u7559\u539f\u8bbe\u7f6e\uff1a\u5df2\u5f00 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " / "

    :goto_5
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 208
    :goto_6
    iget-object v6, v4, Lcom/local/deepseekshell/LocalToolsActivity$Binding;->module:Lcom/local/deepseekshell/LocalToolModules$Module;

    invoke-virtual {v6}, Lcom/local/deepseekshell/LocalToolModules$Module;->listener()Z

    move-result v6

    if-eqz v6, :cond_9

    iget-boolean v6, p0, Lcom/local/deepseekshell/LocalToolsActivity;->pendingListener:Z

    if-eqz v6, :cond_8

    const-string v5, "\u6b63\u5728\u7b49\u5f85\u6388\u6743\u6216\u670d\u52a1\u8fde\u63a5 \u00b7 \u70b9\u51fb\u914d\u7f6e\u53d6\u6d88"

    goto :goto_7

    :cond_8
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u00b7 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {p0}, Lcom/local/deepseekshell/LocalToolNotifications;->status(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_7

    :cond_9
    iget-object v6, v4, Lcom/local/deepseekshell/LocalToolsActivity$Binding;->module:Lcom/local/deepseekshell/LocalToolModules$Module;

    invoke-virtual {v6}, Lcom/local/deepseekshell/LocalToolModules$Module;->dangerous()Z

    move-result v6

    if-eqz v6, :cond_a

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u00b7 \u5371\u9669\u64cd\u4f5c\u9010\u6b21\u786e\u8ba4"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_a
    :goto_7
    iget-object v4, v4, Lcom/local/deepseekshell/LocalToolsActivity$Binding;->status:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 209
    goto/16 :goto_3

    :cond_b
    iput-boolean v1, p0, Lcom/local/deepseekshell/LocalToolsActivity;->changingSwitch:Z

    .line 210
    return-void
.end method

.method private render()V
    .locals 17

    .line 119
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->content:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_b

    invoke-virtual {v0}, Lcom/local/deepseekshell/LocalToolsActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_b

    iget-boolean v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->leaving:Z

    if-eqz v1, :cond_0

    goto/16 :goto_5

    .line 120
    :cond_0
    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->bindings:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->groupCounts:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 121
    invoke-direct {v0}, Lcom/local/deepseekshell/LocalToolsActivity;->vertical()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v4, 0x12

    const/16 v5, 0x10

    const/16 v2, 0x12

    const/16 v3, 0x10

    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/LocalToolsActivity;->padding(Landroid/view/View;IIII)V

    move-object v6, v1

    const v7, -0x150f01

    const/16 v8, 0x16

    invoke-static {v0, v7, v8}, Lcom/local/deepseekshell/MarketUi;->shape(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 122
    const-string v1, "\u6309\u9700\u5f00\u542f \u00b7 \u64cd\u4f5c\u7531\u4f60\u786e\u8ba4"

    const/high16 v2, 0x41300000    # 11.0f

    const v9, -0xbe901b

    invoke-direct {v0, v1, v2, v9}, Lcom/local/deepseekshell/LocalToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 123
    const/high16 v1, 0x41800000    # 16.0f

    const v2, -0xddd3c2

    const-string v10, ""

    invoke-direct {v0, v10, v1, v2}, Lcom/local/deepseekshell/LocalToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->counts:Landroid/widget/TextView;

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->counts:Landroid/widget/TextView;

    const/4 v11, 0x0

    const/4 v12, 0x1

    invoke-virtual {v1, v11, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->counts:Landroid/widget/TextView;

    const/4 v4, 0x0

    const/16 v5, 0xa

    const/4 v2, 0x0

    const/4 v3, 0x6

    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/LocalToolsActivity;->padding(Landroid/view/View;IIII)V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->counts:Landroid/widget/TextView;

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 124
    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {v0, v10, v1, v9}, Lcom/local/deepseekshell/LocalToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->backendLabel:Landroid/widget/TextView;

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->backendLabel:Landroid/widget/TextView;

    const/16 v2, 0x2c

    invoke-direct {v0, v2}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMinHeight(I)V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->backendLabel:Landroid/widget/TextView;

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 125
    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->backendLabel:Landroid/widget/TextView;

    const/16 v2, 0xc

    invoke-static {v1, v7, v2}, Lcom/local/deepseekshell/MarketUi;->clickable(Landroid/view/View;II)V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->backendLabel:Landroid/widget/TextView;

    new-instance v2, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda0;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->backendLabel:Landroid/widget/TextView;

    invoke-direct {v0, v1}, Lcom/local/deepseekshell/LocalToolsActivity;->feedback(Landroid/view/View;)V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->backendLabel:Landroid/widget/TextView;

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 126
    nop

    .line 127
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    sget-object v2, Lcom/local/deepseekshell/LocalToolModules;->ALL:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/local/deepseekshell/LocalToolModules$Module;

    iget-object v3, v3, Lcom/local/deepseekshell/LocalToolModules$Module;->section:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 128
    :cond_1
    invoke-virtual {v1}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v7, 0x0

    move v1, v7

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/high16 v9, 0x41500000    # 13.0f

    const/4 v10, -0x1

    const/16 v13, 0x12

    const v14, -0x857b6a

    if-eqz v2, :cond_8

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 129
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    sget-object v3, Lcom/local/deepseekshell/LocalToolModules;->ALL:Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/local/deepseekshell/LocalToolModules$Module;

    iget-object v5, v4, Lcom/local/deepseekshell/LocalToolModules$Module;->section:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    iget-object v5, v0, Lcom/local/deepseekshell/LocalToolsActivity;->query:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3

    iget-object v5, v0, Lcom/local/deepseekshell/LocalToolsActivity;->query:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/local/deepseekshell/LocalToolModules$Module;->matches(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    :cond_3
    invoke-interface {v15, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 130
    :cond_4
    invoke-interface {v15}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_5

    goto :goto_1

    :cond_5
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v3

    add-int v16, v1, v3

    .line 131
    invoke-direct {v0, v2, v9, v14}, Lcom/local/deepseekshell/LocalToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v11, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 v4, 0x8

    const/16 v5, 0xa

    const/16 v2, 0x8

    const/16 v3, 0x18

    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/LocalToolsActivity;->padding(Landroid/view/View;IIII)V

    iget-object v2, v0, Lcom/local/deepseekshell/LocalToolsActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 132
    invoke-direct {v0}, Lcom/local/deepseekshell/LocalToolsActivity;->vertical()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-static {v0, v10, v8}, Lcom/local/deepseekshell/MarketUi;->shape(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V

    iget-object v2, v0, Lcom/local/deepseekshell/LocalToolsActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 133
    move v2, v7

    :goto_3
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_7

    .line 134
    if-lez v2, :cond_6

    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v4, -0xf0d0a

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v12}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result v5

    invoke-direct {v4, v10, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {v0, v13}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v13}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result v9

    invoke-virtual {v4, v5, v7, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    :cond_6
    invoke-interface {v15, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/local/deepseekshell/LocalToolModules$Module;

    invoke-direct {v0, v1, v3}, Lcom/local/deepseekshell/LocalToolsActivity;->addTool(Landroid/widget/LinearLayout;Lcom/local/deepseekshell/LocalToolModules$Module;)V

    .line 133
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 137
    :cond_7
    move/from16 v1, v16

    goto/16 :goto_1

    .line 138
    :cond_8
    iget-object v2, v0, Lcom/local/deepseekshell/LocalToolsActivity;->searchCount:Landroid/widget/TextView;

    iget-object v3, v0, Lcom/local/deepseekshell/LocalToolsActivity;->query:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_9

    const/16 v3, 0x8

    goto :goto_4

    :cond_9
    move v3, v7

    :goto_4
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v2, v0, Lcom/local/deepseekshell/LocalToolsActivity;->searchCount:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u627e\u5230 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u4e2a\u80fd\u529b\u6a21\u5757"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 139
    const/16 v6, 0x11

    if-nez v1, :cond_a

    const-string v1, "\u6ca1\u6709\u627e\u5230\u76f8\u5173\u5de5\u5177\n\u6362\u4e00\u4e2a\u540d\u79f0\u6216\u529f\u80fd\u8bd5\u8bd5"

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {v0, v1, v2, v14}, Lcom/local/deepseekshell/LocalToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v4, 0xc

    const/16 v5, 0x2c

    const/16 v2, 0xc

    const/16 v3, 0x2c

    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/LocalToolsActivity;->padding(Landroid/view/View;IIII)V

    iget-object v2, v0, Lcom/local/deepseekshell/LocalToolsActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 140
    :cond_a
    const-string v1, "\u5173\u95ed\u5168\u90e8\u672c\u5730\u5de5\u5177"

    invoke-direct {v0, v1, v9, v14}, Lcom/local/deepseekshell/LocalToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v2, 0x34

    invoke-direct {v0, v2}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMinHeight(I)V

    const v2, -0xb0906

    invoke-static {v1, v2, v13}, Lcom/local/deepseekshell/MarketUi;->clickable(Landroid/view/View;II)V

    invoke-direct {v0, v1}, Lcom/local/deepseekshell/LocalToolsActivity;->feedback(Landroid/view/View;)V

    .line 141
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v10, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0x14

    invoke-direct {v0, v3}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result v3

    invoke-virtual {v2, v7, v3, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    iget-object v3, v0, Lcom/local/deepseekshell/LocalToolsActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    new-instance v2, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda1;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 143
    invoke-direct {v0}, Lcom/local/deepseekshell/LocalToolsActivity;->refresh()V

    iget-object v1, v0, Lcom/local/deepseekshell/LocalToolsActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, v7, v7}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 144
    return-void

    .line 119
    :cond_b
    :goto_5
    return-void
.end method

.method private request([Ljava/lang/String;)V
    .locals 6

    .line 247
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p1, v3

    invoke-virtual {p0, v4}, Lcom/local/deepseekshell/LocalToolsActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "\u6240\u9700\u7cfb\u7edf\u6743\u9650\u5df2\u6388\u4e88"

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_2
    new-array p1, v2, [Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    const/16 v0, 0x3a4

    invoke-virtual {p0, p1, v0}, Lcom/local/deepseekshell/LocalToolsActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method

.method private status(Lcom/local/deepseekshell/LocalToolCatalog$Entry;)Ljava/lang/String;
    .locals 3

    .line 238
    :try_start_0
    iget-object v0, p1, Lcom/local/deepseekshell/LocalToolCatalog$Entry;->group:Ljava/lang/String;

    const-string v1, "control"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {p0}, Lcom/local/deepseekshell/LocalToolControl;->status(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "backend"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "root"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "Root \u6388\u6743\u5c06\u5728\u6267\u884c\u65f6\u786e\u8ba4"

    goto :goto_0

    :cond_0
    const-string v0, "shizuku_granted"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "Shizuku\uff1a\u5df2\u5c31\u7eea"

    goto :goto_0

    :cond_1
    const-string v0, "shizuku_running"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "Shizuku\uff1a\u7b49\u5f85\u6388\u6743"

    goto :goto_0

    :cond_2
    const-string p1, "Shizuku\uff1a\u672a\u8fd0\u884c"

    :goto_0
    return-object p1

    :cond_3
    iget-object v0, p1, Lcom/local/deepseekshell/LocalToolCatalog$Entry;->group:Ljava/lang/String;

    const-string v1, "notifications"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    iget-object v0, p1, Lcom/local/deepseekshell/LocalToolCatalog$Entry;->group:Ljava/lang/String;

    const-string v1, "media"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_3

    :cond_4
    iget-object v0, p1, Lcom/local/deepseekshell/LocalToolCatalog$Entry;->group:Ljava/lang/String;

    const-string v1, "files"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5df2\u6388\u6743\u76ee\u5f55\uff1a"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p0}, Lcom/local/deepseekshell/LocalToolFiles;->roots(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u4e2a"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_5
    iget-object v0, p1, Lcom/local/deepseekshell/LocalToolCatalog$Entry;->group:Ljava/lang/String;

    const-string v1, "usage"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {p0}, Lcom/local/deepseekshell/LocalToolData;->usagePermission(Landroid/content/Context;)V

    const-string p1, "\u4f7f\u7528\u60c5\u51b5\u8bbf\u95ee\uff1a\u5df2\u5c31\u7eea"

    return-object p1

    :cond_6
    invoke-static {p1}, Lcom/local/deepseekshell/LocalToolsActivity;->permissions(Lcom/local/deepseekshell/LocalToolCatalog$Entry;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_1
    if-ge v1, v0, :cond_8

    aget-object v2, p1, v1

    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/LocalToolsActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_7

    const-string p1, "\u9700\u8981\u7cfb\u7edf\u6388\u6743"

    return-object p1

    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_8
    array-length p1, p1

    if-nez p1, :cond_9

    const-string p1, "\u65e0\u9700\u989d\u5916\u6388\u6743"

    goto :goto_2

    :cond_9
    const-string p1, "\u7cfb\u7edf\u6743\u9650\uff1a\u5df2\u5c31\u7eea"

    :goto_2
    return-object p1

    :cond_a
    :goto_3
    invoke-static {p0}, Lcom/local/deepseekshell/LocalToolNotifications;->status(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    const-string p1, "\u7cfb\u7edf\u8bbf\u95ee\uff1a\u7b49\u5f85\u6388\u6743\u6216\u670d\u52a1\u8fde\u63a5"

    return-object p1
.end method

.method private text(Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 0

    .line 40
    invoke-static {p0, p1, p2, p3}, Lcom/local/deepseekshell/MarketUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    return-object p1
.end method

.method private vertical()Landroid/widget/LinearLayout;
    .locals 2

    .line 42
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method


# virtual methods
.method public finish()V
    .locals 3

    .line 60
    iget-boolean v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->leaving:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->leaving:Z

    .line 61
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->search:Landroid/widget/EditText;

    if-eqz v0, :cond_1

    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/LocalToolsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolsActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 62
    :cond_1
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->root:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->root:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda16;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;)V

    invoke-static {v0, v1}, Lcom/local/deepseekshell/UiMotion;->exit(Landroid/view/View;Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_2
    invoke-direct {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->closePage()V

    .line 63
    :goto_0
    return-void
.end method

.method synthetic lambda$addTool$0$com-local-deepseekshell-LocalToolsActivity(Lcom/local/deepseekshell/LocalToolModules$Module;Landroid/view/View;)V
    .locals 0

    .line 153
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/LocalToolsActivity;->manageModule(Lcom/local/deepseekshell/LocalToolModules$Module;)V

    return-void
.end method

.method synthetic lambda$addTool$2$com-local-deepseekshell-LocalToolsActivity(Lcom/local/deepseekshell/LocalToolModules$Module;Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 156
    iget-boolean v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->changingSwitch:Z

    if-eqz v0, :cond_0

    return-void

    .line 157
    :cond_0
    const/4 v0, 0x0

    if-nez p3, :cond_2

    invoke-virtual {p1}, Lcom/local/deepseekshell/LocalToolModules$Module;->listener()Z

    move-result p2

    if-eqz p2, :cond_1

    iput-boolean v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->pendingListener:Z

    iget-object p2, p0, Lcom/local/deepseekshell/LocalToolsActivity;->handler:Landroid/os/Handler;

    iget-object p3, p0, Lcom/local/deepseekshell/LocalToolsActivity;->listenerPoll:Ljava/lang/Runnable;

    invoke-virtual {p2, p3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_1
    :try_start_0
    invoke-static {p0, p1, v0}, Lcom/local/deepseekshell/LocalToolModules;->set(Landroid/content/Context;Lcom/local/deepseekshell/LocalToolModules$Module;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    invoke-direct {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->refresh()V

    return-void

    .line 158
    :cond_2
    const/4 p3, 0x1

    iput-boolean p3, p0, Lcom/local/deepseekshell/LocalToolsActivity;->changingSwitch:Z

    invoke-virtual {p1, p0}, Lcom/local/deepseekshell/LocalToolModules$Module;->enabled(Landroid/content/Context;)I

    move-result v1

    if-lez v1, :cond_3

    goto :goto_1

    :cond_3
    move p3, v0

    :goto_1
    invoke-virtual {p2, p3}, Landroid/widget/CompoundButton;->setChecked(Z)V

    iput-boolean v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->changingSwitch:Z

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/LocalToolsActivity;->confirmModule(Lcom/local/deepseekshell/LocalToolModules$Module;)V

    .line 159
    return-void
.end method

.method synthetic lambda$backend$0$com-local-deepseekshell-LocalToolsActivity([Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 248
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p3, "\u9009\u62e9\u8bbe\u5907\u63a7\u5236\u65b9\u5f0f"

    invoke-virtual {p2, p3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance p3, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda6;

    invoke-direct {p3, p0}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda6;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;)V

    invoke-virtual {p2, p1, p3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-static {p1}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    return-void
.end method

.method synthetic lambda$backend$1$com-local-deepseekshell-LocalToolsActivity(Landroid/content/DialogInterface;I)V
    .locals 5

    .line 248
    const-string p1, "backend"

    const/4 v0, 0x1

    const/4 v1, 0x0

    const-string v2, "shell_local_tools_v1"

    if-nez p2, :cond_0

    :try_start_0
    invoke-virtual {p0, v2, v1}, Lcom/local/deepseekshell/LocalToolsActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "shizuku"

    invoke-interface {v3, p1, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    :catchall_0
    move-exception p1

    goto/16 :goto_4

    :cond_0
    :goto_0
    const/4 v3, 0x3

    if-ne p2, v3, :cond_1

    invoke-virtual {p0, v2, v1}, Lcom/local/deepseekshell/LocalToolsActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "root"

    invoke-interface {v1, p1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_1
    const/4 p1, 0x4

    if-ne p2, p1, :cond_2

    new-instance p1, Landroid/content/Intent;

    const-string v1, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {p1, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/LocalToolsActivity;->startActivity(Landroid/content/Intent;)V

    :cond_2
    if-ne p2, v0, :cond_4

    invoke-static {}, Lrikka/shizuku/Shizuku;->pingBinder()Z

    move-result p1

    if-eqz p1, :cond_3

    const/16 p1, 0x3a5

    invoke-static {p1}, Lrikka/shizuku/Shizuku;->requestPermission(I)V

    goto :goto_2

    :cond_3
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "Shizuku \u672a\u8fd0\u884c\uff0c\u8bf7\u5148\u7531\u4f60\u542f\u52a8\u670d\u52a1"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    :goto_1
    throw p1

    :cond_4
    :goto_2
    const/4 p1, 0x2

    if-ne p2, p1, :cond_6

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const-string p2, "moe.shizuku.privileged.api"

    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/LocalToolsActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_3

    :cond_5
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "\u672a\u5b89\u88c5 Shizuku"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_6
    :goto_3
    invoke-direct {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->refresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    :goto_4
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_5
    return-void
.end method

.method synthetic lambda$build$0$com-local-deepseekshell-LocalToolsActivity(ILandroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 3

    .line 83
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result v0

    invoke-virtual {p3}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p3}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/LocalToolsActivity;->dp(I)I

    move-result p1

    invoke-virtual {p3}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v2

    add-int/2addr p1, v2

    invoke-virtual {p3}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v2

    invoke-virtual {p2, v0, v1, p1, v2}, Landroid/view/View;->setPadding(IIII)V

    return-object p3
.end method

.method synthetic lambda$build$1$com-local-deepseekshell-LocalToolsActivity(Landroid/view/View;)V
    .locals 0

    .line 87
    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->finish()V

    return-void
.end method

.method synthetic lambda$build$2$com-local-deepseekshell-LocalToolsActivity(Landroid/view/View;)V
    .locals 0

    .line 90
    invoke-direct {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->instructions()V

    return-void
.end method

.method synthetic lambda$build$3$com-local-deepseekshell-LocalToolsActivity(Landroid/view/View;)V
    .locals 1

    .line 99
    iget-object p1, p0, Lcom/local/deepseekshell/LocalToolsActivity;->search:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$build$4$com-local-deepseekshell-LocalToolsActivity(Landroid/view/View;)V
    .locals 2

    .line 100
    iget-object p1, p0, Lcom/local/deepseekshell/LocalToolsActivity;->search:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    const-string p1, "input_method"

    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/LocalToolsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->search:Landroid/widget/EditText;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    return-void
.end method

.method synthetic lambda$build$5$com-local-deepseekshell-LocalToolsActivity(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 108
    const/4 p1, 0x3

    const/4 p3, 0x0

    if-ne p2, p1, :cond_0

    iget-object p1, p0, Lcom/local/deepseekshell/LocalToolsActivity;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/local/deepseekshell/LocalToolsActivity;->filter:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->render()V

    const-string p1, "input_method"

    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/LocalToolsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    iget-object p2, p0, Lcom/local/deepseekshell/LocalToolsActivity;->search:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object p2

    invoke-virtual {p1, p2, p3}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    iget-object p1, p0, Lcom/local/deepseekshell/LocalToolsActivity;->search:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->clearFocus()V

    const/4 p1, 0x1

    return p1

    :cond_0
    return p3
.end method

.method synthetic lambda$confirmModule$0$com-local-deepseekshell-LocalToolsActivity(Lcom/local/deepseekshell/LocalToolModules$Module;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 165
    invoke-virtual {p1}, Lcom/local/deepseekshell/LocalToolModules$Module;->listener()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-direct {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->beginListener()V

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/LocalToolsActivity;->activate(Lcom/local/deepseekshell/LocalToolModules$Module;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$finish$0$com-local-deepseekshell-LocalToolsActivity()V
    .locals 0

    .line 62
    invoke-direct {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->closePage()V

    return-void
.end method

.method synthetic lambda$manage$0$com-local-deepseekshell-LocalToolsActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 244
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x21

    if-lt p1, v0, :cond_2

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "android.permission.READ_MEDIA_"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-nez p2, :cond_0

    const-string p2, "IMAGES"

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-ne p2, v0, :cond_1

    const-string p2, "VIDEO"

    goto :goto_0

    :cond_1
    const-string p2, "AUDIO"

    :goto_0
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_2
    const-string p1, "android.permission.READ_EXTERNAL_STORAGE"

    :goto_1
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/LocalToolsActivity;->request([Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$manageModule$0$com-local-deepseekshell-LocalToolsActivity()V
    .locals 0

    .line 190
    invoke-direct {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->backend()V

    return-void
.end method

.method synthetic lambda$manageModule$1$com-local-deepseekshell-LocalToolsActivity(Lcom/local/deepseekshell/LocalToolCatalog$Entry;)V
    .locals 0

    .line 191
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/LocalToolsActivity;->manage(Lcom/local/deepseekshell/LocalToolCatalog$Entry;)V

    return-void
.end method

.method synthetic lambda$manageModule$2$com-local-deepseekshell-LocalToolsActivity(Lcom/local/deepseekshell/LocalToolCatalog$Entry;)V
    .locals 0

    .line 192
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/LocalToolsActivity;->manage(Lcom/local/deepseekshell/LocalToolCatalog$Entry;)V

    return-void
.end method

.method synthetic lambda$manageModule$3$com-local-deepseekshell-LocalToolsActivity(Lcom/local/deepseekshell/LocalToolCatalog$Entry;)V
    .locals 0

    .line 193
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/LocalToolsActivity;->manage(Lcom/local/deepseekshell/LocalToolCatalog$Entry;)V

    return-void
.end method

.method synthetic lambda$manageModule$4$com-local-deepseekshell-LocalToolsActivity(Ljava/lang/String;)V
    .locals 0

    .line 194
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/LocalToolsActivity;->request([Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$manageModule$5$com-local-deepseekshell-LocalToolsActivity([Ljava/lang/String;Ljava/util/LinkedHashMap;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 197
    new-instance p3, Landroid/app/AlertDialog$Builder;

    invoke-direct {p3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p4, "\u9009\u62e9\u9700\u8981\u914d\u7f6e\u7684\u8bbf\u95ee\u80fd\u529b"

    invoke-virtual {p3, p4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    new-instance p4, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda15;

    invoke-direct {p4, p0, p2, p1}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda15;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;Ljava/util/LinkedHashMap;[Ljava/lang/String;)V

    invoke-virtual {p3, p1, p4}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-static {p1}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    return-void
.end method

.method synthetic lambda$manageModule$6$com-local-deepseekshell-LocalToolsActivity(Ljava/util/LinkedHashMap;[Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 197
    :try_start_0
    aget-object p2, p2, p4

    invoke-virtual {p1, p2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string p1, "\u7cfb\u7edf\u672a\u80fd\u6253\u5f00\u8be5\u6388\u6743\u9875\u9762"

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method synthetic lambda$new$0$com-local-deepseekshell-LocalToolsActivity()V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->render()V

    return-void
.end method

.method synthetic lambda$new$1$com-local-deepseekshell-LocalToolsActivity()V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->continueListener()V

    return-void
.end method

.method synthetic lambda$render$0$com-local-deepseekshell-LocalToolsActivity(Landroid/view/View;)V
    .locals 0

    .line 125
    invoke-direct {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->backend()V

    return-void
.end method

.method synthetic lambda$render$1$com-local-deepseekshell-LocalToolsActivity(Landroid/view/View;)V
    .locals 2

    .line 142
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "\u5173\u95ed\u5168\u90e8\u5de5\u5177\uff1f"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u7cfb\u7edf\u6388\u6743\u4e0d\u4f1a\u88ab\u64a4\u9500\uff0c\u4f46\u6240\u6709\u672c\u5730\u5de5\u5177\u5c06\u505c\u6b62\u63a5\u53d7\u65b0\u7684\u8c03\u7528\u3002"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda23;

    invoke-direct {v0, p0}, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda23;-><init>(Lcom/local/deepseekshell/LocalToolsActivity;)V

    const-string v1, "\u5173\u95ed\u5168\u90e8"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-static {p1}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    return-void
.end method

.method synthetic lambda$render$2$com-local-deepseekshell-LocalToolsActivity(Landroid/content/DialogInterface;I)V
    .locals 4

    .line 142
    const-string p1, "shell_local_tools_v1"

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/local/deepseekshell/LocalToolsActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object v0, Lcom/local/deepseekshell/LocalToolCatalog;->ENTRIES:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "enabled."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iput-boolean p2, p0, Lcom/local/deepseekshell/LocalToolsActivity;->pendingListener:Z

    iget-object p1, p0, Lcom/local/deepseekshell/LocalToolsActivity;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/local/deepseekshell/LocalToolsActivity;->listenerPoll:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->refresh()V

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 249
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x3a3

    if-ne p1, v0, :cond_0

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p3}, Landroid/content/Intent;->getFlags()I

    move-result p1

    and-int/lit8 p1, p1, 0x3

    const/4 p2, 0x1

    :try_start_0
    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p3

    invoke-virtual {v0, p3, p1}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V

    const-string p1, "\u5df2\u4fdd\u5b58\u6b64\u76ee\u5f55\u6388\u6743\uff1b\u4e0d\u4f1a\u81ea\u52a8\u5bfc\u5165\u6216\u4e0a\u4f20\u6587\u4ef6"

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string p1, "\u76ee\u5f55\u6388\u6743\u672a\u4fdd\u5b58"

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_0
    :goto_0
    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .line 58
    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->finish()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 45
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 46
    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const v0, -0xb0906

    invoke-virtual {p1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 47
    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 48
    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x2010

    invoke-virtual {p1, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 49
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    if-lt p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p1

    const/16 v0, 0x18

    invoke-interface {p1, v0, v0}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    .line 52
    :cond_0
    invoke-direct {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->build()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/local/deepseekshell/LocalToolsActivity;->ready:Z

    .line 53
    iget-object p1, p0, Lcom/local/deepseekshell/LocalToolsActivity;->root:Landroid/widget/LinearLayout;

    invoke-static {p0, p1}, Lcom/local/deepseekshell/UiMotion;->enterPage(Landroid/app/Activity;Landroid/view/View;)V

    .line 54
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 57
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->root:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onPause()V
    .locals 2

    .line 56
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolsActivity;->listenerPoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 1

    .line 55
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    iget-boolean v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->ready:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->refresh()V

    iget-boolean v0, p0, Lcom/local/deepseekshell/LocalToolsActivity;->pendingListener:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/local/deepseekshell/LocalToolsActivity;->continueListener()V

    :cond_0
    return-void
.end method
