Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305468;
	b=xTlY+vVEGp8vrlSayHJD/4kO27eeJ33TUitWjSzD9d7pnqvv4cvZi/3i6sCmH/CmvnFb
	 kW3pkxJGixl3jB15n22p0ycuVpcHk0laOn0q+lF84dbYW4b4e2mh/4aLOVZkMcfYi54ue
	 LDryw5+6h0R7+povv4b8tf18lcTTb1CtYj/G/LtCo9bLIPYYzD+U1zAQaDV4vp95WSR0/
	 fHQQdqbKnCvGzj9BOj0vgKljH1w7SMT+GjMKJCohYxUtDL8U9v3ya9/D1mBLHUjjiz/63
	 9xxR0ozLpJ8ZbZZL/XuWrKNcCixIUOVtp7RW6/uI8xO5BaP1RO6Zqw/SFR/Kkn9R2Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rhHvuqLolhnPH2ichb3wfVyjF1Rj0Bh2oEnKQXfRd8o=;
	b=BxcDlGM93Vrnky7TufXQqGmifYfDEuCBxCjXPWjbJHxRoIgNalqLV6UVxTg9gmOhuwu9
	 4fLbpf+UK3MXc1/oYF+7qr1h/XijinJ2va4jcye5BtP/tfuldShUENyNpIg2PS8ORL1eZ
	 ohQsNwOIcC/bWuYP6Z1rX/T8fNDA3xo8Etnqw66zeJS91Fdz9fuOQazMkw893Fb7NmDpm
	 MvRGyawBD1MzNQuJul0e8pW4ubk+RDBz9OuMv5XjNVV+Fk4R/NZ9c1fVAa564MmG/LxcH
	 0i860EUO/lAiuXYGxjt9pyKj9LBfOigcfgcNjZZbeQSxveTePDz9/Y8Ey3VwF3wKnMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jZCiS1fc;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D20606A31F
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 17:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D20606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jZCiS1fc
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso35098165e9.3
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 09:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305466; x=1798910266; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rhHvuqLolhnPH2ichb3wfVyjF1Rj0Bh2oEnKQXfRd8o=;
        b=jZCiS1fcXojPKbn9c4ZLYlPrRx+RXoJjktjVggXKkh7sqLVRD9Ck1fy5dJZDEP3aik
         3JYbI9neBdR3zPTZfeEB4/3MOt+F3qHkWPPafUmBxyGpqeXH0KwM5+3Q8zSDBt+37W1J
         JV29TDgD5KrcnBdgZiglLsVfnLPru/tUbz8xX49dpQf46PBrS1TQiQmarAdsPu6Td449
         PYIh5Zq38ry3vIlr7hm06vKzFX2g2/DTpccDjq64GoISzcf73CNhHs6FtDyn4O5mH3iv
         +w3CIdoeuc0IziFrzRnMZx9FnP8fAWMN+Rag+UHbp3VimeHlZnpm/wVwdU0sDnCLOjQg
         dd5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305466; x=1798910266;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rhHvuqLolhnPH2ichb3wfVyjF1Rj0Bh2oEnKQXfRd8o=;
        b=KTtqBVHwaNF0DZVBrZyvmkRhzEK5C8ME0TV/4/2t2v4mTXhX4YJspsVUp1s7rYH1Ft
         NpMr7loJUv3d60j+eiGUAEqSPKUn4iUJAUVRLc4GHQ6eSnSdLUIgRu5A3YHOMv6C/Juv
         V9v/o8WKZtIdSKMeLrBFGHHYPzqJAdswQfhnN4Ms8iH4RT56MecVsmukE7kp+V1HWmcz
         dX+x8hQIGH0KWK2CntWfBaSYftVTlDRg+9hZnzpdXVCYbCk/T/jlcXNyDVaspsmxcM4+
         JXR6NC4GZ8jZaq9FCHdKZrr0Oz4/jrQQmPtQRwHYAPUTVO/ubW7oq6glgZaP0AfDCG1Y
         3eVw==
X-Forwarded-Encrypted: i=1; AL+hErHa+Y4GyF4nSi+r6wReS9juG3m0r0zWOnYE0S1mZDcz+ZmrmbjbtkoZmahFNy1Kk2tnpLby2xK1UYn5@vger.kernel.org
X-Gm-Message-State: AB4q+uG9dHvdurVWM1UrFahJlqo+sYIxpNkfix43xgiXFeaqQBSFqIgs
	kEsn9K0d4k5LQMMAzIE7T2s17aJ70qgrqsjHOD+KO3/eD624pHOCNGel
