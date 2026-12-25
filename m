Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166830;
	b=2fjOM6YjDcdjvLWcPEo1Xdw75voeg7BfZ8+z8pCPI+SuJmRzWFBTBSw7pX7YhOO1ABIg
	 +gkWnlEZHFxMhoZja6CzsZxlujjP7NGtl0wGW0nqo+V5S2X/26jeQJHF3Ysmdvc6dtNx6
	 pp+yjzT4yK3LKpfikD5t65CHngdeQ5WKY7Vn5tPaebDBffIvBaNYHCWMlGxM+CT7uj/hv
	 HiaWcjpyWlLZXlQ2+0OIkZbYN3ggdXjMyhffLEK9g04SCJgbwB2YXLwNUVze2SG1XPrsV
	 Ol+zuk61edYt/5oSKUP4ntbonNRDjwTfKt69GGxFHwvBTBs1aOaxztZcUjMouPxcyag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
	b=O9eAtppPapfRZIaWYnKl3zhR8uYjXuDo0JUAcPsPpiYvp69VkdWVyPMhsA36abLo4LUb
	 WW4eKw84t7wQvvbp13pz9k4mlqbjx8NqAwAj+rNqPsCNGKv4JWIkMa1QdkFjdo3OiHMEL
	 q4fT8OIGQnU6i0dhXe0wkqaYsBaPuMi/v1ha0xfaBR8af2UZfNiqxJTnIE+6HXH3SHOvn
	 p6T7evDpijgNhy2VNEP46QMLGi1PhX8y9RoJZE97xLnD3EBpVLin6tT7tBXUXTLEV7suk
	 hdlKby09zZPT0UBd+0oHT0lVpMYYy0gCsyOMLjBrPe/3oUEVPyMl8GBtc/rsCttFHXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slE+FodU;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99245606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 02:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99245606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slE+FodU
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso2364391f8f.0
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 18:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166828; x=1798771628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
        b=slE+FodUbvkVlCyRKsx5I2Hy5GkzL1kv6sWElnxNu8y50Pp3FHwq3RGJMMWJ1CvJ9I
         P+wNzNg2mFOtVRuyt9NpEAHQD34dcibU/NHgWW1VPV89qCMHuAqx8ncoxbIA0cGWKNo+
         row8jHEq2TH+o3VGLpYZvgo3cAobqN5zL+bKGJ7f/CxDfvpbUg2aB30sU5iXxiQciWVz
         Fjd/H0ovMXvtmTVPIaG3Dd2geYysnSyh9/mZ7LEEL17ezDQpzYQREpwh6fP66/F55SOd
         RFZNu6+68WV2iZ3NJDzxiDizx8oZORcZy7YIMvg/3t3pPBg6V761lHih1weDtePHKCkd
         hDGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166828; x=1798771628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
        b=HtfLeZj9xbWH7/xli5Wsr8/rZOxZXo0+BvykYgUSZu06BthdXUocnI3NTycE7cCaLQ
         bC7qNkrMkLW0oV4f8W61BrU1PJDWMgEKTAmV24UIUVo8Et6xs4YGIQVs3VwFcXX/9SdL
         lGlMICpJ4y1JPh28U9CXSGwx7wi2/RLogpQY5ajGd0SRmp+Vv1vNT6JLCL6VFtQNw6u1
         Fs4zaDeYCWcYE1VgAfYFV4qMmRZyUYWfY9j9QcNAJTkXrTIHFRQjBN7YceU1Zj4Ocq7p
         sUYXAdzuy0yg+kz3rVf/G2zXgxmnVVVEmQsCimuqqvTWbbSMdjZYorPfNhcFjvPBoMTe
         UPRQ==
X-Forwarded-Encrypted: i=1; AL+hErEL4d6WwaQgSWe0MB25ccpamgTcf3BR3ppzZEOXKpFNnGgJYgAu1CEBiQmobgAbhjvvtzK0kBI0VKoJ@vger.kernel.org
X-Gm-Message-State: AB4q+uGtcLGHCQWhLbz9zgWZQ5JW51Y5rPacg9JgQI5aZUbJvfDMKRJW
	gF4NxSrHnFQSKFb3VJe7jCer2WrNCfnzKWVNPLkOjFtpmQpJArkur1YP
X-Gm-Gg: AZFdTZc1oZK24EDVmtIVvkiB4zz+L79qvTKWmzDBs78pRxjsqEpktKwcK3AV1ttMe+Y
	b00ZTPjSU8DJ4AXLFwRNkU1cOjncJhQdrEw7UCU8W+FaFQLsj5wTFu1i98otASAn8BkDyRVEZB4
	mzfSgvG9AjKkNeAtxePcSt5J/ONq4Rtr1UTLSz9iaAjuvwwBVCHdZs2pggwbPSFeZ3cKOzMjbhy
	SaxLsrzuT2esSJq/u7loqez4ilXOmASj7+B1IZjYKwpp6NEEmSjy4oxnmTzHjcMo7cDgHtH0dqM
	ljdAEJJuhli/BANJt1mR+lRC+EHeM0BtigscbeHh7sJH14ZYIEjMu5iELSirLmWhkXyBsh2xZ6F
	xKBiji8qCRUgNnpW3Sq14PY2ile2uSUIenju6GXRPc7QYGWvnuy2o5haKloPnzU5vpH/Q6Gv+vW
	Op4T27lLqdjmOs9c4gjG2GsVhlRWXQ5jLw4L3KBzWcn1clgrk+ObPaTn6OQY7dxcSBRw1nyNO7b
	BP2LyLM6IXWtbbh0sv0Z/WWmP2SWOOauD9BIk6q/i1aCGIbj9+nRUuiXam4hIn27pQKmv3oULRG
	fmuuXdIq/8GxtKcDt4F+Rlcs3dTh1UOp30T36+W4+k6jdJq9BFA+eVx724JiuFON3S7TmBFQnf3
	gQzpMjggWy1QmoFFvTyyueCSXndn4CiJl/X5y
X-Received: by 2002:a05:6000:220a:b0:4ef:9836:2790 with SMTP id ffacd0b85a97d-4f00deef10amr19173419f8f.35.1798166828023;
        Thu, 24 Dec 2026 18:47:08 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm41488697f8f.56.2026.12.24.18.47.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:47:07 -0800 (PST)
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
Subject: [PATCH v8 06/10] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Fri, 25 Dec 2026 03:46:37 +0100
Message-ID: <20261225024641.786815-7-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225024641.786815-1-mauriziocasciano7@gmail.com>
References: <20261225024641.786815-1-mauriziocasciano7@gmail.com>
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
