Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207568;
	b=ga0Og86mV10bPqEd4BZrldxDJQpxS+8TQaUNZbO9IvTeiHoLCkyQJ30vccU8MTl/mDtt
	 AzM8bg86KJ1FSjq+GlmJS8dabCKEhrUUVkaUwWZ4fmLQLZqsmL/2UYTtM63BFWM1dqXWH
	 IwI4NslQZbOLsTHerpjvSMN2mV4bKdzucB8XbiqrBrvOIVfTsQwA5zU5ul8qUYLQg/M4G
	 q4mxuezyQR0BKuPq96lOD378l1Z5biLqfntZT0QcKRwT6ZmuUhGP1PeY0JL0GlUh+00Bm
	 W33kdTrZuj8q9I6EA1wYyad6+L20sszw58/wm2eEY4Bb3+UzF5F1YX4SpZz8X7/g0Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
	b=OM+Z5NlY6tuRXbLZZQCPMmv91dYaWNKLm0NwUIkhmv/oZmtwBKyTaHhbBKfyj63X9ySg
	 g3RDGib1m+OQtF3cFk94RzcmHaquvQsIuSYt9rEnLiVjjlJ0ZGSoHeK0qstiD/c0Titta
	 NE/K6xriaWvKT4xLvxaDZV66wq7p2GWSM+idt85yPXbSrO2EJNXcb+vosWhD96lECSsGR
	 LV1ZOQtZ+nlZnDXbGj9LIfJkiYnKcE1QCVXY2QIk7vDcnS7Ho8zSLIG0mfpD9dKHxRDax
	 +798rpWRuyaMQzLMEtqruhy1QCr+TuG/fXj/RT81sEdNu4xoho0ZcVqZ/iuodoTV/sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wWIR67Ih;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E93606A321
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 14:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47E93606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wWIR67Ih
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so2215460f8f.1
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 06:06:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798207567; x=1798812367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
        b=wWIR67IhiVwGCv3PF686WSaBce+YY279OsQpjaSwO2N9gGS3LzXoOcEp1wwwiD+Atw
         OcLv/IlawTz6x8t0g9W9TcIxt0XMVLnIYdOdJdh+L17euCuNBTrTW9t1vq5C0EO7lXff
         6a7UMk69Khx2dptopvGe+k+GYPEZW40Z3ubb9vzpqsez3xXK9iaLxcyTninG8oAkkj7z
         co5hHTQGgwwJgOy/4r9KijEaV4bk7YeiOY5OHSrZ2ULeNJhhH2WZl0xYQiyJZfHSp9lF
         k9SSupsb5KwtOyTCUuMRlvZMNkXjjlcdzdw9h/G9fwF7GMsEImILU4BZt8WBe2V9IaUL
         AuFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798207567; x=1798812367;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FA/n7WdYGXOZ/L1xt7KYsRQ5OO82t3ZTj+Xhpjq+J4I=;
        b=ezjnt78HrelMX7ChkRv9nBy0cncE4wXCGSpIvxL8/66SghCcwW3LQJJDuTj37K1/f4
         wp/GrsYs/SxdbrZ0JDMBTXI49jG4IydqO+zG6Cm1hMndBxZYsPxMbWcOIZ4xGgcIEUrm
         nh9b8a2oBj7efhV1Wlzq/NhNPKmG1Ze04seeb5G1u8gbH8D5rxigW21QelTL+066b3Kl
         yBgkPFID8i+c8NnV+prRatmqOCU3g0/uTSO+USJw8/xYeM5KBXRk0fCOrxyjQeg1qNxL
         65Gigv+XqZMFcrrBn9wc7YaaN7wBpYqeR5p5pEItAW4ITxrh4Lr/HbVZMgoo01Xr71bb
         j6Cw==
X-Forwarded-Encrypted: i=1; AL+hErFvMgnfJRtoBK5qlaD46Ht1Pqh93vvoaCwcR9xQn7uwO4Kde97VPJGdleDhNibzQGW/WN3uyQnes8ie@vger.kernel.org
X-Gm-Message-State: AB4q+uGPtXud95HiL0l7u2BA67z31oLzs5cFB7ORBKwFvBMT2dOljq6j
	PMpcJT1HKk6sjtoz5qo9BTdzSzJItEFgpEbohemrm6C8l/JBOZpDL1EP
X-Gm-Gg: AZFdTZdrgpD3O0iUDVdxSPRmX3iqNuTEwQvZ63qQ7RtiJ4t6qOfBDdg/UHeU5D5fACR
	7lqt9jrRKSgCRhqNjUGe+P8+PSEd8KDqD2ssReu8KseMFOER3iJZrZu8NDgAhevtf+si9VCFZt7
	SRJXnze2PzZZwLtlQ8cxJBH3GaA2gWrNbHnJ9UnKX/QHmWaBUOEM1a6gAtTAwJ9OaNk6sSxu6fX
	XRHp48vq3I80BGY7aQY5uB/A1gP/67Ko+K8mVyWWAWmgftSPRG2zEk9unaXuxY+t5/1cWW/AW7O
	NgTV+slx9Df7aPJ03cOy9f43U15MjvQPaY05Tq5/OCTP4KVfj4UzI1sh7MagaHhtN40r/FnFULG
	IP/J85K35GpQ/IVPM0/qHwTatUnk0lYWF4i4J60GqDURd6z3fuRYuAafv2Ff9p/eIPg7NoQ5Stq
	JCE1f+qu8viXG6/fJvtj8ouE3m9XkA1M9iiKhDM8Bxy+qSc/hQ03dYkLmvUaCdlI8/aWHl3LkKc
	nbxWsPzI4O2xu1+cj3rSZU+flIHBxZZzQH1VWfSgeOwU52K56PQFbxTMvi00gfrg5Sgdbzhfpux
	Ia65/f9RNvpfo49Q7leRo9A9fm69dn04R4t0nAbDwOKgidf5EM9B87P3qnVkiw3o5VG32NfR35z
	1U2ZTQAj4yW8wfWQMpXQVFh2hYcfUENpWRRuh+aLANMFVerz6nv/0
X-Received: by 2002:a05:6000:240e:b0:4ef:da21:c102 with SMTP id ffacd0b85a97d-4effbcc6eabmr18558776f8f.22.1798207566691;
        Fri, 25 Dec 2026 06:06:06 -0800 (PST)
Received: from 1Z10 ([151.57.166.249])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm20778736f8f.18.2026.12.25.06.06.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:06:06 -0800 (PST)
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
Subject: [PATCH v9 06/10] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Fri, 25 Dec 2026 15:05:41 +0100
Message-ID: <20261225140546.445667-7-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
References: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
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
