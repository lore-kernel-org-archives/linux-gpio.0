Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207564;
	b=DiSELRL1z+yAwlk7eqEDT6BlCOnnMXPfugP8rznkeTCkT3jI0+v40xs9pSjgcNuqgKt7
	 ydjXZPn0M9SHzUUjuOREDEi5WPDUhUcTgPxMfvudvW5QZvJCNxfRuHf0OdNZ8BFuMOm1a
	 67zwhCf5z0/jJxV799otRxAMkZzzfZ+Kdkyi5BwPqEtoi3Nuhx1Wtoad1EMHdQMlyQ93M
	 s8Dgl1LqWtHiGMh9ZuTOzwNl5/VrnPQQmVEG2Isi6J4FC/yVbHgE6F+elPdNm9kMGlgSW
	 ehuAuCteTCAgkwU9QqR/TAU5ei6nSfyK5lL8MAMxwNxgmlY/qADT/TlSAnti2P0XjhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v7ylSS1PtIhJ5SKmwp4cMIKZ8X5yu7RAWorch8CHxQE=;
	b=khpDpEzyDSOjEl1V8R2jwd991pbd+bxoD5KcCw1QAC85iMtExXniaHvhszJwsvT/EqBq
	 AfuutJtmK8xqdvoi65fVCYN4JfNcmxTWT4nZc7uot1zlE4fv/F0onFh9DTi6EoY6sKIPn
	 44NJxjC1cCNMuYij4nkPwPMhRPzobUosHh3aOUZFm6hiaTIPus9HR6ZBSlR88iAGDKOO/
	 Y/ni3DQ+i9y52CJMTMQG8r4hF9qdqTBDrayQlvsMMp5wyY6O5FfPDme6opO90rWfi+rQ1
	 HjlyXgFTF3hRYr33kaHR8f4e/BtPiZ2NiweUyKW+tx1C+kEqdKRKOuXU67gj3eVX3Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZlPQS81w;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A55606A326
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 14:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95A55606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZlPQS81w
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efce145bdbso2091366f8f.0
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 06:06:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798207562; x=1798812362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v7ylSS1PtIhJ5SKmwp4cMIKZ8X5yu7RAWorch8CHxQE=;
        b=ZlPQS81wqslmRaBT9c/fvTvDKy/GYwIuJdlDRk0pr0d97r2xdftaKUWBZ+A87v+2TL
         rsKECoTCAirRs7uzzcYzo+hB7qVvPmTc94p3WnGiEju18RFiVFyjNLJCiFj3CdVJFCnL
         2KgDJgeCINt4/IGfbmjJA5uGqNfIvqGRHKce24O7pf/F0wQGmiLcNxIdmntBxlqcCpwk
         hP8/HEq/32qV9KISDWGNDG539kwBJyJo12xYX/oz0ix0hV1KttfDfiGnEKqiSSDj6G8v
         LMhQ0Jb+hIkVl2/c8qz7lh00uNali+PL06c+qPLhN5XlPSeLBUgK70E4LWuq23yjUhhV
         3xBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798207562; x=1798812362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v7ylSS1PtIhJ5SKmwp4cMIKZ8X5yu7RAWorch8CHxQE=;
        b=Y5ZKsvOT1WvHJKwypzFEX/1lH29+RPza0HJ5fkE3ccsoXxbx34CWBr5u5wq6Z2zf2V
         nRxJNVAZSUBrWhmMMI9jWDGrP5+Ej13XGreJBNP0SOFxSmg/DmV8iixeNd3JBNzDUfWh
         xf8UxcJ17K5frTAD7b3/itnk7z1+T7H3n2QrA5AOPs6EfIDMN6a0Buc23HFvbFhsjm6+
         UL+dStL54GuNX97Fbeo6fTz3vOTQnXaYxyMoUxLaL5SK4n2c3ZFTtcNFb8yB7tNNjT2C
         lqBxPZe8VRm0LpzVFkGCfFv8GctAMpyec9drwlaDEm/Hjt5cd7YnRhZU/TRZerTZ2y6Y
         uVYQ==
X-Forwarded-Encrypted: i=1; AL+hErEmb74JGQINvoh5AZAbl90A0iMkr2V6kky+Y0uXW5+lXu58Rkh5KB49JaqGFu1x0KdVWnuvD6CEiqnZ@vger.kernel.org
X-Gm-Message-State: AB4q+uH+Giw5rvoK3GT+aeR/pG4K6in3yJTNdWNt3Lr3SLuPslyLG0AM
	tfJUfJP+0pnFpSsZ5wtEltDu4DahXnPlls7LLu/gXzfqj5IPx2tN+5pC
