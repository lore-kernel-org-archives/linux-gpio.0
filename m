Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798156321;
	b=l+a09QKraxpTg3fanyc+590l3JX8ogb74+C0a6VKDNacJwEqL1SoRtmS4b6kWvyT8+zS
	 QjtbcYTjBBgeOUlD9ZdSSvS05ZXRytVgSIwReYwfvaefHZXGykdUoq2/Z5Pj68+FlHSbF
	 HQnx6yAWQlXO7SezxgBx3BFxfqGP81Yd0fkLjUnJ2SkujF4EDj/FO0zu2CTCUkydrJ4/V
	 +HKoh0tNuiumSYKFwVCgRWxWo92VE808RLjxiVGWLUuOfSS+kC273zuN3O8eVsN3mohnl
	 C+gfoT5aAVQJuaVBZhTehSULWaU3RT0R8bqJoD/qrG/VddW7uy7dvAhHlWWFL5vRT5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EztdmtRmsEIJRkqrIMK3WZugADrwLXJasCZlDAW7m/o=;
	b=qX8PBrzSJrcsmncvoFATNXcOdPxBN/I8Wda59ZokS3CQvdpLtkwmULmtm8OAQIKVLN4z
	 rcT8ClzTZloEjtoDC/aSNgSmyWrfcZIpS+L++0+8N3PdI8kD4/QHEd5UZfTqTRiGTfWQ9
	 ZxYcwj9c3qqM5Lr+WfSj0EiajPU94+Is+PUFKoa/4s9nD3a5N3oP4+20tzlVIf8PUSQlV
	 4YYshQvQKRnePZLs7xopRn/txPQq+gNYDBvUJFDiN0fkdjwOclLuEiiblx33Ggtxk5r2J
	 6g9EoSUH66ibxSQZ1cJafSjfC1BQQBixS3kCRHbY1HMTrjXbyf0ok83aBEMhPBlUwQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZkN4btQV;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BB4606A320
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 23:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52BB4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZkN4btQV
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1924594f8f.3
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 15:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798156320; x=1798761120; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EztdmtRmsEIJRkqrIMK3WZugADrwLXJasCZlDAW7m/o=;
        b=ZkN4btQVTPDveGmeugGUtx13Uzkrb+sUib0L0t3K9Ex4puUdkeqeD5OFtfmOwteie3
         Hs3WEX9rBaN1+F5GNUDOcU2G6PiXW7GXybthp1NbNjv2PpHLeqoMZjwLhCH5xmaSkAOv
         QC3QF1bMAjlrMN2NyUosF2o4PqJwSSQCPALO46SmlQBQ21827A21fUWR4a3TePiVMPeT
         iy742n6k0xxBiY4JdKYEPJxtlVvMSAMdBa9Kvwa76a1f4Bb7n/6BuE/WuBUqG+xY+Nj8
         w1P4Mrln18jy3qagMvcaQT4nHA5DRp8yMRfMB7+UMFaQmARSPflXPpswvmhidphejMU2
         9fkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798156320; x=1798761120;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EztdmtRmsEIJRkqrIMK3WZugADrwLXJasCZlDAW7m/o=;
        b=ui/fBPktwWrOcKT5MNEkFd7Yy6u29KsXB5nwE7PWc47C0YFopzN9IEFtK4yK5dzgA+
         MYWrDkWiDUqkmpIkQRtsQDaXAS8ROhzrbZMlcyp0L+HQOWp5vhnILrkfGNVkXLM9S+eA
         Djg/nieR6sKYnGOrWK0vg98UGgm8hDiDI5DgnWpuquTFYe0VCVl3FZ2z91OSGh4cPriY
         M9Q04+Po4eplgTUL58m8EgYeTEl1F5jdobatvq6fSFC4zE1x+7GhCIgVUCBZ+VmgMVp+
         Cdz3E8yGFIQKEu7tTy20jlCQy//LN42G64BMlxLXF2+iyG+ATylRBDvZPPTA2i7xeIBC
         9ryA==
X-Forwarded-Encrypted: i=1; AL+hErEe3odjqhO99i/IFRmtsL0C+IpPSJPGt5lHDy8as+EQIyDSxnov+b7mTS9LotmtzAWzq5A/TAMK2iTh@vger.kernel.org
X-Gm-Message-State: AB4q+uHewcsCvz3NAnpo2Izc1Bq2xZVV2EJoYOAbxai1CUCSY59an5R/
	OI2LHq11aA3jyCbONW+LMXpOwPMucYv8JciBuZmlpIsolU0FAw44ZcF9
X-Gm-Gg: AZFdTZeRThvNvV7Z6mywlQWOxsBS24ZE+hGcaIFGfbBs5M9pjRu/nvmEwugdfJo+/tg
	xsoDqEZpObaIDWXoNRkcMY0ABe5km0oAQR2uVruDJwcJfZ1CszsUeE5k/HC8p9Menz5+9sOHQCe
	W7G2dC8I2PwqCiSRf/wTIkZRxbMG1AJeNry/B2gYiA5C4aa/9cOoh96iEv3WV0tDskyVG2H0tmS
	PzaG4M5tf7p7SuTsu6nhzdPWVL64pL1HjFo7RYgZRE9VMdx3devt4NSNxa9GW2hq4l8GCv/GeWl
	FK7hy8HO5HUH/ee/xtCIakEwI79Mcvep270VjfUYxCCjLP5lbco7pdzFErgT9ZWkB9X4bD3g27O
	bA7ouWZNO6g7eJJyw4c0UIsRHE9Ga0ueZobMeUO7K9wj6OhzYO0a+g08U3k32Tq8UItNTJs3rW9
	uAsmZhrm6MApibwCGy4BmVZxSsv4NoMJtUfiXMyZFSFmVh8G2VaAhV0K3vT3ftKaqmus4ftPiL6
	apUgcNmwOcEsVTCv9v2CHOno+G3LR3x8XkAEIOrJJrxgTGDgMMMpvU2x8cF6+NldsA0ZXIaI/Cu
	YnVKvIq9ma8GqU/yKXTs2Lzig+OSGQLJWH+0L5GDrZSKbOYI53aeSRb/5mg3aFPQWP61KGKe0U1
	xQoQYEXpLBFrvpIYAk1KO1BC6mo/6dp/TAmI=
X-Received: by 2002:a05:6000:2905:b0:4ef:e157:d968 with SMTP id ffacd0b85a97d-4effe6c8065mr15958429f8f.35.1798156319632;
        Thu, 24 Dec 2026 15:51:59 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm18208705f8f.10.2026.12.24.15.51.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:51:58 -0800 (PST)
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
Subject: [PATCH v6 08/10] ASoC: Intel: cht_rt5677: Sequence headset keys with codec bias
Date: Fri, 25 Dec 2026 00:51:28 +0100
Message-ID: <20261224235131.607267-9-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
References: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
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
