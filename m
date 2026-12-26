Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294647;
	b=J13JOgW8D/HtzoHq1RGSgayFeVnffqhuyqFOd4xLSlqsJHy0Oy2Bpufw3ve1pIhsK5LE
	 PnwcwAdu+oLdjLOjQgbCa+T748GDL2CgrEUX3j2ouC8cAsfFDdrBLiVlsx0wUaoFUi9mm
	 Is40EE4EuvgkwiT5XoKJW7VazckyWbYTXfVIr/9cvGrI/DfDZdMWxHbM0oaevXz5059cZ
	 EOetwETgdxtq1lDLZAwV12lHOwQLSyxNGeojSqBb9+avR7bLC/RCrAVrBNsv7NeHm8EAG
	 5Hhu65204h8O+DIAS6ZkK6Y3yPNguP8MhDRk0aiEXYdXw1i6jIQYp19vf2E3qagLzBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
	b=PTnz1oNDrQCjPnszg4/gkZpJgsU0oXuDHAe0MByq79Oc/hYuJVynEvVSLZH1LRoA5MZX
	 Y784Sxa8RWW4/Op3Kw/MPCgAUDiBS1ceyTiNntUqoWz5QACv6zbj5Oc+OIoEc01cVvKcV
	 HlP4ddf0rSt1HlWUAeqwR5z8kSZBlmDXnSv8YviEobkUz3DhAs6rqM+OEHQXw4xjAtKPJ
	 otVLl7SSBc6T3Qli1B/jQsVWfy4YPaOsWGBSI+8mRdYycB4Ghs3ZQDK4BtnpS8fzR/rQR
	 5Zz6ODexFUauMPnRxXNp+THr7wRmJS2X1z2wSrRieWcjiDNScqtt/2CWDnhpLM1TTtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5W8xjq+;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9F9606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 14:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F9F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5W8xjq+
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso1761851f8f.1
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 06:17:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798294646; x=1798899446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=H5W8xjq+6jF8+ISqFE+UoiidP+expJ/SxysnUM9SK/dFBhRssDXk5V4TZ3AT1AkSBE
         W7dRuyB45IAVzwfTbvsZTM+ogr2cHsdpL+wbvPp5ylwaZz6FXE94nnhU0OgLGamAUjoU
         TrIbGiwAEHbqnuQmt7B/iX9VoLG6Onq6eTEC75tYGQrn5t4GhahzxvVKXuGCC+hgNfvq
         KGXoOji1H4yjYXR+aSgu3MK+JKSjNoj2i7aiIx+f+Ptyqdk4ys6GQOK1rdKB8Gkl7q8q
         PnbyuPGcLY8ItUy/PU0TJmz59kZ2kCjz9w8G3oCANHa9aVUESAguRIAxPqjM5LajgP2m
         LclA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294646; x=1798899446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=k2UHrf9loJbeEfthHzsbBhKeeaiDxK+a9hrsVVwramx2Hj1jUAP5dDrkO+DJf3KbsK
         zAX5uGC539p7vgIpr2lxW7aOpHTyAFhZMCTcIPkUhmeZ60qchll3GJjvdwvEqbIeOJs8
         u5/gQcWt/dK4/MMV4ncscQ+k4RsqStYUhgU3/mk+y4j4YpeGSyw3qP5As/u7w4QCqeFG
         IECSmDvOI3Y4Z95t6vHgQLt5nnfdNUQbTuioUwUQ0bV05ltv06BwFzt4pz4gg1XyEy8A
         rwSW24yC/xO+ruonAi1ayDMAqEQqpUHnMVY/T4wHEUC4bfHXRAKsw7IMohq5g3rSNBPw
         tTbA==
X-Forwarded-Encrypted: i=1; AL+hErE58JwU8PQT6LjrbK+hlFBu1sEGqlap33WY2/H0g5/O6cFMefmwLxhc2B7ICrk9AIatW79ZvVi8K85a@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ5bZmGjhXfS7Mkh424V4c9Wu7j0j4XtYVRljkx1Lz0lH2gAJg
	QnulCTZnh+lzfwZ7WsFbLAgD40A3IlBEwm0AuKVe5NHRCqvVpfY8K1T9
X-Gm-Gg: AZFdTZcFhOVvzRf3HAEGoSCOUbgMlOrguPgXr/dmjZsPQMSetnEdzB0yT5lm4RvbWUV
	xoTw9Zb6u3QU/h319LmqyFbRY4HVS6OONBiWRNetaOB4Kdoda7dzlGWWNXZE/VOKqUWK/rTX5C8
	UqUUWuUjVpYE5LVRLk7kGZz/IBbT7eFkli8HzS25J+EPEr3G12kb9BDYmZKkmeitQ0zO3VOgGKm
	hCknAiy0CIykdSeE8uLeKY+AMpQwPSTpkF92QTb8RWYe6d/OQzrQ1AHZlDPB22PFBnLBH8UFMFU
	4s2fAuKWhRa0gZJS2YlyvNRCzEC7uPjb6w/qMFKmxE+vhchX02ALbxe7698RJnSbuDtL2ohZnhK
	Fro3RXGEJ028hQKGRuAVPbKQrTZDYrT6bjGEshVPLZbGBOv2FqxPi2YqfGD1VcftByVouaB+64F
	jQjff3/Cui1lcP6C8m47oJUCdSpIRxyKipszTR2rMx+E6XHjMqQAZzm2MjN+8Lin3xX5bwpEgg2
	HUCtxVkxsviRQ3ZKdm8XBDqyxBoIWzdmzSsemKfS4f2T2zDQ2Q3f0yxqS5r492B3VszR/HUDdIy
	xDQSo5TNXfxzDMoy+ZCw8budmv2MFnLO8yNQkzGLDwbGgqnaYZxah86CvBQVx17V4HthVLLA3X7
	t83I1rluNlXueAdJsl113Syht13GNOPfmzg==
X-Received: by 2002:a05:6000:4283:b0:4ef:dfb5:d641 with SMTP id ffacd0b85a97d-4effb79715emr22600448f8f.4.1798294645750;
        Sat, 26 Dec 2026 06:17:25 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:bb0:fa3f:683c:dd55:aa6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm23003123f8f.35.2026.12.26.06.17.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:17:25 -0800 (PST)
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
Subject: [PATCH v15 06/11] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Sat, 26 Dec 2026 15:16:59 +0100
Message-ID: <20261226141704.961205-7-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226141704.961205-1-mauriziocasciano7@gmail.com>
References: <20261226141704.961205-1-mauriziocasciano7@gmail.com>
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
index 847d2f4c23a8203ea0e717a29226e01ebfce2cc1..4f13f401f506e2c501af708f7f0d6d6986f4d5b9 100644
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
