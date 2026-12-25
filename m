Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234044;
	b=ve1Qvdk1ch50cL6GX7NLemKdTa/fQLlRPt/wIjTMm9Y9SGNxIu/1YUHKyU79hgb1cRtq
	 4Oz/hsCnSqxOKWd2qgFJ7yuIrCVoQpLkDniR6dDAH96k5+bD3QY6+Jx2LV42CGsof/8Ya
	 MSvwRFRj38ZqV05AiLrJeJD5QK5jJrkowvcq1Ja/GmPDCnBnw4fKhYQBpA9GPd+rtHkHC
	 TwXFx86qDjzOSJHySUQ+UD+E14PLVcXoOs1ExxUOb6Q3DVp2lPyzTKsvtil5BtUkm5eBt
	 u80TiKjdvoa5WdjQkHoTJAA0f6EXrCp9mOx1L9lI5DkUsy8aJEhevl6HYHXOQfuApWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nhndOUz/a/m6sbQtnzrW22T6wCOfxs+VCeZHVK9NdJo=;
	b=YOSeA6/iusr19yY2fMpeic6IUuXnPINOdEWDbskh8UH4S+fseIQ0ckHs86hUt75FJ3Uj
	 rTEFDv4e10xUsT4Xt4OINYejnID8AFfblcdIoP3Rarb9S5ka5I7CNYSIcxT19YaXWZeB8
	 ERw1FKjtJvtUrHAZ5V61vDs6e4XmLdSr4fes9USJ+Ar9AP5wsyIMfioXBjZhukygGdv56
	 RsNP0wVsZAWeH1rJmw8izSG37tXHoPpzJitmt9cvNDZ9ETVfEAopMsFKdetvzCCjgX5Lc
	 gYkoeh/3VWDA0VDaPZFFm0VUw05zkjy/hydZu11FfiX33PMURyUMXY6nzSfPhLX6chQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TC2hPlff;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A4BE606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 21:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A4BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TC2hPlff
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so33944385e9.1
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 13:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798234043; x=1798838843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nhndOUz/a/m6sbQtnzrW22T6wCOfxs+VCeZHVK9NdJo=;
        b=TC2hPlffDFbDN8HWQixwMMfpzuzOzkAeqODB6pHxTFLfRsGT5KE+zgPQD4CqkB3+0Z
         3lqEIt25xh0RNSfslnuGAX9NpOFhzdZin8yyQ+x4tRuD/XEWPU64NsB5kARUOvuNsa1T
         od1VfahwZcUYnk5qUJp8wTPXklqicHorpi0TGbM5hAaC9jpKnfXP4/dGPj/k33deVKep
         U16okPYyjIFGAHcqBP6BEjWZ2Fd3OQCxod/EcIS1rcyYZtFmB+NMSK7FK6LUR5DNm+8y
         c5MixDfr13nJ2mg+zH3a3ncpyAM36tfQdv3oAlGniy0Bp6oTPff/uygP/VVjBXVHv68t
         RhdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798234043; x=1798838843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nhndOUz/a/m6sbQtnzrW22T6wCOfxs+VCeZHVK9NdJo=;
        b=Cx1+mXmkJqYRz46HCeesv+5gQ6pWSBdHHrv+thG8q9fihCnZ3o+xzxXC7U964eXSAI
         4iTTgfRubop5E8qSFKOIielQA3KLpMFDTgz2RnUHNOiygkmqWNKWgxkxIEdPWnlZ6pnF
         QM4groTpFMQ7vVkJ+cdgpG3Zz3EEWpvRWuYREUcP0AfnBBElFKKb1u7IbCNBQk/+E+Hv
         JFQNN5CXIkeaF87yMGPxH7EyCkpP67XvArhH7Bi70MCWKEM+sS+gyRinWS6CEnUYVZZR
         0K8ZQnlnt+fDGOuIP44oorzbDll5l3Lyyu4RvP2HniNYmbzzmuIMunQfA3SIDs1v+vJS
         1dhg==
X-Forwarded-Encrypted: i=1; AL+hErEYH7sjB50JRMEmimCg98K99l4XTAYKNT38YL0GT8HJ8mwfuBOpZ49mDZjJodxS0MabeePtHu8i6Jf9@vger.kernel.org
X-Gm-Message-State: AB4q+uGWlIi9I6Rm71Upe5sP4etZaf2cAB2pLdqnYDVRjWJGBnSUAvFu
	teqQrWxCReX5H0wTz3iQOzZPCAd9BCoKfRe1tPJsDMhUa1BwbCLwK8tM
X-Gm-Gg: AZFdTZdVWRtq9qeklwChFtW85DrHNRjSDz7jszAiWAon7iE7a/5FBqU3QKuQLpjOOwT
	hDxnao4l4DDvYIjTsO2D3+VzfTXnG2S/o3QCko63hOrULr8pngcOtvbFfEPhwod4zETb+ZzvyvH
	JqCc1iUHzOCFD8yDNjiuRI4zVWDfa6zI5ltgoeUhrzNTI45j/5vUq7fj3pMfEicznxl3LcF1Pbl
	NNu8RI6Bnujm6k/AH2vsXWzPGxYzXrkphpMYXa66B0JVG4IjFbP4htQtWMXmkZRCgnDL/pm5Nw1
	l3HW72Chep1EnPQwpV/vpp2cFmRszZqfwvt2HAXQR3nd/CR0In4Gg4WjU4V0iDRLEktNYx6dpw2
	W07/VDTKkQDanInfLhZxUgQNNfcy0+6jYhYstvHJ5TbVXZnKCxDiNoPZ4OdA7gjO/uWxqIzpTLi
	8LNSuVehTfFJfwVBJe+HGu42KEPRaSku3kGXLBRur6lNt1jTCwNQ3NQAlTBe3l9+gUUEtW77HgI
	XmT+4hQIuWOpQMPIpM4FkvMreeMFjywBCaZDkdTYA76FSnsKHxvdEfiANrKlq4+yZ4qhDtug6D8
	qsl1LjkWTaU65FWV3PbrmNp5f6nEftVhIEAGFeRDxIRpn/xDRPKvsaKnMYvLPXNrIjRQPxY7Wqw
	iTXX6rtRxSacVMNy6Lhh10hM5Bjc6fxGA0yk=
X-Received: by 2002:a05:600c:8287:b0:4bd:813f:5587 with SMTP id 5b1f17b1804b1-4bdcf8b5828mr214092755e9.21.1798234042718;
        Fri, 25 Dec 2026 13:27:22 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:746f:d947:3656:4878:f22a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm511895535e9.14.2026.12.25.13.27.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:27:22 -0800 (PST)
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
Subject: [PATCH v11 04/10] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Fri, 25 Dec 2026 22:26:59 +0100
Message-ID: <20261225212705.67862-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225212705.67862-1-mauriziocasciano7@gmail.com>
References: <20261225212705.67862-1-mauriziocasciano7@gmail.com>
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
index e54320cc4cca5..e1c9f3ca7f296 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -352,10 +352,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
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
 
