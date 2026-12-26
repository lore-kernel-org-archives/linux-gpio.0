Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298450;
	b=XE68Yhux/mZz0+CxPEZRg0MBq1z1/+ugjrJSQI8ipeEXvAeVhoBT1+caWQvyhO8WMWLq
	 5DVNF++nTg0F+3ccVr/JAdrTEBbkm8fUF6G9n+OVr/ybE6Vavu7vVBFlCPQeStUag5n2Y
	 YMpQa5fYi/xLHSDvzzAbUHUGTBndjcwMjYAy6+Q8v7Q3Qyijgbd5mX1V6r+BLr2WwHGSb
	 4ffcM7pYMXPzqHbCda4KrsvXxkBStSwe/eBpPwbd8dY9nQ9GufPT2EgRJm8Zvali+zU4G
	 7Asfksv8NJxfY+PsqpZShKa9wrkDHmjC5wqi6plkzuzkTr/9Ob1nOzXETe3VOVQchJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
	b=N4HoAzX5xu/hmDTgPL+CuGGA5xc9MEKZ8zKT0Mq/JU8MXGk9kf+zuygdzWWzKaYyo5Z1
	 bfIbaIhB71N9pMXaXLX2NbypW1kE5azfsMF2gOIdPDPD4pz6m3u5e+ix7Ltf7A02ld9lX
	 NVCC7vjg/ofAkwBSCXmQBRJol59lJkd37okUBMcSEooIQ0Xbh3hbgc3k9PuvpCMECVaFs
	 p67i2w4B62Hh6ZbZ79aPPX2RqJ/b9FZDKcuCNfwV6x3EFF8emfW85O2SJrZ76YBAqJ5S4
	 7jLXf/pT0vmf6xveX9yLUoDrA1CzQLDFfAMCsJtPMccruQeML5VyyxL1W7EyPOsxY3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlaeJv9C;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A75606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 15:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A75606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlaeJv9C
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so38145175e9.0
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 07:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298448; x=1798903248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=xlaeJv9CqeEYetV5alYzXvWq69KL7waNrUX6sGQ+jnKlhSpDgt8lXwTghZboIkB+JT
         oy0/NbaMQ7w+PPFcywAeMjZMFNNhomlWV2MZVPVdn8pDvpLxOgzCZnV/owmzMJn7N8Fw
         yI3AWe0eqhVtwmf2p4WWats2uOECLKtpPSaQWCrd1t1AL35d38LRIadYkqXcjOYEH+zj
         NqcUVZQY1tfuuYCwUJGIZOp3j4eYiOev1TAhjWebJ1UOFi3ynjJ9Dd6d+LgD6C7jMfuZ
         7cl15WvLFO28vo+XyPKnygnU7k9foSr2bkehTiB5/OZ1K769JE5HYJ0uDmL3ghlDEOeU
         h5MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298448; x=1798903248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=jvBkXMPnltJiz2GCBwh+zBUVZQQZ3IL0LF8+nnlkhBxsgN26+dkic1XjPImWlUAOWs
         UOQ84H7/W1FZMDBtbEiOJuMsZxl9X0jfe04VB0KKvMxQc9sOh3HVbP1STyY1zW880+yz
         5fa46vlei4yA3H2bwhPiL9HvJsc8zi0eIu6dT/VeLZkRJ9ym6zfvDjHKW+ywLpdYgF/3
         BUKtvIcKNeGCNMJ9J6hfwVQmAZ264jDqQDmcQqWnPhKznWCdgjZt0XHIfot0hu0pe0kD
         Lrt1+VuIu4RQEmxIfAsY5ObWmCPJ7QiDy1aoR3ftWmxc4wIh3GjsOwbig8V9RGDNV+Gg
         PNvQ==
X-Forwarded-Encrypted: i=1; AL+hErFL1uZJBbKuPJhMnVaKfSjlJY+dak+dz8X5kVbLUquOwsDGwHtzBn0XCCQhd51gNlBPdrPLSXa0aM+m@vger.kernel.org
X-Gm-Message-State: AB4q+uFU8kDPU12Xxy1e8WN6ErOkDJFFjAYOxPcRyhL6W+vnoTDZeXYi
	nZWTLKBQH5fIh0ymuC/uYD9YH15EC8TCNj9BjAPIR3npJLlqEaVqjyQZ
X-Gm-Gg: AZFdTZclOKuqK9pf8ZrPJ+1x/JnUNnJ4i8zZl9NcPBOe8LYT2o4K+l2iTDiF6a2MmSE
	mdGO60nW5F4Ybt87TQKJfDXHWdkX8qe9Q0klCDlS7xDQ2WqVDsGvHjvrev6+8UPmQT6K+5toYzK
	q32vPJrKotJhETaeaJm02H9GuAaNNjHyBTZUZE0vbITh/SQ4QyoXjp5C9GLx1iP9vcdhH/uldzg
	BhWJrrS9WM3l1FTrD2ezE81UkIPX/Dhp4lZ75wW3KehzB9gtm1y9lHiUgHfOm968SLZ3dCxtmlr
	sY/TVa80gPvJgmSeaPgJad2kuOXP11z14TfkuPXbhCteMSndzp/IMS7VLQU2KLPBCAR4DlQbEr5
	4R4fbRm8kVByCPxqVlVGjC1FSb3slz755BYaAR6auDiTbiKGNvJMEH/H7jReAI2gfce0fu3jVuU
	HKzQv1tv3qp/Dk/LDL6SzePCoOb7JSuCYgOdncX2rl0w1liqAPrBCul0ycU2uoTGiFlTXu+1iol
	AgbmbFDzv8+34x+hbkERE3yfSfIgkeeLnG16Sp74QQsryNpZVzNcaGZRmtZavJgGSaXj35o7pjk
	bCqfLBbIcFlOj3FBbSLx5eXCt+3M1ciyy1p5U/bKhA3KB3IYXyToxZCpvpRuWOk0hJVWIj4pnW+
	eMhnVVc5VRLy2k16Brfo4FgP5ejOIluzROA==
X-Received: by 2002:a05:600c:4f4e:b0:4bd:c1f8:d00 with SMTP id 5b1f17b1804b1-4bdcf8bcae4mr241235365e9.26.1798298447823;
        Sat, 26 Dec 2026 07:20:47 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm583017355e9.7.2026.12.26.07.20.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:20:47 -0800 (PST)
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
Subject: [PATCH v16 06/11] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Sat, 26 Dec 2026 16:20:22 +0100
Message-ID: <20261226152027.1039334-7-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
References: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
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
