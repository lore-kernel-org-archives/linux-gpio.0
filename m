Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234049;
	b=n1QY5slgrHmzM9Gju01u2Y2IBF+fipei6j5PLCAotDy4xV7jcR5cPlHlXu5oihgpsRnY
	 SI9Y+8LflxOtxOZR1HuqAFw47K7+nA4vERFsS2wG0oa9dMYSYjAtg3OouQHJh6uELMcTU
	 UGLFGP3E2aNyZS97t3pCm6CcSYhHLZMzHV3BNo0Gq/6CSIr9sVI90Jab29BBaWtob73eO
	 rji8ukPF54Nhtl+BlPzGX/k8ecJjmqTIj6DXzn+bU+L4Oif8vIXLPwX1soL8lrwwa+OsJ
	 hdi3ZiEA6pyN3oZrIYRJKnm0CcH1NjOKP4qn+LT0aUPy3G1vErvac914/8N2Kxwm7wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
	b=Bybz/fGXU9IpzAHU1sBSX9Q7J3vs1s8iv46i7+Mh7bLixM3+At9XAksKHL7GzU2HQ/rW
	 /J2zQe2ry+QMxlybc7Yn/m+FZb3kVKug/T3DgT06E/ZzDs7m43oPRovvUpaAOJR/RPDUN
	 xa/uo8N5o3E5dFHmDI1eqIMgWthOG7/OMcB3S13cGCQfQZ6U5r3XjWMltNqy1n9OJAax7
	 WX7Lr5zTf3rU5xDR6D/kiTjbsnzY8Ly1axoI2MV0VlcbeYuZWPQXCz/doKOba3z8zSO4o
	 naSZe5WKr8CCDZCMFErc0Li8ukWGz3aDDxQHirjvsiWHQIZD3ISEjiNWH3l1kVF3JtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RHksu9k8;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9BE3606A31F
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 21:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9BE3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RHksu9k8
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so25050995e9.1
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 13:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798234047; x=1798838847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
        b=RHksu9k8v18fMX1HEl7L5sKf0iO3OGQLuxRFiQk2+jEAubOymYMz+CgvQz53moSB1f
         ypL8DtuWKIIi5Q8UYungDGIgg3ro/94KGBaXXLB5sC+BnBGY3Qj5/wgCN9j9GPVL22bY
         WXAAoh9c73tIQrlp3DA1eaIPlUCBJFvZZae4sjgAss4moVB3WEi7DgaqUW5nEtrqsHXE
         mBMELwVXPOd4NNu7SwwRPxYI5eAvP9/6RYOM7Cg01/MRkkQYDdBLEypYhxTtOc33TkcO
         5uD59ExmQUvshIqx9Y0dXCq826ZKIPRJkC2BmFO15U5qD7Wt0CI1JlSFmH5K3G58+GIZ
         5kZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798234047; x=1798838847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
        b=Rg6MoaGZYHsCmnuSvOjaaienBzel5dc3c8I4fz1c6zE4mr17BNh/OJxoIIriiGwChE
         m7ZV9LFTJyXpdMMo2DkWolu9+ZELzaoobxV0QnBzVA5oISK0BvDw2bYlqJKdgBvdSX3b
         QAsQ79+Ak5ebJ1DZ5Lf+aEl+0nEkrQqAeXw14jWRydCbymvx5IvhOxbXf4TSM+FXKaHa
         qc7Ury/09QTPdrBeQJnIKbvyXqwfpEOFVXPgkEJSdDFXY4mFbNd0JPvybEgKWsPVL7yh
         bR+uk1AP7MgaY0gpnImVNVLlusPe5OSJf6ebdQsEry3PisR4cQjBoo7+aF1GhOrxAtw2
         P+tw==
