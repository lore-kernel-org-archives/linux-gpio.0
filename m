Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298457;
	b=5qSw9S8UUmmwrkQT11Ti7Y6B10PxB1ubpQ2l8ILKtTFCjXI4nH7A74OUJKb1tqZl2lTC
	 qJDxrGqundbeh/zwoKAG10IJLhsq+S20SBHd/KW3F3JPp4c58xbHyOztZxwrRNg0EzoKn
	 4V77tvgvHhb0RsSIs17VZKGPAthUu0o6CrT2/uJgVOwsue2n8GR8Ky79KQ/INsnlHTG1s
	 8Ljffdg2RKQcMdiAMFKDU1vBBudO9QXUWC19L80VOUg7Vgm12ergrMcppc01p774ZRt8N
	 pj6RM3zPwKP/5VKqDhtsWNHnAAwtdlVWUp6Qq8qEk+DyGGbhpfVVWW/POnQReiwf0PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s6hczDklADZ7+Q+8zVS/qDeVg6BImyTmX22oaDeNaB0=;
	b=DNZujFL+1UxXgxsAmQt/ErGGYzwODJdDjzfyc7gwZohK04wOrkzXY9pJrNU36MiuRHn/
	 WrO9YnzJz2yR1dZ+TAP4m1XYMDPoj8iPTelwf4iFancEEmNjaNCMIT9kj3WTLOIfDYWqT
	 XjK64214TRFm2/TkxxxxLAMyMvuoYmq4GyPCJZVEcYx8vKMOzMAHq98k6R6V3YYBusTWs
	 GZb+LcFoLXFBfKUm/RrhD0bCOWrPul8Lb+7Nr500O4B77vl5gjThjJjDhIp++xJ1Fn2H5
	 EA7BuZTcs1E4Uj6aKYyoIQhYBqUVIq/VJI0wc19oqbqClcvwme5dcYZH8QRf4Ry8jUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQqfHfAG;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F812606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 15:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F812606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQqfHfAG
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f15bc78cabso677185f8f.2
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 07:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298455; x=1798903255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s6hczDklADZ7+Q+8zVS/qDeVg6BImyTmX22oaDeNaB0=;
        b=tQqfHfAGx2ba7okysGVpqG4sygu4sh9gnyjz3+ACHOdDa767nc88XAvLtYqsU+BPmr
         SyoYjPLrkQILno5Rm+GTxkZgMKayGAsH9gOuyIg8JbqcRB3QmFh5eyjBo8IJZSIOhFwV
         AtqTJuqZbLmu9ngtq6I6uVKo6uSzPA9kU4S7PcuTNPwYWrYLj4Ekwl5dlvNl5rVumQX+
         Rnd26//nEyb8UJsa3pNQK04r5KFi8DkkB9j/VFV/hHlnxfDMREwFLGidyKQralxHiNxL
         /hhef4xrpC1cdobOWBO1KySTvSWzzF2ZR5xyG6fk/YDS/4HUWAY0N5ukNp5MzmtLBBe3
         Co+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298455; x=1798903255;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s6hczDklADZ7+Q+8zVS/qDeVg6BImyTmX22oaDeNaB0=;
        b=Ku6FpEvCR1XuUdzxzp6X7mYsDz/4Utkm5mt+olcDGow/XaSnvwfZwTYJ4+YWo6fQFm
         pi7s+0Z81Ko5YGL9ctpuB7j8LRGtO8V0sfAJOt2/O1kGfOnevhoAFFO7xQezCKE8Jz50
         VL+mPN+KXMrh89HHOFnTRZhiz8P1PWiz0rKoj8HJ+uIo2mWgnH81coYLhRhKizsImCIo
         wKE5zbF+O/zr2wSZZlCTz5XXIHqoNVXV7bHeB1o/i7EKAM+p9YLHTbzIr2wJYuc44kaX
         a4UmKnqYU1xgGNnMjOwXTYfefeJkYCtW6XJ6oGq3sl/ih6ai5iAY2TALeU4Ln074/VLK
         HxdQ==
X-Forwarded-Encrypted: i=1; AL+hErH2kEvNnPuSGxA3cYwPkfV8Y7aFow/5gIkdVWd8uHb+WYr4DxvnSmEzU8pxyA8PddFYhfSkqI4UgXDO@vger.kernel.org
X-Gm-Message-State: AB4q+uHCIEQTJJOJlK7AsrWOYV1ZiK1IcJ4aaOpucqJm+7L6/0KY7lJZ
	7BkQhXc8hSotVk57lcbNFWxrqV+ybxOnE+LvVXSbU5fsrb75yGYFaif6
