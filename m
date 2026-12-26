Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244061;
	b=xxeFeHuDuTVQmleGxDelisiXTON4s67o5mhklbX3q//zJbu5VBBDRCBD6jv4bT6UxZX/
	 NlEQBiULRnOa61ndqa3XImXQNNAICuKkG5n4n2BbjOcclzbaf9eD0nrd3oeduFBQATrFa
	 ItDHBVDzA44Cx5onB0rSsigz27VMnLB13diETtFC2tcrhdYwDBArgFEii7XnvD3Ij1Uv/
	 4SG1EJiXqC6Z60/XWvigxdYIMDQpjuR7kF8oR2Nqte4wNb4gBXYA7Wmw40ul0pzZ0paVq
	 dNKetk9fw0cIa3bot3Ex3LeDyf990qXUCPvcn+W3tc9TStzbPzYu+WdO4cDkNUngByg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jBgyq2hUD8UWKFfM384LwJpWNrcBFy823rGSP3znJ+I=;
	b=YTMrm3iZGmupP9t7kxmJ/h+cV4f+ln7EypIur8t/M72VyH9XKtNZWP/nWLR1DmXl0p2M
	 I1w0wftUvIbfXPAmF6VBcTKDxfknIIzpLQpPkYss1wOd79kt9Wu4rQ5y3B8IHc3GcHFUb
	 2+BSSPMdKXac2PLA+LCvUY5evfXJULw0IqQVYRFEnsY3t5KvmksK6NJuhCIH8w8BQVrQx
	 z6B3GDyUBOeM5YcdtHKWRUmX0ZCXYgw2DG3NviYaom7SarqqWETn/fWxEdy+ig9/+nFcH
	 B9GTcFkBvx0A1pcFJLXXJvz4xvE6dWSTmgdQpwUgRi7IshB1TQAoTMkduiKG9jid9Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKUkSDQA;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADC2606A320
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 00:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ADC2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKUkSDQA
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso3354346f8f.1
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 16:14:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244059; x=1798848859; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jBgyq2hUD8UWKFfM384LwJpWNrcBFy823rGSP3znJ+I=;
        b=bKUkSDQAZpTQyuNGjEDra2fC/f4gGINfBdkKTntTi7f65emcB2+7n0H+3ySgYWKLUi
         eTzSuIWOdDO6Pxa6KGmYgFQEmzl7t7Nv04pcUXWGen/OwZmAh1ayez9zVUWXVFiX5M2m
         fO26b8vNeZdS9nmM0i758TXu8gf8VS9HrKjxEC1ys4DMGqgpb/NHXUt5Uw3yDoqhpTcQ
         fXqADgMBkN/QRa/UD3gWHS82umXtOQM9cqRR9775FGDS/OeYMjTsVz02S0OhL1AallLt
         nWJ7V8ElMsfIFHYRfW4Uig94uB1MkTycwZk0IJEjNL6cmnHyHFVuRga9spyBFE9FPR6X
         QS3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244059; x=1798848859;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jBgyq2hUD8UWKFfM384LwJpWNrcBFy823rGSP3znJ+I=;
        b=DnQqwDvoH8ELnUWyPvPU0FKrRiCLDagjIOw8wpD4qYmpvG6hca9Z7uBQeCo3CqVjXF
         ufVIkKsnClT1MU+0ZIMfz1U2KD+njYIBsDmqooHBC0QrIQAV/epizA9Kw4kskTBK7p+A
         FOK1lSpO8sb0YNzpIhXfh4Yy57ABQjYPnCIPEnJ/VHlSgCkiP+QYV3lPAQy+yrbqCWtb
         OFL+7RmuiJeDZtb3Okq0PKq4SZXxUhcR89htJ6EPLO9gU8IXEpprJfdgmesqIa+YskwI
         LGkNVShB5Alrg8OIkCA+Iep/ZRliE9Qpnu35GTIeJnRfrMUOqVJgSdtFnb5n4aFxKlBG
         WCiQ==
X-Forwarded-Encrypted: i=1; AL+hErEeIc6aEr3h/Zm6reWqsBt/Ny3kuLN1bGPMAb6pxe6x6LfebF7/X2XqxdY2v9GSO29uCu6yrJsCH026@vger.kernel.org
X-Gm-Message-State: AB4q+uEQoJfAIC/oUL/VOnWmaTYJbILxWRzTRuJch9iuzAeqSqrRzXhv
	tjQ9+rLhT74eP9t3CDnx0rz0gKR7ahOW9l1ES9LtR6D8vj27VbtHHq4f
