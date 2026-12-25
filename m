Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207573;
	b=kjCEaBEztvXQA4v85Nw12qanuBcjoe0kxRcu0pyr9Nfq37qTguGLvIcdDrNhnlhYjNFN
	 NE2Pon5I84gNd5q6v2kLC8EA6Ah8EfaMNgiZPbhS4zTHMLFLY4YDbMIYhJnX2oMw0mlAq
	 g5V7f1duffoYs9wCHw+D6hWzh8Oly0h5lGyzoeFcVZVIanfenWXc4K4Webqr8f+1pI+Qn
	 k9TLZzMoRdHbGb3otcLs0vI17nMlOhV4poMJ6ueSXU5mFjxTzrxSB1KsTE3CT6rRPuYDi
	 OkXo1YY9M8EyqHTeBca9GyDrVos6sHVAXwJ7UpvTFfw0ASgdRf2K7w1WCRjD0tOu6BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EztdmtRmsEIJRkqrIMK3WZugADrwLXJasCZlDAW7m/o=;
	b=TldTncpaQfyU1Dah7e7ngcPnQXOd+0ylzExwLFyMbPg1ytnzKiFKkHECpRkSwoKxw8wj
	 2zhEX1ro6kANQkBtifsn5fVmBs3URCKcBmPuFuJp5blCrfcNloe61d+T/A69GDraCH0YO
	 /Tjw9seHU3oLH6/G2QVxhiHDSaAZHNQfrBGgbvBcDveB9Np9nGc1ZPGaw2NG5bW/MDrHl
	 h6kqD4PMnXL4ke/v+bx/vdj9pVrLgC+q/6UptUEgfv2k2ePsTZUSsXcwFTTjMVmfBSRQ3
	 3Wjh+EPhQDN6e9CqRGMV1GS35cLdizUTOU0npG95bUdurjJBoD3Dt9sfe5No0urAFwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YVpCS/bm";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD765606A320
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 14:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD765606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YVpCS/bm
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efb90d8790so2241354f8f.0
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 06:06:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798207571; x=1798812371; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EztdmtRmsEIJRkqrIMK3WZugADrwLXJasCZlDAW7m/o=;
        b=YVpCS/bmbeN/dxg2cdkrJf88JawL7ayjMnG6qQTOYoWie1w8VNm3XItEMo5sttm6l5
         EEjY/vaZCVT+KR/mIf9c58M/68iKJO0gbZd1jfha/xiAicje+M/pCOm/dmfCiu3S8aLw
         08/ZWFY+GtGsaTvEW/niSAxof22XZVxSGRj2nkReYC2Cnv9NgaF2YPlY+wbCfU4Hx03I
         msROcQfFdYMx8Kbnbb1ZMuPEYlszUg7mhBGkM6x1ApYPc/dq3+5TE0H1CAZKfbx3XQ3+
         6QsBBquvPLyobGZRkEiDl/DpUsqBHcwS3AbCjHwLoX+AHOqMi2LTrJtM+NffUj5MvBZG
         Ouig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798207571; x=1798812371;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EztdmtRmsEIJRkqrIMK3WZugADrwLXJasCZlDAW7m/o=;
        b=BeMe3AV+h7u1McGKIvVab4RAg6c5bH7B2RBDlRdDI/CaxRiWdwgzB60hc8W7Togfuz
         9pfqLThWXNo11nO2yJdrpoom1QGw5D35TqncSV8wRJI/FW48i+HA1rzeLScIn7AGzjtq
         ehiEsqnEGjy/MgGkm5tjOmGwlkgU3Aw25kr9J1r+Bkl8dmtD55Qcl/w2ntSFu9XLNwTt
         7OenyOiuC0cQnCX4LDGVNka8B0SXVsJuZ33n1eVovNIBtstHXi15/8bCvqW5LOHwRtRy
         QEvUoGnHPxCnUPCAXZvvxVxA1iai7I1OGde7O1b8F1NQc/xpTDjIFBeqHpaUD9ye9qGp
         KqyQ==
X-Forwarded-Encrypted: i=1; AL+hErH6YM0hBwEeMrsEnAVhRruUp7YVaM9RtHoKpFIn4/DRyRwJ9U0wOsZltZGrti8f8cZLjlLglmvN/yBG@vger.kernel.org
X-Gm-Message-State: AB4q+uG3msBnPdRApnupTDJ1zi9d4J6FJXcwgxW5A8GZVgzxwCSE2CNE
	J7gzw7AIAcf3c3qxCH+DEq1B8dmqU+trmw77bxVNhgGpNhYmC1MfMuEG
X-Gm-Gg: AZFdTZfsQyMVOJEyJ3aXkcGRmZjMsWtiUGf0GuFT0hRW1zAfsQTAf/3lbafUVCCGQvH
	0rOS9trNWx3y8R6+sUIhUUxEOiCTmhs6uDzmak/zoKBvOlY21qDAzxwDpvuUgtBmVIO/Q90+YtO
	G6jjYYPMM3r6kX+KEIr1/x35WasmmR2gyWKEPB9jGpvOIFQtQfSdleYWxalIcqD57Kp8DxuYRLK
	1aV+ZmH2QhjVEGRXGlHsbIFjsq7aCS/jF92zH4hlmMCcv7wue9xvIwgeFlJEtvyJWxGe/o0ifK3
	FOwWS1DyRZ0VxAlGZgVxIJVcRffhbSOwTfMmfuTu0gZHvqedIsn2rAl3FrxkH1pBF5GKy7sDxL2
	FNbU0wsf3UO2/iMclpvTKqGyui4b1HRoNHQZ0P80y8Km4WpISsBmb9EvfzBj9wkPy6kekUnY3AD
	+IqDAD+nkCjE9WckErEGPTUXNSMocWnn6Y2Ga0wzb/gDL4Rl8OJqZRZcbm1bj4WiN8ESvNvfGgl
	9D1AZ+pF4bNVbMK4RzcM5Do2XuwBodAhr0PTObjNAXlUTZiiQYxdJrSEnEkf5hZTxegtx/g6hU1
	CGizFFTZrpoaknZKwk6sROZtXSWx+xQzi0PASHiaWD8e7kcGC+OpLHeoc6+OTg1O/4WpFkZj5RH
	fulONbbk6zge+FUZcgqxQQYaNhoej2YY=
X-Received: by 2002:a5d:618c:0:b0:4ed:b752:f36e with SMTP id ffacd0b85a97d-4f00def1e92mr18230739f8f.40.1798207570980;
        Fri, 25 Dec 2026 06:06:10 -0800 (PST)
Received: from 1Z10 ([151.57.166.249])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm20778736f8f.18.2026.12.25.06.06.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:06:10 -0800 (PST)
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
Subject: [PATCH v9 08/10] ASoC: Intel: cht_rt5677: Sequence headset keys with codec bias
Date: Fri, 25 Dec 2026 15:05:43 +0100
Message-ID: <20261225140546.445667-9-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
References: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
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
