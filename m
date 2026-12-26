Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244064;
	b=GjFz3YioPfHMRSw9ynUlOcYqxwm98egxzsGHzjXD31+Vk4fIA9EBIKo5RF3k8o1qsjL8
	 RR1++ALTXh+2T20TF78w/Won2j9rPs8rAjSo4A1UutRpywInIXT9NFBQ73PMvneaCoomw
	 vhQ4yenrt0pVwdHqwAjjBbt0R/cKvSOvhHhqVL2HyCjtitkr7Nr1WY2cS6vED6OgZi858
	 2EJa+jJWvapVWYVLUQKxTI7qSyweoVCoPCuo2uJdgz/SfeKosv1BluWlXbAHcDBuLY5T0
	 tFutmtoCGnpBEPQW8iIie09leZ9vI5ZsMNibAUZoox+ithyNPzUY0fxcuE8vNfPqNyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yZgWVzIVXLpb+LnVVYAu/IXfBWLLJbMas3zv6wxR4X0=;
	b=zG1O6arcTVPlQqthcmWiwF4GAQSwM1EaDVUoaNIzH0SozPvAMPbS2S5iZAEwG4VESbAN
	 cMeK/RoeH/VT1UMi01QYLDyHTo18EWZ5aRFZZMTvp9+kXt+4N1hY36hoFTxSFGe6rN1Y5
	 QEQAijHg/9lmMhSBKNWNmDJ7uwLOyqVvHr3NHvPHHktOKfSaOXNAD3Mquy1yCC/BYrENL
	 xlVut8HNSjFdrXMd9IFRnCCIkBpTyQkj+3Gr0aObrAtWr0GLTdqCaSHkJVXWiTUjfPAs7
	 4fR2OoTAhRfXbne0+gVzbQdj5Z9QA3sJFnnLAOb9M0X7PzR8mmUr0uNgdpdcQnD7ylg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJXbAtbG;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF878606A31F
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 00:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF878606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJXbAtbG
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eff4679153so3052264f8f.2
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 16:14:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244062; x=1798848862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yZgWVzIVXLpb+LnVVYAu/IXfBWLLJbMas3zv6wxR4X0=;
        b=ZJXbAtbGSf7QXYTJZ/MOS2Xxj/35NioESFKMY3lF81Yu+T/JVlkbFXKxrCySH0FC/D
         WY1SloH+OUeW45neQjxxI9scgCO2QfyYb/0yOEg2wYCeoADd6YuY3rxLcWyYXVy63rXt
         PLHVMTL8TvzMM0KRF+STI6fFOTjBkqgWKtnbDKeiwT9Y6oxG7Obkjr+FNopcAi8aMfIQ
         PijuY/pJL8LS/r7ijpN3UFv98xF7iybmqOKH1ztKcV0CLNbV/E4+cdrOnt3T78VM296C
         It/Dsk4LlcdjzZrnVvy9ICKH+hHVCOgxNuWUQra+RTbqR4qWUZLnUYMs93FzrShy8xkL
         NISg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244062; x=1798848862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yZgWVzIVXLpb+LnVVYAu/IXfBWLLJbMas3zv6wxR4X0=;
        b=XWNxrg4KqvjgbdCJsRlESWEtja02RA9nWlLSYAx2e1RBFo8/nbx5uQn8iX7yyu7eUt
         EmSUt0VtvIb8bCZhIuce5Kkn8/eCUnfcJPobhnyCWETdVx9ewTCgdVYtITbH4DWf5DBG
         abrQbz1ydi5KkkZjhGPjjU2ry09iSqTOkAAK4yQ53+UtaLKyGpGt/z5hmgRVOzcRTXDR
         lN9VtLHwvEcg5xX9nOZL7fTooLUeXUFN5a9kkUB6tjcJ1PPyCYYnlrotokeVbnxAT7c8
         +AbdL1IBy+kMM6hGLTraXMaS92vHynlp4xf7RPv7rz88YxfxzvVwiuTOhHp4xisBuEU3
         kZvw==