X-Gm-Gg: AZFdTZefpNkKlrSF6YPxKLSgqJAzRNc/8/Dg+9RdjvuKi4/zpEsnFmogNqLhZOUEYxZ
	7gwGCBBwRMtqKniF7pOKONEWTTfpr9m+vwhMw1LhzJXjEVPDv38lcy6adrRw6Hxt0UM5E1E0iEN
	vE//zz4pRpp2ay668VH3eer3RyP5f/dXrZG6qzJJ9zoNpcL4R6RyrA3i5ACRnKlT0MuSf9ynj81
	P4mksFIUikHr13bwY3LLSqa3brtyKYtBSeYBJBVhraODPwGH++6UPj/CRAtIAowK9jcjKDtsC5h
	qT7qaCXYUGAU6PooJQ1RCAnlzEGFpzBv//p5HuW/QgbgI7RkGYp33KA+ht1UJi8zCGl6+kLeUk9
	oDc7XtaevUyfKThe0owt+wZWd5nUWyhXrrDJ20J7ooVgIoGTyGHQw5kCdvJ8DzJhtrwF0tqmzEU
	jnxC/bNQ70YLf5wm8lU4bFckUuiMt/cU+NLOO5KsF6izFmUBeLGiTRtkIcEND3nOBob11ggwR5H
	DtPZ03Q8074bJN4LO8/vMjUb4Cxhz2h5x7A5Mkwk6U1s3e2CYadE1jBHWWabgMfO4WuB0oECpfT
	mK8wSPgYz7c6P/yY8Rfl0XdGhJj1P5prKvR3PGR/AiFUzBusBBhinIT95gCgUiT0/JBSLN/DeJC
	S4H/STqzHzMS2MRAULcSyWoFegizUbRzpSzA=
X-Received: by 2002:a05:6000:144e:b0:4ef:4e21:5ce with SMTP id ffacd0b85a97d-4effb74e0b1mr18722015f8f.0.1798244058569;
        Fri, 25 Dec 2026 16:14:18 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:d183:fc11:6285:4ac7:4685])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm41887584f8f.58.2026.12.25.16.14.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:14:17 -0800 (PST)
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
Subject: [PATCH v13 09/10] ASoC: Intel: cht_rt5677: Resolve board GPIOs without codec reprobe
Date: Sat, 26 Dec 2026 01:13:40 +0100
Message-ID: <20261226001341.211005-10-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226001341.211005-1-mauriziocasciano7@gmail.com>
References: <20261226001341.211005-1-mauriziocasciano7@gmail.com>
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

Sashiko identified lifetime and ordering hazards in the proposed
platform quirk. OpenAI Codex assisted with the code and tests.

Fixes: 5a0c90cb911c ("ASoC: Intel: Add Cherry Trail RT5677 machine driver")
Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/platform-driver-x86/apLZF6b3F39z6bUc@google.com/
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c           |  94 ++++++++++++---
 sound/soc/codecs/rt5677.h           |   2 +
 sound/soc/intel/boards/Kconfig      |   2 +-
 sound/soc/intel/boards/cht_rt5677.c | 181 +++++++++++++---------------
 4 files changed, 165 insertions(+), 114 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 2f8c91ee70978..c06201e094601 100644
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
@@ -5225,7 +5226,7 @@ static const struct gpio_chip rt5677_template_chip = {
 	.can_sleep		= 1,
 };
 
