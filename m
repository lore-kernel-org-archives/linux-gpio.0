Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298461;
	b=lRD3frFsN1m5aeL+bhwH799wYWvnTh9NDtdDlwAmWmL02zTIZ/0110SD1TYxlP+p26BQ
	 WtIZHYtLGMyvNPy2Obdg5GX0trfdfkCky2Cnxvg/0caSiz9V5CJ38T7Uk6hbt6unPs4Xh
	 YrsKwBL7mqt7RQL7J7PbSN2bNTLHOWo7vCr1HBCpf04jVo5je9ilBRz3fHs8rUQi7wzPv
	 hu2bXCTmIwKeNL4qMq8vjZkyVumjIxDs6Wx0wpK22HKyeOmtzXPHedt2meiXFoROsQp12
	 EsmvkXL6AmXfP0ORkM/4eAPcEmyi525XyeoiMCXNaf6ejXiOt3aTDN+TXq704OZEgvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bdjDWmJiFZD9S4B6o3855e1Wj6Aep1khtQzTT4g0nHI=;
	b=roaZikgtEmHWeF/ibw52ZIE84mms0VgSHMk3YeFJ1vV8OPlyCStfBz2OtaGLpdAkZuyF
	 fP2t7DP7jzFI/DpWDqqOu0rBauKcSjQDT3PGZX8/zzhDQQVGYydW3c7yjWexUJUuNTR2A
	 1j7DEH6BIL133BJitWC4xveXLC3RQWNQ13BWr9R8HRGYuNZFZcOsqoQwn7VMGq7jyMxy3
	 bPjMNGJ3lFEOBZFOiiR2fwVyAASVVKw9aac9Y9qNW+Qvsm2mu0OZd94qqknFo7jSQa7Pq
	 RXvkqf51qrYha8q8jiepv3yRmOMURCyJyVsnGEvzPHedtn3OJ9RWzklS7btwrNfAPAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCSLQM+J;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB32606A320
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 15:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB32606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCSLQM+J
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso27852475e9.1
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 07:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298459; x=1798903259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bdjDWmJiFZD9S4B6o3855e1Wj6Aep1khtQzTT4g0nHI=;
        b=VCSLQM+JhPGqd+HUcgJSSY4TuIBOuHcoJDxAWTjgbYYYYx4osX1WBJc/LyFeQmWkAB
         SWLPNpqrXPLcqKNr8MM8hyFZl9JSlIuWzACQ2mRUmqf9PLGWn8ypMCg8PBSw0619En+U
         aeNroEhV/P5+3PMfvFo3/noJXrrCAXGvy14SQnhQVI1rPCI0iaf4OBq/QB+G6CdkAc13
         0ZaFslvCVg8roFwHvibtk6SsAxpI73gvIPgY5JIxYWITSzD2PCzkR81xeSXyEYXX0x3f
         pqAD84S+/XHKcplm/49Q6g7KUZi8ib0Hez3rbQcHOzAAlGhzjl0R0CFdt5HFJpC8lKfp
         ET7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298459; x=1798903259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bdjDWmJiFZD9S4B6o3855e1Wj6Aep1khtQzTT4g0nHI=;
        b=VdKm8erHUsaa5anYcTqEaB7RpRGf3pMPTSRSj0iebPdvY1PGgYjpDczHublG086OB+
         6cs/Cui89Tu7YxpcNVNPaB/3IejTYPDKUj0gdX4ZTM3CcWUcljPPDzgCh/8aZsnjhwBD
         fUoARqrBEyCaHAuFqi0GqR8mSTX7pmz/C8FXEafmk1BmNqyS9GVYTuI2wTYQHXCs39cB
         X4vCv+HxlvfI+FWoFdupnfyg0E5wJCeLZ6ShcZgoS9Cy/dHuA/1rVnkiyU0XVxZQzDXi
         dvfmk4EfD9f26f6zqrzvBskjHbZN+4/kPO9n67yqaTeeNcqMd7lz+kxXwj02LVL7jtj2
         vd0w==
X-Forwarded-Encrypted: i=1; AL+hErGmdXKhO7UcuVbSg3d2yDRzLoFRPb8qfbCqbuW3tuQWpigMzdqTCNAyOM7KPQJPkdfZf8MLrA7vumcm@vger.kernel.org
X-Gm-Message-State: AB4q+uGnMSN+kPCSx0HbnWB/IQaEUlNkPHoj+fMRtdufJtAVPteQtTgV
	Tg3lNSdZxU6imdHvJmRoNSpEOWW9t+lz1skfr8bdt0Colub+fjCDSCOH
