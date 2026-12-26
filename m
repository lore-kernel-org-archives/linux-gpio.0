Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294653;
	b=nX6/VqKu57pUzI/gJxth5kkJu1ChtSkdX2vWZy+5tjdV9oz0nDdoVPNUurlPuwDLBl7L
	 PZeWUtiJrwMHUaNZrdqXoWo03XCm3l7/TuQdDYxjphCio5liv0y4Ezpt1KBnH5WBHH9qF
	 BtytcuuKW98OB32xH0gXYZ6l0eE1qaDzEHh3f4rhAiL4ZbYg/s1Nqn9f9DJTz+hbgqknd
	 vGdzy/7qzlYK47+IBP945hzKS6MmqdJSjEo3hTWy8CW3BWeDuj0TRtHtBrOy2dPEtDwLr
	 xMCzHa80MyFml4nBVCSSI558L3xKFY6Flci0Zt+UfxZpoqT2ZmQkQlx/rMmgGKV22wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RNB2gOR1IYdVxl9SI//SIX07QgSyLWUqLPifDURDFfM=;
	b=vuS1OLhoMZ6I4WIBZO3t6xGmWJns+A6W1MKI6J4TO+Bh/Qh4ejvKcxQLMIajuA1KrAaU
	 tk3hrOwyp8sQ0aRw5cXEVCty71t/IRp9D/xJxzXR2mHRL0OenUZmUlCr3zDv4xMrWThOJ
	 ZD3mXTFzgRFmcyTAtSWLs7gXF47P0MPlWU/CM9bXgc/AnvwATpHQ1wozWRjsS/q22ZgxR
	 RXc2vhtdpnsE+zhyPb+7bLIWc37nsQu726FjQZ4nX/mYpH3+T5vXEaqRXaMnbD1o40CX6
	 ew6UTyOyNLqLn9XEgdRJFHlxiFnV4qvwYn/68Yx6n4PxdjzAX8l6OUb9/6uBkwuc8sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEKcYkP8;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58CE9606A322
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 14:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58CE9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEKcYkP8
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso2617918f8f.3
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 06:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798294651; x=1798899451; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RNB2gOR1IYdVxl9SI//SIX07QgSyLWUqLPifDURDFfM=;
        b=gEKcYkP8pG3ESKI05iWkOj33anBp15o6yGYGuIfAFRfRabm+eXbRelCHMwtjEMa4t3
         Am7HN6e7UBLGG1hqo1er22keVLYvaOWdiLDRMcqpqR6lihfFgWmbxTcG/z2O1d88SGEA
         vQm0UteXv4x51zPcmWEgxe9Snwl1Xj51uz9PR595zf136SQ/gybAigTP/9C+tqlQkjoS
         2MHcz6X6tvC9aqrz5mQHMuB5qCiv1vz9EkXDluJwgA4vsVadGbSxEowShSIaDK/M0o82
         6xTYqqYPDRuDPBCU3DqODM7hfTpFnrkR3//uF+/NfG+BrCgpPK22rilWVALBMpgK6CtC
         k6rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294651; x=1798899451;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RNB2gOR1IYdVxl9SI//SIX07QgSyLWUqLPifDURDFfM=;
        b=SrSLNb3V59sTjrnRLHVfYWLXUEfjvmfMPlw9rfOxd51GUtHVlwO2+hBeg4JqNz6HDA
         0lVixXDxQwrmD3RiYWRu/5HJY+db1B7tWC/lgeSzlBVUtKQpgQODtKJLlUz4ZVUTsY6f
         aSmu+yQbrjCVZDfif/MY8/Fx75HuQsqVo74JdzQay+Ypnfy5+7bUjRgikLOCkitjxwOh
         7yN93dmOvfm3yEwHFuQDW5lEnP/C79Y+W03kpt+FAB/QB/oQsVSV6AlhXwOaEgAxIyPs
         uIcGxGbpXlcto326Lu5AX6ShjgQMpnYn+ARmv1a0KKhQq9QWWUM1squ9qP+ZwLCtrlrQ
         UKww==
X-Forwarded-Encrypted: i=1; AL+hErGJI3uyzQpR+8Tw1DpTkPT4mAewaeRpoVcqs3zlbXNFejyLcHiXF0lz4n1HbOsnsX+1kwjEXi/6LOMa@vger.kernel.org
X-Gm-Message-State: AB4q+uFrX1fvfbN6WE0r9NdabPN8LiPY2gqW1Rh8b+D9YaeayQ1c3HlN
	AuNZkzcBJl7C9bpMC5cxDmDed3vO/htuuUBlw5pyZ0sLALBtF+Zj0FpR
X-Gm-Gg: AZFdTZewk6or1yI+83YgUukNXlXPdrCIFXmizjsrrkz9juVpAyELbzTEX7G2VkvAzC1
	2wzp6CwnFT6HqF85+1qelq+/pySp519IUST0DgCPPgm4ZU9EljIyVVA2+2SzVbgvhTYs4c3JyK1
	4bfJaE3jKzRlYWwgXl5CAvfdCRZWbisl+zYY3wgeqnTTsdeMNTdvU1YUdSe+iYvazh4tQC9at+1
	Ffo+0kuqfageKQEuLsXL0mm4hIGSRQ9vARTjRH8XLr6UBCUIRAjDMpfM/urERBgHLScDA7tfMty
	DM60DjOf0PJKpB5WE5X5uk+x0peQgNF+1XCv1sv4PyEcPbvOVQdU92hMir8LgZ2Pw0WIS+hh/IC
	cWktN8VP9BcQf1saXKxfUdl5bKNC9+r4GGY1DTy020uLWpwuJUUxpIunZaFBTQfL+Nd23vPbaKB
	ROCa73pfvlIC/QKvMG5ma9ikG62NdJcWBuIxjeXPmjDMifSBRaLs7BJLFOM9hXpNfQDup05JiRI
	VWwHV/bUwltzAPnkHZvfF3sXn+ddckV7EE5CQd62aBM1c5+HG7tdGEN4e7ZnHiY+fseTaG5Owvv
	A5M1Gol5Lbkg0FTA13b5zaJasLvHq6B1f640JUzyBsj7/Kr1eWNNFqB0xtliy6iv16jxQnvMzv9
	lFpJ9uhrxW4iWbJ0qkxNXMtraLRSN4l9gVg==
X-Received: by 2002:a05:6000:26d0:b0:4f1:3edd:f050 with SMTP id ffacd0b85a97d-4f13eddf288mr16385172f8f.23.1798294650582;
        Sat, 26 Dec 2026 06:17:30 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:bb0:fa3f:683c:dd55:aa6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm23003123f8f.35.2026.12.26.06.17.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:17:29 -0800 (PST)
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
Subject: [PATCH v15 08/11] ASoC: Intel: cht_rt5677: Sequence headset keys with codec bias
Date: Sat, 26 Dec 2026 15:17:01 +0100
Message-ID: <20261226141704.961205-9-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226141704.961205-1-mauriziocasciano7@gmail.com>
References: <20261226141704.961205-1-mauriziocasciano7@gmail.com>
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