X-Gm-Gg: AZFdTZcG3SLJHpSuxbLXk+K0Sc78D2F8nhDZE02hM8c0YXBVp0GE3aUy0d5rRrHRenL
	gzUZbapchiG2GZ/yvGX8g5Q40J/Ab3ZP8/2A0kwzSQolNk9q55dXOQTbsQejXCJpp8hBTfMf37h
	TytuNPiggB+NLglX1Gx5QFcTsWV3kpu7rKEle0hMk+lUrEiGPKdw+VGAQGB9h28sM1zFrQZjwk+
	NA5BIeLTdw2wCUJQIyyDwfGQ+4m1hI8pcOeeKYINDuauL8Kt6QgoZoN4KeSt1b+DKsXk3+BKsd0
	TjaPEF7CtNdrGsv/vU4OZ5qKaaHu08QmSlFHjvYR9ZJcUawNIirqgGpo/WY/kELwzNbsOvvoOJD
	66u3RlTvx1Y8L0ZWe3xgafJpzkWpOO62+Y2uzYRsUBVt9UYdkacG3ldioQ5SQTBoeYdr3vRQVAi
	RQsZHDlkeVjZz3ppQQH3dASCc0V3hpYj7ZgGKLnPiATBKqF/rgP7gDH1NiJ1Y7HiEN3j0H9nlxW
	Ce+B+n+g0zvViGE4KN8Ebn491gddf+/hVnmYhFupO6g/1is+vKxnt6DySXXiyeg6PCqfr98K4sj
	u7OId5ORTcSTlkL3H6Ln8ncweXNnvpm/CG99/Ldk6jzcsokitmu/iV35Qoch/g7NEEpkIJDHzcB
	jBdjATUzdLE1TUis1+gAnIr10i8B2CmKvKw==
X-Received: by 2002:a05:600c:a47:b0:4bc:3a74:5ccf with SMTP id 5b1f17b1804b1-4bdcf8a1f4cmr246356525e9.17.1798298454609;
        Sat, 26 Dec 2026 07:20:54 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm583017355e9.7.2026.12.26.07.20.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:20:54 -0800 (PST)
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
Subject: [PATCH v16 09/11] ASoC: Intel: cht_rt5677: Resolve board GPIOs without codec reprobe
Date: Sat, 26 Dec 2026 16:20:25 +0100
Message-ID: <20261226152027.1039334-10-mauriziocasciano7@gmail.com>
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

The codec and machine driver replace each other's ACPI mappings.
Let the codec own one mapping table on the Yoga Book, including
the external amplifier. Keep other boards' mappings unchanged.

Request the external speaker enable at machine probe while the
codec's ACPI mapping is installed. If its controller has not
probed, let the driver core retry. Deferring in link init can
leave the card waiting for another ASoC component registration
when only an unrelated GPIO controller is missing.

Use a private software node referencing the codec firmware node
for the two remaining outputs. Get the descriptors from the bound
codec at link initialization and attach them to the PCM runtime
device. Card teardown unregisters the runtime before the codec
GPIO chip disappears. A later bind gets a fresh set even when
the machine platform device has stayed bound throughout.

Propagate GPIO registration failures on the Yoga Book. Keep the
provider powered across component rebind and shut down both
amplifier stages independently. Require DMI for the mapping and
retry a failed cache restore before acquiring the amplifier lines.

Serialize rebind recovery with PM, including IRQ disable.
Recheck both flags inside resume before touching hardware.

Drain deferred card resume before tearing down the component list.
Cancel both codec work items before detaching the codec. Recover
pending RT5677 state in probe and mark the component resumed through
the same ASoC helper as normal resume. Other codecs may still need
their resume callback after a successful probe.

Sashiko identified lifetime and ordering hazards in the proposed
platform quirk. OpenAI Codex assisted with the code and tests.

Record the loss of register state when other boards power down on
component removal. Reuse the resume path on rebind even without
system PM, before the first register access.

Exclude unbind while the SOF machine driver waits for D0 and
suspends or powers off the card. Use a separate mutex because the
resume worker needs the jack mutex to complete that wait.

Fixes: 5a0c90cb911c ("ASoC: Intel: Add Cherry Trail RT5677 machine driver")
Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/platform-driver-x86/apLZF6b3F39z6bUc@google.com/
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 include/sound/soc-component.h       |   7 +
 include/sound/soc.h                 |   2 +
 sound/soc/codecs/rt5677.c           | 103 ++++++++++---
 sound/soc/codecs/rt5677.h           |   2 +
 sound/soc/intel/boards/Kconfig      |   2 +-
 sound/soc/intel/boards/cht_rt5677.c | 229 ++++++++++++----------------
 sound/soc/soc-card.c                |  12 +-
 sound/soc/soc-component.c           |   2 +-
 sound/soc/soc-core.c                |   5 +
 9 files changed, 213 insertions(+), 151 deletions(-)

