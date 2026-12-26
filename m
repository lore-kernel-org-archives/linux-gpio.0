Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298454;
	b=FU3kTbxwliPY5OR8/PSZb4N5E9mQMx+OcTjaRpAFvglXnW+rX8wyROTE9kQUelu4jwGF
	 QyhrSwGrSMFocDBTP4HfH8jX8RuhPYPNHGs58DQfUEyeMegEzITiNXM24/nIKWzDbNxK7
	 mVCN944vAFaUmVSL+i0e9+B20/fEuSC5NDD0RZH3kPD+E6Xib+rYW+HIbDwOa42gcB+5J
	 rpnvm5meQgsHI0YQFMC/WRahztob6kCXL5EHXsjdRTOY9aVdz0oCR7KRAd/afZuE1F4xX
	 fcV2XP7XuirWK+EG2pw/HlbMPcMJAVMbpu3jVh7HMUtJy3UtWzaflffPpEmitHK+bBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RNB2gOR1IYdVxl9SI//SIX07QgSyLWUqLPifDURDFfM=;
	b=H3NLKT99ZG7NH8TJERAz1OkGBJk/wjTqoMz2PiuWz4m0dUn7n907pz9LtkaaR0x87iiH
	 GmGw2gFhIjQ0c9QG/KGa9TB0VJKiW0fRmSRzXHQ0X5DPP3nN9+YAh5Bkv94TtS2BIjQ5p
	 usayAlfSkEjyBRyIin6j8vWLWMv1+LufqSAGXAa0RL3nx+DYxuMeTSLE0v2V5fapOluYe
	 /em+rfaf2GcM3YDtK6L23/pR3JnAqNuDXuL5louk9SLbKTAXoOdZe9V8Zy6KTSkNBnkx7
	 6kiAWXJljqtcfmQBGGecE/J1gDWomOmDrqnomDlYFrV8KgHgxL8quRN9fAvgRikpCsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+ffpGSc;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28997606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 15:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28997606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+ffpGSc
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so33708935e9.2
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 07:20:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298453; x=1798903253; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RNB2gOR1IYdVxl9SI//SIX07QgSyLWUqLPifDURDFfM=;
        b=M+ffpGSc3oQxC80oxR1MOFbyDHEY0hQdBtwTevrmaghj8P1SpOAWfq9I1NdkLKRvnc
         l7NkYUsZ6KSey4O7m3NOawOAlVRHJZk/JScy4fo/Em6bUStL40yvtGe9P15rntvMJCzq
         aa9IasqlN43GXJnTR6SwKK3kRLEtTUvuKB/44NGH6IraEBtmqCyFMUfzNQMY24cUPKZx
         uJDA7kBBod6IJaFXBYTe0udIN6797wVAxuvBW4GQMEiBCxpAnXA+GRRSHx9Dg+wP23Xe
         BqyqmXETKWahyFNAdNKbt+xKLELmliTcZjkhoJDjdritfxWtFmayJ6qgEs2+F41drw+B
         8iTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298453; x=1798903253;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RNB2gOR1IYdVxl9SI//SIX07QgSyLWUqLPifDURDFfM=;
        b=jYGJtFlovooxtHges6l5909rCFrzAvnvPHmiPRnOTxhPp2uFOXxe3ZUIkypLzdtEk7
         uw3z9WLM1s3gOn1a1CPTZslTsRu1iTElVLr49LzLHqmCyt9cP08dYrn3TjY77qBR9lTv
         WgUWS6DKeFEBwd3fG1xovLvWPvUXUd+u1fNjBcWJxVYAckpmbQAPm0+Wi33HukZ4ar2m
         c1wm0mgCW/XONMeiQhd3a7MxerviihIB+3aoNz8J5z0qXo1GbldkZUojkSd6E7NkzBVa
         QmMX4VrX9HLdxZuKzsBDkOxU/AUHJ3jJQhSFkvWnWDBp8IcU5C/GTYTuRCPhel491dn2
         LYGQ==
X-Forwarded-Encrypted: i=1; AL+hErGLqIv3nkFEyEVICpHXpa1gpdwqjLdKfH2CocM/wx68pTK1t0X83HLykfB+agFpAS3Kslq2fX/qRat6@vger.kernel.org
X-Gm-Message-State: AB4q+uGbdlvJL9ObGmn2aNzzQWq9N5o79I4TCUK5W9EAmAf0GJuUx2uq
	D3Lkia06G0SM5CHKmLAG/OC+b+prWAd0mmlRUoPgYAfJ+QvQ3HuVii6+RKUfNQ==
