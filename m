Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166837;
	b=Mv1QuHFyHu2nUEo1CQR1mH2QkFsNGPBDlkqm+eERyspW4WbUWiqJ3WiEMJ/wRpKtFuJC
	 4sCt3ubkGkfrby2Z/M4aQoEjuoGWd2ntrG9pq6D+kGGxhdJ/0MKeJYvl23Pd/32dbQjc/
	 B0MmbkUIyH6oxUdAZ8KZq3QClTwNXPjBhLJbP3VQLlJUYnPkM8135Kt3GSD2siFrGdHvN
	 kh4GKPFcdsn7ZS3sNAWpzdyPy8uHIQVk+4NKJ8O4zCuAdeG2p/TyBY+z4Ii1RWOVqBnrw
	 LCAToLUZ3yOiaite8D+lNppqTXFF3JtMBpj4rUGT51wV/cRYNacqjW+3PkuJXTni1Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EztdmtRmsEIJRkqrIMK3WZugADrwLXJasCZlDAW7m/o=;
	b=q8NgsYgOw+8di/ppRvVrILofGebESHPwAWfk4rL+SLWRUmc8PueRsfd+ka3EDxH6b23q
	 d0eZ02DxRP/RopnoqLjh+ioZt4WpAym6xPs7kYfOpqWCXdLNKl9KBx9dHJI48jIy9Tynl
	 cAbcLjl1ETlIcx+ul6UVfGSAKvJHn77k01wNMLcZnqRgM7GWJFLeEK6MNoCFzjb8QFQ7+
	 Au/8fEVAHyLx6AQ/ghTBzZyPnzKR6KCzIvd8g7pPcxW+2HKsqFw9n5Y8SrMt1gUS0KOPK
	 hEiLtd33gJ5J52cKuz1i6syQ8qbe/nuXRwcMW6KFW3bzfgl/rz9FGwgDyx7MKq0jRcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UHBi7asM;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800DB606A31F
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 02:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 800DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UHBi7asM
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso20436165e9.3
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 18:47:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166835; x=1798771635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EztdmtRmsEIJRkqrIMK3WZugADrwLXJasCZlDAW7m/o=;
        b=UHBi7asML56JUFjTxrNnkXs7lJqeNfkdQYQzPBWrrtmkSqTKfHtSnAn7RowtB7pxLo
         otzJrtD4FZfT0arMBZsE1o1ZX10uglbdTctRBVw1Pgrqo60bltUGivKmeBMouIgFpBKa
         JUKP2OG1B5UYR/z0Jk7/x1J2ZlCsVLmbTzpgovVxoMfOU6b4KDfl/IAgiFr1MQTJHCsx
         G500fQfeCnVqfM3bW640uC4NQxCjglxBWb9goJfgLXfhCO5O9Dupq8tVUhJo1N73mCEh
         KG9HiFfpZyXwUlzZn+RX/HWxxyuJFwqBPss0zTJSHyj7NzKxb20fy8tHix1KFhGKAX3E
         LwbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166835; x=1798771635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EztdmtRmsEIJRkqrIMK3WZugADrwLXJasCZlDAW7m/o=;
        b=iN3JBNEZI8tF7RgJQ+pT6XdJ/nG+TtRGAh2ce9MYHn+55MSvuzbmxzPuVUe0A7oEJO
         qBcEJxPHhOw1OZ2NHGZuLrLmi+pMoQO+c/QzVpVUfpT8EISwNsOTCEl45phfxjX1GaV3
         3txcv3olEx1Y4T63U10prszkXRM4/M1lpcI2Dn/lP9a7SzBey4O4MkChm99Xete4B31O
         biE29W16NvaF8cslVWSLvqMQNP1Yhu4qoyyRY9HuzzDPT4K516WZ/29F+QxhFWEgGt1C
         Blu8uRkyHiHBL9LWxHOY3zZygRqmYrEwP5++05fe6K8jVnPhdA+OC1NQMTHXHI9tCX4e
         Wbag==
X-Forwarded-Encrypted: i=1; AL+hErEgJymxVxf9KhFrUb2bk7QiHue9ibJsiSA9DllpMSvj3ouJz15UtXEqGEvB9nelhNjNEUEVRkz1od8V@vger.kernel.org
X-Gm-Message-State: AB4q+uE+Hx6yLEEPbC2R6bVUy28y8uH2WyxNHhoBdMDX3EIH3sKtdEad
	0w1pwMKULOr4pww8gOvF2Co77PuTFeDS40oYfAn7jr5xKGtpKNnTVetO
X-Gm-Gg: AZFdTZf8A5V6FOC/3hfvc+Au+MNq9MBGefeqlj2ME07i5zQBVs00tlNFbIKCKC7XZxo
	NgFq8oOrChZTHK4hdvXS36OejWZVDjfnawHr4sa2S4bSngoM5Ah0fXEn79Mx4qTXUJ+q1aOrkkJ
	SCTLMBeBmkmn/pNcs6VNECsdAmR2iBWTcEXHfDun/ZbAV6hJblzpJghIX9uGcGSbqVEt3GdevW/
	Fq+Uwmxb4yPx90uesCI7WwVox6ykr/CJg+dnhvNyE/4gbGeOb/0lTpr+B5rf5bHQ1eMLrcWLSEI
	YgCh+IjAjpHk8DFpq4Mw2pQik0ykRExZHs4jLimrF5boZ/nG26AitIrv0sQsSrugR2bWfkW/ZD/
	6kS9jNKY3D6WjwK8OohT8yH7oyrl4U83msgTmIpprD4bged5L5JXiJXum/cjuov9xZ/OhJeErNI
	f7yvONV7hVczrMP0cLsfyZE89rxoMH2efTij85PQ22JQKmT2JggjvuMOdvFKZrSiiQNmFDyflmR
	/T5NLY8ejoQsUnsqwzo820/4nEDeq/5UvNXF/jJNugCGFIgUfgLXdxa+t+7MwzqFt1ZSyv0KsUG
	HqFXRmYP/4s14/zwoFCGwH0MFOraMIW2Ov/T3i0EzEqLG4Pus1C4uZ5bivYW1jmOyauRNlr9pcu
	pb1Hnxt2VcbF1hc0LU1j7u2YACQicWoEOBaU=
X-Received: by 2002:a05:600c:3150:b0:4bd:bc0a:46a7 with SMTP id 5b1f17b1804b1-4bdcf8cffebmr184328835e9.20.1798166834798;
        Thu, 24 Dec 2026 18:47:14 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm41488697f8f.56.2026.12.24.18.47.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:47:13 -0800 (PST)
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
Subject: [PATCH v8 08/10] ASoC: Intel: cht_rt5677: Sequence headset keys with codec bias
Date: Fri, 25 Dec 2026 03:46:39 +0100
Message-ID: <20261225024641.786815-9-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225024641.786815-1-mauriziocasciano7@gmail.com>
References: <20261225024641.786815-1-mauriziocasciano7@gmail.com>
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
index 48b5630468968..4dbde8d778b0e 100644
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
@@ -639,10 +734,79 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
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