X-Gm-Gg: AZFdTZfVCOoc118Ttd7J/FjesrFeQBAsCbTwDTRnkhStdCsEFLASyQZR9HRi1GErlIu
	1n/awVSrMRTisd3WAlu7hQ6yFFtbl3+IhaqIM4o/BbLHrCKhn3OxgZmKqLr6bcw4N2ysA8SIN16
	2CqebXV8rLYq8W7NBHc8Nux2znIrM5saBhtbALC2khwUWU1ktHrC2H97UsijGxN7vFjaqbkRyOM
	ofvnfbAvbs/BtagO5iCsVebbBJ0h7lyToV1/YiMHj2C6r1RKte51nRKS4KLMrwr1orxY4QmPkep
	B9l2osmTYEgseibByY5tB2UHVHx+dAFbzX8dAUjtF7UDLy7HTB6ccjkJHhFHllADqAybEHQP6Rt
	bUoLgcvkbOLW9BfjESfSESXD2zm7gXfDHWOG+egmaACwk3DsV5Z4thqnuJOWHQ4PtfYes0jw83i
	4ziyRHrfuRjdUxjoUgsKDJoAo4sa0Yfoo+HuIL/wLBhGoFfR44gGeCnce7gCacPcfz0FiAbKoXt
	uZEcO1iP7AR+XV2SGLC/LFyLHOaGwL5DDN1ZWdjm6V8vefMUBeCAoHLBL0LvBhhow1XHCwhXJhJ
	YGg9zjrQ1pczE2ODXKTa3/WKszozjhWqPVmqxDa7mMyLEcpdpmlNBCR6GzPGaF3YS8lIZu84luT
	AlfF4iezcK1SpDqjBk9R8psl+YM9oDlD9aw==
X-Received: by 2002:a05:600c:474a:b0:4bd:c09f:8d95 with SMTP id 5b1f17b1804b1-4bdcf891592mr261885425e9.8.1798305466199;
        Sat, 26 Dec 2026 09:17:46 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm403242095e9.1.2026.12.26.09.17.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:17:45 -0800 (PST)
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
Subject: [PATCH v17 10/11] ASoC: rt5677: Restore GPIO outputs on resume
Date: Sat, 26 Dec 2026 18:17:16 +0100
Message-ID: <20261226171717.1271512-11-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226171717.1271512-1-mauriziocasciano7@gmail.com>
References: <20261226171717.1271512-1-mauriziocasciano7@gmail.com>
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

An output write can reach the chip despite a bus error. A later
direction read may then tell gpiolib the line is an output while
the shadow still says input. Include the direction in value
writes to GPIO1 through GPIO5 even in this case.

Sashiko reported the request and suspend races. OpenAI Codex
assisted with analysis, implementation and testing.

Use the direction sampled on request so a second transfer failure
cannot leave gpiolib with stale flags. Invalidate the sample after
an ambiguous write or reset. If a requested output still reads as
input after a skipped or failed restore, return an error to preserve
gpiolib's output flag for the next value write.

Block GPIO access before component power-off. Preserve the request
sample across reset for gpiolib until the restore takes over.
Mark only successfully restored outputs valid again. A second
suspend can then use their saved directions even when there was
no intervening GPIO write.

Fixes: 21c00e5df439 ("ASoC: rt5677: Enable jack detect while DSP is running")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c           | 174 +++++++++++++++++++++++++++-
 sound/soc/codecs/rt5677.h           |   4 +
 sound/soc/intel/boards/cht_rt5677.c |   6 +-
 3 files changed, 175 insertions(+), 9 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 2843b4224fe5139073b93c47df8d939248a88414..9b9321b1910a340e0396bc48da1458782d5f3da4 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -5110,6 +5110,91 @@ static int rt5677_update_gpio_bits(struct rt5677_priv *rt5677, unsigned offset,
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
+	guard(mutex)(&rt5677->gpio_lock);
+	if (offset >= RT5677_GPIO6)
+		return rt5677_update_gpio_bits(rt5677, offset, mask, val);
+
+	/* gpiolib may have learned the output direction from hardware. */
+	if (mask == RT5677_GPIOx_OUT_MASK) {
+		mask |= RT5677_GPIOx_DIR_MASK;
+		val |= RT5677_GPIOx_DIR_OUT;
+	}
+
+	if (READ_ONCE(rt5677->cache_restore_pending))
+		return -EBUSY;
+
+	/* A failed write can change the hardware despite the error. */
+	rt5677->gpio_dir_valid &= ~BIT(offset);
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
+	rt5677->gpio_dir_valid |= BIT(offset);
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
+	rt5677->gpio_dir_valid |= BIT(offset);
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
+	rt5677->gpio_dir_valid &= ~BIT(offset);
+	rt5677->gpio_ctrl2_val &= ~(RT5677_GPIOx_DIR_MASK << (offset * 3));
+}
+
 static int rt5677_gpio_set(struct gpio_chip *chip, unsigned int offset,
 			   int value)
 {
@@ -5117,7 +5202,7 @@ static int rt5677_gpio_set(struct gpio_chip *chip, unsigned int offset,
 	int level = value ? RT5677_GPIOx_OUT_HI : RT5677_GPIOx_OUT_LO;
 	int m = RT5677_GPIOx_OUT_MASK;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, level);
+	return rt5677_gpio_update(rt5677, offset, m, level);
 }
 
 static int rt5677_gpio_direction_out(struct gpio_chip *chip,
@@ -5128,7 +5213,7 @@ static int rt5677_gpio_direction_out(struct gpio_chip *chip,
 	int m = RT5677_GPIOx_DIR_MASK | RT5677_GPIOx_OUT_MASK;
 	int v = RT5677_GPIOx_DIR_OUT | level;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, v);
+	return rt5677_gpio_update(rt5677, offset, m, v);
 }
 
 static int rt5677_gpio_get(struct gpio_chip *chip, unsigned offset)
