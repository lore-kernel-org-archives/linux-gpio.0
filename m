Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294660;
	b=zCl4OrgXRd5NZSbW6qZuy1H/nHy5dz2UofqNZ3CUxJHadQYRByko3MDDvDZCqqcWz4Ly
	 zTu+sseiBhaADH+SQoxLg3I5QIh/yjN8DRPbcS8QORF6nXGYK/jD2esrVNygt2rs+F+LH
	 RjksRaF/AUp9Ocl7H27krEJD0+117FXq0hlYWaWWKA4rjQbJLPCh5hFjvkC47Txa1BnLb
	 i1Z3t5swKmjus3n9hfe9/BoULb8XPjatJRhKHUMOefwtk4MelG/v9ay5TFg8mJZmv9dMw
	 JtcK/v2qh2GITbEBi019X57k/8hc9lGc1GMekhG/+UhDGzr888KXMxzgJafDek91xCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HBujfVxlAnZpJ9GBAyGDV1rCAETq+DBfvLatjEtrdbc=;
	b=V7tlM5tgKlC85KZJhbUsxyeU623OVr4u2IyfgU9L3flkGCcK2bQeNLAxTRbsYTv7Oiuw
	 X8YthX+NFzfjlZuVEq2VbLP//bw6NXN9OhgKeGBE462/RNThsFb3D4JhsSmjf4PRyiIgb
	 rQ/UPG0pjkdG8VaQACyuoWN2SEStLlbb3ec9YDhouCiCIue86atBq/CYhLCsEm2htIxKi
	 EUdZU7gd1UGNZS29FHaIxOOSvd1TPOcDUROY/M7FOiIdjmraplUECeXLMufBYdAv708kp
	 beBMjBmXjYaKqMOhHYnA3R1y7VN4VRcX+5JbefpQM85JMXk6BoSFT4zXd/wuSpy4KVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCpmkqs5;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B784606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 14:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B784606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCpmkqs5
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f157907a7dso555394f8f.2
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 06:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798294659; x=1798899459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HBujfVxlAnZpJ9GBAyGDV1rCAETq+DBfvLatjEtrdbc=;
        b=eCpmkqs5PSWIvyTte+fu2OFALnt3d3qIdC6iF24TFfYl008/1B/JlvMQN005mkcHgu
         igRasxIdmXZCITalxPCbBAa+aMN2/nLCi0vNaBLAwg2yP6/xzrfFx8b/R3KdHx5pPeRn
         PTbjSbO7Jwre+24y+EoFHtUfOcxbN44Aht/Js2N2ifFLazJ9FEEZm3OuaqFPmpDgND20
         YJAiuW8wbfD2KkqN2pu3Qji39VZg8GjcLi8elngW5zWqupRtfnVLVutwU0y6Gy912P++
         W5Diql7n1SHfbyShbJ7pCdeq++yLZPisNHaLjK5Q0d6eIZZVJQZJDr3ssxjMNOlSe4B1
         m54Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294659; x=1798899459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HBujfVxlAnZpJ9GBAyGDV1rCAETq+DBfvLatjEtrdbc=;
        b=E/12ao32gxikAdnBXXADGObIJYlucxdj3HL3jaSAOckKiA1REexEXousKYJujSbMmy
         H9jXV7a+5efO8R/F4IHrgClDAqm4T/40v4+KFIbwL90Pp4O9T3U7o46S/hgNzS974hMb
         XxDMVPuDe2vqSQKLl3mZTvHWvirCLycPWp1Kn1yo1roYAj2o4N61Drx9Nu0AfG1aKmiR
         Wei8sDY/BpAXkC4skMzIM4AJ4NgmkfgUX0HwbrtsV6m9RKOzaJZR0BKMtseTE/ASQRGL
         AmeWx/qoG4mbiOgAnVOlNb8XsrAgNQF7Lu2m/eVVs7zAL6CxGUTlXYu8a8X2Mn9tOqXO
         Scjg==
X-Forwarded-Encrypted: i=1; AL+hErFqXvzhQsuV+csLA5y7nM1eYYWZGaf/iyZxCn2LPA6DE7XckGzJrXqjG7PN88F7nQFDXnI3u6DnkJC8@vger.kernel.org
X-Gm-Message-State: AB4q+uFxp5D0VG9/aAQIs4qAlwphWbz96BXhFfdBPQ2hLdbRqfbpAFPF
	c8OcZCVOcMuZW/wuvvANjbrgkwODVAc3h/bc7BbQpNZ5nxchOkfMwpfs
X-Gm-Gg: AZFdTZd0cyD/plVz2ESEA2gfxkZE4g+x/jGv+fES+fDt7lZZNnTIGrPLfn3Y6btTkN7
	w0g9/1+0efZE060D8gVWD+IlHKQBhwrYIHP5a4J6QEThC/IUOj8ntAIyGGZKRvAvQATwilSVs+4
	PO7Akw1OoLBLLtH6ImiLGSMEhMzXNUDaxP7dumPl69BsXcK6kmSCx4GqwAFk9fgr7b+OS+zhYXX
	0opmSMOpRKq7uqI3zkbja+5Nd9ma9d64PBxHeB+qq1i/M6jJieUeRu1IY/TQVhzPf5nV97/5XLu
	x82VHPGS/eN+U0tcgJdzNyIWjKuLohAqNTFugghIegyMiIvb9H2Tk0vozEVZ9li9FQTqE7pgNVv
	VIvoYpX1sMX6WZOJaRyjE10o4/GeL1eBIe6XSFH5jObiScQMNbw+TrK3twGe/241fG4jN4q5JPZ
	Ap8hlk1Ii0Mh8PKOy8h38Q4bDrlylUMjgI4SR7dtfiuH/WH+rgfkAxBXBiLEeWzelbPOktkznhC
	GJjsGfSKce8CX2pJOAz1HHOGHjbhF3E4uKiRqsOoj5G3x4SnIqGspxMZSfIZ4IAF5YeA/daS6vd
	bNQ6J5ondBRA7TsLdVXOzF4NoLNkwbZ9QGlTnUksAH5rf3QTMDWJ8Ldm0H6j0K6t4Vapc3bbDW8
	o/VPbnPPx5JwdT2CMiBhyb3LNlsPpkA1msg==
X-Received: by 2002:a05:6000:2f89:b0:4f1:5817:ae2b with SMTP id ffacd0b85a97d-4f15817af3fmr6653323f8f.2.1798294658687;
        Sat, 26 Dec 2026 06:17:38 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:bb0:fa3f:683c:dd55:aa6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm23003123f8f.35.2026.12.26.06.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:17:38 -0800 (PST)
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
Subject: [PATCH v15 11/11] ASoC: Intel: cht_rt5677: Undo failed amplifier enables
Date: Sat, 26 Dec 2026 15:17:04 +0100
Message-ID: <20261226141704.961205-12-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226141704.961205-1-mauriziocasciano7@gmail.com>
References: <20261226141704.961205-1-mauriziocasciano7@gmail.com>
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
 