X-Forwarded-Encrypted: i=1; AL+hErEG7QbH23SOBU6Db0xmKHsvP931vB0lgevL0dKYOkVayxOedPpJ3K4aZ0ZZk7g5vkbz3e0PPZB1kcX8@vger.kernel.org
X-Gm-Message-State: AB4q+uEHSeC9D/x5nBG2oRHno1H9zcY4+Q0bZjsXb/4waosbUMFyMPze
	qq27mUU33D2raEDW4zRtxDws9nRSJcCF6NWiQ/qqwiwfA3MRDRxHSSuS
X-Gm-Gg: AZFdTZc4VunJezL1L05BgVrRJWP8oyRYJvPVESKo0Eux8Tqb8x6EffmzWoDPBMK8Xim
	jkmLfjlORbxx+jUqnHCkKWdcF4+iwQU5iIr+fpqKCs0Z8iiwWDP5+fGLB4dQZTs3/u56yLp7sSr
	jWNsGHiyA73wKxzC/wyse9oChz0Yhd6OPQNhHVK9saICypjAxwFp6z+DhoCyM92DvnCc3OB1Wzg
	MO8CofBl+7C1naSzT594ZzIIe619OuIVY5AXLbW2wnEmlhLNpp6yl6hsRhy4W0BEApxrlIla0rD
	uUHkY7aLT2DTPCMwlrM8UChc97bt0s8UghpxaoZdPRVBkKtIplIsQuzSCM3ADf2VwAs8usWYtH5
	7SLd4QHboUykP2FUnICckudk/JixVCLi0f9DdHDSlbB0WaM5Ft+eBlhEDM/YxBF54zmgu6rSXl2
	kXbWRkMIERCrkER86cWSxj1qD3tfaSGp8e6CY/U2BDej3sh4glcszJeHerziGdpdOO+XYMcZ/6T
	D4rJlZGvmTlMIwXMioXPFJT78JDewXeFduO2pWcBMzi4yYqlIALQvxFz2X9lLydl4E1EJy6+cOd
	SjC1bfPerDAf0xPt88G3nhOYhmyoh23CbcjeBfKEq1xZAUQbCoykcwOBRuABU1YikKYx+BxI+3u
	mFMI8Pp5LuWyTW5rHxz/LT2LjTiyvNM8zBy0=
X-Received: by 2002:a05:6000:240f:b0:4f1:5b2b:5a52 with SMTP id ffacd0b85a97d-4f15b2b5ebamr4627921f8f.8.1798244062151;
        Fri, 25 Dec 2026 16:14:22 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:d183:fc11:6285:4ac7:4685])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm41887584f8f.58.2026.12.25.16.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:14:21 -0800 (PST)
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
Subject: [PATCH v13 10/10] ASoC: rt5677: Restore GPIO outputs on resume
Date: Sat, 26 Dec 2026 01:13:41 +0100
Message-ID: <20261226001341.211005-11-mauriziocasciano7@gmail.com>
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

GPIO_CTRL2 is volatile because the DSP changes it during hotword
detection. When suspend resets the codec, regcache_sync() therefore
leaves GPIO1 through GPIO5 configured as inputs.

On a Lenovo Yoga Book YB1-X91L, GPIO3 and GPIO5 enable the speaker
and headphone amplifiers. With both outputs low, GPIO_CTRL2 reads
0x4100 before s2idle and 0x0000 after resume, even before playback.
Setting a level alone does not turn an input back into an output.
Reading the direction can also clear gpiolib's output flag and
cause the next set operation to fail with -EPERM.

