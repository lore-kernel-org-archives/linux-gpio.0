Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286708;
	b=Rk8eonMXWznuhShBhq1s6h1V1Or/XJnEesG2A35WhwEmzwkGOmfBNc98w6D4/WMTldHV
	 nvfJkb1EbXMGHzVA56HjIhu8wus4mqbyfwIbVKKno56gKHQR+Fo0vA/8Ul489csOnbdyF
	 Or3FMlrPH17Pn2UfLs3mIctLpMCTCQyt2ga8VR959tQ/LjmZcceXv1ZsXrSjxlx8hjIiE
	 i3//l/5BGnncKn30C0sWioCbefwyDO2D+viVH//Dmrx2XFLVXpQCeLeIwPX7/evaUIC4n
	 g/FvusHyEmCE4fHbXMSCRxqEryVmiFGJ8F8LZnGICECYneGsAMWPtjPaBn7RAjqeJJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QMKtsPdGbIEr19JOpWx6sxBH/qVwOfmWWfmvV+YSdws=;
	b=fYaATmBqURETrtqpfQhEVG9cidtl8jE1K569CxpTLsiGXQDa8MTJqh37GxWi5XcZR8In
	 FeleXM0tDkj23GakEEEVzYqfxGtNyx9DhoCNqTPmQJ7A95V03/OETPhzbZDMszCk5Sb61
	 n5nmdZAyM4roORvOFiPmvBaVGF0jVcL6ESNKWPEC9vMgGv3HiPmNUqXjbQtxm3UYapfDs
	 vsX6W7p1AkwKRb28DKlzg161AK4Ac9NELFFsmdUsl5eki2A4tzJ51uzh+1UYPLKxGuxD1
	 VeWR3E31gTd2r4Gk27oQq8PINW19oS19orksZMBD2xtPed8Gz+tSox9GWrp4tmMs/3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RAuKExiv;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC31606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 12:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CC31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RAuKExiv
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so37638465e9.2
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 04:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798286707; x=1798891507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QMKtsPdGbIEr19JOpWx6sxBH/qVwOfmWWfmvV+YSdws=;
        b=RAuKExivfXm0I15/LgwWqKHnI+jvSx2StgXz98S8/fPjjbHyRTXst5LJ5b7FqzQPyg
         BLDlEJECsTgMNuVxYNolk2B7sWenkdnb7UntppKVyyiSGGbW7JDXUCHcBBRA2Dq++fbZ
         U7fpsQVoBH7JCCLGkGETVdNNUsyK3nGTCUqkm5KGqvBU0hwhCHoM8sbknTowVS3VUBwI
         K4BySyDqgNK//WJMPNxMob6TTzz6qci7oKeUVnl/i4SeNb1JN9g4uzwApCPeJbvkgBaJ
         Q50GwyVb/I+JFdG071ksxgq2mCCSOpyXwfcyN5OsxQBIPpyBux+GoW934H245B+cdiOb
         mLdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798286707; x=1798891507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QMKtsPdGbIEr19JOpWx6sxBH/qVwOfmWWfmvV+YSdws=;
        b=cCxA7qGJqb9yaU+5MmQeyeLesDQMtwYDpZSxAfsr9zWtgCN526MKVKZNve0VrdSCW+
         giuvbjklDQcGNS5eQKYy3EoV+eicmZ/cyEojz0Pkwfui4u4s6DwjWPtCY0j4/+M/9WmA
         8tnn0U/3xH37Derggkg4xjYNT4tmIDsJQf342KlQKKPZmjtVVtuRtHBSxbPQV9AkBeva
         wB0WhYwi3PPZrNDKVkeZyD9TT/7+3sZhF2opsdjUvD8VT0jujnyoIwuB1x4rWzryRAT8
         w5K9ksDnPcm5mSiEEtmk9jm8W5lQYru/oq3gpMXla1cT9r8T7WgfVAwi56SVf0JghATD
         eTEQ==
X-Forwarded-Encrypted: i=1; AL+hErGZr3U/PlQ5bZjuhcPeteWWGG4s9RlmJRslpLAre5uNqHyN8OBD2rsouSr3WF4EGEjlrbTXO0IXstid@vger.kernel.org
X-Gm-Message-State: AB4q+uEGoGdjoXQ8dTRFnWwr1S68cu4KELDBTobjLzNAuA1CNdY4xi6s
	UTwB/ydbD5iCUDdPZ/6N8NNW0bbfHYhmB4ArtHIQsgjJlif/YDGGGoW2
X-Gm-Gg: AZFdTZejZukqIiFzw15IeUUsypOXPWB9xQMsMdfUysbEhnXIjmtvHWULe13OLAB2U+T
	qbWwxIoWel25VQDcivnVHdiiQ4w8sSFLsQm2Mmmrh5Hwzp71E6nsZg2PUUY52piLBW/9w/5AX5J
	pnDnOKQ9fPXWTkdluw4d9vUzzSHSq8lKn/nCZClPNki3iZlgSobxxt9mXpx3lRlvfs42A7USTEu
	8Hy7R7Otb3YgPlQ3NEYZZxREu78PKeVpBsgv1Cfso8Ax6alNizgAh+iOwy2oJ3R9/NZcRIHrzAX
	g0sj63wDlYkOH53T0UVLcbUjV40UqatAABrIn7kIrOVId4PZSb36n0FnlJrOtUyOUNGvxidEIUK
	SySZXzrtU7X86baPkOlco/3FOPWz4Bg2xkOXI0thjBP+Clu7y5a0OfB6GD8K58OetrYgjuryLHm
	TosFue+IaKachmHbmIlZkWIKmBOO2UGH3OD1Z/MxCTHzbIbFe8d2sel7oYH5lVdv9+PqtMN2SB0
	4POsmhatwBXycDqO4G49F1uOb5HgZt4oGbEVFj2QxLpZCz7xrqodu7o2ZFHBnttjQAy1M0m6uEs
	CAL60hVVuIEDgwdEHZlmghBA+AdyqVKD3MKg4ZLR2CPGyhCtb8j44kZLUMwIH99S05tEU8CiHoB
	9iKKTBITtGaeoFEqNwmRjRf2WwB/cdvqzvQ==
X-Received: by 2002:a05:600c:3b1b:b0:4bd:d4b0:d9bd with SMTP id 5b1f17b1804b1-4bdd4b0d9fcmr209560395e9.22.1798286706919;
        Sat, 26 Dec 2026 04:05:06 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:bb0:fa3f:683c:dd55:aa6f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm235401805e9.4.2026.12.26.04.05.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 04:05:06 -0800 (PST)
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
Subject: [PATCH v14 04/11] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Sat, 26 Dec 2026 13:04:03 +0100
Message-ID: <20261226120410.773986-5-mauriziocasciano7@gmail.com>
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
index 7567182846a1ae30f08fe684988eac29c44de3dc..ec1ee8699723cce7666d8ab4e33bff049f8a7e49 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -347,10 +347,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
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
 
