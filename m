Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798223872;
	b=h7xrcjTZSayndyb29YAynGN2piCpMHJT5C0vc7aB9imekiBeLF+4pc9Yl33lfelkoKFB
	 Q0L/myKFvBVzNtvRCSf5770zw+Cqc1SrGcwc/I8G1wbfODeRnbJ5sQHLhoyenHjUEs1gF
	 0B1NWe+XgqTTBgPbmHgbbDS3l7KI5OW8JgY6KMi6vRNAqG5DJHL6If+jaWRgzTINDps6D
	 qMAm0QQC/22CkPDRa/fPBdmVtZJaM+muaCsS4Jrk9UbKc80C2OqpDL1bHwgJ5KAh9RkMU
	 wDP52Wizgqc/OScjhWD5UfzEPL4UMtKTJeALwyvoLwTV8da4VGeo3k2rgX2TPem4BVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798223872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
	b=bEDAl0kHC0oa9HtoumN4N0LIWKwlSF8F72ZTxuQJZS9ACe0Nge2AAgJ3bxGYnJ+ePaHp
	 07pVa4vnMpYCsBGaLeTDemPdZKRi3a+3VgJRjUrbwHbx/xq53dIWtGMAWqhAc9SdtR60x
	 h/Cl+PXF7CJ3IPgVHiXXqIKdpIfFHj1hPJdnc+Qmax9xclwZdlL5LlS+UOJQcyOstEPVI
	 UmYI/VWelHCNkjTkPF2XjKOPIUv1mYzjtPnp3HL/piyS+SIIU7LmsR5czkMYD51W5stHV
	 /5HKFm6hlYC1Ki2C3c6w4ouTl1mU+LCL0kA/OboZpgHczJcOy8WnhSPZBbPYkCzwbjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fdHeQZzk;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D54CC606A322
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 18:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D54CC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fdHeQZzk
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eff4679153so2934909f8f.2
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 10:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798223870; x=1798828670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
        b=fdHeQZzkgxqginUfm8d20M9rlyFN9dRhrk3mrdPXcdglZeXVGK1+gG3U0RyG6PlKQD
         cdWhY6Nr4vZvlThzYt2EPiuiFa9XBOsQmQLGraRBgmljeVyIvT2+NXDxO5NB8mYPbmUS
         jCyVM+oKCsjd/5azS7fpcRSjY151hD1h6fE1INGrnpdcYUQnwNJbajgGBpKti8xZdtH+
         6b6Dwf/qu7AhR/A2UGFcTE24RoOqZ8Azw0gtghVl4kbpFCSao1o2EkwDP/ke+Cu0nzSa
         adyLZ2//+uy+qkavzqOFV0iLTa44p5s0fpIe+UOqoj69IFY4MDCrNCdXOIcgDqlOGKdb
         g5FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798223870; x=1798828670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
        b=m4QVU/Lpg3ympI6wJg634ZjyenyV9YP+6KKPPC3HFXKenLUoMI/atQFxTXj3o/uvle
         NGF7Tuvw00OswqhQ2Lvqri2+vc72/0D5ntdUqZol1JeG+t3DXxVO64GisRj1E4CxY012
         yYCo1V5XQoQbSadiGt43jf/dCj7ERtsOXlIWpNYC+MBCpT7v82ITpb7FtScDEjPNfng+
         xQTxK9fG5Lc3iqqgpgp0w0awuIzZ4SjHCnB3Ktoco/PBJGTvPv+DlpTq3UWV0Rvxq2hN
         V3+HPFKufJOL9AzQAvoEcSYj2pRDzrTboTJ6GtpSF77WxgCkb63tiQg3cgs9MqSuq9B0
         FPIQ==
X-Forwarded-Encrypted: i=1; AL+hErFuzofcxG8fTZT933bDzFf0eKQRBCpyLE4WPHjHEXUgIxacSvvmvjPLKZnhHq39jVAwyLMieLIw36r0@vger.kernel.org
X-Gm-Message-State: AB4q+uGrBA0T9DCFsOCxSPdGWqDiuWSpF+mP2jFuLn6GATsCNQzJ2N2Y
	6x3CDk57XwILOanClIVZTkbTRUYYJqtpbelO9xLkkKuo2pH8vuKbGd7G
X-Gm-Gg: AZFdTZem5tGZRPv0BEPb2nFvpA1tqSSfilYqfOFK3wdZEFAL1hsWKeITnpkSOPFSYIi
	eu4drodfPTbuUBFP3jiKosaE7C0TBCfkguF+QV6Y1GTaCUnwND6YeqcyQzLWukwPg+dIqj/cg8h
	5BWCK6MP3iMkJKfGqfAsEE+vX0lh6mXgdyax/jO0KM4reNDqGdXVu1laXXWaDgf+RT+do6O8md6
	T82716mgGN+2hwXLJK3GCTPMy+pHhzPsZjIg4fCGTGhO6wSKtzJr55UgnyIvADDrE0lObYyFX8h
	acYGMzzZtbNGfd//5M7ekl2fwg0ooQppoe8P49RN0gfnTImubfog8HF1Bcn9N5E0OJMG8qGzleM
	88QlqQ/jJI3fzunkkRYALPwbhd66Ea1f7lkqJNtiPzmQZBW+UCPLZrRjBdvt77JbU3gQN0S8oxx
	npgoXv6LGT+h8brG7Egyd7E9BMZuvBe8sPIYfrn1DUHykK7DJhFtn4D+cUf2cMusQjjTnPO4tkn
	Tig/C/QreNf50XGT5HwpAW4YM3zayZBYIhbDx15vVoPe4Ui49DSWzcD+YkuxY0aoyh0KO0ITiVe
	22jT90GfMpGPyXEnln8MQl3bjrxlKEgxcHfhtvTlxD0b4Dl+EpcwmMz24EMpumQnfXrrxB9MPa4
	qPEpp8g/mfpii7pIY+mH7sIZB7RN+8RXq37k=
X-Received: by 2002:a05:6000:24c4:b0:4f1:4ee7:4309 with SMTP id ffacd0b85a97d-4f14ee74342mr10048071f8f.3.1798223870077;
        Fri, 25 Dec 2026 10:37:50 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:fc8e:8753:f467:f494:bc6d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm13119646f8f.2.2026.12.25.10.37.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:37:49 -0800 (PST)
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
Subject: [PATCH v10 06/10] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Fri, 25 Dec 2026 19:37:24 +0100
Message-ID: <20261225183728.805928-7-mauriziocasciano7@gmail.com>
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
