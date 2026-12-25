Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798223880;
	b=TSaCs88pZhnja2OpGRLtfqTUutwCCJUEhSiYYkhHnvzLGY+tnUWTq5TrECnLgcUuliLw
	 161zHV9YDzK6vgOxkCaNG0P0g/ufMvmC6I55lMNWcwz9ulPGpU91DtOaP+nPnejlzrs28
	 wZXjimYjyvjm9EzNgTf99ZLE0zBSbX+cup9BJ7RNrCmqBpe1jna9//YiLBcTBn4V/jZQ/
	 6TRPfJXJ4X4FktnWY4sxfeeFXiFuopo2K9He9JjfM1OfzO4iBkbzM5YUYtnFmTrsREyBB
	 YISredm8GPHxjZ0BO1CFujNERXvDl4InE+z84shPFkrA/kTZmvyyNpmIx+iMu5oYlqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798223880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H2hSnnTDZ1LmgSJKGKqNqt6d02ELiu3K71CSkNg72iw=;
	b=21ObNHycZ6IA87KB/7MvlRbA4tAphrqRCrVmnPfu2nnv5vNe8n6vis8YX6sKnzKFlcHg
	 F/7eZfV1KGT+kZ3brquIkYjSBJ2WJUjJFp3nJHhwCnrdAD9NezyV+BaF3h/BuP4IVloCA
	 I6WZHbRGMNjUIRLW17+vsIZoE7NpqRP5/s9BGKmidjpzs1Vxf7KCBevAQO3bNthW7Rt98
	 B6ua1lmUrp8PdyBl4jLzqXfzuxk7U1U6LUcS9jawdnyZpqqrv6vabzVMkOK9Mc4GYPbcN
	 EKsWsgm1ADpOWh1PuF7L/CBRoVggLyBucuu5J0dRMkBBjVtOioF7KSyx06ZMA2+R9pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLV8EVTG;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32079606A31F
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 18:38:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32079606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLV8EVTG
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso31727105e9.0
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 10:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798223878; x=1798828678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H2hSnnTDZ1LmgSJKGKqNqt6d02ELiu3K71CSkNg72iw=;
        b=JLV8EVTGoM+d/7itKXmrKavsHK1XWd13bG6YWb59TyuwyY5E+Uo4cJz3q17+ZZODXi
         1CJas2t/tUhRaTzf/imIIeq721w7ae/lLS90gVUSKWJi2c779U+XamtgyVGGx52EC/cd
         qZrHp4BEAaGeCfoMGDIuoPpz2yJ5P1ncErJyq0Vl5EhF7ZP2v/8OQEuCDih+b9wN1tae
         su6O1rFYf2m5g4XJAtOisjNGHAQ1f8OXWyg5d4ve/nVUuNeIZyk3mGs1il5wjlMbjiEk
         2ZyjBAM9DFpgoiMiOQwC/ftcCScRe3teTF9ml0ensRBqdfIqJiPIgKwllVIE33RGuK3v
         UCSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798223878; x=1798828678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H2hSnnTDZ1LmgSJKGKqNqt6d02ELiu3K71CSkNg72iw=;
        b=MifAil0nm/AIC72wvhztwZe4K70z9ybermegJGKnfPH9JOCBW2mtT4jIWCyFWGXL+P
         ZSbqX7+Q+Gxr0kbyi2ABqeYNyXwNyQ2oTp6ER05ghdMebBx/4qfmWA/M/KuXMONjiz0o
         fFdsmdaQpqK6NqWXBTTT3H4GnfNEATXjTj1c3cXPrKELPJRc3Ub3xxpQiYmgRoMNC0l3
         mJxeCckrX75SNV7KVhGEG3q9NFQik16QwzUxIDbRYwNcxIVCPMKR+glhnEC5F2QJb9v4
         LtOAQtv2WQt58Vu/CyJH7CbzbJSTmL7fK+HjE1p4vsFFGG1vKB95ZY9ZjV9fnSFaMMIC
         HryQ==
X-Forwarded-Encrypted: i=1; AL+hErEw81YA0xtIwJa2VX9+jmYjEVGhGgOAj0JmhAdGLiXMuqyUawEtYMhQEg+WbWv5K/iexJmB9XtK80X2@vger.kernel.org
X-Gm-Message-State: AB4q+uElbf1fWZeDVZMPViqyokuMLnTkkEJEtKmKWx7xUUJuuq50S3tw
	12MeIILIse3Ty1wV7b53IT7Bx9JdNOF6iD3ucErfJE2xb3vtzU9jgoIT