X-Gm-Gg: AZFdTZcgLPRUvzicRYYX7hNik524m1eT5v4sEanjAfVn61JU2wZuPOLfBv7NvM49w53
	Dg3l7VQFHIDHehu3x+spM3sibFgaiOdXLgYWtZnwFQ0U70beeY8S5UmzBN570MHpqadGFlH9HuH
	b1eAxwvjaaGF0wKjVZZDfx4GMNGoRnVHk+Rh01df0DFJmnvZm1pp7XeyQqMdXwlv84oV7vvARp9
	srWpoq2yyR6OUV1xgx4J/Ph5PLzbgVbv3sh2CfVIkVNiowsLbvH3HDrZL+q2hHLWQ/1vciPV3HK
	9zMqh4FyF/B96awAiJ7EOM+Ef/CbL5oV0/Y4jgQK0UHNQ21yx0Jps6TJz9sp7tFJEkwmdywJP5S
	hELUViBO29O9sUr0Q65afVgZuiIhFsaU3w4IPHMoeFm3raav/xIQYsUx/M69hh5vyEMakRB1d8x
	A2pAxcp+xCD+4m6oz7NpaijaLVhc37pIymvyz5Y+D/ydf4EBE7HOFutj7qdb+NE4Lm2QY4/VTDV
	qzzd1i5PJYPHmDFshj3hf/8v34lq5mN60Z7OURg5yvkGQWOnEERQByrZVDU+TdYaI4bElkHhXh9
	MMMc1ZVV/48q5PLfoqqNhP1pwnVzWU9BdC8LMuXSH+QixNorBiZsuAbUDcTA+SY3z3zlkmVfrkf
	yW+lRCih4PITsUCS7ZWJTShGr/2MzOrPHks0=
X-Received: by 2002:a05:600c:4e0b:b0:4bd:9a29:3cee with SMTP id 5b1f17b1804b1-4bdcf8f1f22mr239196175e9.34.1798298452449;
        Sat, 26 Dec 2026 07:20:52 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm583017355e9.7.2026.12.26.07.20.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:20:52 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: Markus.Elfring@web.de,
	lgirdwood@gmail.com,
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
Subject: [PATCH v16 08/11] ASoC: Intel: cht_rt5677: Sequence headset keys with codec bias
Date: Sat, 26 Dec 2026 16:20:24 +0100
Message-ID: <20261226152027.1039334-9-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
References: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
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
card already in D3hot. For SST, quiesce in a PM notifier
before device preparation so a failure aborts system sleep.

Keep the legacy SST pause until the matching PM post event,
including across thaw, a delayed resume or late jack attachment.

Sashiko identified PM and teardown issues. OpenAI Codex assisted
with the code, tests and message.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/intel/boards/cht_rt5677.c | 223 +++++++++++++++++++++++++++-
 1 file changed, 221 insertions(+), 2 deletions(-)

diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 48b563046896886f85d26b088a0b96b9f87a7df3..9746dcb49e39a25e03286a069cc3538d843e897e 100644
--- a/sound/soc/intel/boards/cht_rt5677.c
+++ b/sound/soc/intel/boards/cht_rt5677.c
@@ -14,8 +14,11 @@
 #include <linux/i2c.h>
 #include <linux/input.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/platform_device.h>
 #include <linux/slab.h>
+#include <linux/suspend.h>
+#include <sound/core.h>
 #include <sound/jack.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
