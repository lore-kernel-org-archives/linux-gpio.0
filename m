Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161454;
	b=3ItCLN3w16meloUoxFjBbSrHzYv8F5UOlEKzRdWDfSGK5v3QT22bxRnj4S86PN83Ra2+
	 3sik8DLCRiwtQfRI+c4seQrIVgkud1++S/nMae9Bmr5PN6uiUYn4l4uvJdL678KpUBl7J
	 CocswmtK1T1ySJFJddpeufWTVHkDq3yGaLSmXIdJkxJ/CzAvCBX+TYBjcxuAN6mWK2BOq
	 4KyO2ZB4nTWkzZjGKSVib6IetXntxhvRDdZgjgGvaY/oSRniR3T2bvFFyQBEEf6b0BxWN
	 xFzt5ujpSlU7QhAnc56rGTp2wP7MIlEq4R+IOVx+zlfKs6Wy5Eq200aAhZTHudelSjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8ibma2/UnreJ5OzaXPfOLRa+sBQ+NmpoSthbyDve868=;
	b=pvm+DVdwHsC4Z0FCJaAoOCMLIN9hxFonABo5lKxLkeRvLNd1RjC9oV6fwqlUKmQ9La11
	 n217YvkVMsCxG05bEpdBzzkG4glBZftvFa3i9a80at8mXEzDBTWtnOGX0TbWs0dpSb6pT
	 9gqi0vToJXqXKp6Y31FhhiJDnEGWv42VvRGg41yuDgh5qzGNtRu7nFjlSkBnbWgUT7ai8
	 vuOM0kG+aF3rNYm52vcRQP86/++EJBQRXa1dvuQmPfSDnNQ1DiorISSqpipKpamcHGTe3
	 7Z8Rv2iXWfX6vDIs3ONkrGa18FFevxf5dHFJH/keBDei3O/3FXvtN+4IQh1A4wQAL2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OvrkOs2x;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 682E8606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 01:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 682E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OvrkOs2x
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso2109592f8f.0
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 17:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798161452; x=1798766252; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ibma2/UnreJ5OzaXPfOLRa+sBQ+NmpoSthbyDve868=;
        b=OvrkOs2xqn48kOUXBPsJ7GJJnVnPH8X11IRn3EKtqLCjWYvInn5h4a5F60jgeFrirQ
         bPnhx9eKxnurdV8/Wadm5O/c/nY2s/2W5jaZIhYi9daN1lzjxIS3dZYEIq3ZwVlQndlM
         xISCX/+eRmqDoFs0f9y2O6DT95FzmJS0//WLO2OXpp9gTubEw1eQ+tOciESw7SBPofDx
         RKF+u6EiDH1TrtO1w2ob9xEqStOBGgp/3erUkVD5IwPqp5MnOqJ02ApLuboKtzIDMXbf
         Gu20Kt00ByPvBHaGKolTLmYgYgl4DgurdJ0U2V2bT/KQnoz0S5vAGuJTgapMrAoQSe16
         FTbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798161452; x=1798766252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8ibma2/UnreJ5OzaXPfOLRa+sBQ+NmpoSthbyDve868=;
        b=QoImDI7sdEQ6JY7wo9Rw4ySvIAkP2Kd9zVMCPTQxAfYiyQX21d5PRuB3zG/tVfW+d/
         CX2V9HIRchFXi6KMww0SeK9by4w4iJ/TgUrT9VcoL1bkHraLsmLCgeufagUax6yGeMiJ
         F/A8DjVOkIp6+MWarPzdVWqWAuWgpPybzn9Dyo+efRfgwjWQsNBEwjmrLw4VwQXDhG9u
         ShIWWWizA6js11Insa5EcJn9zz+KZ2sT9CKfrsogjWFvtiur2/HxfJsk48MfIgZrMs/O
         +4mYungK3zf7MX8Kb4lxmuNoRJVwyNXPv0mJ7iKX7DGLkfLUU7e4qvGvCszlDjoarxJ3
         N4cw==
