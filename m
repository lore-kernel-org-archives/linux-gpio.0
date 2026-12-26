Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322091;
	b=oPV1ZDAP2//PowH7rjdkkPlCLLgmVHmDSSDd7a5H4qkvZ9pOu6rGYU8FaZo0H5i4Id7i
	 4aTSfxKTmgVn3RinyafsUeWZnU6GH186l4eQL1g/UT0XkXoldOWgn04P14tC1XDl2hEjk
	 Lek3TxyR4Aprga/iLwNATV0//47waX98N1h3JNFTZTxVAdVYzD/chjhW20IbW+kLw32JE
	 vJuBY34G+EmHuPWe1B9atIfoKZZzWz1BMRZcGK7qDd+5zZHUSKdEbStL4giiyvTmgOFi2
	 ea5OGosMfU0qe8Wk9XQb3J6weMTvpIe6tE/Uc+aFEJOCyMYdW4pgWdZEI4n+UHTuBpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aVelGG6rIdmBgu8gb6vOQ1dOv1Q99V/A+UPHUlnhn40=;
	b=xG4iHxDE6cjRfe9Mi5/jC2tptYiDflPha1fUEm3pJdpYVjmfuOouQsWmYeohazCV1V0j
	 wsR+Ns9UUxHI32nO0zfHZttjPVY+rUKxoIsxEeAHI2idbS1bdwGQiumYmBzJFPcOMGsTi
	 LfRcvtJ5vR347T/oX+uwPZhi/S8g8Ig8DvmXh3aSZU91vRaohlqbunws6TEG3F2V01sLY
	 nHt58LQFcHLpgT6jLi4nhvJoyPMUf1HfwKnizWp9ljYroZ02p7vR4vBww8buMBdSGt1HA
	 FRGYHCEyZkd2rjlxNR1JmvYi5IrlAlZpQSgQ6orqMPxxnOnpqW2bx2lTzyYHlISXnjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeCDnS15;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37DCA606A31F
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 21:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37DCA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeCDnS15
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso3838825f8f.1
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 13:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798322090; x=1798926890; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aVelGG6rIdmBgu8gb6vOQ1dOv1Q99V/A+UPHUlnhn40=;
        b=ZeCDnS15aUETcO+BGlOty3ejL6nAfiwGzU6TJ79F/f6VvgyVSd9aBiHe9XLdeSePu9
         YdiqwkKmDyjNzRPnr5moYa593Jnfk977rl5sWca5phaR5xWOpnAGnLnNM3norclEJagF
         4bd5IpOas5QXmdYLk14CEcMCS/C8TGmhdNjHVPuIyotFGKed6aUwSptXX9u1SFTKkeeB
         oTXom6ary0+qBrqQEWR3WAxk00yyrRhnMKbX5fUWxn2nTOtWsTOgAwqSPmJRZl5d3185
         fSt7IhXLrjUWj1N0W5gkuw6E9acY6Zp984B3wOfUY9mBl1ep1JnxZnwSjTbJ1nPtImEK
         kfsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798322090; x=1798926890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aVelGG6rIdmBgu8gb6vOQ1dOv1Q99V/A+UPHUlnhn40=;
        b=UGoGbqQczA0Qy8eGQqqc2JaEdfqn5FMrAVGne519sv7fvgMxPXlTZ0DRQiRk93/5ma
         +GVmamz+l1oV3VUzlvJlixy0yU6E5a5R73Jl/ZD2HFzaJQHm8fipSF+0skBDBoyzNN9U
         un+IMoaPSgpBI0LVpoFlbgLxN8To0HWAK1m1LqC/mN4WDnP1lf32ia6GVJhF1F5hISy/
         9/QWmB4rOYA2o1LzBKWoP7Nm+QPT18AHYOoIBCbIyP5+qqsYOgrm/F8UcAnkQopoDGeF
         //DxQc9oDQRZTz9gsDmDhjTPOaoIDF0r2GT5sGdMmZTsJ1ADBKaCWazRe7cmJMuv41VS
         cmAQ==
X-Forwarded-Encrypted: i=1; AL+hErFj3prLQV9828575qg0vKClpG6MUD4xtkDjDidusCGwTatcB0Dv0fTp4OsY514CjqcTsFZUTyd4FUCN@vger.kernel.org
X-Gm-Message-State: AB4q+uFG0F21K1PUxrO5SFcFoeWf6sWZPedI2ELAmJ0aFJZsdBgveOZw
	ER4ym8cgiLFf0HB+FKFSdTU23PgrCMGWj6ivLD5HpnXYOiNVnbVHr4fJ