diff --git a/include/sound/soc-component.h b/include/sound/soc-component.h
index a662ff446ab18c1aa7e7781f5f3861ff756f41a0..3432085805ac480f5f25b0f17ca2d86fb4ac8ba4 100644
--- a/include/sound/soc-component.h
+++ b/include/sound/soc-component.h
@@ -422,6 +422,13 @@ int snd_soc_component_close(struct snd_soc_component *component,
 void snd_soc_component_suspend(struct snd_soc_component *component);
 void snd_soc_component_resume(struct snd_soc_component *component);
 int snd_soc_component_is_suspended(struct snd_soc_component *component);
+
+/* For a probe that completed resume before publishing the component. */
+static inline void snd_soc_component_mark_resumed(struct snd_soc_component *component)
+{
+	component->suspended = 0;
+}
+
 int snd_soc_component_of_xlate_dai_id(struct snd_soc_component *component,
 				      struct device_node *ep);
 int snd_soc_component_of_xlate_dai_name(struct snd_soc_component *component,
diff --git a/include/sound/soc.h b/include/sound/soc.h
index 9ab76d87062bdcdd2536d1ae0c60573a2f64deab..d0e19de8c79eebace74c0ef02de8d962bcad7748 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -968,6 +968,8 @@ struct snd_soc_card {
 
 	/* Serialize opt-in jack reports with the D0 boundary. */
 	struct mutex jack_pm_mutex;
+	/* Exclude card teardown from machine PM operations that wait for D0. */
+	struct mutex pm_unbind_mutex;
 	struct list_head jack_detectors;
 
 	int (*probe)(struct snd_soc_card *card);
diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 4afdb6d594934678bd13d9a5fe5995eb561e430d..6a835da702e5b3d32feb5aa04628461cf8659675 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -9,6 +9,7 @@
 #include <linux/cleanup.h>
 #include <linux/bits.h>
 #include <linux/delay.h>
+#include <linux/dmi.h>
 #include <linux/firmware.h>
 #include <linux/fs.h>
 #include <linux/i2c.h>
@@ -5226,7 +5227,7 @@ static const struct gpio_chip rt5677_template_chip = {
 	.can_sleep		= 1,
 };
 
-static void rt5677_init_gpio(struct i2c_client *i2c)
+static int rt5677_init_gpio(struct i2c_client *i2c)
 {
 	struct rt5677_priv *rt5677 = i2c_get_clientdata(i2c);
 	int ret;
@@ -5237,8 +5238,7 @@ static void rt5677_init_gpio(struct i2c_client *i2c)
 	rt5677->gpio_chip.base = -1;
 
 	ret = devm_gpiochip_add_data(&i2c->dev, &rt5677->gpio_chip, rt5677);
-	if (ret != 0)
-		dev_err(&i2c->dev, "Failed to add GPIOs: %d\n", ret);
+	return ret;
 }
 #else
 static void rt5677_gpio_config(struct rt5677_priv *rt5677, unsigned offset,
@@ -5246,19 +5246,28 @@ static void rt5677_gpio_config(struct rt5677_priv *rt5677, unsigned offset,
 {
 }
 
-static void rt5677_init_gpio(struct i2c_client *i2c)
+static int rt5677_init_gpio(struct i2c_client *i2c)
 {
+	return 0;
 }
 #endif
 
+static int rt5677_resume(struct snd_soc_component *component);
+
 static int rt5677_probe(struct snd_soc_component *component)
 {
 	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
-	int i;
+	int i, ret;
 
 	rt5677->component = component;
 
+	/* Rebind may need to recover from component removal even without PM. */
+	ret = rt5677_resume(component);
+	if (ret)
+		return ret;
+	snd_soc_component_mark_resumed(component);
+
 	if (rt5677->pdata.dmic2_clk_pin == RT5677_DMIC_CLK2) {
 		snd_soc_dapm_add_routes(dapm,
 			rt5677_dmic2_clk_2,
@@ -5285,11 +5294,29 @@ static int rt5677_probe(struct snd_soc_component *component)
 	return 0;
 }
 
+static void rt5677_power_off(void *data)
+{
+	struct rt5677_priv *rt5677 = data;
+	int ret;
+
+	ret = regmap_write(rt5677->regmap, RT5677_RESET, 0x10ec);
+	gpiod_set_value_cansleep(rt5677->pow_ldo2, 0);
+	gpiod_set_value_cansleep(rt5677->reset_pin, 1);
+	if ((!ret && !rt5677->cache_restore_pending) ||
+	    rt5677->pow_ldo2 || rt5677->reset_pin) {
+		rt5677->is_dsp_mode = false;
+		rt5677->dsp_state = RT5677_DSP_IDLE;
+	}
+}
+
 static void rt5677_remove(struct snd_soc_component *component)
 {
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
 	int ret;
 
+	guard(mutex)(&rt5677->pm_lock);
+	if (rt5677->irq)
+		cancel_delayed_work_sync(&rt5677->resume_irq_check);
 	cancel_delayed_work_sync(&rt5677->dsp_work);
 	guard(mutex)(&rt5677->irq_lock);
 	guard(mutex)(&rt5677->dsp_mode_lock);
@@ -5302,13 +5329,13 @@ static void rt5677_remove(struct snd_soc_component *component)
 			dev_err(rt5677->dev, "DSP shutdown failed: %d\n", ret);
 	}
 
-	ret = regmap_write(rt5677->regmap, RT5677_RESET, 0x10ec);
-	gpiod_set_value_cansleep(rt5677->pow_ldo2, 0);
-	gpiod_set_value_cansleep(rt5677->reset_pin, 1);
-	if ((!ret && !rt5677->cache_restore_pending) ||
-	    rt5677->pow_ldo2 || rt5677->reset_pin) {
-		rt5677->is_dsp_mode = false;
-		rt5677->dsp_state = RT5677_DSP_IDLE;
+	/* The Yoga Book GPIO provider outlives a sound card rebind. */
+	if (!rt5677->yoga_book) {
+		rt5677_power_off(rt5677);
+		/* The next bind reuses this I2C device and its register cache. */
+		WRITE_ONCE(rt5677->cache_restore_pending, true);
+		regcache_cache_only(rt5677->regmap, true);
+		regcache_mark_dirty(rt5677->regmap);
 	}
 }
 
@@ -5317,6 +5344,7 @@ static int rt5677_suspend(struct snd_soc_component *component)
 {
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
 
+	guard(mutex)(&rt5677->pm_lock);
 	if (rt5677->irq) {
 		cancel_delayed_work_sync(&rt5677->resume_irq_check);
 		if (!rt5677->suspend_irq_disabled) {
@@ -5352,16 +5380,24 @@ static int rt5677_suspend(struct snd_soc_component *component)
 
 	return 0;
 }
+#else
+#define rt5677_suspend NULL
+#endif
 
 static int rt5677_resume(struct snd_soc_component *component)
 {
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
 	int ret;
 
+	guard(mutex)(&rt5677->pm_lock);
 	/* Child IRQ mask updates also access the codec during resume. */
 	guard(mutex)(&rt5677->irq_lock);
 	guard(mutex)(&rt5677->dsp_mode_lock);
-	if (!rt5677->dsp_vad_en || rt5677->cache_restore_pending) {
+	/* A deferred resume may already have completed the recovery. */
+	if (!rt5677->cache_restore_pending && !rt5677->suspend_irq_disabled)
+		return 0;
+
+	if (rt5677->cache_restore_pending) {
 		rt5677->pll_src = 0;
 		rt5677->pll_in = 0;
 		rt5677->pll_out = 0;
@@ -5405,10 +5441,6 @@ static int rt5677_resume(struct snd_soc_component *component)
 
 	return 0;
 }
-#else
-#define rt5677_suspend NULL
-#define rt5677_resume NULL
-#endif
 
 static int rt5677_read(void *context, unsigned int reg, unsigned int *val)
 {
@@ -5985,6 +6017,21 @@ static const struct acpi_gpio_mapping rt5677_acpi_gpios[] = {
 	{},
 };
 
+/* Only the Yoga Book describes an external amplifier in GPIO resource 2. */
+static const struct acpi_gpio_params yb1_speaker_enable = { 2, 0, false };
+
+static const struct acpi_gpio_mapping yb1_rt5677_gpios[] = {
+	{ "realtek,reset-gpios", &rt5677_acpi_reset_gpios, 1 },
+	{ "realtek,pow-ldo2-gpios", &rt5677_acpi_ldo2_gpios, 1 },
+	{ "speaker-enable-gpios", &yb1_speaker_enable, 1 },
+	{}
+};
+
+static const struct dmi_system_id rt5677_yoga_book[] = {
+	{ .matches = { DMI_MATCH(DMI_PRODUCT_NAME, "Lenovo YB1-X91") } },
+	{}
+};
+
 static int rt5677_i2c_probe(struct i2c_client *i2c)
 {
 	struct rt5677_priv *rt5677;
@@ -5998,6 +6045,7 @@ static int rt5677_i2c_probe(struct i2c_client *i2c)
 	rt5677->dev = &i2c->dev;
 	rt5677->set_dsp_vad = rt5677_set_dsp_vad;
 	BLOCKING_INIT_NOTIFIER_HEAD(&rt5677->bias_ready);
+	mutex_init(&rt5677->pm_lock);
 	mutex_init(&rt5677->dsp_mode_lock);
 	mutex_init(&rt5677->irq_lock);
 	INIT_DELAYED_WORK(&rt5677->dsp_work, rt5677_dsp_work);
@@ -6007,8 +6055,14 @@ static int rt5677_i2c_probe(struct i2c_client *i2c)
 	if (rt5677->type == 0)
 		return -EINVAL;
 
-	if (devm_acpi_dev_add_driver_gpios(rt5677->dev, rt5677_acpi_gpios))
+	rt5677->yoga_book = dmi_check_system(rt5677_yoga_book);
+	ret = devm_acpi_dev_add_driver_gpios(rt5677->dev, rt5677->yoga_book ?
+					     yb1_rt5677_gpios : rt5677_acpi_gpios);
+	if (ret) {
+		if (rt5677->yoga_book)
+			return dev_err_probe(&i2c->dev, ret, "Missing amplifier mapping\n");
 		dev_warn(rt5677->dev, "Unable to add GPIO mapping table\n");
+	}
 
 	rt5677_read_device_properties(rt5677, &i2c->dev);
 
@@ -6117,7 +6171,18 @@ static int rt5677_i2c_probe(struct i2c_client *i2c)
 			RT5677_MICBIAS1_CTRL_VDD_MASK,
 			RT5677_MICBIAS1_CTRL_VDD_3_3V);
 
-	rt5677_init_gpio(i2c);
+	if (rt5677->yoga_book) {
+		ret = devm_add_action_or_reset(&i2c->dev, rt5677_power_off, rt5677);
+		if (ret)
+			return ret;
+	}
+
+	ret = rt5677_init_gpio(i2c);
+	if (ret) {
+		if (rt5677->yoga_book)
+			return dev_err_probe(&i2c->dev, ret, "Cannot register amplifier GPIOs\n");
+		dev_err(&i2c->dev, "Failed to add GPIOs: %d\n", ret);
+	}
 	ret = rt5677_init_irq(i2c);
 	if (ret)
 		dev_err(&i2c->dev, "Failed to initialize irq: %d\n", ret);
diff --git a/sound/soc/codecs/rt5677.h b/sound/soc/codecs/rt5677.h
index 3296416ba776531d835836662662093dbe9c7367..af1f974bfb17acd4073d15c9b761d7c3484c35df 100644
--- a/sound/soc/codecs/rt5677.h
+++ b/sound/soc/codecs/rt5677.h
@@ -1798,6 +1798,7 @@ struct rt5677_priv {
 		RT5677_DSP_RUNNING,
 		RT5677_DSP_STOPPING,
 	} dsp_state;
+	bool yoga_book;
 	bool is_dsp_mode;
 	bool is_vref_slow;
 	struct delayed_work dsp_work;
@@ -1808,6 +1809,7 @@ struct rt5677_priv {
 	unsigned int irq_en;
 	struct delayed_work resume_irq_check;
 	int irq;
+	struct mutex pm_lock; /* Serialize component PM with probe recovery */
 	bool suspend_irq_disabled;
 
 	int (*set_dsp_vad)(struct snd_soc_component *component, bool on);
diff --git a/sound/soc/intel/boards/Kconfig b/sound/soc/intel/boards/Kconfig
index 553ad123d6e6ae9b05ddfd94eb87db2873e2afab..8fe4e8d59534a8425c5901c79334197736945580 100644
--- a/sound/soc/intel/boards/Kconfig
+++ b/sound/soc/intel/boards/Kconfig
@@ -163,7 +163,7 @@ config SND_SOC_INTEL_CHT_BSW_RT5672_MACH
 
 config SND_SOC_INTEL_CHT_RT5677_MACH
 	tristate "Cherrytrail with RT5677 codec"
-	depends on I2C && ACPI
+	depends on I2C && ACPI && DMI
 	depends on X86_INTEL_LPSS || COMPILE_TEST
 	depends on GPIOLIB || COMPILE_TEST
 	select SND_SOC_ACPI
diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 9746dcb49e39a25e03286a069cc3538d843e897e..1b173d36cd501a14e16704b30eb6f105d6f62fb4 100644
--- a/sound/soc/intel/boards/cht_rt5677.c
+++ b/sound/soc/intel/boards/cht_rt5677.c
@@ -8,9 +8,12 @@
  *  cht_bl_dpcm_rt5677.c Android driver.
  */
 
+#include <linux/acpi.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/gpio/consumer.h>
+#include <linux/gpio/machine.h>
+#include <linux/gpio/property.h>
 #include <linux/i2c.h>
 #include <linux/input.h>
 #include <linux/module.h>
@@ -140,34 +143,30 @@ static int cht_rt5677_spk_event(struct snd_soc_dapm_widget *w,
 	int ret;
 	int i;
 
+	/* Shut down both stages even if one GPIO write fails. */
+	if (!enable) {
+		ret = gpiod_set_value_cansleep(ctx->gpio_spk_en1, 0);
+		rollback_ret = gpiod_set_value_cansleep(ctx->gpio_spk_en2, 0);
+		return ret ?: rollback_ret;
+	}
+
 	/* Program the external boost amplifier for mode 3 before enabling it. */
-	if (enable) {
-		for (i = 0; i < 4; i++) {
-			ret = gpiod_set_value_cansleep(ctx->gpio_spk_en1,
-						       !(i & 1));
-			if (ret)
-				goto disable_boost;
-
-			udelay(2);
-		}
+	for (i = 0; i < 4; i++) {
+		ret = gpiod_set_value_cansleep(ctx->gpio_spk_en1, !(i & 1));
+		if (ret)
+			goto disable_boost;
+		udelay(2);
 	}
 
-	ret = gpiod_set_value_cansleep(ctx->gpio_spk_en1, enable);
+	ret = gpiod_set_value_cansleep(ctx->gpio_spk_en1, 1);
 	if (ret)
-		return ret;
+		goto disable_boost;
 
-	ret = gpiod_set_value_cansleep(ctx->gpio_spk_en2, enable);
-	if (ret) {
-		rollback_ret = gpiod_set_value_cansleep(ctx->gpio_spk_en1,
-							!enable);
-		if (rollback_ret)
-			dev_warn(card->dev, "rolling back speaker GPIO failed: %d\n",
-				 rollback_ret);
-		return ret;
-	}
+	ret = gpiod_set_value_cansleep(ctx->gpio_spk_en2, 1);
+	if (ret)
+		goto disable_boost;
 
-	if (enable)
-		msleep(50);
+	msleep(50);
 
 	return 0;
 
@@ -261,6 +260,60 @@ static int cht_rt5677_aif1_hw_params(struct snd_pcm_substream *substream,
 	return 0;
 }
 
+static int cht_rt5677_get_gpios(struct device *dev, struct device *codec_dev,
+				struct cht_rt5677_private *ctx)
+{
+	struct fwnode_handle *codec = dev_fwnode(codec_dev);
+	/* RT5677 GPIO3 and GPIO5 use zero-based offsets 2 and 4. */
+	const struct property_entry props[] = {
+		PROPERTY_ENTRY_GPIO("speaker-enable2-gpios", codec, 2, GPIO_ACTIVE_HIGH),
+		PROPERTY_ENTRY_GPIO("headphone-enable-gpios", codec, 4, GPIO_ACTIVE_HIGH),
+		{ }
+	};
+	struct fwnode_handle *node;
+
+	if (!codec)
+		return -ENODEV;
+
+	/*
+	 * Keep the consumer properties private. The codec's GPIO chip uses
+	 * its existing ACPI node, so there is no need to rebind the codec.
+	 */
+	node = fwnode_create_software_node(props, NULL);
+	if (IS_ERR(node))
+		return PTR_ERR(node);
+
+	ctx->gpio_spk_en2 = devm_fwnode_gpiod_get(dev, node, "speaker-enable2",
+						  GPIOD_OUT_LOW, "speaker-enable2");
+	if (!IS_ERR(ctx->gpio_spk_en2))
+		ctx->gpio_hp_en = devm_fwnode_gpiod_get(dev, node, "headphone-enable",
+							GPIOD_OUT_LOW, "headphone-enable");
+	fwnode_remove_software_node(node);
+	if (IS_ERR(ctx->gpio_spk_en2))
+		return PTR_ERR(ctx->gpio_spk_en2);
+	return PTR_ERR_OR_ZERO(ctx->gpio_hp_en);
+}
+
+/*
+ * The external speaker GPIO can defer independently of the codec.
+ * Request it before registering the card so the driver core retries
+ * probe when the GPIO controller becomes available.
+ */
+static int cht_rt5677_get_speaker_gpio(struct device *dev, struct device *codec_dev,
+				       struct cht_rt5677_private *ctx)
+{
+	/* Keep the codec's ACPI mappings installed during the lookup. */
+	guard(device)(codec_dev);
+	if (!device_is_bound(codec_dev))
+		return -EPROBE_DEFER;
+	if (!dev_fwnode(codec_dev))
+		return -ENODEV;
+
+	ctx->gpio_spk_en1 = devm_fwnode_gpiod_get(dev, dev_fwnode(codec_dev), "speaker-enable",
+						  GPIOD_OUT_LOW, "speaker-enable");
+	return PTR_ERR_OR_ZERO(ctx->gpio_spk_en1);
+}
+
 static int cht_rt5677_codec_init(struct snd_soc_pcm_runtime *runtime)
 {
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(runtime, 0);
@@ -302,7 +355,8 @@ static int cht_rt5677_codec_init(struct snd_soc_pcm_runtime *runtime)
 		return ret;
 	}
 
-	return 0;
+	/* The runtime and its GPIOs are recreated on every card bind. */
+	return cht_rt5677_get_gpios(runtime->dev, component->dev, ctx);
 }
 
 static int cht_rt5677_codec_fixup(struct snd_soc_pcm_runtime *rtd,
@@ -536,47 +590,12 @@ static const struct snd_soc_card cht_rt5677_card = {
 	.num_controls = ARRAY_SIZE(cht_rt5677_controls),
 };
 
-static const struct acpi_gpio_params speaker_enable_gpio = { 2, 0, false };
-static const struct acpi_gpio_mapping cht_rt5677_acpi_gpios[] = {
-	{ "speaker-enable-gpios", &speaker_enable_gpio, 1 },
-	{ }
-};
-
 #define SOF_CARD_NAME "cht rt5677"
 #define SOF_DRIVER_NAME "SOF"
 
 #define CARD_NAME "cht-rt5677"
 #define DRIVER_NAME NULL
 
-static void cht_rt5677_gpiod_put(void *data)
-{
-	gpiod_put(data);
-}
-
-static void cht_rt5677_remove_driver_gpios(void *data)
-{
-	acpi_dev_remove_driver_gpios(data);
-}
-
-static int cht_rt5677_get_gpio(struct device *dev, struct device *codec_dev,
-			       const char *con_id, struct gpio_desc **gpio)
-{
-	int ret;
-
-	*gpio = gpiod_get(codec_dev, con_id, GPIOD_OUT_LOW);
-	if (IS_ERR(*gpio)) {
-		ret = PTR_ERR(*gpio);
-		return dev_err_probe(dev, ret, "getting %s GPIO failed\n", con_id);
-	}
-
-	ret = devm_add_action_or_reset(dev, cht_rt5677_gpiod_put, *gpio);
-	if (ret)
-		return dev_err_probe(dev, ret, "registering %s GPIO cleanup failed\n",
-				     con_id);
-
-	return 0;
-}
-
 static int cht_rt5677_clone_dai_links(struct device *dev, struct snd_soc_card *card)
 {
 	struct snd_soc_dai_link_component *components;
@@ -713,45 +732,15 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 		}
 	}
 
-	codec_dev = bus_find_device_by_name(&i2c_bus_type, NULL,
-					    ctx->codec_name);
+	codec_dev = bus_find_device_by_name(&i2c_bus_type, NULL, ctx->codec_name);
 	if (!codec_dev)
-		return dev_err_probe(dev, -EPROBE_DEFER,
-				     "waiting for codec %s\n", ctx->codec_name);
-
-	adev = ACPI_COMPANION(codec_dev);
-	if (adev) {
-		/*
-		 * Firmware describes the external speaker enable in _CRS. The
-		 * x86-android-tablets quirk supplies software-node properties for
-		 * the RT5677 GPIO2 and GPIO4 speaker/headphone enables.
-		 */
-		ret = acpi_dev_add_driver_gpios(adev, cht_rt5677_acpi_gpios);
-		if (ret) {
-			dev_err_probe(dev, ret, "adding codec GPIO mappings failed\n");
-			goto out_put_codec;
-		}
-
-		ret = devm_add_action_or_reset(dev, cht_rt5677_remove_driver_gpios, adev);
-		if (ret) {
-			dev_err_probe(dev, ret, "registering GPIO mapping cleanup failed\n");
-			goto out_put_codec;
-		}
-	}
-
-	ret = cht_rt5677_get_gpio(dev, codec_dev, "speaker-enable", &ctx->gpio_spk_en1);
-	if (ret)
-		goto out_put_codec;
-
-	ret = cht_rt5677_get_gpio(dev, codec_dev, "speaker-enable2", &ctx->gpio_spk_en2);
-	if (ret)
-		goto out_put_codec;
-
-	ret = cht_rt5677_get_gpio(dev, codec_dev, "headphone-enable", &ctx->gpio_hp_en);
-	if (ret)
-		goto out_put_codec;
+		return dev_err_probe(dev, -EPROBE_DEFER, "waiting for codec %s\n",
+				     ctx->codec_name);
 
+	ret = cht_rt5677_get_speaker_gpio(dev, codec_dev, ctx);
 	put_device(codec_dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "getting speaker GPIO failed\n");
 
 	card->dev = dev;
 
@@ -783,61 +772,45 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret, "registering sound card failed\n");
 
 	return 0;
-
-out_put_codec:
-	put_device(codec_dev);
-	return ret;
 }
 
-/* snd_soc_suspend() does not propagate errors from suspend_pre(). */
-static int cht_rt5677_quiesce(struct device *dev)
+static int cht_rt5677_quiesce(struct device *dev, bool poweroff)
 {
 	struct snd_soc_card *card = dev_get_drvdata(dev);
 	int ret;
 
-	if (!snd_soc_card_is_instantiated(card))
+	/* Legacy SST already suspends the card in its prepare callback. */
+	if (!snd_soc_acpi_sof_parent(dev))
+		return 0;
+
+	/* Deferred resume needs jack_pm_mutex to publish D0. */
+	guard(mutex)(&card->pm_unbind_mutex);
+	if (!snd_soc_card_is_bound(card))
 		return 0;
 
 	ret = snd_power_wait(card->snd_card);
 	if (ret)
 		return ret;
 
-	return cht_rt5677_suspend_pre(card);
-}
-
-static int cht_rt5677_suspend(struct device *dev)
-{
-	int ret;
-
-	/* Legacy SST already suspends the card in its prepare callback. */
-	if (!snd_soc_acpi_sof_parent(dev))
-		return 0;
-
-	ret = cht_rt5677_quiesce(dev);
-
+	/* snd_soc_suspend() does not propagate errors from suspend_pre(). */
+	ret = cht_rt5677_suspend_pre(card);
 	if (ret)
 		return ret;
 
-	ret = snd_soc_suspend(dev);
+	ret = poweroff ? snd_soc_poweroff(dev) : snd_soc_suspend(dev);
 	if (ret)
-		cht_rt5677_resume_post(dev_get_drvdata(dev));
+		cht_rt5677_resume_post(card);
 	return ret;
 }
 
-static int cht_rt5677_poweroff(struct device *dev)
+static int cht_rt5677_suspend(struct device *dev)
 {
-	int ret;
-
-	/* Legacy SST already suspends the card in its prepare callback. */
-	if (!snd_soc_acpi_sof_parent(dev))
-		return 0;
-
-	ret = cht_rt5677_quiesce(dev);
-
-	if (ret)
-		return ret;
+	return cht_rt5677_quiesce(dev, false);
+}
 
-	return snd_soc_poweroff(dev);
+static int cht_rt5677_poweroff(struct device *dev)
+{
+	return cht_rt5677_quiesce(dev, true);
 }
 
 static int cht_rt5677_resume(struct device *dev)
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 816eb145994bef3390547c58656c4c44d58387c5..07995e7881a1d1d7148f79da20b116c3d39b5243 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -936,8 +936,15 @@ static void snd_soc_remove_device_links(struct snd_soc_card *card)
 void snd_soc_card_unbind(struct snd_soc_card *card, bool reuse)
 {
 	if (snd_soc_card_is_instantiated(card)) {
-		WRITE_ONCE(card->bind_complete, false);
-		card->instantiated = false;
+		/* Exclude new resume requests before draining the previous bind. */
+		scoped_guard(mutex, &card->pm_unbind_mutex) {
+			guard(mutex)(&card->jack_pm_mutex);
+			WRITE_ONCE(card->bind_complete, false);
+			card->instantiated = false;
+		}
+#ifdef CONFIG_PM_SLEEP
+		flush_work(&card->deferred_resume_work);
+#endif
 
 		snd_soc_remove_device_links(card);
 
@@ -1341,6 +1348,7 @@ int snd_soc_register_card(struct snd_soc_card *card)
 	mutex_init(&card->dapm_mutex);
 	mutex_init(&card->pcm_mutex);
 	mutex_init(&card->jack_pm_mutex);
+	mutex_init(&card->pm_unbind_mutex);
 	INIT_LIST_HEAD(&card->jack_detectors);
 
 	guard(mutex)(&client_mutex);
diff --git a/sound/soc/soc-component.c b/sound/soc/soc-component.c
index 09a62078a561cf13751ec668a48fba5608e472b7..3457a82e37012c24fd957a16b748dee659839dd0 100644
--- a/sound/soc/soc-component.c
+++ b/sound/soc/soc-component.c
@@ -454,7 +454,7 @@ void snd_soc_component_resume(struct snd_soc_component *component)
 		ret = component->driver->resume(component);
 		soc_component_ret(component, ret);
 	}
-	component->suspended = 0;
+	snd_soc_component_mark_resumed(component);
 }
 
 int snd_soc_component_is_suspended(struct snd_soc_component *component)
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 51c70a741ded902a0258e1152a79370a2ea3695e..01acc858caf29e44d4b03eb3123b01cef9801c8d 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -552,6 +552,11 @@ int snd_soc_resume(struct device *dev)
 	if (!snd_soc_card_is_instantiated(card))
 		return 0;
 
+	/* Pair with unbind before accessing the component list. */
+	guard(mutex)(&card->jack_pm_mutex);
+	if (!snd_soc_card_is_instantiated(card))
+		return 0;
+
 	/* activate pins from sleep state */
 	for_each_card_components(card, component)
 		if (snd_soc_component_active(component))