X-Forwarded-Encrypted: i=1; AL+hErFd1qhl9oBlh62JtUET//RAycjsLsSmFLF+93i6BW4QbdamemdMdXPbsBmqr3Z0jtzYD9KxCx9qwEip@vger.kernel.org
X-Gm-Message-State: AB4q+uGgkFW1j5bGCo6aSniG2Gciae/Tz4qEjH7aIYPRW3x5Vug24maQ
	80bzwoPwJBjs+PqioOk5ponV+BLJfDWL/GfPX0e3O8xmGCvYAk1yXN8j
X-Gm-Gg: AZFdTZc1qTTGbIhzI7v08eSpkI1iqIP/ox2vFmtOCyZ/mgW1C+7KkjQiI+9nuCiD4eH
	PXn822crLN6bEbvbwbmnHanTy7G7eP22oHOJO1H7jDo0D33tBgOPnV/VMtDXpwFOg5SpDy4O3Mj
	ZCvn885kgDaRsZz0ZK04l2/Cd3TY8co5NpJcvF6MwNSy0nZ4KBcjSqAyHKuWb1SYhgqCSo7JsVA
	gLPFYuclObMBywu9LKZgN3lpAqGITlEuc11vmNDbSzOkiD16rZ2Wwj8hIyclczfbJYgo6saYS2Q
	b8mkm+SJTPQ4hW+cmj3LozlsxRqX3HGeNVtXmdWfRx//mEixFkUIYzUFHngvV5SB300fgZZ9O4A
	/6LAAMyfE6I1OHj2wchJEdKlw5oqp6Z4qTTuDaDNar68OfyNjVzjA3qjsDChDIBWzB5YpzsDbOP
	xdQVsQpVO6qNgFrgacSS0izzVYWzS7Bd5dFlVvBM7lrG23wj0Gr21oMil8XY104EiifWpNc78cd
	ZaGREdj1Bz081FQquAd9JOVLUbkiFfTdP4TMIV6Uk51g2syVpoa1o/d+xBzDO2gsDqBx7kLL3FG
	emRF1an4K8QXrWLS88mV/n+v0uJwNst8QJFjwCftIyf51jBo2MjmfKjKYYeD8WB2HSk0H8cKtlP
	n0rfONQMh8ovkfOkdZn46JoVEBKWDQlnAgSw=
X-Received: by 2002:a05:6000:2911:b0:4f0:d6d7:ef9a with SMTP id ffacd0b85a97d-4f0d6d7f2a6mr18423430f8f.12.1798161451777;
        Thu, 24 Dec 2026 17:17:31 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm9005009f8f.2.2026.12.24.17.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:17:31 -0800 (PST)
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
Subject: [PATCH v7 10/10] ASoC: rt5677: Restore GPIO outputs on resume
Date: Fri, 25 Dec 2026 02:16:59 +0100
Message-ID: <20261225011659.702203-11-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
References: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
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
Use the existing resume error path if restoring the outputs fails.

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

Sashiko reported the request and suspend races. OpenAI Codex
assisted with analysis, implementation and testing.

Fixes: 21c00e5df439 ("ASoC: rt5677: Enable jack detect while DSP is running")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c | 114 ++++++++++++++++++++++++++++++++++++--
 sound/soc/codecs/rt5677.h |   2 +
 2 files changed, 112 insertions(+), 4 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 4b5b7ce8ff394..09b9bf6e47d7a 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -4926,6 +4926,69 @@ static int rt5677_update_gpio_bits(struct rt5677_priv *rt5677, unsigned offset,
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
@@ -4933,7 +4996,7 @@ static int rt5677_gpio_set(struct gpio_chip *chip, unsigned int offset,
 	int level = value ? RT5677_GPIOx_OUT_HI : RT5677_GPIOx_OUT_LO;
 	int m = RT5677_GPIOx_OUT_MASK;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, level);
+	return rt5677_gpio_update(rt5677, offset, m, level);
 }
 
 static int rt5677_gpio_direction_out(struct gpio_chip *chip,
@@ -4944,7 +5007,7 @@ static int rt5677_gpio_direction_out(struct gpio_chip *chip,
 	int m = RT5677_GPIOx_DIR_MASK | RT5677_GPIOx_OUT_MASK;
 	int v = RT5677_GPIOx_DIR_OUT | level;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, v);
+	return rt5677_gpio_update(rt5677, offset, m, v);
 }
 
 static int rt5677_gpio_get(struct gpio_chip *chip, unsigned offset)