X-Gm-Gg: AZFdTZfGwvl9kxwMpcNc5+uuVlJQVef2fEwGggffTv8qjwFhwCDgfdxXlgdntzEZ061
	dlUS1csJHvJtKHswvXbVNCTRw02uDh4Wb+G351cPZ4S4/gO7ti+vzmrdN7TwwK/E1baUOBuCAq2
	ovB5I0e4hQ4SNksx4C8WGNg9yciOdMKkNov4X1Vih7M2P5107Li2cRQM4tS+g7obQGVGQklgmyJ
	RQ6gJyh86Qj0LiI9LnMzJJoIJzYV686seGgf4PClwz40oTmacWqEIMwNJloXVvUdmUVVx8pByed
	fLoHu7D7vABvG+HxsonKWv9+JW8gzF5kKHJ4JuLvAH6NJUPxc3RqUajSwEyeO2atKo4Klv3YJkf
	Ie61IdDARyAXDq2iBO64++0ilZien1vtgT0CCqp1zvYaWhjVoYMUxkFzmkGg40bhWwZo7LI/u5W
	44+MoZkal4/13dG+NVzGDMk+Jl0UTNz6INyN16dyLq2NcpCGxYqiG04PpwVpFcfOXLjVQyk/FT3
	Q8VZUcOj7p+tIeBh/vecIbUudIQZ0GoRIWc0z6NbILTyujd7GrsP5eE0xiYTNOZJcrHZxmftdAV
	mi+x47kqkFL4gpMzU/L64VbVM6lI/bESLWlun/xLZHGOM6urrbGcA63aERQR6wT6hBRDDiJp4HE
	Va6svrjYUHfm6XKyW5mN9oXqyKVxmWGdq7scsth1qR4ezHpQCRCfG
X-Received: by 2002:a05:6000:4387:b0:4ef:f1e5:f376 with SMTP id ffacd0b85a97d-4f00dc0457fmr19586506f8f.39.1798207561906;
        Fri, 25 Dec 2026 06:06:01 -0800 (PST)
Received: from 1Z10 ([151.57.166.249])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm20778736f8f.18.2026.12.25.06.06.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:06:01 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: lgirdwood@gmail.com,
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
Subject: [PATCH v9 04/10] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Fri, 25 Dec 2026 15:05:39 +0100
Message-ID: <20261225140546.445667-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
References: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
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

Removal clears KP_ENABLE. If a replacement is detected before
the interrupt is serviced, both accessories can have microphones.
Checking microphone presence alone then leaves detection disabled.

Check the volatile enable bit on repeated microphone detection.
Keep held buttons on an unchanged headset. When restoring detection,
clear the old button state and discard pending key bits that may
belong to the previous headset. Use the same recovery path for
failed enable reads and writes as for accessory read errors.

On a Yoga Book YB1-X91L with additional bias handling, a swap in
s2idle left accessory status at 0x0a and KP_ENABLE clear. The
stale key and I/O error cases were exercised in software.

Sashiko flagged the pending key latch after a swap. OpenAI Codex
assisted with the code, regression tests and commit message.

Fixes: 2880fc877971 ("ASoC: add TI ts3a227e headset chip driver")
Link: https://www.ti.com/lit/ds/symlink/ts3a227e.pdf
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index eacc9da2feac2..a738e8c8f501f 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -322,10 +322,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
 {
 	bool plugged = acc & JACK_INSERTED;
 	bool mic = plugged && (acc & EITHER_MIC_MASK);
+	unsigned int setting;
 	int ret;
 
-	if (mic && ts->mic_present && ts->phase == TS3A227E_ARMED)
-		return 1;
+	if (mic && ts->mic_present && ts->phase == TS3A227E_ARMED) {
+		/* Removal clears KP_ENABLE even for a four-pole to four-pole swap. */
+		ret = ts3a227e_read_state(ts, TS3A227E_REG_SETTING_2, &setting);
+		if (ret)
+			return ret;
+		if (setting & KP_ENABLE)
+			return 1;
+	}
 
 	ret = ts3a227e_disable_keys(ts);
 	if (ret && mic)