@@ -5136,6 +5221,10 @@ static int rt5677_gpio_get(struct gpio_chip *chip, unsigned offset)
 	struct rt5677_priv *rt5677 = gpiochip_get_data(chip);
 	int value, ret;
 
+	guard(mutex)(&rt5677->gpio_lock);
+	if (READ_ONCE(rt5677->cache_restore_pending))
+		return -EAGAIN;
+
 	ret = regmap_read(rt5677->regmap, RT5677_GPIO_ST, &value);
 	if (ret < 0)
 		return ret;
@@ -5149,7 +5238,7 @@ static int rt5677_gpio_direction_in(struct gpio_chip *chip, unsigned offset)
 	int m = RT5677_GPIOx_DIR_MASK;
 	int v = RT5677_GPIOx_DIR_IN;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, v);
+	return rt5677_gpio_update(rt5677, offset, m, v);
 }
 
 static int rt5677_gpio_get_direction(struct gpio_chip *chip, unsigned int offset)
@@ -5158,12 +5247,30 @@ static int rt5677_gpio_get_direction(struct gpio_chip *chip, unsigned int offset
 	unsigned int shift = RT5677_GPIOx_DIR_SFT + (offset % 5) * 3;
 	unsigned int bank = offset / 5;
 	unsigned int reg = bank ? RT5677_GPIO_CTRL3 : RT5677_GPIO_CTRL2;
+	bool output;
 	int ret;
 
+	guard(mutex)(&rt5677->gpio_lock);
+	output = !bank && (rt5677->gpio_ctrl2_val & BIT(shift));
+
+	/* Use the request sample even if the next bus access would fail. */
+	if (!bank && (rt5677->gpio_dir_valid & BIT(offset)))
+		return output ? GPIO_LINE_DIRECTION_OUT : GPIO_LINE_DIRECTION_IN;
+	if (!bank && READ_ONCE(rt5677->cache_restore_pending))
+		return -EIO;
+
 	ret = regmap_test_bits(rt5677->regmap, reg, BIT(shift));
 	if (ret < 0)
 		return ret;
 
+	/*
+	 * Reset can leave a requested output as an input if restoration
+	 * failed or was skipped. Reporting input would clear gpiolib's
+	 * output flag and prevent the next value write from repairing it.
+	 */
+	if (output && !ret)
+		return -EIO;
+
 	return ret ? GPIO_LINE_DIRECTION_OUT : GPIO_LINE_DIRECTION_IN;
 }
 
