Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207576;
	b=InPpAGDQqBpQyj0aVTqDjJEZCPsngvQbHzsspflYRX7biLkGvH/M0meizxjwgD+tUh/a
	 dTFmS5xlD0wdiQOP17LdYdvJPL8RlDTnJAIfSvNxjhfOZi6hwDJICkuuX+72GhXSK/zDB
	 zNg7pCyYsRtnMi6tjQtSNovSAfwhwYWXDPMZthamK8B9oQiVvUCWBSxWk659bEJ1+DFnS
	 Qr6Ku0XoX20x9KlCBqjDMAJeX4LFmQBhSO0TR3ienyBJ0QyCeRJEYFcQn9Naxl6hxIrQU
	 Kop/g5v1Ey0AVqKF+c5KhDe/w7aPzgLM3mELOQBxhMrTPy+YUEk3DKPPJWt2Z4iOTEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4PxLiywxSc/z6EhlsIkv2OJpVd2/hwuJUsjZOaxMBIg=;
	b=W5NZUhzGfevna3nYOFjs5Uiz8S2tjeh0bC6NigUHNZYZ+O6mVgvRrVVGS0Zx5AM1IrMJ
	 4fQ4q+mSKfwi6i5Sqnjyh6NG9vOIyBifVZ6BN+ktrJP9Qpk4dLWAz7XzsWnUlK6c6td9a
	 fMsSnb1Tmbs9PU4bE6EEohPlZydTiDF6eZA8mUlK1Wwb7CMLl10CaJngLBns6q/Ku65QL
	 kwN6plyob3q81VrBKZF/Mc2iGu8XgawnHplfxB87NouoTx+iTCVy+Mc3Aldg8MEVOsd0/
	 34mq3B9qsqKFOcEDKbtK3IlU+dwhwNlPQsDt6XebO7e+ALP12mDFKdHff7hD/SZgQzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D3VaAfFh;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87DB9606A320
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 14:06:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87DB9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D3VaAfFh
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso2272046f8f.0
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 06:06:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798207574; x=1798812374; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4PxLiywxSc/z6EhlsIkv2OJpVd2/hwuJUsjZOaxMBIg=;
        b=D3VaAfFhyIIynM7kf4SqiDYseKgm3BXFNkRBYFq+rP/j6zNR027fez12VXKrOcdAk7
         oMbgKXzjXVxF9alC3JoRq8QYHRZVjZ0RDVUlM+mYXwlOLUgoZybDcyFGqX6GBfwWbofo
         vHSVqfl+bIntBehOSU8Nm+uNs4l1w8v1noRseCJtGx5m2ScJd9O0we9I8zzU5nxf2DT1
         Gyn4qBC7Rjo+OI5BlTBMgDiFfm+62BfaIeY5KTRgwGb+LBqK94/nbI7Pe/+/a1itog/B
         FfI31i/IrAOvWzsf8TnYQaUxkqw5G/iqTcSLeiT7v3wh0vpO9+rT7GMObdmqnkzPSjm9
         w+mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798207574; x=1798812374;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4PxLiywxSc/z6EhlsIkv2OJpVd2/hwuJUsjZOaxMBIg=;
        b=zIEMK130n3CUYCksp0Wpd7SWJATY7lRSSu2bwhOdXVxyh4Zb9HM0TKk9k0yfFlMYjq
         lwEj0tWbekQOG3fWuXQfaY0yALLHcf0IeEJQ4nu1tlD3YmOEecmfDwJtwIg3SukBHeZR
         ITJdNAlvRTWXeHppzFL/6VU5wCPqWFSrAtm1HwStM6C+0Usv4WGEC3KoTu0w9haBvlKD
         ZkcENdLwA5ks2h6kD/lEmlR3l2ze83vic6OtkwVuc1QGxKKF94T6TMYkDBOXc0Cp7ueA
         P/d5C84xiv/Qwqa8v1TGUyzxUTvU6mgK7f7pQzpHHs3Q3hfTvUMeWbUekqnuUBTWJdDS
         koFg==
X-Forwarded-Encrypted: i=1; AL+hErEnGVL42IcK4QZef04tVh3whV85WNlYxU16vNLKi47tjqWHPtDhoWSkfy8RQjsa077xmrGCQzkznOyQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHcPodIZOeHz6znyZY9OwtANI9lfgui1ZiYNGtn7HiqCLL3cgJT
	YhkuzP3Q8TJK0uV8mFJOsFilB0FxE/K/C7ypjqo8P81vlSIKW0jIAOqN
