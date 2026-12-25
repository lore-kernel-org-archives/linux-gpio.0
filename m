Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161437;
	b=0xCkmxqB+Vaxi5TNuh5JfrkbCpeu+Ns4OwNgh2HOdBtWINFKkNxYfva5oXotnDUyIydJ
	 l5YLpwPGjHbxYQgEHHQe5eiuWVj+vUwKGVlgZOUh5jgskT8YU0ENHP+u2l/W2eyw/tBbo
	 iSkDePOIb7QOwgFgYBXJTmtG2gXjERSUDyzjsFnmKBHSaejuDKzaQ+8L3JWCJmOuvm53j
	 7MazyihDPKqtryGUf2k4vbzHnEGj45FjNIW0k646iLlgbBVpEfsbw6gx0nZ93eC9blZhb
	 tAHUJYJshJPJNnNKucp+5w9vuAA8C2pDpTbZAJRdBhfzABZQkBQUl0ttr1sMQJot9GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WVhuewXx5NqzlTPL1GGB5U8ixBdbx5hjx6rM8HoVqZo=;
	b=KAoTz4gJ5kGg5aI++po462mW1H93cHDtsNdDNKgz8Q3bxAyis/EuZPgPs1wFAWbEkapi
	 FfxXvV+Kp5O8SKbauSFgvM6IuNj9dkTbjSUQVaoqCUfDf1VLwosh62zKDVbh2ZsXw6ioA
	 /tM3MeP7TsAYcwvGvik9N4E86NTdnatvymkbXHXTOTU6Stetj9EeWePT9SdZMmyJyiBit
	 qkeslUy2DEUlNa6iVIgeZjnGFQ42SOKzLGONM4FHUlYbnl5S3G8hKOsELiohvHqNQeGAe
	 C5ElMO6KNtrY3ssKZx64x0ptBHycCfmOZhvGsYAlsXGUpAZzSIIzYMSuBQuQYtUl51Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iILBk28b;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71413606A326
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 01:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71413606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iILBk28b
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso22786815e9.0
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 17:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798161436; x=1798766236; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WVhuewXx5NqzlTPL1GGB5U8ixBdbx5hjx6rM8HoVqZo=;
        b=iILBk28b3dadwdUmCbi3B5ybKWdbLBt9JkGGfXJSSj7sABf+UWQjOpFDEVCcegue2z
         De8bFn3OshqDcHJBzs1UjRnoTKNDFIr1a7BDSoffOPlPHq70oAw1JyKQ6wW6+UV5HyW6
         1gLdpjCoK4K9Iqqqoe4hQrRb4XlCeSar40bovv6jeoDTj1z8ehF58OUlGYRFnTrnG5wT
         yZ1xWjkAGTxm9pLJD7hH74TBW63ImpUqACIQ1EVw8nXA5n98C7Rt41m3/OBElA7OyXsb
         PmGCs5jCLoHtNtqPU4yyhUoQH39p3vtAzsYlc9OKDaF+FWydb2MizUCMbqi355VS/fsX
         oB9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798161436; x=1798766236;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WVhuewXx5NqzlTPL1GGB5U8ixBdbx5hjx6rM8HoVqZo=;
        b=a5eCZBv6C3At4C502PB4ji8ex0yIQF9oBVXQPwZ/nm3VP3F5U/Ol7sIjrFS/i1mU7Q
         aLG/xW6HhWRVUNA4ZeXiqJ93W8quCq0uIMxvcWGuqSOEKNasRX78g1cZkdUol7+2n3VS
         1nyFs5LN7S50SWnmcdIJ3kP9E1x0qw7YvIbtjWKPhCPrrOcECpbZqqeVJl41HMISqjMH
         rkHq82wvU1d2l0NrmomtT/UJXRtwyseQoAwqYPvWLiJaXdlNfP+ypaKA26EwcR/4hbMP
         wERjpoeYZaIDUeVlACQYnVQp/3Su0FTYcluGlBxn/mJm8ll0W/wczduoAzVKMJGk4Y7m
         /QXg==
X-Forwarded-Encrypted: i=1; AL+hErHg77I7E+qjQgAtv2IWfTiN/W/i3Ds215LbPJmmA/2ucNQadx8eeHOarWFl2ohc1/kl28A5mfn4+J3T@vger.kernel.org
X-Gm-Message-State: AB4q+uE2v/4mKIi5wS9mOnBCrsQV3ZgTensSjz34DmcbNY2j2b5hWdnP
	qRDF65SAzjrKDecjPBOO857Y0srLUBioNAi/E8FDjDu4YBYZsf9Pf5SF
X-Gm-Gg: AZFdTZfMctsuacrcdw4xHyVZl/uwHFj/qTTB37IdYoKaxTBK48c0jrGSScF4MrcHkot
	sPe3D+nL2PDLQ64rIeGwMIvpmQOv+k1aBjyFHKa/HbleAtL2fVkRloeoptEOQxYBZ1OXjCWP7vD
	Oie3AP1YQ+8CWhCmWmrVg+WKkmG2F67ru7ZZikJvg3bxngzPUPrx/hrFaFccs6ZtX7a6FXtUQP9
	7x29rGFNz+vEPHzGMd/Cj+/VI+Su5y7zd31Ahss4rzd3HAJGcCUfFXC2Nn4atMYHCO1cmb26w1d
	C0uhB4b2BW2WVrC5WnyhdaopybuEFejgtD52lKGe2+jQ18j5li++m83Hzz/TP5cwFmn6ieuE6Sf
	dVgDHh88/Q4Rw0GUMEsw/JUc/QdDybLNveMPlVEQuhM67fotsVfzo3s/XBUG1zfXVm8yIyePiE0
	H5Sp3TwM8HtyOHqcLfVdPDofFm5ULELen6t/BWWF26tnJ7Mhvzbk1AE9XrODvWN5DnBuMAAXx1K
	Cf28M7o7BbeBv8WchllNtWjM3G02A1W/1mRT9FLeKnV6hF7pdSbPEmfoY31KolyAR2Izp2IkOON
	Ee1LekrEtlfqvhdFK4v8KxtUXusHpfAA8UWgyWyB/duyjWGgFR9G7xLvgimyiFPjlFatxQ4K01V
	hXVdDBixflJvnV5pklilCLUNaaPXEmBBzVFE=
X-Received: by 2002:a05:600c:c83:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bdcf8a0cddmr179987555e9.12.1798161435598;
        Thu, 24 Dec 2026 17:17:15 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm9005009f8f.2.2026.12.24.17.17.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:17:15 -0800 (PST)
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
Subject: [PATCH v7 04/10] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Fri, 25 Dec 2026 02:16:53 +0100
Message-ID: <20261225011659.702203-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
References: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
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
index c8966b523c195..e2f50a137a31b 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -302,10 +302,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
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
 	if (ret)
