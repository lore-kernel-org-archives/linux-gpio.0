Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313586;
	b=GWRn/EbLs2IA2bqy/9kaFJdNv/cG/gILVGxvvcRgOH6IGcRXpXpki/4bnh/wY0axaNUF
	 ye9l0GBuV7OL8fwJTenHPEdFRrEtNJPcVBygMJCySVNmoUk4RcRWsEmjU3ZXSh59kBVls
	 Z1UqdOF+GwOIHshSV3p28s1SilTS89tifiKzHNyMIzc0oW+pJxVe3IjJ7UAwhvr9SE1SR
	 MbhqOFLgUzcSq7+hQhdXgWGeWqnSbqYDE0PaTJmkVhSm/qRTz8Pg4ly/vgQPwtnAlefQ9
	 nAmEjoqMPNDnCTDqhefJ7sWXIPaY5ml63RwVBAMvgP3jqUtTCrghisI8SLW4VGD8riQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cYDOAE/rLcvQYjkJdxtw4Q56tzrUeJyaa9XKy+TOczI=;
	b=eFokPgY0jxs0JyE07vX3Vne9bWny0P+GZrLR+RDyM/jGLJXJjYLjUYD90WAd8GubyLMm
	 zOG/GcvmYow1KjxR+EmHsvalq8l0njIg2B+FpgdiqhGowWzPoVkL3NDlQAWtHArap/rJ3
	 mwIfTuGkN6r0trVFuexuXAZAG1D5S4G3M7yCObhHnV9JxFiuhSvNVnGoXOPU8dasD5SbJ
	 u6S0bfUJgUnMGbHfFSNXgZjZd3ctay23NK7kymRJqmGgqy6oviTHM20dxDLUKEG8ptc9a
	 AaqZ34dLQHiBHpCrAZMXHSgcjofkraUgcDGXDElM343/yAbFDmwcAxg2S+fljqGKuhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZ8iW4oK;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A57606A31F
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 19:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A57606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZ8iW4oK
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso3787696f8f.1
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 11:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798313585; x=1798918385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cYDOAE/rLcvQYjkJdxtw4Q56tzrUeJyaa9XKy+TOczI=;
        b=oZ8iW4oKSuYd02+0UPQOjio7mDxzy0y0AMZkEg7vWd91nFXBLC6EWUF2ssJkc69qcN
         RYZ2k4nUUPBpSloFwHrPSvQZm1wT+vPwqnqHbgA110gqRaE5edgbeQ7ZdDytSbZEvdI3
         57+aV5Tk7QBGxH12mt5iaxgYlvD113jafY3tdXPuJg5f7/oVeWQAf58xcR9r37XT+8zx
         X5lI46WvJ6DrkDBHtyXKpv+fOqm9saEXIzJ/AcCrPMiJqz2KrwFu3cXf4p3HCP8Q+jmy
         xkQP8EO1zWkLbxAaXc8XTkxnaeSMhetGRbt5NLRfLdDnn0RXTlJRzsewByojvJ+bmuim
         qt9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313585; x=1798918385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cYDOAE/rLcvQYjkJdxtw4Q56tzrUeJyaa9XKy+TOczI=;
        b=Brga5ScMfWXDMPfy/HQ8xMbxX2X3uvNb1vS8klUoCKBmQQWEGlW82sReDLWMwvs9Be
         tsIQH2p0tbbpD+NGcnHAMMpa2lmkaCXmR+oGfkG5dC/w6PWyxbXo+X2bd9qTvmP3tzEI
         P1JgkoLW2J1hkTwDSRAhkWG9HVCVlTISeFe5c9OwVBvG3C1O6X7Ah3zPR3UEKhMyV9xe
         n/R7ETCKsJsfhPc700RVX0zdgoHoVClvtvL4DCTO2B9S5CH9xKMA2j1ye4yDxQVzD546
         S8VMOHbItj3HVWnRHL+CE6/CzhJuYDdIhQqnwUiPDEm+Kd0Oa+/mrSQU9uMMWFTousuX
         LBcQ==
X-Forwarded-Encrypted: i=1; AL+hErHVdEAhkf3pADfzG6RufXJU/ahn5OHI2WSk2wpICbGt0gpOMx4/VUfsc82/d3/Rnlcto4jZAEvfCyhv@vger.kernel.org
X-Gm-Message-State: AB4q+uGX4PGT7zy0zfD09l2QhB9t1H78tYayUM7oNEcgYPh8rxE+u/o0
	MoTh67jsxV+wEZU9E7kHAaDyKpNxbqPh6MJTcSBQ3GEwkZrQSzBAwPnE
X-Gm-Gg: AZFdTZc7XcMh38GzUCQviZtPu+T14kiXDjBV/XT/I9XOG8OyEk7htcNUVU7HwVf4ztG
	u9MTpHBnK2sTYhsGMHRzvJDUcyABgJ0h14wFMZKwvUDq98Y5JuX1ju7+i5RSo0RLKDjtszJAAU0
	tlpVx/fhTikFNZVcVYJ1F2PzJ3+VCmutLYLDyunGBKJpKaR3ODtbcIowRrW9hO01y7chZfA4PBa
	OpZBvZRmgdiLd2SOZqIKHEcCESfboSfI9We1JU9BYHxm3SDBco9kPcQNtlVwv/rhN+jX3YmJ7N1
	wWP6Zgnes0DzLUOBWSNmuf767y4IyRUqhijJl/nHpWPt65vVCR5yM46W/cMJ8hcfksuhH9DVwyg
	Iws7K+1ad20TL2nCYGt2BJ0/GV3rTIoOsrr5CRv09IYGohIkGCvqm7SEnDtskQa7tgDvY0Ct0Ho
	ViBM5ZPSzafmsm+f4uB+d7huZQS4MwULnlQhUBgrzH4tMcYMCU+te4AagRPSJomDe+k1VLKt4hw
	Cla1wILBgEP3YYVuo/65opHR3LXJjTPAnudS4yAXzXtIJH6LOUr9xQkwTPggsRaWZ+8MJCAauip
	XuxOSN2YEy5MB5XB531/hK8PV07EemRlGvDyKm9O2QnKJH8+yaGRt1NcTJoi+J15HG6mYeYLwmN
	j4JSSJ8nJ5bFQZCYv1NTaR7YlZDzmGC+vxlld
X-Received: by 2002:a05:6000:24c4:b0:4f1:4ee7:4309 with SMTP id ffacd0b85a97d-4f14ee74342mr14523376f8f.3.1798313584936;
        Sat, 26 Dec 2026 11:33:04 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm23235207f8f.29.2026.12.26.11.33.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:33:03 -0800 (PST)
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
Subject: [PATCH v18 04/11] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Sat, 26 Dec 2026 20:31:17 +0100
Message-ID: <20261226193124.1454905-5-mauriziocasciano7@gmail.com>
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
index a5bf68f3efd30099262bffd673e866eca490d270..e1014470b941e1cfba0c0407beb87e496e4bee50 100644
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
 
