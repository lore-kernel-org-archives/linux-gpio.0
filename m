Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148089;
	b=yzoyoUng0v9L0ACw5BH4NXX3swrSsFbBALZHSETnxYff7vYge0294qe0vMLQIYUf56TT
	 rA8Y16yT7mzkO4vusYk7ZRB7xSUpBnw1X1CWciVHifjV585hB92HusFX6QYSk4/RmMeTl
	 GFYb4cMFWMscGR82WD6mWGtCCAmKOdvgRyDgFU2VF4na2U9gNH5jASd2STOEtSV3PvqhY
	 tNJLIdUm5bv/kYUymqqeRJZaaV+Sr1zJUtj7BC+Z1/0Hg4UFhwAgURmf1vRIA+B79sAgE
	 aC6HXZZ4CSB0Xoys2wBNikMYtHiOqLBsAMNs6yvgNjn4P5QNkcL7whjW684cR1bLl3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cw9hPXq2dAsgRAGiA466QCPQ5LF7+49sHdeB8qxEv8g=;
	b=5sNsnIOyzQJ91X3267KLUDszQE7i1zLMt8szrO5x3YZr2tFZkqgcRBdBs0Aa2haSJ5IM
	 T4CLopUnIQZ7A8PtWnZ4dJGWC1c1kltbLBKSpsIkg9c/iC5ngqwRp+5VPGABFtIHxG3Ds
	 uEoE5gGzIbbJGBd0FKsSOzNIT7C+rw2XllF77HUblUF3loIkJNyoVT/dii7m/5291V6h4
	 PFnPgqOVMxWx3dutSqlzlR0Ujh1JNvuTlYMPPQESfK8v9Tsy/2+82HztQnsR7APYQSWRz
	 Uhe6yNsFOMJNbDZoDZxhEbpyRZ2h/B++mn46+7s/HHMO6k9RmrCjeHghWcN2ySIkLEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UHonQQd9;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC40606A322
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 21:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAC40606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UHonQQd9
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso26710695e9.3
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 13:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148085; x=1798752885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cw9hPXq2dAsgRAGiA466QCPQ5LF7+49sHdeB8qxEv8g=;
        b=UHonQQd9xUJGz3M+0fa1QhmErMdh2YcdK5KpFbwQ8SN89BREupJkzZ4FQQBUAbgRwE
         lI8SKdQbH1BUDHqEiE5LSE+BltfRFmWVv27wfHQR6ezVpBx4ZFULlgl4b7hO1sF5ht7u
         nlViG0FCsAvYqTLAKX//5vUsYPhzlo239RBo5oA1BZRCX3Uow5bRBfI8xBMfGqth2eEC
         PqGnQJBdk1xYRcigKZQiaIcNbH9i8Nzo7KHm7Gp8sKdLUb6Dq24dqCIke9c8vTrKsaKN
         DHKhXJNkuZb8m00/zb1TR8eHAHWjw1fgDKj0M88Ys5O9lVg2B4Ki2FAtsajc/zH7Aggx
         S/2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148085; x=1798752885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cw9hPXq2dAsgRAGiA466QCPQ5LF7+49sHdeB8qxEv8g=;
        b=Ha5ec9l3uNBtdfRZOAVsCOoFQRLNJQaGg6klsyuKcDdQlW34A5xadLss6HXRvw7Ebq
         pN3IVDdqyu8djxpqnjMUO0Xz4aE2AuPPURkLBSw4YU2kw5GWTHce6FTWSYGDE3e3cIaR
         uEPCOCJHvr8ZJNQtA9Y+nDjAUP4tjSdOvz2K5EXms3n0IdCbZlBzuoTMeqP4r2kTkvj+
         2H96VYx+bvQTa5d30heVi9VpHUejAzON9oOJQn5axpnCLqn77/ae4Uv9jAvBIOozNgRC
         vK4hLTYjvGfTut77dqRu8tGwl71E8Ldjfxnf2j46/ABOrSsa5LY2pGpefyTS23I5EhRK
         uyZg==