Track successful direction and level changes under a mutex. Restore
only the direction and level of outputs still owned by gpiolib,
after the register cache has been synchronized. Forget freed lines
and leave the DSP's other bits and the cached GPIO6 bank alone.
Avoid reporting transient reset directions during cache recovery.
Keep the codec available on restore failure and program the
output direction again at the next amplifier transition.

Sample the direction and level when a consumer requests a line.
GPIOD_ASIS can inherit an output without a direction callback.
Drain direction reads and updates before starting the reset and
reject new requests and writes until the restore has finished.
Use -EAGAIN on request because gpiolib interprets -EBUSY as
permission for a nonexclusive consumer to share a line.

Block volatile level reads during reset. For GPIO1 through GPIO5,
report the saved direction while restore is pending. This also
covers suspend between request and the direction query used to
initialize gpiolib's descriptor flags.

This relies on rt5677_read() propagating physical bus errors so
a failed read of GPIO_CTRL2 stops the read-modify-write sequence.

Retry transient restore errors. Keep the known safe low level
for Yoga Book amplifiers after a failed shutdown.

Skip uncertain outputs on other boards regardless of
polarity. Reapply the direction on subsequent value writes for
known outputs, including after a failed resume restore.

Reject writes blocked by suspend before changing the shadow.
Publish completion under the same lock as GPIO restoration.

Sashiko reported the request and suspend races. OpenAI Codex
assisted with analysis, implementation and testing.

Fixes: 21c00e5df439 ("ASoC: rt5677: Enable jack detect while DSP is running")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c           | 148 +++++++++++++++++++++++++++-
 sound/soc/codecs/rt5677.h           |   3 +
 sound/soc/intel/boards/cht_rt5677.c |   6 +-
 3 files changed, 149 insertions(+), 8 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index c06201e094601..824166b21ae74 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -5093,6 +5093,87 @@ static int rt5677_update_gpio_bits(struct rt5677_priv *rt5677, unsigned offset,
 }
 
 #ifdef CONFIG_GPIOLIB
