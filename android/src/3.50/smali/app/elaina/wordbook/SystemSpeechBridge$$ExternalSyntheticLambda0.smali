.class public final synthetic Lapp/elaina/wordbook/SystemSpeechBridge$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/speech/tts/TextToSpeech$OnInitListener;


# instance fields
.field public final synthetic f$0:Lapp/elaina/wordbook/SystemSpeechBridge;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lapp/elaina/wordbook/SystemSpeechBridge;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/elaina/wordbook/SystemSpeechBridge$$ExternalSyntheticLambda0;->f$0:Lapp/elaina/wordbook/SystemSpeechBridge;

    iput p2, p0, Lapp/elaina/wordbook/SystemSpeechBridge$$ExternalSyntheticLambda0;->f$1:I

    return-void
.end method


# virtual methods
.method public final onInit(I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge$$ExternalSyntheticLambda0;->f$0:Lapp/elaina/wordbook/SystemSpeechBridge;

    iget v1, p0, Lapp/elaina/wordbook/SystemSpeechBridge$$ExternalSyntheticLambda0;->f$1:I

    invoke-virtual {v0, v1, p1}, Lapp/elaina/wordbook/SystemSpeechBridge;->lambda$5$app-elaina-wordbook-SystemSpeechBridge(II)V

    return-void
.end method
