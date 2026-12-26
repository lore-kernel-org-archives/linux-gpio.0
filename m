Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305470;
	b=m/N/Aa5A8BS6UToslPnEzRfaZA2PdxuRPVt/G9P4u1e8SEkSOREXjUMDcNBypDKCVaqC
	 R+AJHYP+nNpPS/w3GQ7ZH4TRJrBZ+Wc3A8HokLYPV4qTeoPmeUcxgP/iJYWNFgPNHgRbk
	 uMSRZz1sW00PwJO5maMytbD71aO+jX6fl8dWWJ0j46P8oGYAwBqt9QN6eu0AQyHEJZlF3
	 IJ3Tgfgv434hrZrrEfGH0t73c3hShCVPv49FUNHlyOhSuMjKvMtiBy/nPXwv+0IGsEvhT
	 ycIqvsmt+/i8izsBuAr9pMhkjLgFGTm4aRy0zsZzS4UJI9bxplfYc7bCVzqOGGu2EHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xqsVdyGr+X8DepOk7u5MdO8HJ1SHxEdBy7seT6zqgaE=;
	b=sMndHk+1yacfoy1mh2mMMh8eKssJMBQRBZlD5yaToUUNT/SCzaXNnQ9O7/DI89A4dleA
	 tuKgFRq4JZLtgFYPa0x59vWROJeU58QEChHE6+TfVHbtrnezVmEy5WRqqKx8MRC+fueQT
	 9URZaByNOkryKrnI3zsfME3ccgMlxIr3+WR2MJCdUAZQ+nf5Cn2Ptp7QeQM/OqMEAw4mT
	 wX6N1VC98AlnszDrt/L025+xfqwuA67rBX9mJfQgm6434Zaj2pnYqIBu1lK0uuiV2J0vq
	 tfYGA5sv12pAIm5ne/SRk32nfbpotBOVdgtreJNDxLXGL6YzZ87foAF+Rs/tdFQ2Fgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rLRd+h7a;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7322606A324
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 17:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7322606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rLRd+h7a
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so37856965e9.3
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 09:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305468; x=1798910268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xqsVdyGr+X8DepOk7u5MdO8HJ1SHxEdBy7seT6zqgaE=;
        b=rLRd+h7awgoR8XT26+q/A6QZjxtXXhcPbN7H04rLKCWEDaEFfH8jUVqdAoN5gdYvLN
         X0S+ONZrC9TMpusq606h78FYdiie4azIftJjv3rm9R3RPr8XU6UJtXFHEZ4iodHwDkRR
         R3DSHhhE3I3IJLsZM0dHTvqXhVtMHrfstZCgIaMTJcDZo7vUWLG0jiNPwn+yvjI4OCen
         /Ym+3XMtf84dssYqOS2TOAG78NA9TgD3Wh7QDmM9esYnAL3wY3NTM0wr4n+mFPEKdtDV
         F39E/90C99RxPN6JrwUikTUIef5IfMjxGuXPEEPjG97uUod/8vbKcvfxvWZxy+MWTu+8
         mtZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305468; x=1798910268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xqsVdyGr+X8DepOk7u5MdO8HJ1SHxEdBy7seT6zqgaE=;
        b=Dlr1ONDETBMm/iRxIidzAQXwkl1qOV3suZMs5PpwpXCcMBFJIhiXmUyNVtV5J+axxE
         ksPDfHop+fvOGbQdvupwcoUlCSxcFHcD7wOgv0Tj6JGutIKukUcW3f8Wmzxh1JQl+LMN
         K6ln7YlmPkN2oOYNQ86wxOG7I1U98kNICbdbAmI9DDJ5e+28Lon6WehYH+nktbxvqdcQ
         9M3T9rTnvsKr9fRLHpt2QkLAvgyp/offewWTAOxoDukPk/cTuqWWM+KLFnYqdsIQPfsi
         /lVwJPIJ3bt+B99QNiwrSZBL8fqriSXUASwMGDQQlVt9jAgEQZSVwFHGKPfTSWLDy7xT
         tMSw==
X-Forwarded-Encrypted: i=1; AL+hErHX4I+V08bvUsrBHro8LG+7ISfRi6tLwR0j9XjLFNcw1n3np5uWTv2O327h8Ei/nM3WBlquJlRVbBGY@vger.kernel.org
X-Gm-Message-State: AB4q+uGCG3Lgm5pLi0qx86zUUZ81dM3KlQNIaZT3I4HxodBfNm3Db3de
	pkUjXoPll/n0mDn8rbXtZERviFSIGLmvLTgKZ8eQOCJz2YVAj08pd2cT
X-Gm-Gg: AZFdTZdc/6V+IlXbGmF+CsH38ibW5bI/E0aqIhDmiZcMKGhG/8F0+mprliOOdTwjRyw
	NB/A5n0wK+TnG3Onb1kQrBgeujz6RyiWyU6xYEKYocpfNXC6Ep5vwSiF/ZTiHuHbM9vq+LiNYiJ
	mpp40SK1kTsYrTHtuo9Zh/+79A0hn3gtN9p/ZypxjqcDkz0EHpj3SgkhbbIShE62vPJpiW2yygU
	I/S8DRmT8g5GjioWCWUsWcnLf2twhC+UhzWGvc5pzr04VpUiWKeFaHtrZ7WbgYitS+qovLITssb
	TCScb/fXlY4a6M0aJ6q9LZN35OMUz6kgVljff2FaLzqpZDmsClRPcV1liunkQQzaYlx4refchEz
	gRgV/1+xxseZbhRtUY3ePeQq0dJhUmgoYyjY18sF5maQ7XDytJE6Gj/MsNnR1uUA0oHZNbsuIUr
	crW5Dwj71MpaWJrCCYm3JV7c6vtVQ8v8+RW9XtQOHjUSIJ7sle4oTMXLU86+v6X57jKvT7Kw7OR
	XKBIaWyPjCLLXpzzHRU4uSVdqVEESjPhvmTI1CY3XiZ9iiqyq8vO0Wa97M1w4W9pW8iZcLa582y
	PDmRwAfe6ugcWstAy0ai6ZTyL8gnjzKHEbuX+kwSh7tGlhj/8Up/PSHhQlww3JO56cDcf83A0IW
	xaG4RefbQdPJxa2LGET8pVw11wketGsM98g==
X-Received: by 2002:a05:600c:468e:b0:4bd:c852:6e2e with SMTP id 5b1f17b1804b1-4bdcf8ce5eamr249510035e9.21.1798305468085;
        Sat, 26 Dec 2026 09:17:48 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm403242095e9.1.2026.12.26.09.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:17:47 -0800 (PST)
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
Subject: [PATCH v17 11/11] ASoC: Intel: cht_rt5677: Undo failed amplifier enables
Date: Sat, 26 Dec 2026 18:17:17 +0100
Message-ID: <20261226171717.1271512-12-mauriziocasciano7@gmail.com>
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
index 7257c7bdcd31bbf062c07c7bc251e6ed8846ee5a..a14561c1c06356cf446cd4e0ff96643cf8113e4d 100644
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
 
