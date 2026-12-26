Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313610;
	b=qdDixp6cWfYwyfGYnB6FAguj1M/1u9EJgAFoU6v90CeNvSTbklMX6MSKUluLxsx2ffdG
	 XzD33yjfQ5PIRMOSQBHSq7neBe1sG0Vr3yJvm6nAeOLNm8ASwaU1GMztAb+y7jJEC+mvq
	 GPiyU9fOdQiAkBY2LTTV7VatXocgP7prfm8XqoG6QQzocKwFHGFQDqqmhiBnFR/6etN8E
	 RXjnxuBfhI68ARaDffznF8CBa4NxFufq1ezKmkcQpxPWJ7Jw6vFKb+zPDqi12of7Ll6JP
	 5uZsW+Esq3USw8ScAC0qwf+hUNgMBbjH2O4NbYyKmvhCH7dh8I/QwnDUWo1JZnqcLcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aVelGG6rIdmBgu8gb6vOQ1dOv1Q99V/A+UPHUlnhn40=;
	b=yUuLei0uTZazGWxQouDe9gOIlbeiHeigKJCc5YXSfV1T4kwNGFGPqaXvFSvU3CSOicAd
	 dD8IzVP1sf9PTD34/+ueSQ6H5rqlMAe+ztVVBXPBFrMqHI+fGZDTzsg2AgUO9YSbqQcDp
	 3x1mBHTK1g7k6BXfn2N2gFFujDWoGsvkxFxVdfVi18O6PYudOfSvuPKshN7ixH3Jas0W3
	 b4ucNm29ckjy1HpVj9WMJIaEgGJwJCz93VG4wcuk0lhJM3bgimLVJ95S7zs96tsJJRXc2
	 LMFI0N7YIens8dw/YsLjw7otOgoSghcj7xi5r4cm4lq3/e0ZfbBhR3vEO77MJsqKbOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sUeRss5N;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E9B606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 19:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9E9B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sUeRss5N
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso33122385e9.1
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 11:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798313608; x=1798918408; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aVelGG6rIdmBgu8gb6vOQ1dOv1Q99V/A+UPHUlnhn40=;
        b=sUeRss5NWUqeyEAotVuhUUFMtTX2YYURrqzhH6KUXXPxiun3fgE1DeRtpKBI6HLMK0
         6nGTuzPbXUCgIwdKBHIxAsp1xLdnVkFXBp1x4D+I9wOh4PW0jRr9xHUcwRkb2LC9d8gz
         DFmDM0bAIC89p/69mPgHu+O4gzLto97Z1U2fsK0IXimdvgTBLIn7vl4/QC32Mi05g/KX
         /BjgTEO4oRyO5DrEQmKUr84tL9/6VMgZYg7n18eVyajkgklZ7JeHgcoYtSZlSQsXmhXk
         JqEz5f7l4Gx+8I5ALqW3l4XfSu5srW6ni/ZdVZE61NySJaO+MdEFx2YxHp4bGQgKg60Y
         fR7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313608; x=1798918408;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aVelGG6rIdmBgu8gb6vOQ1dOv1Q99V/A+UPHUlnhn40=;
        b=Fq9PC1PLcpA7r014N5F+cJWVoI3VOYMcA4vK9gQ96+7hR6G6yBO85h83kFEWuB15am
         K2g+nNAigXK0bOI+ZYTNRxVFUjXfwvTyjtD8oCLYf9yz+jqHFLmB2811n6ka4HuZ13dc
         6duMp+RdRPNNzDoGV/+rLuGsYX2dfyRKWPKQBPYQAfkztrfI4yQSkYtsLZTary4NYGqd
         i3/AC97WAsGIzYGkXs57PCSnq5waxUckMWqsoVulTwib5+9DrNFPVsDSj43dukgnHTx4
         x3c4yYb4cZs1Y9cYC6QC4+ZGJN9O+Daw2Fx9klZ84HGxpegtYUYDs0aaaQRtli4sdPwg
         UYIw==
X-Forwarded-Encrypted: i=1; AL+hErGdZosXjI9IwWNfBfpctuP+5TOJzV5HF3TTsjmqu7SyfMvympNUuZUt5VEKjkPvFNw6qZTLN/RLdsDQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEcD2l24D+WJYwaf7WEgYb6A5hca6+QkI8v3S1tAP8ed5i1vGQ8
	gOP0PlrBjPsfKcvXyF4Pl4uyKFonKUjYjlJR/446C+RL0LYT5eqiCkar
X-Gm-Gg: AZFdTZfDRI8vQhD0zM/UTA42vwb+L7hqp/yuCLX/Xv21oGAkd2HYlG6VCHLzqk6xw1t
	B2T3m/MnI+gSCzXQBEcB6gIhLyqXOIpVLG1NzIOQSZCz6X/QQhMjARIjsReWWXoO99eTk3RQAMr
	NFk/l9UAIK6MAJz0jWJ5PvDCcZqFMw7PrpKjbpZknGwOZd55SyRvXEQxXlH63W46k+tf0WPd7Mk
	bBBhjoFwi2keIhPeaJWMg33MczJnzyF0rM+b+n9Iv5d1k8TEvoZgOEVmpWAK35PsX8g+dHN47o+
	NrmXW/C0Lsn9psWv3VqT96yhMWWW85b8mdDI7gseYvNdA9y463Ek20AokbHWQOBPDPtm20Wedqx
	+tbb+8XkXC/3CmRqECBmCmoM+bWIv84zaOmD+5A+dxq3xdPmsjK/t+a34649DbYgOSd0tnl7lop
	anKDUjojx9gqSPLrLDE/FAbTwJxD9cuD+GCBTxzVNAR6GR+k6rFXhMCPOfo+3pjhgrQbMJ3uNF/
	H4DU2VGfx0+vl0fEnWe+V/yMoOuOcx4334K9PFiZ3ljBVcZ822g3mwfVeubVQ/UalYqNMt9hoHJ
	5YSzjkSYFxrKpX22/J78FrqKvzV0I3dnDbe7o7hdp4SEm+5DUplVoorptEYBi5g44etngkjJlOU
	0cqED80F1IVWqFXBF6TQ+IJPKGzxgX3msZLs=
X-Received: by 2002:a05:600c:524e:b0:4bd:c9a2:a631 with SMTP id 5b1f17b1804b1-4bdcf8d77e8mr262831585e9.24.1798313608038;
        Sat, 26 Dec 2026 11:33:28 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm23235207f8f.29.2026.12.26.11.33.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:33:27 -0800 (PST)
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
Subject: [PATCH v18 11/11] ASoC: Intel: cht_rt5677: Undo failed amplifier enables
Date: Sat, 26 Dec 2026 20:31:24 +0100
Message-ID: <20261226193124.1454905-12-mauriziocasciano7@gmail.com>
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
 
