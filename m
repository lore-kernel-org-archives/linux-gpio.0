Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798238251;
	b=cbiSR4VJl5qpjSzXnQ8GmCsP/NJD6CiSD7qixCmd39zwnWUOHJfzPLb46bfCiH1QXN6c
	 ISSqz41rSvjVYb3u6xqqVSnFTt+okBUGetI1xDi0GlO3uXlXCfjFEqpD8S/+LA4OAGWY7
	 0me2jVgWmRn8+XPNzQVdjHiSDPKrHMosS/uX/Gxn694mN9xGBqn9KMvYMc9CbUMcrUm5T
	 DMQUYok1zYqMQqPkmOPI5Jp8c1r5J4Klfm7bJQ3oEEVZp60otHe88ysD9Ky5COJTZXi1C
	 tQsgn+RFZsh/nBJrBl7+fd2zxXoOb8d3BrvDf69K49fKhHsbWK9F1cEG5EEJ0QNdp+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798238251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
	b=fKiYjbGUsuurTuN/UegittE5zoZyZkIaFfcC1vqJnvQ3+7FjmLk1FVE5UP3UlJiOZD4u
	 hTp2pEXiZVqWAvKfe2m/I9DCrQQ9sQCgc3qs3wvwKABT5TQQWAY7PhI4nHlCN9ZLFD/Ik
	 OOYAV65TV6Zoy1YZ0/avspbGQ3bH4gdXNal0sD0H3rQFqzJehbUqfM4QeDvYFM2DQxSTa
	 0qWs6mhxHl1SQ7YJIpzfhEhj00AsVT8eaReCp0Ahdu37NuoPmeESJwYt0biIh3lFUqioO
	 bHY9CJT5qAffaJKg7f/dEJVqu7Zd5u+WUFuljLJ9XDqf5sEboJMyoNaewuwn18j5fHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gG6aD61b;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89996606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 22:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89996606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gG6aD61b
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so26394065e9.0
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 14:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798238249; x=1798843049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
        b=gG6aD61bSzynGEDOzrc+oiF4MHaZSh8q2LzoWPoDibVFb9yjrjpgqR1jU3xdPbrkfV
         5OJLedV5HqLSLKdjFwmmYPgIOXoWryVZprZ8XN+F8KwkX9hOVnpm/UFVL0E/DyhVRzIW
         zUM75aDKrzSa7YwzJzSOetRt05caZ7iXgtXcqLcbuYTq68fC8UbVqvL485NQDOc4Phc1
         obPFxP65w3QwrKv+banigvehKs1htzxrVoDCSvJfzu92lClWbNEf5vZoiEGLd3J6EACp
         +uis4rcS9cMLitTUlLD7KOJQVkbDTu1q7WNSGuiprGsiVgtgNM1v5Yk2q427HlgUwtLR
         DJMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798238249; x=1798843049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
        b=JjO4eLFERPx7jogKfX5541sRY8CdKrNiGJnYDMCHkQRAoJMUskdaxtUnzgalxHsoaI
         nmgCrIeLk/bCxLofWWEDBxO1pTeWcAaa/eMlXVcTHf/e+EESoAqcWahdm3JN+E3G6qVq
         vKgt8F4hSkJT3ZIaJRtmF59Bzapy7IgMQd11RkK0LmvkhgECUqlCPFOMTnAzB3psRnpy
         8X2ftrLOXJndNUdQiV6QXKf9QmsOVZiRTN0Stb9q26YmzGZ4OpaXTXQB+x8R6oOFEdWg
         DOWSGw94M7LqqDtDtZ3AFFqjF1HIFZJbDoBk6mTQYEcDJigv6zRWVJKy/8XKh9oRUDDT
         PR+w==
X-Forwarded-Encrypted: i=1; AL+hErHbcNzhbz0p9hcNqmLFuaGj/yWL43nkPO79W0kyjp9Gp/SIk/gPLzT0XH8Bk4fQc7Ab5A5IGPtAN1fZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGqXIH9F7m4syGWld1ljOOhVz/DHRebcHRYIEOAbUOAs2ahrISL
	7csVInXFmejeApwQ0mHvDXHaEK4MjEVNF9Q91idJIsY/US3jNd0Guir7
X-Gm-Gg: AZFdTZeg/S7OMm3LAx1qKqEMGnRLUi/H+ghdw9JoNfWBToxiTm8rFsQkyP/BW23vBRB
	qqNlokFHCh4PEvtAh0C7O5u0+o119Ski9Pre0r7zBv830Ve9/hWZ1b8eQ0aIfjIJL73friDKwJw
	mueKWCYftWNOs1RYwTEnAsiID/Ls6Yc6WlGww9CXe4MzSW3/1+ObobWP6zKBD5nw4UMtOpHhd2V
	gx2YPTgvwoC9q8yqyGnUq+xHPrhn7ikLaYChwCTgQTdI2wx7lbK5YzZQgdYHCJO92ARwkws2Fav
	8NfCDTUMOsSTXaBrY1ltk28yOQ65KlotxPVBDxS8MFVyapb9wghY/OKbYOPUVK4PxKMVZg66r09
	v4BH31yU8xxTg8KL/sJIcHLhxb/OsINZTRzz7odJyrEf5bGW1Op8shRWp3/qxdrnDvzpWJ4A4tB
	UBWGsmVqPEr5ScZx1oUan7NNlyDhUH7Yh+P9dK1LmaWx76h/fH+HCVj8rKPuTBd0vKZQGOaBAQ7
	32Hf5/IUfF5RZvz+yVq8YcJlUt8Hlpu/AY39D6HfJAMb+RY+HmLp0osUiTGmPAzFCm5q0Ssyvac
	jwEVwpnmspndSE2Ld9ENW7c0SnxgUTihPNpwb28KoLgHeG2Nk5nXAxn2+RxP8AJ5VdMJ1wwWHld
	xwBXS7SjIUmgidNcAiMTEx/lhIhDdg6L0WLw=
X-Received: by 2002:a05:600c:3e0b:b0:4bd:ca55:7194 with SMTP id 5b1f17b1804b1-4bdcf8e81ecmr214365265e9.33.1798238248961;
        Fri, 25 Dec 2026 14:37:28 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:746f:d947:3656:4878:f22a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm433222285e9.12.2026.12.25.14.37.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 14:37:28 -0800 (PST)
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
Subject: [PATCH v12 06/10] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Fri, 25 Dec 2026 23:37:03 +0100
Message-ID: <20261225223707.128843-7-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225223707.128843-1-mauriziocasciano7@gmail.com>
References: <20261225223707.128843-1-mauriziocasciano7@gmail.com>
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
