Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148080;
	b=pHnRHMrJuUEFT51+PIUei25W8eMPLZHZvuKxqNMtVNKRpkQMPb+YDb3x5vBhKrdzHDgW
	 s/QJhAuCCNKEXfS0SCW8jIPXFgAZt0A5+CBEAPglunfESHzsqZoIMYH32B4nBiBHIRZst
	 VLv0CigXkgzF6eamD8237QowVPftcFj5wL8UtoKQ1faVw0MUEfQV/8QJHGrNKih5iTfov
	 f/uDOVmRBfxm2z4oVoZsvICIo1s+dn3k5ad/J0PPCTgTkxrOg5kuiEARQcX4qA4o/1dNd
	 LpTZPAZf9Ef6XpE0llU3PlE/iMZwhVHPRxWD1jyatgc4Dvm9dYjbPnEPT+vdMhIiXSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LcxjQVikbHEp7yO0VFFDZzXXtVOjGQbBBaCH9gA4CMY=;
	b=hbl79VaT7IYFsGBAp0Rx+zRcd5nNvidK7ZNoxEyq1MT3rvHGSfNcyTBs1Gdlp1N3S4XL
	 dy7dfVw9sQnCNFDwUt8rmsSpHhGGNqKndCsg8n0Y3epPU0UwdwGnR71iU8xVCmy1wo3zO
	 ulOzKnyAdKD7Pth2Gs2/etPcAaY2Y10uO2uwM4Ohs+pNWcEhtv0Pc6eFt7HV999La+VWy
	 FjZzJ7V0tPnxBX+uBUBKLewK4yq0irgTQPIQR//3ncPoWMTWFNq+MDT73E+C+4AqeYrjv
	 Jt1oGyoBG4TvW/yIGGPpw7RvwpjgvHexFcdzZkEJaxt7cmu1YwvARL21dvrvHRv6G9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDjCdQxF;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A13C606A326
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 21:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A13C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDjCdQxF
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so25619335e9.3
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 13:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148078; x=1798752878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LcxjQVikbHEp7yO0VFFDZzXXtVOjGQbBBaCH9gA4CMY=;
        b=YDjCdQxFuH8BKmnyS3tZK8xkN+XTg4fhPQv3MIsVDpGEXMC9OG5rqh9GUs21+Fg7TJ
         1dIevgw6d/6Te+a4bmbm8zG1MwZ87tXHUHbAL3t94q0HV8Cz/0JC5sZfCwpBUezsQ+Zq
         ozftjtLJIa86+ci/v12KDtQAUrKQC66NU8Ixq02xnRNx+w2/wWy0TxhpNOmMRGUl3I7R
         K6Dxn0nJGNLC03fPdQefhluNRvP+nBekXJhczT3DrvWXmWxGgM5fIR4s58T6MAsEbh5s
         gd1ZwLIdxSSt3oiTq2fIk8TcEgQ/y6filW+CuCvASXPSjB/qnWPUKvdo/GL2URnbwnBj
         PHPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148078; x=1798752878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LcxjQVikbHEp7yO0VFFDZzXXtVOjGQbBBaCH9gA4CMY=;
        b=t1ixvnPcbWIS1XTwFjkT/r8TyL4oYc1KW6ei1aVPzHFiDMTlfZ4VSuXmz3oIaJsY0k
         M0W+3MAwriKF8p1llmPbx/iqi4/TK/zCAU47OgDp3LtwZB95yM67Yxu7QCIHomHV8wmi
         sEWZhk/ynXrkcHXtvF9mk3CdNkYuGPRIWz6DvgpH3MyB0ouPSziVr5lh2C3KSqb9WfB9
         4iHXZ4Okr3CBhqPPW6U8qQX8Qm9Q5F6NX5x6xZSOsCpVwYub7qS9yNTTvL7Rin7XN/yT
         7LWTHvY0NVnEyVeRXolTyeAURJEaXiu3YwINfqH1R8YlujdwHasmDODSgfOQBNhdMgel
         xCvA==
X-Forwarded-Encrypted: i=1; AL+hErFWtjvrhV+LwdKCLy/tra0bFuSyRiYbeksDl302zIs9t9XxKHNcFgbqhMcHOedFn8zoXHvw7RmcMl5M@vger.kernel.org
X-Gm-Message-State: AB4q+uGhQaIt7M9q43t2ssB6thdRNRXMnk36wHyx8QNDuurkemf1M1GZ
	CUHt4otlTwL32Vt43B8+nQIDljYQ7rnH+VY4hWPr/OL//b3M8iZ0H5sl
X-Gm-Gg: AZFdTZcfytLcoDIkpmrdJQlvT1XPcvObQvZJnuU/XKuuICKnr+STOs3YkqRAymcwN52
	Y2W0DblGr7H7UdF4K2d5cSOSbx5lY5MaymChzMKEKcqaIeBAYqIlan4uOHWh8YIPell/ffd1Otl
	TYT/1idUUPqUfD3UD+8WejFSnI22+HYX61s3RXcmDo+cvwyutECRRu4L49GXdvemDYB3IKAd01N
	q05cgr9ce+Wnofor16T1a13jvIN1W+F+cAUWe8aeAiZd7R4UwCPvgN89G1ZTLm9aklIwDyb73sC
	4GM3+2eFfntpYm9eqSkW5338KPDDMiIAHm0rjht9fAO4SsF0SAErnvWWfxBKcITV2Llpj7XPhn6
	WRSmNRKk5GDZKQkHHOyvR6Jl42rSGsDnHT4gOSzPiHkfjxMYBPCNz6FDiUVK7QdWLjeFCLoD8za
	6s2WPUlBdXYC2MxdNu8w6fLbhEAAyQ146eDcnsCFytnNFfh+Zv74sw1SN9ljWCEwk6NYIJSjgb3
	WwHeX4deViZEh95aqdXVmLjf/2g9mR0MRNBDyImjY3Mr86TtQS3C+efVQByFR222ws3zl6dyHeG
	llb2bZ/FKoxprcOKolBwX3YtRWJ8NLr+CsDDw9DVXs9XZPxvVkXcoUB5u69rIdv8B0FkfcOVgqe
	2SHjDlfMbpIe1gLllVZ2JJ7rr/sF908kW0is=
X-Received: by 2002:a05:600c:3baa:b0:4bd:d328:83d4 with SMTP id 5b1f17b1804b1-4bdd3288777mr143686255e9.3.1798148077643;
        Thu, 24 Dec 2026 13:34:37 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:8fab:8939:85a5:aa94:2f56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm321447925e9.3.2026.12.24.13.34.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:34:37 -0800 (PST)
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
Subject: [PATCH v5 2/7] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Thu, 24 Dec 2026 22:34:22 +0100
Message-ID: <20261224213427.405117-3-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224213427.405117-1-mauriziocasciano7@gmail.com>
References: <20261224213427.405117-1-mauriziocasciano7@gmail.com>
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
index 3dd5a274c24..f13eda7ac92 100644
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
