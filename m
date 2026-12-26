Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798318182;
	b=us+vx+0eMp/vE8MLxlSCvFWOUrwD9XwEieyfUNLgmvF2NMZazMs9zhhsjqOrGUKSRCNo
	 i5HHhvEw51V86cYmZ2IsMQZAxcohAjxTZNmc7Z/m9bhPXx5DIyXl6tGyqNfjTFgzNUOEl
	 rd9/nYF6jVPOLVKilqI32sa/q8fB2lE5Zis18gK8TgALEaShllYzJlhIqiJigSq6lbVvl
	 8LtvZLuHjRIqh63l8eVJtZX+pmAiPlKkdpgPw0Ti5UCQjJmwfL1X7Eq8tBcKiRan80mmK
	 rJm4RKmiODHjK1YLp873g/W06lC4GDH8jRSl7RroQtPkrkWePlIpnoHwWw+rtL+5+mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
	b=x/MU8wIaACAeqWyQxT7UJ++L90T9loiRPJRL/7VpcaTOmfudvM3G1q/bB/DEm5aJ0ODQ
	 cPuMwTVGIPY/NaOxbmC49Mt992tiQ+LYZWAfchUqQgZ1B392/TKsKXUF/b9Dr6cbtUmcC
	 DCx7y7cbfHtyyHOapz5ImZ5HWsoKYvOv5F1hxqjqFPZCXHb5nCqQNW+NKxoklGbO4UnV1
	 +kUMRwIjsIpZsTxGa/SskHERy/kHNuJrFNB7xomogYWJzQfi4qjLlZPnfrNz/IikURvpJ
	 ANG9ZZUxP6ngipE3kTu7pM+8aPDCZIPf8NHMZjPp2CL5SErPZrEFQvxViY/NXWWGFmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h3DiFXib;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DAF606A31F
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 20:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35DAF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h3DiFXib
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso39241825e9.0
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 12:49:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798318181; x=1798922981; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=h3DiFXibuaxWnB+khI9J8ro/uyfwTGePLo/IAX9/+loByMNb7j7Hfz4oDM6UKv5y8W
         Xvmn3p8/ygeCO5ba7nV1tfjUXv8w1ZG94T89K9HLo/WVgRpHJP+IK+rRcKMYM/F6OpTn
         pGzRLqCmtAPogCahBEtmht8WYIA26wWvSHRpxlYnNsYuDQaiE0tnkTAgLsAeHUQVPC6v
         Pu7lH2W8Jn4OVdhCBphGFdiF6XSWb6+cwy4v5N9Wi4vwRnoQbuZqUaucoDVqlVNfKVb8
         AHz+ymtzdmPDGgR9SBQzVnvt1wIlIo6jS94y1lWHkUWfete7EqU+i2EtFHTXrdMNb2iD
         B22g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798318181; x=1798922981;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=hB8V43IdZZ3cDhZeIBP6hChFldDhs+vaEKLs7q2F4lm74MjjTC1hvP3Z3jAsHPJYoI
         Q8vHJwXZs6iIbq2Hd8GpeiCcslNR7qwYXLUJyfc9nAAyAQqRS3Q7PIneh5oU9vzFptzA
         el79q3b8ueYvCOZH97kKjJJoF1r/nd5EQjaCZRyqBL2FTalKVat6uB8Y8ihDUzcoR3LS
         aWjFHCNNa/tMVqC8ZONLrl3RZziHQw6mS/XEK0T35SbwqKBe3WES8VIEWwyLjBOTVkJN
         6sxsh+Wsh1iySdm9Oc1mrOkgrEB9f12N0x2roeNyxUY42xsT8ksuP1DHYNwgAtp/NHq4
         cARw==
X-Forwarded-Encrypted: i=1; AL+hErGpcLyjs+kTAuhRGrOp/b88RWD6zTmLkka7gD9gBtPF6FC+DrE3RqBfYEfMTiAnoqIKa5uMQZ4md1WI@vger.kernel.org
X-Gm-Message-State: AB4q+uGju8gZxepsC2NI1JJSbXY2FtytBmTKEqZgDx5KPZwn5MLtbnMw
	yHmEHYw9THh/pSzkJ5hKsTBpdZgjnG9ACUCHb0KXr32wodgFl1Lyc0YC
X-Gm-Gg: AZFdTZeuAjEFLce6nSONp9HJd7vh7NFzuwdL17aOq5p7VIyH7CsmFI5kwP353aQHvoC
	fVE9yq2fO5Ofzgta+ni3l8/R1AjhebGlfbCrIXN+euHMmoW+tc/nzU0hqVrP0NGpv3gyAMKfKoc
	6IQEfi4d2QsUzeJ+8/LKoY9dve17/biGnss379w5YLJUT/VUKEL4qQ2oEHEK77VhlzCW2NWaae0
	25EdpTleXpBj+IRcbbNv60sO/ZbSTbW/VGzYo35iYttogvxdGeFoOYT1CC7V0RACaSYZZqDOQ9b
	wQQAfSe2I5vQbrdVhARCl9fWXU1uldWn2avXvn4YZ+/hS1m2xD+Ta5taQ3DOXOpM6nGTaK0ZUc9
	ScNWpCP0X8OQ0Qaipu6LFJ6MwCD4mQEBKRH9ii4Lz1QDnup+QA3OJQqwH4YgZiVedulooLMVZqs
	aAnPBUeGq2aTsaXdMINl6skdglFE4fh9zjm6yVMSF2w/hfgfHlR4Yu0KTZfTvRyvDPv/OxDC9me
	dHnY97ZbTQbGoz4RopFkdAL4xY9cDoSvvKd/WG9Yye1/7PflHdaGoz4rUue7I5TSHMR7mpZ9H6h
	P1HEpViH8KyDkQX7z6P3DpACy1iI8bzCLBHCit0zEgx23nbOsTPFWK/40LzJ+wrQPYUO4b1fmk0
	QY6aEEdRXSTBurYKveLVLSa3op9eteZHG9nU=
X-Received: by 2002:a05:600d:8:b0:4bd:b2e4:9892 with SMTP id 5b1f17b1804b1-4bdcf85ea62mr201405545e9.2.1798318180595;
        Sat, 26 Dec 2026 12:49:40 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm34200606f8f.47.2026.12.26.12.49.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:49:40 -0800 (PST)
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
Subject: [PATCH v19 07/12] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Sat, 26 Dec 2026 21:49:09 +0100
Message-ID: <20261226204914.1546866-8-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226204914.1546866-1-mauriziocasciano7@gmail.com>
References: <20261226204914.1546866-1-mauriziocasciano7@gmail.com>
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