+/*
+ * GPIO_CTRL2 is volatile because the DSP also writes it. Remember only
+ * outputs configured through gpiolib, leaving all other pins alone.
+ */
+static int rt5677_gpio_update(struct rt5677_priv *rt5677, unsigned int offset,
+			      int mask, int val)
+{
+	unsigned int shift = offset * 3;
+	int ret;
+
+	if (offset >= RT5677_GPIO6)
+		return rt5677_update_gpio_bits(rt5677, offset, mask, val);
+
+	guard(mutex)(&rt5677->gpio_lock);
+	/* A value-only consumer must also recover a lost direction. */
+	if (mask == RT5677_GPIOx_OUT_MASK &&
+	    (rt5677->gpio_ctrl2_val & (RT5677_GPIOx_DIR_OUT << shift))) {
+		mask |= RT5677_GPIOx_DIR_MASK;
+		val |= RT5677_GPIOx_DIR_OUT;
+	}
+
+	if (READ_ONCE(rt5677->cache_restore_pending))
+		return -EBUSY;
+
+	ret = rt5677_update_gpio_bits(rt5677, offset, mask, val);
+	if (ret) {
+		/* Do not replay either level after an ambiguous transfer. */
+		if (rt5677->yoga_book && (offset == RT5677_GPIO3 || offset == RT5677_GPIO5) &&
+		    (mask & RT5677_GPIOx_OUT_MASK) && !(val & RT5677_GPIOx_OUT_MASK)) {
+			rt5677->gpio_ctrl2_val &= ~(RT5677_GPIOx_OUT_MASK << shift);
+			rt5677->gpio_uncertain &= ~BIT(offset);
+		} else {
+			rt5677->gpio_uncertain |= BIT(offset);
+		}
+		return ret;
+	}
+
+	rt5677->gpio_uncertain &= ~BIT(offset);
+	rt5677->gpio_ctrl2_val &= ~(mask << shift);
+	rt5677->gpio_ctrl2_val |= val << shift;
+
+	return 0;
+}
+
+static int rt5677_gpio_request(struct gpio_chip *chip, unsigned int offset)
+{
+	struct rt5677_priv *rt5677 = gpiochip_get_data(chip);
+	unsigned int mask, val;
+	int ret;
+
+	if (offset >= RT5677_GPIO6)
+		return 0;
+
+	guard(mutex)(&rt5677->gpio_lock);
+	if (READ_ONCE(rt5677->cache_restore_pending))
+		return -EAGAIN;
+
+	/* gpiolib reserves -EBUSY for an already requested shared line. */
+	ret = regmap_read(rt5677->regmap, RT5677_GPIO_CTRL2, &val);
+	if (ret)
+		return ret == -EBUSY ? -EAGAIN : ret;
+
+	rt5677->gpio_uncertain &= ~BIT(offset);
+	mask = (RT5677_GPIOx_DIR_MASK | RT5677_GPIOx_OUT_MASK) << (offset * 3);
+	rt5677->gpio_ctrl2_val &= ~mask;
+	rt5677->gpio_ctrl2_val |= val & mask;
+
+	return 0;
+}
+
+static void rt5677_gpio_free(struct gpio_chip *chip, unsigned int offset)
+{
+	struct rt5677_priv *rt5677 = gpiochip_get_data(chip);
+
+	if (offset >= RT5677_GPIO6)
+		return;
+
+	guard(mutex)(&rt5677->gpio_lock);
+	rt5677->gpio_ctrl2_val &= ~(RT5677_GPIOx_DIR_MASK << (offset * 3));
+}
+
 static int rt5677_gpio_set(struct gpio_chip *chip, unsigned int offset,
 			   int value)
 {
@@ -5100,7 +5181,7 @@ static int rt5677_gpio_set(struct gpio_chip *chip, unsigned int offset,
 	int level = value ? RT5677_GPIOx_OUT_HI : RT5677_GPIOx_OUT_LO;
 	int m = RT5677_GPIOx_OUT_MASK;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, level);
+	return rt5677_gpio_update(rt5677, offset, m, level);
 }
 
 static int rt5677_gpio_direction_out(struct gpio_chip *chip,
@@ -5111,7 +5192,7 @@ static int rt5677_gpio_direction_out(struct gpio_chip *chip,
 	int m = RT5677_GPIOx_DIR_MASK | RT5677_GPIOx_OUT_MASK;
 	int v = RT5677_GPIOx_DIR_OUT | level;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, v);
+	return rt5677_gpio_update(rt5677, offset, m, v);
 }
 
 static int rt5677_gpio_get(struct gpio_chip *chip, unsigned offset)
@@ -5119,6 +5200,10 @@ static int rt5677_gpio_get(struct gpio_chip *chip, unsigned offset)
 	struct rt5677_priv *rt5677 = gpiochip_get_data(chip);
 	int value, ret;
 
+	guard(mutex)(&rt5677->gpio_lock);
+	if (READ_ONCE(rt5677->cache_restore_pending))
+		return -EAGAIN;
+
 	ret = regmap_read(rt5677->regmap, RT5677_GPIO_ST, &value);
 	if (ret < 0)
 		return ret;
@@ -5132,7 +5217,7 @@ static int rt5677_gpio_direction_in(struct gpio_chip *chip, unsigned offset)
 	int m = RT5677_GPIOx_DIR_MASK;
 	int v = RT5677_GPIOx_DIR_IN;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, v);
+	return rt5677_gpio_update(rt5677, offset, m, v);
 }
 
 static int rt5677_gpio_get_direction(struct gpio_chip *chip, unsigned int offset)