X-Gm-Gg: AZFdTZdi/c9T5opjqws0vJi8xUyExemlfVsQFiRGde1zPlhsvRlNMupk0mPYQloZNs6
	QW+ukLn1/2+a451Qtdq07b27wXk9uxh89Wh02Bik5ueq5VwpcL1IainDXpN1KYXR22PPAxQCapZ
	uxkpuLuMoMxNVvO+Gdh6p5GBwKHDNj81EWVCFi/xW85Fx63aBXrO5oqesricad9yo48wP8xzE/a
	ZjfSddTSEkdGkoGbQXoI0x1saWvX2ZeNwH8cv528URDTXFIWAfCHSTvDRpJqQQAQngVurjbMSmS
	LwPOuHaamIqtIQm5W/CGkHg4x8V/1BSCmg2KIqiaVw7BqxJeXpzQfZbik8roIFCL2xtLkFWxyjk
	jgBLUtvgtFDD9jbx4FPaaUX3PkIacYyIR8UAFPqn3v1OPCkQROj//ZTj62v1RYU+73jcEWfCape
	ELHj3FXd7YWndzRKUSvbufySKuB7P9VNVPp6iLOXEzPywjVosQhRQnYEa9ZV5YmzmLtPNgPXehj
	0GgBrJPOTG4+Yi4nvRjg1FCvFCk1+z1VCEUs9lnEWtHGKoFIjb9isokUVK9Vsm4IGRawhE0/vEK
	EBJpYaxICV0Lo7LCj2ETqHkherN9AjttdSs3WncAUc/DNdeLLaR465myU0EnEgugDREQAyWVK9F
	yK33KTsjZ+iCZ3jSFBZKG2OcJe3zRW40=
X-Received: by 2002:adf:e19d:0:b0:4f1:50fd:d879 with SMTP id ffacd0b85a97d-4f150fddcf8mr8552494f8f.7.1798207573673;
        Fri, 25 Dec 2026 06:06:13 -0800 (PST)
Received: from 1Z10 ([151.57.166.249])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm20778736f8f.18.2026.12.25.06.06.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:06:13 -0800 (PST)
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
Subject: [PATCH v9 09/10] ASoC: Intel: cht_rt5677: Resolve board GPIOs without codec reprobe
Date: Fri, 25 Dec 2026 15:05:44 +0100
Message-ID: <20261225140546.445667-10-mauriziocasciano7@gmail.com>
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

Propagate GPIO registration failures on the Yoga Book. Restore
codec power on component rebind and shut down both amplifier
stages independently.

Sashiko identified lifetime and ordering hazards in the proposed
platform quirk. OpenAI Codex assisted with the code and tests.

Fixes: 5a0c90cb911c ("ASoC: Intel: Add Cherry Trail RT5677 machine driver")
Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/platform-driver-x86/apLZF6b3F39z6bUc@google.com/
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c           |  57 ++++++++-
 sound/soc/codecs/rt5677.h           |   2 +
 sound/soc/intel/boards/cht_rt5677.c | 181 +++++++++++++---------------
 3 files changed, 136 insertions(+), 104 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 9ea6cae44c641..ea68ee9beedc3 100644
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
@@ -5092,7 +5093,7 @@ static const struct gpio_chip rt5677_template_chip = {
 	.can_sleep		= 1,
 };
 