X-Gm-Gg: AZFdTZdBau7aHtgFARqY/UWDqCeSWuhGUreIBuLCDKEDzmr93gZ39yS/orsuMTfl50N
	YX+jC4Fy11RRlLRuoxXhlWCS3xP85sb7luY9uBVCwmltbyDggBObPydXSK16buq7RHBH3W+wvqV
	1PRa87Z00R9xPutw7dIF0/NrEwoqvb1+n4WrKzrnMInUmvFdjp6Jnc6tFPLn9vs4xmR2gtNGykF
	KirllURAJU/cuDJub4sWkPy3Vfg8cUqZevyTyxEQCztkO1/4XR0BSd6wdFs8xGjhHQkqZuwEDfL
	f/CnVGnicOdhB95bb5qmdshIOMYJE138hXCvAmN3+e6kSV7EPDSgCuVsGcsMQXsOMdkGdWiJM7u
	xuvmplZmTbvv+VQ/dhOKbZ6PAV+qXPGIgsZztpMevYiAHp0Q+02RCk3k7vD1N/YZD8vYs6FGw77
	/R7w+YP1oOX28JU9M2UP3SNMo5b1s87dhOTfDzUI4/KxH1RPuBVLAATWgrBrZfylojkZSFa0Zaw
	tpcedd3qrWzc5ZtfFLGco5rknglk1Pld4YgvuPq/fNvDtrhPwB2QwyZ1jCFeNUjQSB8h1Vn/SOD
	64Fym5jYjiS5fsmLoyOVganFGCejplysienzlR4+sl+fGO0OLoVVGyTVPhi9qdiQYwxiep2o9Ub
	uKaRti1xqZCsDXozVgqXiccORfiTRxFk6UIO30YrNYgcyZTgwGrpoxe/R
X-Received: by 2002:a05:6000:41d1:b0:4eb:b895:f01c with SMTP id ffacd0b85a97d-4f00e1d7096mr24523735f8f.53.1798322089543;
        Sat, 26 Dec 2026 13:54:49 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm46787370f8f.21.2026.12.26.13.54.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:54:48 -0800 (PST)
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
Subject: [PATCH v20 12/12] ASoC: Intel: cht_rt5677: Undo failed amplifier enables
Date: Sat, 26 Dec 2026 22:54:04 +0100
Message-ID: <20261226215405.1641970-13-mauriziocasciano7@gmail.com>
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

The codec may apply a GPIO write even when the bus reports an
error. The headphone path then leaves the amplifier enabled.
The speaker path turns off the boost but can leave the second
enable asserted.

Drive the affected enable low after an ambiguous error. Preserve
the original error and warn if cleanup fails. Always attempt to
disable the boost even if the second GPIO cannot be cleared.

Fault injection in the DAPM callbacks reproduced both cases and
checked recovery on the next power cycle. OpenAI Codex assisted
with the change, testing and description.

Fixes: 5a0c90cb911c ("ASoC: Intel: Add Cherry Trail RT5677 machine driver")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/intel/boards/cht_rt5677.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 47ba0217fcddfb9ff38f87940c89a445a91e1db3..6d9735989e1bab0ce4129530a887578ec7631c82 100644
--- a/sound/soc/intel/boards/cht_rt5677.c
+++ b/sound/soc/intel/boards/cht_rt5677.c
@@ -128,9 +128,17 @@ static int cht_rt5677_hp_event(struct snd_soc_dapm_widget *w,
 {
 	struct snd_soc_card *card = snd_soc_dapm_to_card(w->dapm);
 	struct cht_rt5677_private *ctx = snd_soc_card_get_drvdata(card);
-
-	return gpiod_set_value_cansleep(ctx->gpio_hp_en,
-					 SND_SOC_DAPM_EVENT_ON(event));
+	bool enable = SND_SOC_DAPM_EVENT_ON(event);
+	int ret, err;
+
+	ret = gpiod_set_value_cansleep(ctx->gpio_hp_en, enable);
+	if (ret && enable) {
+		/* The failed write may have reached the codec. */
+		err = gpiod_set_value_cansleep(ctx->gpio_hp_en, 0);
+		if (err)
+			dev_warn(card->dev, "disabling headphone GPIO failed: %d\n", err);
+	}
+	return ret;
 }
 
 static int cht_rt5677_spk_event(struct snd_soc_dapm_widget *w,
@@ -163,8 +171,13 @@ static int cht_rt5677_spk_event(struct snd_soc_dapm_widget *w,
 		goto disable_boost;
 
 	ret = gpiod_set_value_cansleep(ctx->gpio_spk_en2, 1);
-	if (ret)
+	if (ret) {
+		rollback_ret = gpiod_set_value_cansleep(ctx->gpio_spk_en2, 0);
+		if (rollback_ret)
+			dev_warn(card->dev, "disabling speaker GPIO failed: %d\n",
+				 rollback_ret);
 		goto disable_boost;
+	}
 
 	msleep(50);
 