X-Gm-Gg: AZFdTZcmfx8CrrV2keh0rgg89NLKLJvRlD+l15nGcw0S6tV3cA86uiLoTaXT9wnnWGr
	6XaUYdrkZoDghAKphErwtAL2xkebgHue4sKjelZ85R5L35JpHsvpUbymWKQOKf6NXqyja6VKnrQ
	IXwYtfUiEc6QI/fU3aqz1bERACmt9GIrScilF93uLRJgxfIR26/LnSehQ20OpQ8CICtlUpHB6Nr
	qyBc1pyso6JHFSka61eZINaR8bbS2QJ2lj56IUaNXkf0TPKdUeEyGLdcJD/wSoFELjCVMFcx7hr
	zS0vCNQADsy8/T+D9hgLCIEOjDhUSBn0/DOp7hQHZWX1QoDCV3GCsYX6ngmZ6PHWhJu82o070oe
	w+rhasm1eQlGq9rlpasyn9fdzbCYp5O+liG/cl66uCIUr6/xkJdi5GhX+q10HhEPIhoVmUTxRcC
	19Qh2TbEkJg9/uymkw2yrmiD2/asG9Tp5OaWA9fN2Zw+6nY87B6Hjcj2mzZNnwgS3+eX3aZG+SL
	GQsT+/fhxR2UHLDnbQb45PvI34iSqK/gZ/UIGjCA68scb4aIWbiKL1zFOwP0ocuTruNZYHyd4Cx
	8F7rL9eW//egZKb5JR1iUIS+JKzzAzCI8nOOKUJuPydsIrxW638mD0h1gHlNjDq/lMHRdBB3eQN
	1S6OMzOunhMMZjFj4m9yHARO/yf+crsV+wQ4=
X-Received: by 2002:a05:600c:8b74:b0:4bd:c248:797a with SMTP id 5b1f17b1804b1-4bdcf88f629mr204442035e9.5.1798223878531;
        Fri, 25 Dec 2026 10:37:58 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:fc8e:8753:f467:f494:bc6d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm13119646f8f.2.2026.12.25.10.37.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:37:58 -0800 (PST)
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
Subject: [PATCH v10 10/10] ASoC: rt5677: Restore GPIO outputs on resume
Date: Fri, 25 Dec 2026 19:37:28 +0100
Message-ID: <20261225183728.805928-11-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225183728.805928-1-mauriziocasciano7@gmail.com>
References: <20261225183728.805928-1-mauriziocasciano7@gmail.com>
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

Retry transient restore errors and remember a requested low
level on Yoga Book amplifier outputs even if the transfer fails.

Sashiko reported the request and suspend races. OpenAI Codex
assisted with analysis, implementation and testing.

Fixes: 21c00e5df439 ("ASoC: rt5677: Enable jack detect while DSP is running")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c           | 129 +++++++++++++++++++++++++++-
 sound/soc/codecs/rt5677.h           |   2 +
 sound/soc/intel/boards/cht_rt5677.c |   6 +-
 3 files changed, 130 insertions(+), 7 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 17c06014b7e86..ff8b4d646b878 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -4975,6 +4975,74 @@ static int rt5677_update_gpio_bits(struct rt5677_priv *rt5677, unsigned offset,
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
+	if (READ_ONCE(rt5677->cache_restore_pending))
+		return -EBUSY;
+
+	/* Do not replay an amplifier enable after a failed shutdown. */
+	if (rt5677->yoga_book && (offset == RT5677_GPIO3 || offset == RT5677_GPIO5) &&
+	    (mask & RT5677_GPIOx_OUT_MASK) && !(val & RT5677_GPIOx_OUT_MASK))
+		rt5677->gpio_ctrl2_val &= ~(RT5677_GPIOx_OUT_MASK << shift);
+
+	ret = rt5677_update_gpio_bits(rt5677, offset, mask, val);
+	if (ret)
+		return ret;
+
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
@@ -4982,7 +5050,7 @@ static int rt5677_gpio_set(struct gpio_chip *chip, unsigned int offset,
 	int level = value ? RT5677_GPIOx_OUT_HI : RT5677_GPIOx_OUT_LO;
 	int m = RT5677_GPIOx_OUT_MASK;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, level);
+	return rt5677_gpio_update(rt5677, offset, m, level);
 }
 
 static int rt5677_gpio_direction_out(struct gpio_chip *chip,
@@ -4993,7 +5061,7 @@ static int rt5677_gpio_direction_out(struct gpio_chip *chip,
 	int m = RT5677_GPIOx_DIR_MASK | RT5677_GPIOx_OUT_MASK;
 	int v = RT5677_GPIOx_DIR_OUT | level;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, v);
+	return rt5677_gpio_update(rt5677, offset, m, v);
 }
 
 static int rt5677_gpio_get(struct gpio_chip *chip, unsigned offset)
