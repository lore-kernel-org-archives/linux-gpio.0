Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305457;
	b=UnTGYUeQ2x1HgdEteeosSnbu+qWtZdgd7WZnlPPDS02NTJ2ElG4EJz30jK5+w0uHvp3C
	 zOAoq7X+oZBDEpjLUfzLnIo8ED6XJmdI2NDZcZFhAp22gzNdDDCZDMO/VjdlgcOPMf5YD
	 qLoE+iXjS/9c5/27dZa8q/Iwvo9rpJI6frLBwzGpLqC+0r0mLZIuF4MCnNg3FwNEOv06i
	 mrOMqRIU4qA417l17541LRXqnOlzn7Q0ayxGrDDF1wGIaoZdIyr3VOrhF3o8+PWEYFvos
	 C3d1JnX9iJzpMhf2XoZgZJ2yuB5lkbl8RZ1v2N8NmtzTaqj/uma4T82HYdPmiBbtRcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
	b=MPpk9ZgnwGjU6QHpHdshm1hB3sYK15CEzz5zjwd1nZGR2Ry3U0yM0T+6gil//UNdaZW4
	 hQxCDQwHK+Je+SzHSiAjAzDxOgdl0w/1d5qUeMXCBOFQPgm0sFZwLUAAvTunXO7qXIFSN
	 myVUNjzXSKv5z2QeCDquWFzh0ZAbJdrIACompVs6W0zNxuXe3sChGClRb7WBC3bQURySp
	 sMZI+SIIasf1xvxmKyZgCHrBIGhIuxijYFx86CzeLsoOFIIbWsFRAjwdPaq7QbSHLE4+f
	 gEckSIDfZzLoy8gMcg7rdWJovh+O+DONBN4tbbAeMOOEW9oO//ThZ/iMbRAy2YIdC+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpqEupES;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65070606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 17:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65070606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpqEupES
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so37903825e9.1
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 09:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305456; x=1798910256; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=vpqEupESkpAsyBqngkVhEUFv1SjD7XikQKApPPBYeNexs1UwxfZSjrZl9lyNZ1WgOF
         o8XAFvjW5F+dLsd3o5ftLLNF6GAgcC/mCxYb77GjeF9k1pS75MN2otxQ4BwpsGQBC7Fj
         5AuzNLFmPh8Pa7Rlyl/qfgdlgusYR7EjyD8DOrVXGs7XkBl/08YmGRfYbkBIa4tIpGPL
         JhufePp5l0RJOIuxObUQgx1GyCd3voCc5SLzsG68hBLlph12R5SzXFSGA3tdxbn5uDES
         oMtasl3QylJbB10819fPgUtgMiW7/9OtXhSpY+Lb36gUDonXsIpaqLmpesTpF2GVpMtd
         Au0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305456; x=1798910256;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=x5OwL4cjL1ZQGV7ddQuLr8IJzjbp0v77x5P9+WvxgPfAsOJLJj4ddd548nbJEtxGYQ
         itLgt7pEjqpE7TIIcOdA8xecF4cj3a1tlLUsTmEOYxpzjf9g3mlRbOtzwiatRloG1EyG
         qmi8HkaIyeibrzJPp3rGQsk5sgcUsO7kJhAQURZGuhn83o3UuGZHEAUbIc91V3dHDK+P
         /9l6TuT/4phrot2OxQ4IdsAMijL9y1E9XV192Sj2PInKJV+BxVGydFAmXLTMQ1nMNGIw
         D94VbYA6XGY/GENBzguH4wBtOkFlN/JN2L1OBlYAKZOJE3okg2e7d31Jr9qFXaDI3wrM
         CWLg==
X-Forwarded-Encrypted: i=1; AL+hErH70o+E016ktWzhm6wCPEkjEzAzSFjJ7B4W2wNCEKOsKpgr2VC7e0S/lSUg/jYwNn+2z81cac/5xvxN@vger.kernel.org
X-Gm-Message-State: AB4q+uHNe5wDXlmy/rNzoaon3NggbEBdUxVYrVlke808aP8YnZrupIgl
	hUHh+WjSt2n89SYDvIN7viPEmjql24NWG7L4a4T7+hSZCJBgFTFoJIhy
X-Gm-Gg: AZFdTZdVPhIz9TBH3Kr1ZBYZRG3HH5oc/arYfhtbUzRy9FwymXvkyiVnPLaNicrKkvZ
	D4u+hn8f7EJSd8pCQHtPUpBp9hcUF8oHFVRZLiE3mQ+9ricHy73ofNF1beNFi0c9609jlk3kk4G
	GDP6Ki9lsqByrxgRTDk4CsgPqvya3Y8sYCnC0cdkiRLkz3/jHtc/3I0tmVLa8QmTteO5JMcCGzI
	OU9qJgU3cotB0nhO+yF+K6IJCNYfaLv2G6V7xXy0CuxkXhTZv/ZHZXHTpZI/t075hRSnIxpa1XW
	NEaCiUyuEahf48vsjFVijcCDfgsTUG6o+UOQNJjOUdYkRtU4E630IWj9sbf7K0gaY0ttJFnj59a
	zWl1lz1Zym0Zt4LeANI/4qcUUwQwgoZrI8xs8CS0Z9JYfuTBvKCvX8VQawla6SihICvW0DikRuO
	tTZEZ0X/QerRL85yTsUdXwSUZ+C8M0wF0rg++scSGxFOVZkyiCfKsep9ljeFzeFrc6it3uJTSSg
	DUGioAv481/+HrmGwWpR0vtNMQRzXPRpKoNQB6BhCZ1CJUlauxy2xtbT76av9K9kfDRrlvZ/bU1
	RGlOMGNJ8jdUj91ekfoX0AdOjR7rnqnNZqdameTpKukp0q6B3J9J/g2mVodne9puy5YFDksIV91
	BiNitJtEv0bYCSEzz8wwbwGMNF0XmxeWBiw==
X-Received: by 2002:a05:600c:348c:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bdcf8aaeb5mr261650295e9.12.1798305455761;
        Sat, 26 Dec 2026 09:17:35 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm403242095e9.1.2026.12.26.09.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:17:35 -0800 (PST)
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
Subject: [PATCH v17 06/11] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Sat, 26 Dec 2026 18:17:12 +0100
Message-ID: <20261226171717.1271512-7-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226171717.1271512-1-mauriziocasciano7@gmail.com>
References: <20261226171717.1271512-1-mauriziocasciano7@gmail.com>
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