X-Gm-Gg: AZFdTZclnDDyQv4av4+FUyMrIjSEtxjM/gY1qepRb8ddYJY+oJqbVYBUZRuXEgj99XI
	mieE7/YFv8JIGLDJ8xSRPOG0qfBgAvESuSMtstAcO/w5e1VVwkLu0hVdc0xxj+FzoGxqs+EHxlX
	UU5JOCDsgJKEQa/sX9wB9jp+V7qTWXnpJONzSDeBoEbjeuQc76xQu2lB+ArO4a9k3aeR1fU/PtQ
	HyeKjDiNVIGtZBSGgt+Si9gk2yjRcezUvvK1Nx6NjQ/UIbuqerzjP4mH2gAueyeJrXOjb+7dSC0
	PkIRoqFSXb5fqosyuwqPy3URshloqLLsAn7LK9KEyMv6AkXlKIEn/M09w1kUO5b4sY2ch18GOFT
	o1pH4O/0eX7EBO1/ywRGE+mbBZwcdetvdQX/LQziuIM8dkOTBz4RCLbbEp4mklHuBI6XfLZ2ic/
	eEK3c/R1PLIP2g1lrgl1MuLyWkew/RngGPWN1QOZVeSQuMS94gGkE2uSNCyxIgeu+HTkoPMlGxw
	atu+YI8smQ9oa6DUVZiDIj4FZYyMB5aw9h5JZQWEdef6HLnVTMKw08AwhRegIDu20H1ZfXGlMdq
	uO446AzM6GFNIh7Rh6roKCVkS55ovWCsLIYa5Y6PBDGG/4AaribedmqDUw8ktUK32AX5XVbl+I3
	ae8P3DXTLTxHjlxw5v84FN/LBC+6kxZ7r/Q==
X-Received: by 2002:a05:600c:620b:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bdcf8bfb23mr258079075e9.13.1798298459333;
        Sat, 26 Dec 2026 07:20:59 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm583017355e9.7.2026.12.26.07.20.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:20:58 -0800 (PST)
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
Subject: [PATCH v16 11/11] ASoC: Intel: cht_rt5677: Undo failed amplifier enables
Date: Sat, 26 Dec 2026 16:20:27 +0100
Message-ID: <20261226152027.1039334-12-mauriziocasciano7@gmail.com>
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
index 824bbcb06a6d5c218d76284e0666f60793bf03e0..4317b23e1916972b2dc0d5d6b59f5ef8919a95c3 100644
--- a/sound/soc/intel/boards/cht_rt5677.c
+++ b/sound/soc/intel/boards/cht_rt5677.c
@@ -128,9 +128,17 @@ static int cht_rt5677_hp_event(struct snd_soc_dapm_widget *w,
 {
 	struct snd_soc_card *card = snd_soc_dapm_to_card(w->dapm);
 	struct cht_rt5677_private *ctx = snd_soc_card_get_drvdata(card);
-
-	return gpiod_direction_output(ctx->gpio_hp_en,
-					 SND_SOC_DAPM_EVENT_ON(event));
+	bool enable = SND_SOC_DAPM_EVENT_ON(event);
+	int ret, err;
+
+	ret = gpiod_direction_output(ctx->gpio_hp_en, enable);
+	if (ret && enable) {
+		/* The failed write may have reached the codec. */
+		err = gpiod_direction_output(ctx->gpio_hp_en, 0);
+		if (err)
+			dev_warn(card->dev, "disabling headphone GPIO failed: %d\n", err);
+	}
+	return ret;
 }
 
 static int cht_rt5677_spk_event(struct snd_soc_dapm_widget *w,
@@ -163,8 +171,13 @@ static int cht_rt5677_spk_event(struct snd_soc_dapm_widget *w,
 		goto disable_boost;
 
 	ret = gpiod_direction_output(ctx->gpio_spk_en2, 1);
-	if (ret)
+	if (ret) {
+		rollback_ret = gpiod_direction_output(ctx->gpio_spk_en2, 0);
+		if (rollback_ret)
+			dev_warn(card->dev, "disabling speaker GPIO failed: %d\n",
+				 rollback_ret);
 		goto disable_boost;
+	}
 
 	msleep(50);
 