X-Forwarded-Encrypted: i=1; AL+hErEzDLE88ZDmYuBlU8x1lyLw5Cnu9/vrV44IWWI3dWIFTh24TY7AoxOCBRGCBgqLQXdhC6DVqiUI/WYg@vger.kernel.org
X-Gm-Message-State: AB4q+uHGj0RcxG/04JdSPR/taTIVunZy8Dlk9s3JqHj1OAvpsecFBrFA
	d+c/Mb8kQTMiqnRc681f3fXXTkahca8glIswYriTKqmbwQ03Y7eG4LLZ
X-Gm-Gg: AZFdTZdHSNyJcpqc85Ne6lAW9ErFmXm90SLfxU7Ep3nWIdFc5INZnFnyrJgX/o03CDC
	czjFeCV2A/Bt2hPuBiMCHGyBWxhXbTQMvHmf4pE9fInsUBPCnnAIOBpMfrDooZnT4mXOF6m/kTI
	hYswUHR6SR0Dav7Z/v1CGzcjdDaJX05TLRUiVQuUg5vNyrWt3tL8RE1yRcy2zx6BBgEqgzP6U2+
	DlAkXHuGZX+TcBakZIx4B6dLYAehA3OCoONZD8DnZ7pdVg8sq5U2OC8kOmmuN3ZVDKVcdOIJHms
	/RjZtabxBB1acnPqygafLiCgL+ngW2gv7ISURDizwGPQoMVlixEs7R2g94YdY05aQYJLOGBb4Ks
	1wVMzICqhF9G9LX3h3VgxGH78qViE0AFpjhxMSIYZd/OA92uB95ZVHa/wf9Q3nJ/GKpLcf97Eic
	W0TYoAM/h2Mb1GVFTWyOyKxleCsrw6WVa+zSIGAyIpdP4nBAPRZvnQI/PfdkHCZbafqcBa6M4bD
	pFRQ/W5zyK+IfQ02fndnBGs57Wu4t4/dKwVv+vw5VzqVwWzVsd0wpCT+Z+spAmwVsgZKyts0Gwi
	xu9eCNliMuYKeWdwJ1Ihg7KcgYvjjkLjIKLB9DqmShWjC6ogNidqbRHXxDBgCTkZ1h7IFU6BpvW
	kZG5/b7WB6+iYQ0UcSEoLXw/ygnu7PastUSy3
X-Received: by 2002:a05:600c:8b74:b0:4bd:972f:d350 with SMTP id 5b1f17b1804b1-4bdcf8911aamr201188635e9.8.1798234047013;
        Fri, 25 Dec 2026 13:27:27 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:746f:d947:3656:4878:f22a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm511895535e9.14.2026.12.25.13.27.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:27:26 -0800 (PST)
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
Subject: [PATCH v11 06/10] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Fri, 25 Dec 2026 22:27:01 +0100
Message-ID: <20261225212705.67862-7-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225212705.67862-1-mauriziocasciano7@gmail.com>
References: <20261225212705.67862-1-mauriziocasciano7@gmail.com>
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

The GPIO callbacks rely on the volatile GPIO_CTRL2 register to
read the pin direction and output level. A failed transfer can
currently look like a successful read, so a consumer can inherit
an incorrect state or a subsequent write can modify other pins.

Check both DSP data words before assembling the result. Return
errors from direct access, private register selection and data
transfers. Also propagate reads on the physical map outside DSP
mode, as the write path already does.

Sashiko identified the DSP path. OpenAI Codex assisted with the
implementation, fault tests and commit message.

Fixes: af48f1d08a54 ("ASoC: rt5677: Support DSP function for VAD application")
Fixes: 19ba484d7b15 ("ASoC: rt5677: Use specific r/w function for DSP mode")
Fixes: 6fe17da00ba7 ("ASoC: rt5677: Fix the issue that the regmap_range "rt5677_ranges" cannot be accessed")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c | 64 ++++++++++++++++++++-------------------
 1 file changed, 33 insertions(+), 31 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 847d2f4c23a82..4f13f401f506e 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -644,8 +644,14 @@ static int rt5677_dsp_mode_i2c_read_addr(
 		return ret;
 	}
 