@@ -5001,6 +5069,10 @@ static int rt5677_gpio_get(struct gpio_chip *chip, unsigned offset)
 	struct rt5677_priv *rt5677 = gpiochip_get_data(chip);
 	int value, ret;
 
+	guard(mutex)(&rt5677->gpio_lock);
+	if (READ_ONCE(rt5677->cache_restore_pending))
+		return -EAGAIN;
+
 	ret = regmap_read(rt5677->regmap, RT5677_GPIO_ST, &value);
 	if (ret < 0)
 		return ret;
@@ -5014,7 +5086,7 @@ static int rt5677_gpio_direction_in(struct gpio_chip *chip, unsigned offset)
 	int m = RT5677_GPIOx_DIR_MASK;
 	int v = RT5677_GPIOx_DIR_IN;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, v);
+	return rt5677_gpio_update(rt5677, offset, m, v);
 }
 
 static int rt5677_gpio_get_direction(struct gpio_chip *chip, unsigned int offset)
@@ -5025,6 +5097,12 @@ static int rt5677_gpio_get_direction(struct gpio_chip *chip, unsigned int offset
 	unsigned int reg = bank ? RT5677_GPIO_CTRL3 : RT5677_GPIO_CTRL2;
 	int ret;
 
+	guard(mutex)(&rt5677->gpio_lock);
+	/* Suspend can intervene between request and gpiolib's direction query. */
+	if (!bank && READ_ONCE(rt5677->cache_restore_pending))
+		return rt5677->gpio_ctrl2_val & BIT(shift) ?
+			GPIO_LINE_DIRECTION_OUT : GPIO_LINE_DIRECTION_IN;
+
 	ret = regmap_test_bits(rt5677->regmap, reg, BIT(shift));
 	if (ret < 0)
 		return ret;
@@ -5099,6 +5177,8 @@ static int rt5677_to_irq(struct gpio_chip *chip, unsigned offset)
 static const struct gpio_chip rt5677_template_chip = {
 	.label			= RT5677_DRV_NAME,
 	.owner			= THIS_MODULE,
+	.request		= rt5677_gpio_request,
+	.free			= rt5677_gpio_free,
 	.get_direction		= rt5677_gpio_get_direction,
 	.direction_output	= rt5677_gpio_direction_out,
 	.set			= rt5677_gpio_set,
@@ -5113,6 +5193,7 @@ static int rt5677_init_gpio(struct i2c_client *i2c)
 	struct rt5677_priv *rt5677 = i2c_get_clientdata(i2c);
 	int ret;
 
+	mutex_init(&rt5677->gpio_lock);
 	rt5677->gpio_chip = rt5677_template_chip;
 	rt5677->gpio_chip.ngpio = RT5677_GPIO_NUM;
 	rt5677->gpio_chip.parent = &i2c->dev;
@@ -5211,6 +5292,43 @@ static void rt5677_remove(struct snd_soc_component *component)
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
+#ifdef CONFIG_GPIOLIB
+	unsigned int mask = 0;
+	unsigned int i;
+
+	guard(mutex)(&rt5677->gpio_lock);
+	for (i = 0; i < RT5677_GPIO6; i++) {
+		if (rt5677->gpio_ctrl2_val & (RT5677_GPIOx_DIR_OUT << (3 * i)))
+			mask |= (RT5677_GPIOx_DIR_MASK | RT5677_GPIOx_OUT_MASK) << (3 * i);
+	}
+
+	if (mask) {
+		int ret, attempt;
+
+		for (attempt = 0; attempt < 3; attempt++) {
+			ret = regmap_update_bits(rt5677->regmap, RT5677_GPIO_CTRL2,
+						 mask, rt5677->gpio_ctrl2_val);
+			if (!ret)
+				return 0;
+			usleep_range(1000, 2000);
+		}
+		return ret;
+	}
+#endif
+	return 0;
+}
+
 static int rt5677_suspend(struct snd_soc_component *component)
 {
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
@@ -5227,7 +5345,7 @@ static int rt5677_suspend(struct snd_soc_component *component)
 	/* Drain bias transactions after disabling the IRQ, before reset. */
 	guard(mutex)(&rt5677->dsp_mode_lock);
 	if (!rt5677->dsp_vad_en) {
-		WRITE_ONCE(rt5677->cache_restore_pending, true);
+		rt5677_gpio_block(rt5677);
 		regcache_cache_only(rt5677->regmap, true);
 		regcache_mark_dirty(rt5677->regmap);
 
@@ -5247,6 +5365,7 @@ static int rt5677_resume(struct snd_soc_component *component)
 
 	guard(mutex)(&rt5677->dsp_mode_lock);
 	if (!rt5677->dsp_vad_en || rt5677->cache_restore_pending) {
+		rt5677_gpio_block(rt5677);
 		rt5677->pll_src = 0;
 		rt5677->pll_in = 0;
 		rt5677->pll_out = 0;
@@ -5257,6 +5376,8 @@ static int rt5677_resume(struct snd_soc_component *component)
 
 		regcache_cache_only(rt5677->regmap, false);
 		ret = regcache_sync(rt5677->regmap);
+		if (!ret && rt5677_restore_gpio_outputs(rt5677))
+			dev_err(rt5677->dev, "Failed to restore GPIO outputs\n");
 		if (ret) {
 			WRITE_ONCE(rt5677->cache_restore_pending, true);
 			regcache_cache_only(rt5677->regmap, true);
diff --git a/sound/soc/codecs/rt5677.h b/sound/soc/codecs/rt5677.h
index 27d0d8364cc23..ab8e7bf0ca5a6 100644
--- a/sound/soc/codecs/rt5677.h
+++ b/sound/soc/codecs/rt5677.h
@@ -1786,6 +1786,8 @@ struct rt5677_priv {
 	enum rt5677_type type;
 #ifdef CONFIG_GPIOLIB
 	struct gpio_chip gpio_chip;
+	struct mutex gpio_lock; /* Protect GPIO_CTRL2 output state */
+	u16 gpio_ctrl2_val;
 #endif
 	bool dsp_vad_en_request; /* DSP VAD enable/disable request */
 	bool dsp_vad_en; /* dsp_work parameter */
diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 48c13c2cd36b3..117a6fd385e2e 100644
--- a/sound/soc/intel/boards/cht_rt5677.c
+++ b/sound/soc/intel/boards/cht_rt5677.c
@@ -128,7 +128,7 @@ static int cht_rt5677_hp_event(struct snd_soc_dapm_widget *w,
 	struct snd_soc_card *card = snd_soc_dapm_to_card(w->dapm);
 	struct cht_rt5677_private *ctx = snd_soc_card_get_drvdata(card);
 
-	return gpiod_set_value_cansleep(ctx->gpio_hp_en,
+	return gpiod_direction_output(ctx->gpio_hp_en,
 					 SND_SOC_DAPM_EVENT_ON(event));
 }
 
@@ -145,7 +145,7 @@ static int cht_rt5677_spk_event(struct snd_soc_dapm_widget *w,
 	/* Shut down both stages even if one GPIO write fails. */
 	if (!enable) {
 		ret = gpiod_set_value_cansleep(ctx->gpio_spk_en1, 0);
-		rollback_ret = gpiod_set_value_cansleep(ctx->gpio_spk_en2, 0);
+		rollback_ret = gpiod_direction_output(ctx->gpio_spk_en2, 0);
 		return ret ?: rollback_ret;
 	}
 
@@ -161,7 +161,7 @@ static int cht_rt5677_spk_event(struct snd_soc_dapm_widget *w,
 	if (ret)
 		goto disable_boost;
 
-	ret = gpiod_set_value_cansleep(ctx->gpio_spk_en2, 1);
+	ret = gpiod_direction_output(ctx->gpio_spk_en2, 1);
 	if (ret)
 		goto disable_boost;
 