@@ -34,6 +37,14 @@
 #define CHT_CODEC_DAI	"rt5677-aif1"
 
 struct cht_rt5677_private {
+	struct mutex jack_lock; /* Serializes card PM with link exit. */
+	bool jack_active;
+	struct ts3a227e_bias bias;
+	struct notifier_block jack_nb;
+	struct notifier_block pm_nb;
+	bool sst_preparing;
+	struct snd_soc_component *headset;
+	struct snd_soc_jack *jack;
 	char codec_name[SND_ACPI_I2C_ID_LEN];
 	struct clk *mclk;
 	struct gpio_desc *gpio_spk_en1;
@@ -329,13 +340,37 @@ static struct snd_soc_jack_pin cht_rt5677_jack_pins[] = {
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
@@ -359,7 +394,70 @@ static int cht_rt5677_headset_init(struct snd_soc_component *component)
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
+	if (!ret && ctx->sst_preparing) {
+		ret = ts3a227e_pause_jack(ctx->headset, true);
+		if (ret)
+			ts3a227e_set_bias_jack(ctx->headset, NULL, NULL);
+	}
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
+	if (ctx->jack_active && !ctx->sst_preparing)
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
@@ -416,6 +514,7 @@ static const struct snd_soc_dai_link cht_rt5677_dailink[] = {
 		.no_pcm = 1,
 		.nonatomic = true,
 		.init = cht_rt5677_codec_init,
+		.exit = cht_rt5677_codec_exit,
 		.be_hw_params_fixup = cht_rt5677_codec_fixup,
 		.ops = &cht_rt5677_be_ssp2_ops,
 		SND_SOC_DAILINK_REG(ssp2_port, ssp2_codec, platform),
@@ -426,6 +525,9 @@ static const struct snd_soc_card cht_rt5677_card = {
 	.owner = THIS_MODULE,
 	.num_links = ARRAY_SIZE(cht_rt5677_dailink),
 	.num_aux_devs = 1,
+	.late_probe = cht_rt5677_connect_jack,
+	.suspend_pre = cht_rt5677_suspend_pre,
+	.resume_post = cht_rt5677_resume_post,
 	.dapm_widgets = cht_rt5677_widgets,
 	.num_dapm_widgets = ARRAY_SIZE(cht_rt5677_widgets),
 	.dapm_routes = cht_rt5677_map,
@@ -517,6 +619,46 @@ static int cht_rt5677_clone_dai_links(struct device *dev, struct snd_soc_card *c
 	return 0;
 }
 
+/*
+ * SST starts card suspend from another device's prepare callback, before
+ * the machine suspend callback can propagate errors. Quiesce before
+ * device preparation and undo it even if another notifier aborts sleep.
+ */
+static int cht_rt5677_sst_pm(struct notifier_block *nb, unsigned long event, void *data)
+{
+	struct cht_rt5677_private *ctx = container_of(nb, struct cht_rt5677_private, pm_nb);
+	bool pause;
+	int ret = 0;
+
+	switch (event) {
+	case PM_SUSPEND_PREPARE:
+	case PM_HIBERNATION_PREPARE:
+	case PM_RESTORE_PREPARE:
+		pause = true;
+		break;
+	case PM_POST_SUSPEND:
+	case PM_POST_HIBERNATION:
+	case PM_POST_RESTORE:
+		pause = false;
+		break;
+	default:
+		return NOTIFY_DONE;
+	}
+
+	guard(mutex)(&ctx->jack_lock);
+	/* Keep the jack paused across thaw and any earlier deferred resume. */
+	if (ctx->jack_active)
+		ret = ts3a227e_pause_jack(ctx->headset, pause);
+	ctx->sst_preparing = pause && !ret;
+
+	return ret ? notifier_from_errno(ret) : NOTIFY_DONE;
+}
+
+static void cht_rt5677_unregister_pm(void *data)
+{
+	unregister_pm_notifier(data);
+}
+
 static int snd_cht_rt5677_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -535,6 +677,7 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 	if (!ctx)
 		return -ENOMEM;
 
+	mutex_init(&ctx->jack_lock);
 	card = devm_kmemdup(dev, &cht_rt5677_card, sizeof(*card), GFP_KERNEL);
 	if (!card)
 		return -ENOMEM;
@@ -626,6 +769,13 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 	} else {
 		card->name = CARD_NAME;
 		card->driver_name = DRIVER_NAME;
+		ctx->pm_nb.notifier_call = cht_rt5677_sst_pm;
+		ret = register_pm_notifier(&ctx->pm_nb);
+		if (ret)
+			return ret;
+		ret = devm_add_action_or_reset(dev, cht_rt5677_unregister_pm, &ctx->pm_nb);
+		if (ret)
+			return ret;
 	}
 
 	ret = devm_snd_soc_register_card(dev, card);
@@ -639,10 +789,79 @@ out_put_codec:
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
