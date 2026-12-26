Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286712;
	b=3J6n+a7ywG7A4EhhelJNjazqs9oKbuwWzoZ7lP305GIUojA2WmboiTBw8gd5+VmIX+VN
	 em0r3xayC/YTf92HKdJEyzsUn4aXRRnPuFommOzSHPSMM6e7xmFwWpqNrBM4FKxCT2CWY
	 qQUapPEWKortWtF97SMVwVFM5vdBS2sdziH6XCdLgA+wUokns6q9vLHzCWHXzs3YKtEju
	 Dq72T+uu87lAw5ZzRL35in57KbWy348PK2y1HaMIzGCp6733U9sT7Owdhp4qrTKGfZs+H
	 hy3INYFwtFm6HEg/6rcsLFaHmYGmq4Nh2tB0BjuhnazodJVaOGqc0gr0VKW2kl5USdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
	b=cuTiKflnUWE/e+zk7Jb9eJygJdMWRSpZmu8fcoFojeuFUO/QGFsBbIFj22wfBff52RXt
	 dG4EmKW/4ulufz4aezB3tgk/SW2u+v8Wyt/Xozz3C8xsGFEOAmMsMJNefA6oHodPGO1wx
	 OhKeSD1rsMVJkZSfOhbknWce9A1ko4NfSqRZptpdZXRzUU3iD+i2UOH5t1W/E6ZYf1nrn
	 2sTm53d9dwWa7nX2Bj2nnl5zWtzWcdQLSKbUwKxmMiXpntQlr4nI55zjBkRuhM4vyWCAL
	 H5AlRMdrMskBpEZa8H+r+PMA15k+j491dZdh2ZW/Kbfnw08fxMhC04viQkeTwfqB3hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PlZUp5uz;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8623D606A31F
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 12:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8623D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PlZUp5uz
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso28216095e9.0
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 04:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798286711; x=1798891511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=PlZUp5uz6baaNq+770Rmzj9sclI1lUa5KodprL1gHiNljdFgfi2ZBx1kj0qqVykyye
         cLKVNSI/kXPpGByzJAzJAsAEZB2hl0yJ/FCbiYgQBAtJIYy1j71XKUnf0GIZfILcwbuw
         gew+wB0tQAliC6U9BvWOSbPMZ+o3e8Te6uAQnqQFCd9ey5P4cwztDskdZIjwD1Zmn39f
         y4vjzZfMwinPW5GPKTJLU8PUw3IPs7ei9JIYqUjlRU7vr7R8r+ymrasecpQJWVQSC5gu
         getNrztI+Tv+0tpsSBIzkuwYR6wogH//7gprBq1l122FHW3waXc7/wmhsivVXlR7+DMB
         7XcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798286711; x=1798891511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=hwNjbVAPwu3uGctMJnXrYHWMT+FHv807+cnmw9Vp4GCXILqKwsFDKpwKNp+rwN4aUk
         6FDCzdTqioczIfvUsdrHW7lBAL7LwKZkQlrMyxcIUPfHi2DdSUUqsxvcL0gTlfBavY9O
         MEx99Ij8f4qXuoVsoXoWHj9yu7ID18gc9UCfOARaCezsGLfK0hZmANwZZOFT1wxbbR6Y
         nBqpsfODKdOt6xRsPVZSU6t+kVX4lFjXQwoceEFA7qZBhf5d5ktT816x8YnPfUktdw3i
         MEvT8OpYKfFHxDchnq15wSPwRlffoKB+/FrV/WxJ2TV4ARzJH5cWFjk/VXON+tstm5Gd
         kZNg==
X-Forwarded-Encrypted: i=1; AL+hErEI8RmAhY1JOVdQBi4Uk5tLqFPCcvy0atg7seidml/VQfd8BpZPaJJuttB8lLftFg5mG1nd+rwvScCs@vger.kernel.org
X-Gm-Message-State: AB4q+uEdUFxgCKi/Sof1lPvu8BfETLMJjedZ8q+FSThcaDdnpzZlPnHV
	03QwjRnZLhaNTyzb+jpD1vCmvHbZeY9n7P7FI79gm6odBrpmil/ElafC
X-Gm-Gg: AZFdTZfQXtcWeEgyfZChgoRzgzNJ1078nQzHh6BSCfiBrUBlQ6iKLcm43knro2eoGux
	E7ZJ8/gS/Oftg2GuAC8OVU3Q+0KXG/wU/iuDwiq9cKcMiKhC0sbwSydpAksp+pmzaCZwCY8DQzT
	ZFs+OpdxidW1UOkLsjAwDBTyq6YEZ3fiYHjwpu8wD1lYBFpD7fW8CCzp0HXdu6C+Pu00M1hJcB7
	+hjxFmjusKgycYHBMwas3v+PiNNHmxa72dey6EvRdspqD4i3Bd3JmRKyTYAVHRrRjrbh2Z9r2MI
	P7stdq5H+ojoUGKhZ4V7Qy2Hlny7/wqryZE40ZhQceauxuplm6c4HPM83MI87hHvbBvyfwfJOt2
	lZ89RYcumUHxaNz3Bwscf3/NU5XcPDys/liajLI6WcnBdrfqbcJAUzQQbwr6+KA8rRkpGAVuoWB
	GxNBZituei4ILh+YBr7hSgwQ67t08EetlXA6Sy9HdrfED3GQzvzwgLwsnLv6uYbuN2ZaWzf8V+e
	YfOUPDB0grZTpmMg2o+/+qWjnNo5kw+BkJ8GMp61m2hHQkHgElSE/LseKPlJUpAHVy/OfBGsuYM
	cTupQy73Occ4JS5LSYl3LNr19elTRUxoowWvBjqpTYmC31GHsEL7DSh7ASlEpkJOCGdo2ngv2XE
	L/mHfR9HidrliiRlsqKhgj72n1QVCSKF2fg==
X-Received: by 2002:a05:600c:a00e:b0:4bd:98d7:bc3e with SMTP id 5b1f17b1804b1-4bdcf8b222bmr262906835e9.24.1798286710830;
        Sat, 26 Dec 2026 04:05:10 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:bb0:fa3f:683c:dd55:aa6f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm235401805e9.4.2026.12.26.04.05.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 04:05:10 -0800 (PST)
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
Subject: [PATCH v14 06/11] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Sat, 26 Dec 2026 13:04:05 +0100
Message-ID: <20261226120410.773986-7-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226120410.773986-1-mauriziocasciano7@gmail.com>
References: <20261226120410.773986-1-mauriziocasciano7@gmail.com>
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
