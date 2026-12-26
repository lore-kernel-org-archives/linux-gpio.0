Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798318195;
	b=FM7hzbr+jOeW1vVKd5gmVgI/FuStuy+i6kMbYl69zkCnerwjq0IbbMms/qhOgjAV5Em9
	 AZo8z8G/MCT5ENuvv+RytjbLud+Ps7k9q2Xfjjb5moekMq4w63hm9o+BPCNgg8tTQHM83
	 O8BNCENMcmPVUFZTqfM7KdcLa2dlCAulJ/oPxv7TEcpMpEbz4a7WXPyfwpRcsRwhiud5n
	 wMRMHseXOpMdJfIJfLoUDOxfGyeJRV2SUaJmJa0esGGMYjzBhsSCGMGwNrOTjVc1o22FX
	 WunhGkOZfI5vE54qXqbxUelKcpe4TVMbvZGjnkV2gJtN8hBECqR+WAxy5LIiY3UBPsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aVelGG6rIdmBgu8gb6vOQ1dOv1Q99V/A+UPHUlnhn40=;
	b=RzTWGdzeoryriBxel35LURfxcqB6639Og8ysdvN5HG4vjR+AxGq4fjgYpjsFZgqIx4+0
	 6c8jWFUGcKPqfXXkDWq9rsjLPhOZzkKitCbdQuzHRfk8XWgVlKPb5pGAuPxIRfttKW3+s
	 BgG8oywaS0qzolbJZcnib5Pn6Jc9eIz6lz91jW/TsEkbmYNojMS5G4pT8o3KGmrSq0fIF
	 bb69Fbw1jlW4BadqZuU7BhPp2w0onoO6hxyIUpyggtvgGacJpNk7gaSRgyPATkxtrEIgU
	 9dD2bubHp84J6+eDG4lRWXB1g9eJVcwtymNZbWa55GwIqd7Ci+CqfiHhCcQWw3p/FXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ueJDFCDA;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59960606A323
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 20:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59960606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ueJDFCDA
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so29365845e9.0
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 12:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798318194; x=1798922994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aVelGG6rIdmBgu8gb6vOQ1dOv1Q99V/A+UPHUlnhn40=;
        b=ueJDFCDAZ7UeKE0VCEJgT8K74lGSZ007NNCqTaMSX2/MNCxrdTEsByzh1M1JkmzOrd
         n7//7i3U7z8X7DvZbsFUblToLdADBHNWAJOwR432gwYQASwJo+TIDRAPBVWnGLgnU+fo
         50/mW7Sv/bXVg31ThhalgeuD40mNZNV1FewO3+W2Q/h0JqSe56t5O4uNylYAc9a/dd2r
         rJR6cUPzP3z1m7jTFYAZ0i7TPyehuHluTUr5DWtWDd22XzcWEdJ4mRgmXg4x9tpwd+Dn
         xJEU17YktSvfPm4hvkeaF1zhUkzHdV2199nydar3sNCTcdaOOHRls6VCn4BDUAEwgsXA
         iJVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798318194; x=1798922994;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aVelGG6rIdmBgu8gb6vOQ1dOv1Q99V/A+UPHUlnhn40=;
        b=ljqRsDbbdVhwrEJh2OunftuzOPoAwtjDd5NGBeVeTiEJ70d6iErvnYjxsVL/260Uc4
         /FFU2yB6Ub77jLeyu8xWaL1NokqbwN1uxwjHlGqmGWobU60KvW46u3hUgx0myPAeSe8Q
         S7Vrx+qUE5OKxSbAs82phTluAhekEHI4mU223H7EI9nKrnoDYyo9Avv6gaRDYgjPVg08
         +kuNiKjgWPGss5DG7tiynLn/wswugcwoadIlkW99YhXYuwNDm+mvABwXYiA2ElY1KlK9
         xOETWv9zbA2vTtfxUgfzI/JLemJZkNrPITn6hx0O7cbIubHuXg9EdnXTrsOYJYzTQWLa
         56PQ==
X-Forwarded-Encrypted: i=1; AL+hErGfn+EPXixLub7+KmZ8ldUJQ1DJuNFMWXJ7ezeUXbU2tOgrrWLFiXbCDl/7EFxpYVCuitJA3Zi645ia@vger.kernel.org
X-Gm-Message-State: AB4q+uF9RLG0wFPd+UNCYLy96DCW50t7BRQBQvCKeccNieWEpgW9ftpq
	MvXdpitv9ztwf10o7Hr/YmJpa2mAAg7WbKH1wR9URHi9UjH2Zak6Ms9a
X-Gm-Gg: AZFdTZceIflErrFF+fDy4St1wh6biZHDaOg9FXr/U9b3e4HCp87rsnT/7QbFul2dJi7
	sNE0TrUYrWDLjekGP+YW5qrxVvSZ4HHF7y/0CtsU9m6YGJjbYVFd5NiFdc3+JDPdEZzlZlM0fdG
	C+GDNVVQC8qQjuIIg63ZRnIL1pGuo0AMePxLND+bIGJO78zbo0l6Ch13YDSs1HVr4Kc7+e7ZLnz
	F2ZW9e73xJhzzPve1rsdOULmZb1PPacL/l1/GNAdNGFMGrk9p5mpT3oQR2MDRrP1NljyuXtEj9T
	cttFdknaN68hKKiufasWWxcQbt94l/CS9tzman86y0F6pNQ5wwdDSvJ904s2zSk8P6lbb2XYV3y
	fb8G1IKPfCyAI96/BAubeWP0zvPwNi7PUgFHFqxhUa5fkiIRZCeSiiR6Us3kr1DyqmdMjpb1fqp
	ONIlVwrCKXOZTgR16SynR+xwAmhjIRb9mi3V0LAN9ZZh53IxoS1v3NhhoBakp3K86WhvJrJN0iB
	LnYSXsSWlICihoJxSvx7b6/zUNKqNmd/hcoNd/QRRqzEtebr3DJi0Mxlhxkn9NuybuELtCFa3VX
	XuXqYR5x68RwIQ393EZ0fZ0coXYJb8aqoVFMXhcecdZgjGFDbraGZ7QQYdgGPObB9u4wdJkjCNh
	oAHnjoBhtyNN6HfTTf6mp31jDsBNzKYoWpCY=
X-Received: by 2002:a05:600c:c107:b0:4bd:ceae:96c1 with SMTP id 5b1f17b1804b1-4bdcf85bcfamr201278535e9.3.1798318193549;
        Sat, 26 Dec 2026 12:49:53 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm34200606f8f.47.2026.12.26.12.49.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:49:53 -0800 (PST)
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
Subject: [PATCH v19 12/12] ASoC: Intel: cht_rt5677: Undo failed amplifier enables
Date: Sat, 26 Dec 2026 21:49:14 +0100
Message-ID: <20261226204914.1546866-13-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226204914.1546866-1-mauriziocasciano7@gmail.com>
References: <20261226204914.1546866-1-mauriziocasciano7@gmail.com>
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
 