@@ -5234,6 +5341,8 @@ static int rt5677_to_irq(struct gpio_chip *chip, unsigned offset)
 static const struct gpio_chip rt5677_template_chip = {
 	.label			= RT5677_DRV_NAME,
 	.owner			= THIS_MODULE,
+	.request		= rt5677_gpio_request,
+	.free			= rt5677_gpio_free,
 	.get_direction		= rt5677_gpio_get_direction,
 	.direction_output	= rt5677_gpio_direction_out,
 	.set			= rt5677_gpio_set,
@@ -5248,6 +5357,7 @@ static int rt5677_init_gpio(struct i2c_client *i2c)
 	struct rt5677_priv *rt5677 = i2c_get_clientdata(i2c);
 	int ret;
 
+	mutex_init(&rt5677->gpio_lock);
 	rt5677->gpio_chip = rt5677_template_chip;
 	rt5677->gpio_chip.ngpio = RT5677_GPIO_NUM;
 	rt5677->gpio_chip.parent = &i2c->dev;
@@ -5360,14 +5470,64 @@ static void rt5677_remove(struct snd_soc_component *component)
 
 	/* The Yoga Book GPIO provider outlives a sound card rebind. */
 	if (!rt5677->yoga_book) {
+#ifdef CONFIG_GPIOLIB
+		/* Drain both banks but keep the direction sampled at request time. */
+		guard(mutex)(&rt5677->gpio_lock);
+#endif
 		rt5677_power_off(rt5677);
-		/* The next bind reuses this I2C device and its register cache. */
 		WRITE_ONCE(rt5677->cache_restore_pending, true);
 		regcache_cache_only(rt5677->regmap, true);
 		regcache_mark_dirty(rt5677->regmap);
 	}
 }
 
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
+	unsigned int mask = 0, outputs = 0;
+	unsigned int i;
+
+	guard(mutex)(&rt5677->gpio_lock);
+	/* Reset invalidates direction samples, including skipped outputs. */
+	rt5677->gpio_dir_valid = 0;
+	for (i = 0; i < RT5677_GPIO6; i++) {
+		if (rt5677->gpio_uncertain & BIT(i))
+			continue;
+		if (rt5677->gpio_ctrl2_val & (RT5677_GPIOx_DIR_OUT << (3 * i))) {
+			mask |= (RT5677_GPIOx_DIR_MASK | RT5677_GPIOx_OUT_MASK) << (3 * i);
+			outputs |= BIT(i);
+		}
+	}
+
+	if (mask) {
+		int attempt;
+
+		for (attempt = 0; attempt < 3; attempt++) {
+			ret = regmap_update_bits(rt5677->regmap, RT5677_GPIO_CTRL2,
+						 mask, rt5677->gpio_ctrl2_val);
+			if (!ret) {
+				rt5677->gpio_dir_valid = outputs;
+				break;
+			}
+			usleep_range(1000, 2000);
+		}
+	}
+#endif
+	WRITE_ONCE(rt5677->cache_restore_pending, false);
+	return ret;
+}
+
 #ifdef CONFIG_PM
 static int rt5677_suspend(struct snd_soc_component *component)
 {
@@ -5391,7 +5551,7 @@ static int rt5677_suspend(struct snd_soc_component *component)
 				dev_err(rt5677->dev, "Retry DSP shutdown on resume: %d\n",
 					ret);
 		}
-		WRITE_ONCE(rt5677->cache_restore_pending, true);
+		rt5677_gpio_block(rt5677);
 		regcache_cache_only(rt5677->regmap, true);
 		regcache_mark_dirty(rt5677->regmap);
 
@@ -5421,6 +5581,7 @@ static int rt5677_resume(struct snd_soc_component *component)
 		return 0;
 
 	if (rt5677->cache_restore_pending) {
+		rt5677_gpio_block(rt5677);
 		rt5677->pll_src = 0;
 		rt5677->pll_in = 0;
 		rt5677->pll_out = 0;
@@ -5436,6 +5597,8 @@ static int rt5677_resume(struct snd_soc_component *component)
 			ret = rt5677_release_dsp(rt5677);
 		if (!ret)
 			ret = regcache_sync(rt5677->regmap);
+		if (!ret && rt5677_restore_gpio_outputs(rt5677))
+			dev_err(rt5677->dev, "Failed to restore GPIO outputs\n");
 		if (ret) {
 			WRITE_ONCE(rt5677->cache_restore_pending, true);
 			regcache_cache_only(rt5677->regmap, true);
@@ -5444,7 +5607,6 @@ static int rt5677_resume(struct snd_soc_component *component)
 			gpiod_set_value_cansleep(rt5677->pow_ldo2, 0);
 			return ret;
 		}
-		WRITE_ONCE(rt5677->cache_restore_pending, false);
 		if (rt5677->dsp_vad_en) {
 			/* Allow MCLK to settle, as when leaving bias OFF. */
 			schedule_delayed_work(&rt5677->dsp_work,
diff --git a/sound/soc/codecs/rt5677.h b/sound/soc/codecs/rt5677.h
index af1f974bfb17acd4073d15c9b761d7c3484c35df..8d01a46fdafbe6baa0512ef52c72073b2203c98e 100644
--- a/sound/soc/codecs/rt5677.h
+++ b/sound/soc/codecs/rt5677.h
@@ -1786,6 +1786,10 @@ struct rt5677_priv {
 	enum rt5677_type type;
 #ifdef CONFIG_GPIOLIB
 	struct gpio_chip gpio_chip;
+	struct mutex gpio_lock; /* Protect GPIO_CTRL2 output state */
+	u16 gpio_ctrl2_val;
+	u16 gpio_uncertain;
+	u16 gpio_dir_valid;
 #endif
 	bool dsp_vad_en_request; /* DSP VAD enable/disable request */
 	bool dsp_vad_en; /* dsp_work parameter */
diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 47ba0217fcddfb9ff38f87940c89a445a91e1db3..7257c7bdcd31bbf062c07c7bc251e6ed8846ee5a 100644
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
 
