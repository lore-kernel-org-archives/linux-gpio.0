Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798156315;
	b=jp/7WnjkP8xjjdkBH9vZJl3utVekqDRBO089RDsqZ8htfKP07It1wh0QFeAsPOLzerSQ
	 SdzE23YAXrf6YAWSpHCcX+AibXvjLpYXaSe8lZFyvp7E87sJFudXkjwIFdVS0bcuvYKnd
	 NYQqDlHIg1Hh4H9sHcFvSqkldyGtZGdVRf7yydbs8OqsTzzAVjBvGC4siTqORlIb90YjC
	 XhVCLxPmpVVSLdOtZIg76bRfMfcAvT5Laq6a3GpNSPIumrxggAoxo6HH0pIIt94upyyPU
	 Gg2nO4mrMPCqd0sg0uBsFh7RQ+RHWzNsnnEdFq5FAeJJ3tUbbmeyfaL0lzqpt0kT1dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sRWjgP6Qjwew8FrCR8pKS1sd5bVDz/R/1ieg2b2Nklc=;
	b=v9rw9t/tJxiXduYgANqoAH2xSSY37UCtQm3T2Iw+aSXCKhgozHhg7x/TcT/S/0baV9y/
	 qBmJivME0+saKyKVnQRDF/8tfKUQDDMcQsECmRAycR7Y8IjiRriTUrdTAx9SCJ72EZr0I
	 Fj56umRZdu2hqdxiXfz275stT9cL54TpynG/H6nzP3OoAzhsxkb6OlWjUXNRiN/8hekKx
	 ke100j47KdoXow/1KRVX9aiLgosXo/ahzm8q3opmKJhjd0GT++Gf0s0pROBaRXUvORpZm
	 KJ0N/3RBdzSJR8IXC3Oz1kg4Ii2cwesQskw3x6zSVvWUQRj1lswWe/RjNa4UTRVQcXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DoTD2yJg;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B2F606A31F
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 23:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B2F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DoTD2yJg
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so2495159f8f.3
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 15:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798156314; x=1798761114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sRWjgP6Qjwew8FrCR8pKS1sd5bVDz/R/1ieg2b2Nklc=;
        b=DoTD2yJgA9fVXtAd9pZoM23n0xFGVX77TMeu0PlUU5aLxV1sb+9uJ5SW5qWrkKMoal
         LmbWcOt804t7AcUw8xaLC5cayW58FEMxzPdfGs66LUL4qvgfj//w1W8e0sXgG2fI2q61
         YdcPF3JQFa/QyLa/Xps1+EBYeZz6i0izP3440qXg49AnkGjffjV58/YG94S6HzTYY5+d
         WtCTy3W9WkQJhnK+XnYAARz/OV33/YK01giOJlkQb4Gpb8lydT7cclojRPlIHJ9cqOeh
         dp9G7ieiqftae5GleZgJW4/5ju1NxJ5UGCoxVcxjEyICwdg5DgL6QLZ2TV4R+2feZQXS
         Gikw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798156314; x=1798761114;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sRWjgP6Qjwew8FrCR8pKS1sd5bVDz/R/1ieg2b2Nklc=;
        b=xvroUwsN1Z7tb6g1fKo2xF4xmkZHCAd3iyhHWueGR9a9LFtqPCE0XwsYdRs7TAsoiU
         P5F8f23DEvI3Glbs0JTe7bxH4rYHGSIsGwNhpPoJ4MGg5jn/Mxt3dtfMpdgMwSHeWbw8
         m6wAiAkaFokI1rzNLLtHCvWk/5otHeedptbCApvFo+IsIe4vGa7s/y3r9pbn/qIJWnbX
         uR7DL+QN936JhP/NxDWXhaHtpTWhtdytEJb+nyJ9hF6qlX/kNuBadLb74PyWCmXjUgJL
         ZuG4NLl/Ai7nhlgfuWtMslVH49vVkJxThS0imrrTG+vayBU0pTTlKV+VeIsFzgXUNXRT
         NWhA==
X-Forwarded-Encrypted: i=1; AL+hErF2rQIcgnoivoT3GaSI1IOqVRzJ4Uljt4UQwxPK8z/ZAL7yu6IX3AKxWbzXGgSzV5Ucd+h3d2ue8kLd@vger.kernel.org
X-Gm-Message-State: AB4q+uFjxUvKhEkAMaCbq3zOliLXryAg5RwoLpVZyR53m3XAvbPl8KuE
	AfFr3pBBQe3WN6bR+5Ca1rRM54UJFqzd1Bh2Rg4q0V1AJg8uOxeSPBLe
X-Gm-Gg: AZFdTZfKWyKc8Ku+PgofQFTqUYzrUF1PpwaCj2M6wWr9Y5VheAbpLhm49aDnFlo8K1R
	pYKWJFe3gS/UzFZWM3zoch8Hl+cIZDo7ksnYGozfVw6hSTxUk/MgIoCNkWBgRG6Uj0vsDCF9cCx
	aFVtOMF/NB2d+VdfmQlxeCdReEbnrcs8+kfby2jIXl3UjF+PQKYiCW81itUBH32MiX9EsZj/n7K
	os/vFQjaoDT6L4rxniA7aiw646g0PRACH/Voj1biYDZu2x4rgUpEB9G8yge8uphuAcC9Bo3C79h
	vr3O6IZRQsZAfxt3yzU6nL6mlcn5XHo3e/8rHem8mJufptfqydWnoV/mg7LZy8vGcowTfKSnkcb
	VoCM+50hFQzawG3qOSno0WosH1/+R+KgBw0M1+6tEUXQ7eoHLd2efcmYa3IUwBshBG0yDddB2/F
	sfsh44ZLJf1waSssR/Lf1j1wn1TltMw8b0lH3pG+oiG3krMZgJbRAH6MbC17uE3G18AVQPYKaTY
	V0MLtY5ypfbXerhoxWn1b5tlD9OmGidlLQhJrZAjTVWIdgLP9mPtFFoYb8Rwa1fAp5YHWVRsesD
	/ideIospD6njbi7IBYylw/EAooX6c7oRr6GjqPlYImk4kJVh2H/459pcXwMcNrV0ShooYYxk4Zg
	Fx+F4v+ec6fyyr7/Zmnyi0WoqeTJJwTNY+JI=
X-Received: by 2002:a05:6000:2507:b0:4f1:580e:44dc with SMTP id ffacd0b85a97d-4f1580e47a1mr840572f8f.41.1798156313796;
        Thu, 24 Dec 2026 15:51:53 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm18208705f8f.10.2026.12.24.15.51.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:51:53 -0800 (PST)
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
Subject: [PATCH v6 06/10] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Fri, 25 Dec 2026 00:51:26 +0100
Message-ID: <20261224235131.607267-7-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
References: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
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
