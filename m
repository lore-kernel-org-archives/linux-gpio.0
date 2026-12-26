Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286722;
	b=PXZY+bFv60J7HhHjH/7oBhoEpjpo9bj6Pn5tFcl+IbKGZ8PWvT9hnNiERGgRIgfjXNTX
	 0Xd4exT1+FScHNg7ARl6KQGTyMCJZnz5l1Oqzu1PY/etO6t4xpRscGYPSUZNx1QKDmt8i
	 QPdIXXvL1Jswsqe0GXYM9R3TOih48yQDBIsQ0aNXOMvuBaxssRaimjmybq0ZhY6RalAzp
	 CSI9hq/R2oa+ODK6NpG9gEi7Cc6NamNo3j5zuBxqA9Qi/4DwCS6Xxh9Gx8wGDlOzEatXy
	 BDVZslocE6S7h0flaN0F66uR4b/4dPYAq8k2/WhWjrPJd/mNnk1yKykGWQpkk302TPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HBujfVxlAnZpJ9GBAyGDV1rCAETq+DBfvLatjEtrdbc=;
	b=bpguQ3dv/ElZyK/anpGnMYNjZoZR1+sDufMLFR0zjeiQyB74wJORoTEgmkEdVcMnBVFe
	 cPm8ExGQSHE+OCLHNpXM6AXbbMapBGqPF96Tybq4il0Bd01KkTq9AdDjt3Bb+sWKuOmRj
	 6HH3PyEzBsM8r77aG8Ek+KCEexANZqMl6OBULif6xgEpM7+Rhvt5nHH++Pakq/e9vi0xM
	 xw5jnaa3od25Npfq39iyfE1ohpaILyLCdi1XY2azZgjlf9CiXyCrI7G+DkLmQ/qeg/wVj
	 zasbX5+xPKbFroJtghtL+SAjfRkRlNWAxGi2l2CJ6zej3BdmIWYWKp61rc/di6pslUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlyUfzcx;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968B9606A323
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 12:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 968B9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlyUfzcx
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so22310545e9.1
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 04:05:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798286721; x=1798891521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HBujfVxlAnZpJ9GBAyGDV1rCAETq+DBfvLatjEtrdbc=;
        b=WlyUfzcxFx4fAy+r5FfXNJv0RpiNXN9J8hieshkI6XIT/fxed1SJrEcvxYHRRP5DLL
         q0V2KX70EimtyxoDKwJaBekOh3Dy7EvJhhxxdooCE6DHwui5glMrRz0o97SCoxiiMA3d
         UjO75CKx5HbmaBuBL88k0cJNyQkqkMJBQlYg1jeFAIvmDyPcQDZl6I+qeGgI/N+J6tp4
         MbAc1ELKM3/G94p7YHMNyCN7eeuXX4smuLtuxSmEPOlO5XFvgCuFjafjRo30ZdhotjPU
         8KHPrVTtpF9E/KOq/iBlkaKfvmPFN2+wofZ2IWsflhA6pb0tjG6QYSrqjYk+WmNgGq+5
         /3GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798286721; x=1798891521;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HBujfVxlAnZpJ9GBAyGDV1rCAETq+DBfvLatjEtrdbc=;
        b=iMhjO++fho887oCm+THwbPbf0rEq8PICrK/YUerJyjICUmvo5Ogegty8qXBAXKlxll
         xmTBrkMQkANpiFd6ZBOk/LshjuiC6AA1pZwwF6EeVVmgHQAWfZbZ9FMIWiuCBXUTsT4n
         RJlKOS+XN53UQmBG0ccH3dYCvccVwUwYzVA/+W3XZwZacfhqFTt+Za5u0eSlcst7FP+I
         F8kwmCYtWdi9lj5/H6xZyRvwV+i+Enkb4/qn5Dgo4106gAgMmHzHfwnM+4+8EmHL4tuM
         bRDnXoFKlI51jCFeGnMRFwn/7L8T58JIfkHu46X4CpfI+80oV8mhTMgavLil7Cnqqfeu
         PVEA==
X-Forwarded-Encrypted: i=1; AL+hErEdmRLzKRzsVAF98/SC47gHv84J1qztjYk9Rh/VyZQ0mDxCXR1ohYDYrtmSC9iXcnTDANKLY+YYVuu/@vger.kernel.org
X-Gm-Message-State: AB4q+uFrbDJnT7mHgE7nFkpHJUzKzvuMb2guWnf9a9k0f4eerPciyklP
	j+AOGJonmB/5prv6yHP12ruNJaCE7etQtweum+LcdNPNnsushjwn/ui/
X-Gm-Gg: AZFdTZeNNi3vDsB9Yj0KkuKWL0ZjBHp2OlTOxvCHtLjQGRESWqbbfFGkvobRrxvHMki
	mroyCB1kL2W45c1QgZnWR4Jrk1GbbHSCusXMIRqjXvoRshr+McQBYsHxBIvw72dcp4PBSVFmPNa
	NHw1lmoqJ39Iz+Ol7TfDS45n1Wqu7KvfPIyumRFmVbnsEb8OH/0opy8VJ2oFYGUuJ5tN/nyEeNU
	SUK5DCm05YIm5Gg9osGrtoywFdZ0IJAr3bC81NXsOH6RK7tgTgEer6jj0NCtpxRACtVMjSQKJ3j
	606lZKyvXonlf6yRfkH5giwJxEQh7pZ9VzgaF4Bmi4GKMRNLbixTWskJ+826wT9dkdTB+Md/4x8
	Zlyp8rviPaZgM9nLvcCI+lgEB8grqPxAXfl0n5I2ZGYKtczMaWDBQGWsgSN0ICN+bcCJ/5w6zCy
	GtFLnerPfHxveb7lWgrn0KLRMldGx/glazJ/I9jzwSFp4OKfdVmDDKMZaDqBPX0y475u3err9dq
	DEHgjP5GIV7zlWta2WN0Z8YZYUBdKDUWKRfxEyCgSXYwfSYCgqL+b9X1LBmy/sGtTJrfPBYRNrj
	AsFuAWu20JoBAzwd72tJ24SPTnCFRIXWmn6k452YJRMeHy4mhuW0ZYRYRQwg4bjHq4PyIQnxmPt
	Iztv1mHIWeVoCN1MjsfoodMRYgPGbRhXUpQ==
X-Received: by 2002:a05:600c:46c9:b0:4bd:c706:71c6 with SMTP id 5b1f17b1804b1-4bdcf895a1dmr247906655e9.7.1798286721009;
        Sat, 26 Dec 2026 04:05:21 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:bb0:fa3f:683c:dd55:aa6f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm235401805e9.4.2026.12.26.04.05.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 04:05:20 -0800 (PST)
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
Subject: [PATCH v14 11/11] ASoC: Intel: cht_rt5677: Undo failed amplifier enables
Date: Sat, 26 Dec 2026 13:04:10 +0100
Message-ID: <20261226120410.773986-12-mauriziocasciano7@gmail.com>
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
index 1b1ba41e16edffe738017a60bddf14064a08eefc..a374f1394e772ed7df77d27c1bc253c84d835835 100644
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
 