-static void rt5677_init_gpio(struct i2c_client *i2c)
+static int rt5677_init_gpio(struct i2c_client *i2c)
 {
 	struct rt5677_priv *rt5677 = i2c_get_clientdata(i2c);
 	int ret;
@@ -5103,8 +5104,7 @@ static void rt5677_init_gpio(struct i2c_client *i2c)
 	rt5677->gpio_chip.base = -1;
 
 	ret = devm_gpiochip_add_data(&i2c->dev, &rt5677->gpio_chip, rt5677);
-	if (ret != 0)
-		dev_err(&i2c->dev, "Failed to add GPIOs: %d\n", ret);
+	return ret;
 }
 #else
 static void rt5677_gpio_config(struct rt5677_priv *rt5677, unsigned offset,
@@ -5112,8 +5112,9 @@ static void rt5677_gpio_config(struct rt5677_priv *rt5677, unsigned offset,
 {
 }
 
-static void rt5677_init_gpio(struct i2c_client *i2c)
+static int rt5677_init_gpio(struct i2c_client *i2c)
 {
+	return 0;
 }
 #endif
 
@@ -5125,6 +5126,25 @@ static int rt5677_probe(struct snd_soc_component *component)
 
 	rt5677->component = component;
 
+	/* Component teardown can leave the I2C device bound but in reset. */
+	if (rt5677->component_reset) {
+		int ret;
+
+		gpiod_set_value_cansleep(rt5677->pow_ldo2, 1);
+		gpiod_set_value_cansleep(rt5677->reset_pin, 0);
+		usleep_range(10000, 11000);
+		regcache_cache_only(rt5677->regmap, false);
+		regcache_mark_dirty(rt5677->regmap);
+		ret = regcache_sync(rt5677->regmap);
+		if (ret) {
+			gpiod_set_value_cansleep(rt5677->reset_pin, 1);
+			gpiod_set_value_cansleep(rt5677->pow_ldo2, 0);
+			return ret;
+		}
+		rt5677->component_reset = false;
+		WRITE_ONCE(rt5677->cache_restore_pending, false);
+	}
+
 	if (rt5677->pdata.dmic2_clk_pin == RT5677_DMIC_CLK2) {
 		snd_soc_dapm_add_routes(dapm,
 			rt5677_dmic2_clk_2,
@@ -5158,6 +5178,8 @@ static void rt5677_remove(struct snd_soc_component *component)
 	cancel_delayed_work_sync(&rt5677->dsp_work);
 
 	regmap_write(rt5677->regmap, RT5677_RESET, 0x10ec);
+	rt5677->component_reset = true;
+	rt5677->is_dsp_mode = false;
 	gpiod_set_value_cansleep(rt5677->pow_ldo2, 0);
 	gpiod_set_value_cansleep(rt5677->reset_pin, 1);
 }
@@ -5812,6 +5834,21 @@ static const struct acpi_gpio_mapping rt5677_acpi_gpios[] = {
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
@@ -5834,7 +5871,10 @@ static int rt5677_i2c_probe(struct i2c_client *i2c)
 	if (rt5677->type == 0)
 		return -EINVAL;
 
-	if (devm_acpi_dev_add_driver_gpios(rt5677->dev, rt5677_acpi_gpios))
+	rt5677->yoga_book = dmi_check_system(rt5677_yoga_book);
+	if (devm_acpi_dev_add_driver_gpios(rt5677->dev,
+					   rt5677->yoga_book ?
+					   yb1_rt5677_gpios : rt5677_acpi_gpios))
 		dev_warn(rt5677->dev, "Unable to add GPIO mapping table\n");
 
 	rt5677_read_device_properties(rt5677, &i2c->dev);
@@ -5944,7 +5984,12 @@ static int rt5677_i2c_probe(struct i2c_client *i2c)
 			RT5677_MICBIAS1_CTRL_VDD_MASK,
 			RT5677_MICBIAS1_CTRL_VDD_3_3V);
 
-	rt5677_init_gpio(i2c);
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
index 6114fd2bd64d2..69fb4ecc1a44c 100644
--- a/sound/soc/codecs/rt5677.h
+++ b/sound/soc/codecs/rt5677.h
@@ -1790,6 +1790,8 @@ struct rt5677_priv {
 	bool dsp_vad_en_request; /* DSP VAD enable/disable request */
 	bool dsp_vad_en; /* dsp_work parameter */
 	bool cache_restore_pending;
+	bool component_reset;
+	bool yoga_book;
 	bool is_dsp_mode;
 	bool is_vref_slow;
 	struct delayed_work dsp_work;
diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 4dbde8d778b0e..20021333447aa 100644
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
@@ -137,34 +140,30 @@ static int cht_rt5677_spk_event(struct snd_soc_dapm_widget *w,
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
 
@@ -258,6 +257,60 @@ static int cht_rt5677_aif1_hw_params(struct snd_pcm_substream *substream,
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
@@ -299,7 +352,8 @@ static int cht_rt5677_codec_init(struct snd_soc_pcm_runtime *runtime)
 		return ret;
 	}
 
-	return 0;
+	/* The runtime and its GPIOs are recreated on every card bind. */
+	return cht_rt5677_get_gpios(runtime->dev, component->dev, ctx);
 }
 
 static int cht_rt5677_codec_fixup(struct snd_soc_pcm_runtime *rtd,
@@ -528,47 +582,12 @@ static const struct snd_soc_card cht_rt5677_card = {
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
@@ -665,45 +684,15 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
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
 
@@ -728,10 +717,6 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret, "registering sound card failed\n");
 
 	return 0;
-
-out_put_codec:
-	put_device(codec_dev);
-	return ret;
 }
 
 /* snd_soc_suspend() does not propagate errors from suspend_pre(). */
