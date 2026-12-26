Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244050;
	b=t7pHXFy4x4NumIIEjEL/HvN3psq9n2Tmp/VM97XpnUraVrLmZpzgcZxTcqiBN2h7AU6U
	 L8hikr5p7Lu24TEo2TCqKxTgMpz/xUia66IVsIgYM+iuf05pQ5FDlMFuyTbwawOP55FWG
	 CRVF1dbWcCxDQAhbpWLm7RiTCWxU9Oe1GDjgsyj8tbPS24+UpN9okvySlrrZtMuqZcVUL
	 PQNfAO/qGGRdlGMJyIGR5GokSdbB518FbPaa+lGVB30xRmFepKr74DbSNPxKennDG5FeQ
	 Uu+PA0U0i4MmoBRxG+0WJTyBVFfFmdVHVjtO74a/7mr/HOaS/r6wab+cBoiICV0GpsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
	b=rBMSGpkm6c5miK+s8C5fGg+5v0vvEjsAYK1mku50+s6rm1YgF1szcGEauxVbNKmNnQ0S
	 OpUmKHFZdvjM7geowZIkEe8rXZpIJu32RGb39SEXIzD1xxPKCUjiSD9pghf+/HGWlV3Ca
	 mJEAodOKt7OSUdXFU56pouHxhIdJeeXH6XaZ2N9S8Pw0yc+mZM11NZ/x00InHJxMPkt8k
	 EvbAcAUfso8r5PGT9AlwvceRna1r/TsSdcJSBpXRtJ06ej58yQSKrKPoMSAbR+xbXMH6b
	 mxswyMdmMuQmd5vaUlfBi02aIgWlyRxl6tePyIp/oa9pzjg5GVMWdC38aaRcHP2U6RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mzrp/hvu";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C0E8606A31F
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 00:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C0E8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzrp/hvu
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4eff4679153so3052204f8f.2
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 16:14:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244049; x=1798848849; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
        b=mzrp/hvukwG9XYvGFHXjMWdf7fRe+i8RakFzRHSiLGGyJvNNQK7lq3425S9TaHEJYW
         EEM50Q5O6kpB1u7FCiU3Whc1Ipf3FLojDdqAImrnHLmsfQxaBOxODBzm/6RjZFRJiFaN
         40ZNDYY+jwSxGsDVGVxUBt1WQr6JTY1wJxLUW/cvDE1CsZp9LOaF+5sBzoZMzSvl4TBz
         R4rcrjEnlThdQWzPLJAZ5gdubAuYXPA2FKP+EGX8MNUUSui8i3aT3HV5Vxvoq+E3DNsA
         3KbrNblfua2hO1gFvc1s/BeNd2UcBKjFDTy/cjKSFncmNaD3mtZQtQMPsN50Jy+GcLI1
         +DLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244049; x=1798848849;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
        b=KbSF3MR+kfhKsiHHNjfxr/ATKMifnBkZ77gqGFDVQmqsW8jbg/HKycje/eyGEWnyY1
         MgZEO35OAh0AfVhJZDXoXHOfnv+VTziYdbAPhLQlcJ7JZwglaeqRuXoBcBnPaFBNllOF
         0dP/5yGfAalROvhJhPhnPNNq58iq56EduJglYlt7A9eNNYUrmpZUrQdaWhDmqRbmE4a8
         wUZzSLkj7AbNlOhFfC8wtU6w45p3iilIA9d3SHH1+THwQlOi0vG3r6hmno4e39VlcdxI
         8oMJ2Tb4eUDD1EqByR7eHkKps3egTid26qkStw0nGsi4u2ZUg5SgES3zlQj9J3zABeH0
         DJvQ==
X-Forwarded-Encrypted: i=1; AL+hErFh2YEdasp+uXNcFIiuP3OEPG+pCSgxhUCay2Yaf4jqF4yTqrixnOmuZqSueDydTEq161luf19Wling@vger.kernel.org
X-Gm-Message-State: AB4q+uHdwAPw1Lt/RBrSpA0QoosAeN6laKNy99kFwtMSSxV86L4LjQMl
	K0FKGv5EGWALgYj9tzuKv5v4vSUmGe+iDvFZcsu1gVEX4af9jckTTDFS
X-Gm-Gg: AZFdTZdZoGhKRxpTa0mJVHsW6rX15A61ZxFP8uNxChkOYCrp09Tr4GRWZYtcG3d8kjR
	rjhz7mBgTCw5Uuroy0S/jXnEhuqhZH2fOWEbTP3xv8TfZ3rYS7tN+jW3hxl83zHq52fZzbzphy3
	apoyNhzTh3BgUiZwWpA4NOgk2dQ298n+zXIOVxGf/yvp5pBaDfKUdKtg1rB0wDd+IBAjd12Cnmb
	luLtb33yWqg4Jv/D8Rpfs9KwZLzW5YPNzaZIf/VWW+4XrZwzhyqdct2QfNnthJWOCIKXFK3Bhg7
	J+F7Iqb8HcgZYxDkFk/ysTPWjTWx+HV8BcGHovMa2pItoJK4zbJLzoe6wSCKa9u4XUBxJPPNbMC
	ike5uCh/TkaAVrhRJAtnaobVMx454ANEcu3Ee0nvtuo6P5vHAky2Tdj1w+TVRrl5s9/PJIcvYCl
	j0YRdmb/YbgtV4p7Sd6YbaD/CYUrporPhEDP3XUYER0zKhwEPtZnLPAhDMY1HDxmgHp6pZ9iRtG
	nIcuIKLs5WqQpjDsUsM/FpRdkfsJCOV6C75HSS/FOidfZk485mrMb0TQwk2wODefBj0Uk8gdgJF
	U4XNvkWHBnY+XkRnjvsJduTgZp9AV8+yt8dGnzjj38AxYMTwLROt9R3ENU+3WfKYHX7nbgyGINW
	eLlo+LyZpPZSTwsx0LmIDyoY5+szkWQL6VnQ=
X-Received: by 2002:a05:6000:2285:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4effe8c38e0mr20285555f8f.11.1798244048645;
        Fri, 25 Dec 2026 16:14:08 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:d183:fc11:6285:4ac7:4685])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm41887584f8f.58.2026.12.25.16.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:14:07 -0800 (PST)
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
Subject: [PATCH v13 06/10] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Sat, 26 Dec 2026 01:13:37 +0100
Message-ID: <20261226001341.211005-7-mauriziocasciano7@gmail.com>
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
