Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313592;
	b=gTWnhkO8AQRKAwcbEMhjAj/JLg7Pc5xWeM55/MKka26jtFDBCyZKGQH5kdfWRk0X7e/8
	 zWZQ78LpWz0HFM8l9SUtVjDg3mRJ1JD63/i4KIAKW/0p4M55CeHiRLXepydAD3iMjzRmo
	 Q1bPQxMMVDd1twz1BsrW8Aga6L0Q6wMXinEgjO56fqf5oOmZE+fgjsutqkuDYsImnb0HD
	 m7Nn7N/2N6Yue7dgCC4gldMSKYcS8YvDjsfwTpeEaXKkn51BGOw5riwtR3BKAr8YNYMGR
	 wzqjLP0OJdDfVTPbOWh273h05S177LM1zvjzJof62+JYvD8v9Xwuii70SCbB0xxU0xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
	b=0rCL7TUnenC9TBHe9nQ8qJkib8CkHhnvAC90qRtH7+kmqxYL2VWdqW0wdZe8/gxyNmrd
	 4EFuAaiKpZFW4WAGnAH9FSuocnVo+wrdh36Z1uimLnGlab5h0z18IissPRDKQJpNei0bE
	 E5UDA1wABl+PfGwYkUuncsfCyQs67X6BfoTzXJlk3Qsdl5J2ztXvioGstvGz05ef8soLu
	 bGCKz2O68uFvFgV/lvIaGJRCqfPYrbLrC8+IN4G/2Z0QretntVjH0ODHflPB/w0QVn/dg
	 qYPLoW8ZNK9fgRiFYTZceUjLUI/Ew1rSQxnGDAFtviEhDuuGSS+ngcXkBuOQqX9oYmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x5RmNYrm;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B234606A323
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 19:33:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B234606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x5RmNYrm
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f14dee8137so1350313f8f.0
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 11:33:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798313590; x=1798918390; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=x5RmNYrmEsATGZ17req2HDv7T0VwASzPjkpC91iROfzUDdNnxJndmTDdIoUqNpfhHP
         91fHleJYqTcd+uvCN4hmdffBejnrNAe3CamN0BQJNQSf3z3ymWWBuLaNKHqPXSaIHnJp
         l1lw4XfZYXoM9yj6n9G5hVvCCv10C33fqa8vaHgTDFlQCLgEuoLHPX9cxGhMPjW+kI3f
         yksb7Wl9dCeY2/uXGE+fdbaSCe1j1ohugcA6D5d5qCPRjNVv0bBbjy/N1gcOLbcqc6mc
         c5ZnFg5bIDEUlQa7P19JxsHNiElH6j68ZGp03JdMWq6/UuGhboG2QKGhPwmSB1AI2Br0
         9gCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313590; x=1798918390;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=PlxGW0tSUsnoRq68bRSeHPxWAuERoXov5edGfE4g1MDFLIckouAAOkKhAvk/06lbO2
         moO6q+XOnzAzt/SCaPgc/JPq+SbCP2Wy/2ClEdujedQCcXAMYyrEdfIKRAWgCwV35kkn
         03RpohkWrcDlsLZE6fu+BYl/7nxG2yipzrRjyCrv6mGL7z9yKNxKo9DhF9DazvkYbfT0
         jT2zemZ9vceEp5dchxR3dAlfyi/EZ/RN8kWb+ELNHz0YQm2doCFNwFOTic23p1P+tjFM
         HXZ4QSP3gQ5xrIeocBzq/iQ+Aa+P4lwIs7oJJYgW0kQfNjmblmx3vHjjutjby6OKvzx3
         QTCQ==
X-Forwarded-Encrypted: i=1; AL+hErHl61ymfk2HrgXtgXhejs+KVA9yIqhK9B12FOAny0VwcCOw7tj69XooHFXM5u0rPVng6nz96FJsIG6V@vger.kernel.org
X-Gm-Message-State: AB4q+uF7xObrIRrcKRjDsVAWAvBBkcv5WFkuPJLcZ/56kotzSRP9nDJS
	ftXHFpFICioOG8PpG2du+8jMyd/G2xJbAXwnDkxaX93XrEe+rG+DQ1M7
X-Gm-Gg: AZFdTZeNfdKgE8Lmc+fjQNE1tzAU6W+N3lQCfSRRp3modaSFC0mN6UzErGfRqgSo2QO
	NgGt4Lawf28il0E2xuj8XjKgbmVdX0fkb/BLRhzoPCczm11FInHMMmSfJv9iZvirllwvdWgeQwN
	3EzLLs8hHrN7dxYXtaLSNeZO7y/EVLTU0rdDDSvdDb0jquDVJE8vXKqDCt3r2A+Yiur6tpTlmH6
	MmGL1ACnpENXHZPRZnpHpPj44uYRJZoxmRxFf59MdOdweaxcJgKS2cpZofLqfuNkYyp4zO9i/S7
	uM9tqIKkZ545hlSYUxHC1gguedAERQi5HD4SAhKKkzG6d4GUxwqtWKJcI06oqorDxcZ2Gb1GPBw
	pukWBKuDIe/lZL/Kd5ZgKtXhCfBmFRFBXWBy32a9Nr9Apo3RMQjGsmNHt22K/vuBNIei8kKPUJ8
	j17CxIfAmpqmFPKC4RgMIRzND09WjLOtFFRRdrGFMOS/zzhhbHPxPRYuGMZDg2gWIaNhWmOYf9N
	dG3P5nEsw4GOAlZ7+HvRXBXNLI3FmN891NhnIERlxieHJ1kbxut2dt74mI7iVqdogJ+DdCivpIm
	BbvmGfgvAsj2SpwjlyuAZKVMlyk9/HwhjQWoQ417Mf/xx4CFSs7Bx1jTrgcg60j07JBVkLMqsdi
	d5y5Bnc0ynLq/tkJCpciLFIHv2RMc7iQVHqo=
X-Received: by 2002:a05:6000:2381:b0:4ef:9d48:1176 with SMTP id ffacd0b85a97d-4effb7b54dcmr23747322f8f.1.1798313590451;
        Sat, 26 Dec 2026 11:33:10 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm23235207f8f.29.2026.12.26.11.33.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:33:09 -0800 (PST)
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
Subject: [PATCH v18 06/11] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Sat, 26 Dec 2026 20:31:19 +0100
Message-ID: <20261226193124.1454905-7-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226193124.1454905-1-mauriziocasciano7@gmail.com>
References: <20261226193124.1454905-1-mauriziocasciano7@gmail.com>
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