X-Forwarded-Encrypted: i=1; AL+hErHEdB8NL+xA14nQd6o4gNBWnOxhr868xLXdKqQCtmwTeBE9zev1jUBXExPWzpXqooQWAwvf0L0WE63l@vger.kernel.org
X-Gm-Message-State: AB4q+uFf0DIUc31t1uG3ZegoAxcRptD8aIJD6Ld/5UrE9uvYZ3NlAMkZ
	LMOto8In6tkJmsAsKkdT1PvRf2nPqQkljmu/0ui+ZoA640JQJyEvz7Yc
X-Gm-Gg: AZFdTZekn9bJOuZeaPLhfomIBEBRfC//S0c0HsHzYWkAGC5bMuntrL5Ep3MkB5+aATA
	tmQ6Yh8xZgPHanrTX+82WoNzQ/MW3XzbMR0LXbgbETknr4sw466ANKmmfbCImdidykrTzL2r+S5
	cyfil3TYapxmq1VPytqey8+SMEHBC4kIUXW75kyNW6s4sw5V/imBeOOtpcQJF1eD1ibBM7cdDmP
	j6Lg5eLkm8lvwf+im6aC7WvKQylGVEczxDrCehw9heyiQDvUWQdiKvuTOdUIShNsPNTr+dYNhRe
	2PD4Ts0vY6clVtyLLQV9u2WxSb6UjR/KB4vP9J8QjmUnRL+Pyrqv3Xu6qYA9poRqELCKQyJnSOL
	AzHvM7XV6Ryas4+LJ9Ign0o+RCMogoC3nB0Z3VEmHc2WQoLHuYFYfw+OYdFRZRTYvfz1wyA02oW
	kJNx8XsWG41ovrf6ylKC0J+ND7YWxolAtsySwxeekpF5yGyTELE4ce0cvBwyhLj3JZZhD36KR9T
	eQoP97Peqdere4lMGPDruVoKLsyq++G1l/oLbLnuR7AIZPwdlxvE7pBngNtqGsn3tam0eATDYBM
	ii3D+mlQI5xeRoQBenYIsCj8YkXv0M0LOC0ek6PPgnKSUsOaHQ6HAYLNsPYoExw5XQF6M4KVn0O
	Cmz1VeX2M4JgTMnMyJeHPWaVVyWesqUgaHK0=
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bdcf8b07cemr175924995e9.20.1798148085081;
        Thu, 24 Dec 2026 13:34:45 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:8fab:8939:85a5:aa94:2f56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm321447925e9.3.2026.12.24.13.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:34:44 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	dmitry.torokhov@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v5 5/7] ASoC: Intel: cht_rt5677: Sequence headset keys with codec bias
Date: Thu, 24 Dec 2026 22:34:25 +0100
Message-ID: <20261224213427.405117-6-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224213427.405117-1-mauriziocasciano7@gmail.com>
References: <20261224213427.405117-1-mauriziocasciano7@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On the Yoga Book YB1-X91L the TS3A227E needs microphone bias
from the RT5677 for reliable headset button detection. Map the
button supply to microphone presence and allow 50 ms for the
bias to settle before the switch samples the button ladder.

Quiesce the switch in the machine PM wrappers before calling the
card suspend and poweroff operations. This lets the wrappers
propagate a failed quiesce to the PM core.

Resume reporting from resume_post without registering a new jack.
Serialize these calls against link exit to prevent deferred resume
from reattaching a jack during teardown. Use a notifier to switch
the bias endpoint without creating another userspace jack control.

Legacy SST suspends the card in prepare and resumes in complete.
Run the machine PM wrappers only for SOF to avoid waiting on a
card already in D3hot. Keep suspend_pre for SST, where the
core ignores its return value.

Sashiko identified PM and teardown issues. OpenAI Codex assisted
with the code, tests and message.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/intel/boards/cht_rt5677.c | 168 +++++++++++++++++++++++++++-
 1 file changed, 166 insertions(+), 2 deletions(-)

diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 48b56304689..4dbde8d778b 100644
--- a/sound/soc/intel/boards/cht_rt5677.c
+++ b/sound/soc/intel/boards/cht_rt5677.c
@@ -14,8 +14,10 @@
 #include <linux/i2c.h>
 #include <linux/input.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/platform_device.h>
 #include <linux/slab.h>
+#include <sound/core.h>
 #include <sound/jack.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
