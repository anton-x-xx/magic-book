.class Lapp/elaina/wordbook/SystemSpeechBridge$1;
.super Landroid/speech/tts/UtteranceProgressListener;
.source "SystemSpeechBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/elaina/wordbook/SystemSpeechBridge;->onInitialized(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/elaina/wordbook/SystemSpeechBridge;


# direct methods
.method constructor <init>(Lapp/elaina/wordbook/SystemSpeechBridge;)V
    .locals 0

    .line 158
    iput-object p1, p0, Lapp/elaina/wordbook/SystemSpeechBridge$1;->this$0:Lapp/elaina/wordbook/SystemSpeechBridge;

    invoke-direct {p0}, Landroid/speech/tts/UtteranceProgressListener;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$0$app-elaina-wordbook-SystemSpeechBridge$1(Ljava/lang/String;)V
    .locals 1

    .line 163
    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge$1;->this$0:Lapp/elaina/wordbook/SystemSpeechBridge;

    invoke-static {v0}, Lapp/elaina/wordbook/SystemSpeechBridge;->access$1(Lapp/elaina/wordbook/SystemSpeechBridge;)Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge$1;->this$0:Lapp/elaina/wordbook/SystemSpeechBridge;

    invoke-static {v0}, Lapp/elaina/wordbook/SystemSpeechBridge;->access$1(Lapp/elaina/wordbook/SystemSpeechBridge;)Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;

    move-result-object v0

    iget-object v0, v0, Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;->id:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lapp/elaina/wordbook/SystemSpeechBridge$1;->this$0:Lapp/elaina/wordbook/SystemSpeechBridge;

    invoke-static {p1}, Lapp/elaina/wordbook/SystemSpeechBridge;->access$1(Lapp/elaina/wordbook/SystemSpeechBridge;)Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;

    move-result-object p1

    const/4 v0, 0x1

    iput-boolean v0, p1, Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;->hasAudio:Z

    .line 164
    :cond_0
    return-void
.end method

.method synthetic lambda$1$app-elaina-wordbook-SystemSpeechBridge$1(Ljava/lang/String;)V
    .locals 1

    .line 169
    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge$1;->this$0:Lapp/elaina/wordbook/SystemSpeechBridge;

    invoke-static {v0}, Lapp/elaina/wordbook/SystemSpeechBridge;->access$1(Lapp/elaina/wordbook/SystemSpeechBridge;)Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge$1;->this$0:Lapp/elaina/wordbook/SystemSpeechBridge;

    invoke-static {v0}, Lapp/elaina/wordbook/SystemSpeechBridge;->access$1(Lapp/elaina/wordbook/SystemSpeechBridge;)Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;

    move-result-object v0

    iget-object v0, v0, Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;->id:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lapp/elaina/wordbook/SystemSpeechBridge$1;->this$0:Lapp/elaina/wordbook/SystemSpeechBridge;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lapp/elaina/wordbook/SystemSpeechBridge;->access$2(Lapp/elaina/wordbook/SystemSpeechBridge;Lapp/elaina/wordbook/SystemSpeechBridge$Utterance;)V

    .line 170
    :cond_0
    return-void
.end method

.method synthetic lambda$2$app-elaina-wordbook-SystemSpeechBridge$1(Ljava/lang/String;I)V
    .locals 1

    .line 178
    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge$1;->this$0:Lapp/elaina/wordbook/SystemSpeechBridge;

    invoke-static {v0, p1, p2}, Lapp/elaina/wordbook/SystemSpeechBridge;->access$3(Lapp/elaina/wordbook/SystemSpeechBridge;Ljava/lang/String;I)V

    return-void
.end method

.method public onAudioAvailable(Ljava/lang/String;[B)V
    .locals 1

    .line 162
    iget-object p2, p0, Lapp/elaina/wordbook/SystemSpeechBridge$1;->this$0:Lapp/elaina/wordbook/SystemSpeechBridge;

    invoke-static {p2}, Lapp/elaina/wordbook/SystemSpeechBridge;->access$0(Lapp/elaina/wordbook/SystemSpeechBridge;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lapp/elaina/wordbook/SystemSpeechBridge$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lapp/elaina/wordbook/SystemSpeechBridge$1$$ExternalSyntheticLambda0;-><init>(Lapp/elaina/wordbook/SystemSpeechBridge$1;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 165
    return-void
.end method

.method public onDone(Ljava/lang/String;)V
    .locals 2

    .line 168
    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge$1;->this$0:Lapp/elaina/wordbook/SystemSpeechBridge;

    invoke-static {v0}, Lapp/elaina/wordbook/SystemSpeechBridge;->access$0(Lapp/elaina/wordbook/SystemSpeechBridge;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lapp/elaina/wordbook/SystemSpeechBridge$1$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lapp/elaina/wordbook/SystemSpeechBridge$1$$ExternalSyntheticLambda2;-><init>(Lapp/elaina/wordbook/SystemSpeechBridge$1;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 171
    return-void
.end method

.method public onError(Ljava/lang/String;)V
    .locals 1

    .line 174
    const/4 v0, -0x1

    invoke-virtual {p0, p1, v0}, Lapp/elaina/wordbook/SystemSpeechBridge$1;->onError(Ljava/lang/String;I)V

    .line 175
    return-void
.end method

.method public onError(Ljava/lang/String;I)V
    .locals 2

    .line 178
    iget-object v0, p0, Lapp/elaina/wordbook/SystemSpeechBridge$1;->this$0:Lapp/elaina/wordbook/SystemSpeechBridge;

    invoke-static {v0}, Lapp/elaina/wordbook/SystemSpeechBridge;->access$0(Lapp/elaina/wordbook/SystemSpeechBridge;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lapp/elaina/wordbook/SystemSpeechBridge$1$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2}, Lapp/elaina/wordbook/SystemSpeechBridge$1$$ExternalSyntheticLambda1;-><init>(Lapp/elaina/wordbook/SystemSpeechBridge$1;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 179
    return-void
.end method

.method public onStart(Ljava/lang/String;)V
    .locals 0

    .line 159
    return-void
.end method