@@ -5143,6 +5228,13 @@ static int rt5677_gpio_get_direction(struct gpio_chip *chip, unsigned int offset
 	unsigned int reg = bank ? RT5677_GPIO_CTRL3 : RT5677_GPIO_CTRL2;
 	int ret;
 
+	guard(mutex)(&rt5677->gpio_lock);
+	/* Suspend can intervene between request and gpiolib's direction query. */
+	if (!bank && (READ_ONCE(rt5677->cache_restore_pending) ||
+		      (rt5677->gpio_ctrl2_val & BIT(shift))))
+		return rt5677->gpio_ctrl2_val & BIT(shift) ?
+			GPIO_LINE_DIRECTION_OUT : GPIO_LINE_DIRECTION_IN;
+
 	ret = regmap_test_bits(rt5677->regmap, reg, BIT(shift));
 	if (ret < 0)
 		return ret;
@@ -5217,6 +5309,8 @@ static int rt5677_to_irq(struct gpio_chip *chip, unsigned offset)
 static const struct gpio_chip rt5677_template_chip = {
 	.label			= RT5677_DRV_NAME,
 	.owner			= THIS_MODULE,
+	.request		= rt5677_gpio_request,
+	.free			= rt5677_gpio_free,
 	.get_direction		= rt5677_gpio_get_direction,
 	.direction_output	= rt5677_gpio_direction_out,
 	.set			= rt5677_gpio_set,
@@ -5231,6 +5325,7 @@ static int rt5677_init_gpio(struct i2c_client *i2c)
 	struct rt5677_priv *rt5677 = i2c_get_clientdata(i2c);
 	int ret;
 
+	mutex_init(&rt5677->gpio_lock);
 	rt5677->gpio_chip = rt5677_template_chip;
 	rt5677->gpio_chip.ngpio = RT5677_GPIO_NUM;
 	rt5677->gpio_chip.parent = &i2c->dev;
@@ -5337,6 +5432,47 @@ static void rt5677_remove(struct snd_soc_component *component)
 }
 
 #ifdef CONFIG_PM
+static void rt5677_gpio_block(struct rt5677_priv *rt5677)
+{
+#ifdef CONFIG_GPIOLIB
+	/* Drain in-flight direction reads and updates before resetting the codec. */
+	guard(mutex)(&rt5677->gpio_lock);
+#endif
+	WRITE_ONCE(rt5677->cache_restore_pending, true);
+}
+
+static int rt5677_restore_gpio_outputs(struct rt5677_priv *rt5677)
+{
+	int ret = 0;
+
+#ifdef CONFIG_GPIOLIB
+	unsigned int mask = 0;
+	unsigned int i;
+
+	guard(mutex)(&rt5677->gpio_lock);
+	for (i = 0; i < RT5677_GPIO6; i++) {
+		if (rt5677->gpio_uncertain & BIT(i))
+			continue;
+		if (rt5677->gpio_ctrl2_val & (RT5677_GPIOx_DIR_OUT << (3 * i)))
+			mask |= (RT5677_GPIOx_DIR_MASK | RT5677_GPIOx_OUT_MASK) << (3 * i);
+	}
+
+	if (mask) {
+		int attempt;
+
+		for (attempt = 0; attempt < 3; attempt++) {
+			ret = regmap_update_bits(rt5677->regmap, RT5677_GPIO_CTRL2,
+						 mask, rt5677->gpio_ctrl2_val);
+			if (!ret)
+				break;
+			usleep_range(1000, 2000);
+		}
+	}
+#endif
+	WRITE_ONCE(rt5677->cache_restore_pending, false);
+	return ret;
+}
+
 static int rt5677_suspend(struct snd_soc_component *component)
 {
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
@@ -5365,7 +5501,7 @@ static int rt5677_suspend(struct snd_soc_component *component)
 				dev_err(rt5677->dev, "Retry DSP shutdown on resume: %d\n",
 					ret);
 		}
-		WRITE_ONCE(rt5677->cache_restore_pending, true);
+		rt5677_gpio_block(rt5677);
 		regcache_cache_only(rt5677->regmap, true);
 		regcache_mark_dirty(rt5677->regmap);
 
@@ -5390,6 +5526,7 @@ static int rt5677_resume(struct snd_soc_component *component)
 		return 0;
 
 	if (rt5677->cache_restore_pending) {
+		rt5677_gpio_block(rt5677);
 		rt5677->pll_src = 0;
 		rt5677->pll_in = 0;
 		rt5677->pll_out = 0;
@@ -5405,6 +5542,8 @@ static int rt5677_resume(struct snd_soc_component *component)
 			ret = rt5677_release_dsp(rt5677);
 		if (!ret)
 			ret = regcache_sync(rt5677->regmap);
+		if (!ret && rt5677_restore_gpio_outputs(rt5677))
+			dev_err(rt5677->dev, "Failed to restore GPIO outputs\n");
 		if (ret) {
 			WRITE_ONCE(rt5677->cache_restore_pending, true);
 			regcache_cache_only(rt5677->regmap, true);
@@ -5413,7 +5552,6 @@ static int rt5677_resume(struct snd_soc_component *component)
 			gpiod_set_value_cansleep(rt5677->pow_ldo2, 0);
 			return ret;
 		}
-		WRITE_ONCE(rt5677->cache_restore_pending, false);
 		if (rt5677->dsp_vad_en) {
 			/* Allow MCLK to settle, as when leaving bias OFF. */
 			schedule_delayed_work(&rt5677->dsp_work,
diff --git a/sound/soc/codecs/rt5677.h b/sound/soc/codecs/rt5677.h
index af1f974bfb17a..7363e31940b9e 100644
--- a/sound/soc/codecs/rt5677.h
+++ b/sound/soc/codecs/rt5677.h
@@ -1786,6 +1786,9 @@ struct rt5677_priv {
 	enum rt5677_type type;
 #ifdef CONFIG_GPIOLIB
 	struct gpio_chip gpio_chip;
+	struct mutex gpio_lock; /* Protect GPIO_CTRL2 output state */
+	u16 gpio_ctrl2_val;
+	u16 gpio_uncertain;
 #endif
 	bool dsp_vad_en_request; /* DSP VAD enable/disable request */
 	bool dsp_vad_en; /* dsp_work parameter */
diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 4465ff9b50481..1b1ba41e16edf 100644
--- a/sound/soc/intel/boards/cht_rt5677.c
+++ b/sound/soc/intel/boards/cht_rt5677.c
@@ -129,7 +129,7 @@ static int cht_rt5677_hp_event(struct snd_soc_dapm_widget *w,
 	struct snd_soc_card *card = snd_soc_dapm_to_card(w->dapm);
 	struct cht_rt5677_private *ctx = snd_soc_card_get_drvdata(card);
 
-	return gpiod_set_value_cansleep(ctx->gpio_hp_en,
+	return gpiod_direction_output(ctx->gpio_hp_en,
 					 SND_SOC_DAPM_EVENT_ON(event));
 }
 
@@ -146,7 +146,7 @@ static int cht_rt5677_spk_event(struct snd_soc_dapm_widget *w,
 	/* Shut down both stages even if one GPIO write fails. */
 	if (!enable) {
 		ret = gpiod_set_value_cansleep(ctx->gpio_spk_en1, 0);
-		rollback_ret = gpiod_set_value_cansleep(ctx->gpio_spk_en2, 0);
+		rollback_ret = gpiod_direction_output(ctx->gpio_spk_en2, 0);
 		return ret ?: rollback_ret;
 	}
 
@@ -162,7 +162,7 @@ static int cht_rt5677_spk_event(struct snd_soc_dapm_widget *w,
 	if (ret)
 		goto disable_boost;
 
-	ret = gpiod_set_value_cansleep(ctx->gpio_spk_en2, 1);
+	ret = gpiod_direction_output(ctx->gpio_spk_en2, 1);
 	if (ret)
 		goto disable_boost;
 