@@ -34,6 +36,12 @@
 #define CHT_CODEC_DAI	"rt5677-aif1"
 
 struct cht_rt5677_private {
+	struct mutex jack_lock; /* Serializes card PM with link exit. */
+	bool jack_active;
+	struct ts3a227e_bias bias;
+	struct notifier_block jack_nb;
+	struct snd_soc_component *headset;
+	struct snd_soc_jack *jack;
 	char codec_name[SND_ACPI_I2C_ID_LEN];
 	struct clk *mclk;
 	struct gpio_desc *gpio_spk_en1;
@@ -329,13 +337,37 @@ static struct snd_soc_jack_pin cht_rt5677_jack_pins[] = {
 	},
 };
 
+/* The regular jack pins trigger a DAPM sync after this notifier. */
+static int cht_rt5677_jack_event(struct notifier_block *nb, unsigned long event, void *data)
+{
+	struct snd_soc_jack *jack = data;
+	struct snd_soc_dapm_context *dapm = snd_soc_card_to_dapm(jack->card);
+
+	if (event & SND_JACK_MICROPHONE)
+		snd_soc_dapm_enable_pin(dapm, RT5677_HEADSET_BUTTONS);
+	else
+		snd_soc_dapm_disable_pin(dapm, RT5677_HEADSET_BUTTONS);
+
+	return NOTIFY_OK;
+}
+
 static int cht_rt5677_headset_init(struct snd_soc_component *component)
 {
 	struct snd_soc_card *card = component->card;
+	struct cht_rt5677_private *ctx = snd_soc_card_get_drvdata(card);
+	struct snd_soc_dai *codec_dai;
 	struct snd_soc_jack *jack;
 	int jack_type;
 	int ret;
 
+	codec_dai = snd_soc_card_get_codec_dai(card, CHT_CODEC_DAI);
+	if (!codec_dai)
+		return -ENODEV;
+
+	ret = rt5677_add_headset_bias(codec_dai->component);
+	if (ret)
+		return ret;
+
 	jack = devm_kzalloc_obj(card->dev, *jack);
 	if (!jack)
 		return -ENOMEM;
@@ -359,7 +391,65 @@ static int cht_rt5677_headset_init(struct snd_soc_component *component)
 		return ret;
 	}
 
-	return ts3a227e_enable_jack_detect(component, jack);
+	ctx->jack = jack;
+	ctx->headset = component;
+	ctx->bias.ready = rt5677_headset_bias_notifier(codec_dai->component);
+	ctx->bias.component = codec_dai->component;
+	ctx->bias.check = rt5677_check_headset_bias;
+	ctx->bias.settle_ms = 50;
+	return 0;
+}
+
+static int cht_rt5677_connect_jack(struct snd_soc_card *card)
+{
+	struct cht_rt5677_private *ctx = snd_soc_card_get_drvdata(card);
+	int ret;
+
+	guard(mutex)(&ctx->jack_lock);
+	ctx->jack_nb.notifier_call = cht_rt5677_jack_event;
+	snd_soc_jack_notifier_register(ctx->jack, &ctx->jack_nb);
+	/* Let MICBIAS1 settle before the switch samples MICP. */
+	ret = ts3a227e_set_bias_jack(ctx->headset, ctx->jack, &ctx->bias);
+	if (ret)
+		snd_soc_jack_notifier_unregister(ctx->jack, &ctx->jack_nb);
+	else
+		ctx->jack_active = true;
+
+	return ret;
+}
+
+static int cht_rt5677_pause_jack(struct snd_soc_card *card, bool pause)
+{
+	struct cht_rt5677_private *ctx = snd_soc_card_get_drvdata(card);
+
+	/* Link exit can run concurrently with deferred resume. */
+	guard(mutex)(&ctx->jack_lock);
+	if (ctx->jack_active)
+		return ts3a227e_pause_jack(ctx->headset, pause);
+
+	return 0;
+}
+
+static int cht_rt5677_suspend_pre(struct snd_soc_card *card)
+{
+	return cht_rt5677_pause_jack(card, true);
+}
+
+static int cht_rt5677_resume_post(struct snd_soc_card *card)
+{
+	return cht_rt5677_pause_jack(card, false);
+}
+
+static void cht_rt5677_codec_exit(struct snd_soc_pcm_runtime *rtd)
+{
+	struct cht_rt5677_private *ctx = snd_soc_card_get_drvdata(rtd->card);
+
+	guard(mutex)(&ctx->jack_lock);
+	if (ctx->jack_active) {
+		ts3a227e_set_bias_jack(ctx->headset, NULL, NULL);
+		snd_soc_jack_notifier_unregister(ctx->jack, &ctx->jack_nb);
+		ctx->jack_active = false;
+	}
 }
 
 static int cht_rt5677_aif1_startup(struct snd_pcm_substream *substream)