-	regmap_read(rt5677->regmap_physical, RT5677_DSP_I2C_DATA_MSB, &msb);
-	regmap_read(rt5677->regmap_physical, RT5677_DSP_I2C_DATA_LSB, &lsb);
+	ret = regmap_read(rt5677->regmap_physical, RT5677_DSP_I2C_DATA_MSB, &msb);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(rt5677->regmap_physical, RT5677_DSP_I2C_DATA_LSB, &lsb);
+	if (ret)
+		return ret;
+
 	*value = (msb << 16) | lsb;
 
 	return ret;
@@ -682,7 +688,8 @@ static int rt5677_dsp_mode_i2c_read(
 	int ret = rt5677_dsp_mode_i2c_read_addr(rt5677, 0x18020000 + reg * 2,
 		value);
 
-	*value &= 0xffff;
+	if (!ret)
+		*value &= 0xffff;
 
 	return ret;
 }
@@ -5002,45 +5009,40 @@ static int rt5677_read(void *context, unsigned int reg, unsigned int *val)
 {
 	struct i2c_client *client = context;
 	struct rt5677_priv *rt5677 = i2c_get_clientdata(client);
+	int ret;
 
-	if (rt5677->is_dsp_mode) {
-		if (reg > 0xff) {
-			scoped_guard(mutex, &rt5677->dsp_pri_lock) {
-				rt5677_dsp_mode_i2c_write(rt5677, RT5677_PRIV_INDEX,
-							  reg & 0xff);
-				rt5677_dsp_mode_i2c_read(rt5677, RT5677_PRIV_DATA, val);
-			}
-		} else {
-			rt5677_dsp_mode_i2c_read(rt5677, reg, val);
-		}
-	} else {
-		regmap_read(rt5677->regmap_physical, reg, val);
-	}
+	if (!rt5677->is_dsp_mode)
+		return regmap_read(rt5677->regmap_physical, reg, val);
 
-	return 0;
+	if (reg <= 0xff)
+		return rt5677_dsp_mode_i2c_read(rt5677, reg, val);
+
+	guard(mutex)(&rt5677->dsp_pri_lock);
+	ret = rt5677_dsp_mode_i2c_write(rt5677, RT5677_PRIV_INDEX, reg & 0xff);
+	if (ret)
+		return ret;
+
+	return rt5677_dsp_mode_i2c_read(rt5677, RT5677_PRIV_DATA, val);
 }
 
 static int rt5677_write(void *context, unsigned int reg, unsigned int val)
 {
 	struct i2c_client *client = context;
 	struct rt5677_priv *rt5677 = i2c_get_clientdata(client);
+	int ret;
 
-	if (rt5677->is_dsp_mode) {
-		if (reg > 0xff) {
-			scoped_guard(mutex, &rt5677->dsp_pri_lock) {
-				rt5677_dsp_mode_i2c_write(rt5677, RT5677_PRIV_INDEX,
-							  reg & 0xff);
-				rt5677_dsp_mode_i2c_write(rt5677, RT5677_PRIV_DATA,
-							  val);
-			}
-		} else {
-			rt5677_dsp_mode_i2c_write(rt5677, reg, val);
-		}
-	} else {
+	if (!rt5677->is_dsp_mode)
 		return regmap_write(rt5677->regmap_physical, reg, val);
-	}
 
-	return 0;
+	if (reg <= 0xff)
+		return rt5677_dsp_mode_i2c_write(rt5677, reg, val);
+
+	guard(mutex)(&rt5677->dsp_pri_lock);
+	ret = rt5677_dsp_mode_i2c_write(rt5677, RT5677_PRIV_INDEX, reg & 0xff);
+	if (ret)
+		return ret;
+
+	return rt5677_dsp_mode_i2c_write(rt5677, RT5677_PRIV_DATA, val);
 }
 
 #define RT5677_STEREO_RATES SNDRV_PCM_RATE_8000_96000
