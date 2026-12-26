Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322077;
	b=kMk7R0d7HqhLYlucih4ZP0CRODPZ9EKi5Z7Sjjp+RB/XiHDwAwV3VSDMlZZVd9S6qyc9
	 Z3pNB1etmoomoBIA1hXQTx5HYJRGoFuRDEdntsyju+oklsVbEHGmXLgZ6e3xUoLn6CRF0
	 xe4IB+alz/5tn3CgxUD069SWNvAWBwvqne31fWuat+hfgJPFt5oebHdgfpejfZzm9jIC/
	 SCZAOPrx+QCLPOsOcPcFRw1K2lfPpxMDwv7rIpyxIrfmFm9xdBHOVfb19iGLmFs/oOeaE
	 c3vpwtBkwcL513+ovTGSID7Aho54izGA0QrIANs4xWD/nQ23DMIhM47kx1Ko3beWyuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
	b=M+GwjgMFs/2OqAid5mbTIOGkKKPMKWew5IO3GodtCM2+WikEDpxFiMlamMKr5wdcGs9G
	 zM8UU/dHwLOlVZTzWhoNva0CeuZ20nPpDI776N8LRqUAtGEfX35sJE4jWNShrAPut8fDF
	 w4OJF1z2x++J8ntGFUMcad+kQjFWOLVGkVD1NkEFvD2PfSz/sBKGf6H8rNx5IzThMjub6
	 GxyM55BGmVkrT/Saw8FMQh5wJe8JsfSTuoyaJRybGeMFRkbriJSeAnw6s/7IC0lFUibev
	 7n88kONMVejsk1z6DgTLoJ6uBZILWKBEwaqS6tKh25Z3XMvRQk7IhxTl7hQxT8lOWFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbTXRdrO;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF91606A31F
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 21:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FF91606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbTXRdrO
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so30733645e9.0
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 13:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798322075; x=1798926875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=MbTXRdrODt5fjo76btNLlwJdGrVgaEOLNvkW2EO+xaNImLaQCsGLqwdFl3ki8yJwJ2
         mYLRGeuNPqQY63ywTJUyinINsie7cY5GpJZ0NmuTe7KZ6ofCpyhiMIi9BxrL0QzW+Cxw
         m+2dzbaRjV1vpgwklggll1RH46y1w5Nqz+tBCx0J9/k4bz8lWAUqoyxCKP0szvgFkypF
         yz1FRlAisEM1Lj7E2jXvBf1qs6hyi/KrzCLGVAlNmGfou06p4kUWQtOyZCr86j0Sdyf0
         zB2nPFGKo/ZzhHYxrkHcVwm0kbHUu0sm6Cc27X5KIF9b1OEY6XfBb0hBBsntYCfKAVgo
         cc8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798322075; x=1798926875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=uIZbqWbfERZxyScLUwwsnPfFoYno9buU+OSxxrEi00vSHOXvbTzaUTKaEqdPFhxx/k
         YYxmUiarlwz2xNRmM8txrgac0m7dapasvFO+zynGUwh1Dua8TJ8RvO5sJdT7RYl90ylc
         NrG7OB7TmO4HhJFeweLQzy/DQiygb998meJggHx697y/iMK4ggpDlvKtu8pZXj/M9Rt4
         pI2Zx54HNjoI2gACBYnDjdrNO5JEuWlBuH/AoFRDqIbdPcwLhZmzHWSCYV2ztHvA46H6
         FOj7EbzZ/JyHzjW/0vxG7TUs+A+8yrnVRO1nSyUPbNJgzMKF1UWcuJwwAJXjcFuArvsA
         CgSw==
X-Forwarded-Encrypted: i=1; AL+hErGlskGWte1Gi9Oid0LllbFTEKXvfkcT4iXqPEAyM1vONf9IqFGj4tgyuUINsyv/ZQHvGaE4VVkwMJUi@vger.kernel.org
X-Gm-Message-State: AB4q+uGE1cJp6HqBTpeleMjMolzV4UOKNaE54FGv8nfV5NvGgZoivKy+
	0O4x7r7FlI2XaPk74vBnFgJXkBDyQK1UUAb+rM1Eu8WxrtZDDyBubrwW
X-Gm-Gg: AZFdTZdNdsD0FoKvR64FGIX3rngQlvPRPyLUQrp9RRL3eDNicLKecyPV9JyH+pxFLYu
	xaTcQa5CfnLFKOIektzhVdWIrr3T+4CXqKxEoij9aFn4OcI6gfjKiw2s1Qi/El7roQ9iiuu5Xpd
	7eFNdTB5pbhTGu5ZKsl3SulzuNwxzZK809zLi5wIBynVkBY51p2ueCJ6yc5jVso/Bg+oMPR9+DF
	uA/YOZWtdMNFaWr84pDQmHLlO2bcIGjz6P2upUvbVUnWbZ2bK4kJNrJemdhk5Bbcmxu8A0w2rxx
	mneRE9LLiiFpxvkupbTsYiTXs1rGF2ThmrCIOfwqKFGuW35FA3Qy/+a1k5MO/00/eHMVKpBywzh
	jE1acvqyJJh32ywGGk71msZCt0xIDi0PQ33lIFYBf9XAPYP97Mnnx2Tn2NWW6WTIFI+lg67yq+c
	1g7lPtXdkGzG6cmrtWGEnDyRvc+NTOtassZ14UuCppVKhPyIrJMVABeIr/eUPnoqfv5AxytqT+1
	zRw0lEsnZEGHQwKmJJ0e2bnboe3WOrX3Tzqnr0BiSMMPbVEozzIbxTnHVhPBH8WhQYmly0mbBqY
	ieNgB4cR+BBCe6arANKuO9DgBTi2zU2jHt2nkmnQtrvAXDQVOYHTovt6pr5NnqBtL91JkbVmSRQ
	yOJbVflE/IlU/CS0VML5HbbB+TRFOL3lWkyc=
X-Received: by 2002:a05:600c:4c29:b0:4bd:5d98:ad68 with SMTP id 5b1f17b1804b1-4bdccf5d1e3mr200046465e9.14.1798322074618;
        Sat, 26 Dec 2026 13:54:34 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm46787370f8f.21.2026.12.26.13.54.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:54:34 -0800 (PST)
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
Subject: [PATCH v20 07/12] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Sat, 26 Dec 2026 22:53:59 +0100
Message-ID: <20261226215405.1641970-8-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
References: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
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