@@ -416,6 +506,7 @@ static const struct snd_soc_dai_link cht_rt5677_dailink[] = {
 		.no_pcm = 1,
 		.nonatomic = true,
 		.init = cht_rt5677_codec_init,
+		.exit = cht_rt5677_codec_exit,
 		.be_hw_params_fixup = cht_rt5677_codec_fixup,
 		.ops = &cht_rt5677_be_ssp2_ops,
 		SND_SOC_DAILINK_REG(ssp2_port, ssp2_codec, platform),
@@ -426,6 +517,9 @@ static const struct snd_soc_card cht_rt5677_card = {
 	.owner = THIS_MODULE,
 	.num_links = ARRAY_SIZE(cht_rt5677_dailink),
 	.num_aux_devs = 1,
+	.late_probe = cht_rt5677_connect_jack,
+	.suspend_pre = cht_rt5677_suspend_pre,
+	.resume_post = cht_rt5677_resume_post,
 	.dapm_widgets = cht_rt5677_widgets,
 	.num_dapm_widgets = ARRAY_SIZE(cht_rt5677_widgets),
 	.dapm_routes = cht_rt5677_map,
@@ -535,6 +629,7 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 	if (!ctx)
 		return -ENOMEM;
 
+	mutex_init(&ctx->jack_lock);
 	card = devm_kmemdup(dev, &cht_rt5677_card, sizeof(*card), GFP_KERNEL);
 	if (!card)
 		return -ENOMEM;
@@ -639,10 +734,79 @@ out_put_codec:
 	return ret;
 }
 
+/* snd_soc_suspend() does not propagate errors from suspend_pre(). */
+static int cht_rt5677_quiesce(struct device *dev)
+{
+	struct snd_soc_card *card = dev_get_drvdata(dev);
+	int ret;
+
+	if (!snd_soc_card_is_instantiated(card))
+		return 0;
+
+	ret = snd_power_wait(card->snd_card);
+	if (ret)
+		return ret;
+
+	return cht_rt5677_suspend_pre(card);
+}
+
+static int cht_rt5677_suspend(struct device *dev)
+{
+	int ret;
+
+	/* Legacy SST already suspends the card in its prepare callback. */
+	if (!snd_soc_acpi_sof_parent(dev))
+		return 0;
+
+	ret = cht_rt5677_quiesce(dev);
+
+	if (ret)
+		return ret;
+
+	ret = snd_soc_suspend(dev);
+	if (ret)
+		cht_rt5677_resume_post(dev_get_drvdata(dev));
+	return ret;
+}
+
+static int cht_rt5677_poweroff(struct device *dev)
+{
+	int ret;
+
+	/* Legacy SST already suspends the card in its prepare callback. */
+	if (!snd_soc_acpi_sof_parent(dev))
+		return 0;
+
+	ret = cht_rt5677_quiesce(dev);
+
+	if (ret)
+		return ret;
+
+	return snd_soc_poweroff(dev);
+}
+
+static int cht_rt5677_resume(struct device *dev)
+{
+	/* SST resumes the card from its complete callback. */
+	if (!snd_soc_acpi_sof_parent(dev))
+		return 0;
+
+	return snd_soc_resume(dev);
+}
+
+static const struct dev_pm_ops cht_rt5677_pm = {
+	.suspend = cht_rt5677_suspend,
+	.resume = cht_rt5677_resume,
+	.freeze = cht_rt5677_suspend,
+	.thaw = cht_rt5677_resume,
+	.poweroff = cht_rt5677_poweroff,
+	.restore = cht_rt5677_resume,
+};
+
 static struct platform_driver snd_cht_rt5677_driver = {
 	.driver = {
 		.name = "cht-rt5677",
-		.pm = &snd_soc_pm_ops,
+		.pm = &cht_rt5677_pm,
 	},
 	.probe = snd_cht_rt5677_probe,
 };