-static void rt5677_init_gpio(struct i2c_client *i2c)
+static int rt5677_init_gpio(struct i2c_client *i2c)
 {
 	struct rt5677_priv *rt5677 = i2c_get_clientdata(i2c);
 	int ret;
@@ -5236,8 +5237,7 @@ static void rt5677_init_gpio(struct i2c_client *i2c)
 	rt5677->gpio_chip.base = -1;
 
 	ret = devm_gpiochip_add_data(&i2c->dev, &rt5677->gpio_chip, rt5677);
-	if (ret != 0)
-		dev_err(&i2c->dev, "Failed to add GPIOs: %d\n", ret);
+	return ret;
 }
 #else
 static void rt5677_gpio_config(struct rt5677_priv *rt5677, unsigned offset,
@@ -5245,11 +5245,16 @@ static void rt5677_gpio_config(struct rt5677_priv *rt5677, unsigned offset,
 {
 }
 
-static void rt5677_init_gpio(struct i2c_client *i2c)
+static int rt5677_init_gpio(struct i2c_client *i2c)
 {
+	return 0;
 }
 #endif
 
+#ifdef CONFIG_PM
+static int rt5677_resume(struct snd_soc_component *component);
+#endif
+
 static int rt5677_probe(struct snd_soc_component *component)
 {
 	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
@@ -5258,6 +5263,16 @@ static int rt5677_probe(struct snd_soc_component *component)
 
 	rt5677->component = component;
 
+#ifdef CONFIG_PM
+	/* A failed resume must not strand GPIO consumers on the next bind. */
+	if (rt5677->yoga_book) {
+		int ret = rt5677_resume(component);
+
+		if (ret)
+			return ret;
+	}
+#endif
+
 	if (rt5677->pdata.dmic2_clk_pin == RT5677_DMIC_CLK2) {
 		snd_soc_dapm_add_routes(dapm,
 			rt5677_dmic2_clk_2,
@@ -5284,6 +5299,21 @@ static int rt5677_probe(struct snd_soc_component *component)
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
@@ -5301,14 +5331,9 @@ static void rt5677_remove(struct snd_soc_component *component)
 			dev_err(rt5677->dev, "DSP shutdown failed: %d\n", ret);
 	}
 
-	ret = regmap_write(rt5677->regmap, RT5677_RESET, 0x10ec);
-	gpiod_set_value_cansleep(rt5677->pow_ldo2, 0);
-	gpiod_set_value_cansleep(rt5677->reset_pin, 1);
-	if ((!ret && !rt5677->cache_restore_pending) ||
-	    rt5677->pow_ldo2 || rt5677->reset_pin) {
-		rt5677->is_dsp_mode = false;
-		rt5677->dsp_state = RT5677_DSP_IDLE;
-	}
+	/* The Yoga Book GPIO provider outlives a sound card rebind. */
+	if (!rt5677->yoga_book)
+		rt5677_power_off(rt5677);
 }
 
 #ifdef CONFIG_PM
@@ -5316,6 +5341,7 @@ static int rt5677_suspend(struct snd_soc_component *component)
 {
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
 
+	guard(mutex)(&rt5677->pm_lock);
 	if (rt5677->irq) {
 		cancel_delayed_work_sync(&rt5677->resume_irq_check);
 		if (!rt5677->suspend_irq_disabled) {
@@ -5357,8 +5383,13 @@ static int rt5677_resume(struct snd_soc_component *component)
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
 	int ret;
 
+	guard(mutex)(&rt5677->pm_lock);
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
@@ -5982,6 +6013,21 @@ static const struct acpi_gpio_mapping rt5677_acpi_gpios[] = {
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
@@ -5995,6 +6041,7 @@ static int rt5677_i2c_probe(struct i2c_client *i2c)
 	rt5677->dev = &i2c->dev;
 	rt5677->set_dsp_vad = rt5677_set_dsp_vad;
 	BLOCKING_INIT_NOTIFIER_HEAD(&rt5677->bias_ready);
+	mutex_init(&rt5677->pm_lock);
 	mutex_init(&rt5677->dsp_mode_lock);
 	mutex_init(&rt5677->irq_lock);
 	INIT_DELAYED_WORK(&rt5677->dsp_work, rt5677_dsp_work);
@@ -6004,8 +6051,14 @@ static int rt5677_i2c_probe(struct i2c_client *i2c)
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
 
@@ -6114,7 +6167,18 @@ static int rt5677_i2c_probe(struct i2c_client *i2c)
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
index 3296416ba7765..af1f974bfb17a 100644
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
index 553ad123d6e6a..8fe4e8d59534a 100644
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
index 9746dcb49e39a..4465ff9b50481 100644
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
 
@@ -783,10 +772,6 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret, "registering sound card failed\n");
 
 	return 0;
-
-out_put_codec:
-	put_device(codec_dev);
-	return ret;
 }
 
 /* snd_soc_suspend() does not propagate errors from suspend_pre(). */