@@ -4952,6 +5015,10 @@ static int rt5677_gpio_get(struct gpio_chip *chip, unsigned offset)
 	struct rt5677_priv *rt5677 = gpiochip_get_data(chip);
 	int value, ret;
 
+	guard(mutex)(&rt5677->gpio_lock);
+	if (READ_ONCE(rt5677->cache_restore_pending))
+		return -EAGAIN;
+
 	ret = regmap_read(rt5677->regmap, RT5677_GPIO_ST, &value);
 	if (ret < 0)
 		return ret;
@@ -4965,7 +5032,7 @@ static int rt5677_gpio_direction_in(struct gpio_chip *chip, unsigned offset)
 	int m = RT5677_GPIOx_DIR_MASK;
 	int v = RT5677_GPIOx_DIR_IN;
 
-	return rt5677_update_gpio_bits(rt5677, offset, m, v);
+	return rt5677_gpio_update(rt5677, offset, m, v);
 }
 
 static int rt5677_gpio_get_direction(struct gpio_chip *chip, unsigned int offset)
@@ -4976,6 +5043,12 @@ static int rt5677_gpio_get_direction(struct gpio_chip *chip, unsigned int offset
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
@@ -5050,6 +5123,8 @@ static int rt5677_to_irq(struct gpio_chip *chip, unsigned offset)
 static const struct gpio_chip rt5677_template_chip = {
 	.label			= RT5677_DRV_NAME,
 	.owner			= THIS_MODULE,
+	.request		= rt5677_gpio_request,
+	.free			= rt5677_gpio_free,
 	.get_direction		= rt5677_gpio_get_direction,
 	.direction_output	= rt5677_gpio_direction_out,
 	.set			= rt5677_gpio_set,
@@ -5064,6 +5139,7 @@ static void rt5677_init_gpio(struct i2c_client *i2c)
 	struct rt5677_priv *rt5677 = i2c_get_clientdata(i2c);
 	int ret;
 
+	mutex_init(&rt5677->gpio_lock);
 	rt5677->gpio_chip = rt5677_template_chip;
 	rt5677->gpio_chip.ngpio = RT5677_GPIO_NUM;
 	rt5677->gpio_chip.parent = &i2c->dev;
@@ -5130,6 +5206,34 @@ static void rt5677_remove(struct snd_soc_component *component)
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
+	if (mask)
+		return regmap_update_bits(rt5677->regmap, RT5677_GPIO_CTRL2,
+					  mask, rt5677->gpio_ctrl2_val);
+#endif
+	return 0;
+}
+
 static int rt5677_suspend(struct snd_soc_component *component)
 {
 	struct rt5677_priv *rt5677 = snd_soc_component_get_drvdata(component);
@@ -5145,7 +5249,7 @@ static int rt5677_suspend(struct snd_soc_component *component)
 	/* Drain bias transactions after disabling the IRQ, before reset. */
 	guard(mutex)(&rt5677->dsp_mode_lock);
 	if (!rt5677->dsp_vad_en) {
-		WRITE_ONCE(rt5677->cache_restore_pending, true);
+		rt5677_gpio_block(rt5677);
 		regcache_cache_only(rt5677->regmap, true);
 		regcache_mark_dirty(rt5677->regmap);
 
@@ -5173,6 +5277,8 @@ static int rt5677_resume(struct snd_soc_component *component)
 
 		regcache_cache_only(rt5677->regmap, false);
 		ret = regcache_sync(rt5677->regmap);
+		if (!ret)
+			ret = rt5677_restore_gpio_outputs(rt5677);
 		if (ret) {
 			WRITE_ONCE(rt5677->cache_restore_pending, true);
 			regcache_cache_only(rt5677->regmap, true);
diff --git a/sound/soc/codecs/rt5677.h b/sound/soc/codecs/rt5677.h
index 6114fd2bd64d2..3921084549934 100644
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
