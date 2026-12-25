Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166824;
	b=XKI5oKkepiVohT2qvyhbM658DOlHon2CWWYj8rddFngqpFSpgtvXoDfjVN5dTsvmek+q
	 P3NAuEIPBt50QVR12lUL83KjfyjxeQbhLsvRI5/t1qk/bDb+OP3YZ+TEgSLagAwureEgS
	 AaTZqsbf7hJFl3vlHnp6+UOuACJpOqfhRhCKkFfHmA1QLPWt7eskBCcQtmffNZCRLT4Gb
	 mLmwmOnBNiF6iMzBWX2pJai/CSnMN5Dx+xUgqYPfrFJSFklNwZxAeJEO2EskeIW9DTYBM
	 y0GLwFH6Hfc9oAi/0m/hzJeamjcWLlKAvQdA6MWqA9xzQP21OLtWHgKxE1p0Dsga4Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=84RC/sU6cBUFI0adTfKzRKtygYGEDXy7pOVmZoOyAWc=;
	b=zgl5L4daEafWilZECQthX2973MTPLDtOs/Pk3wNWM1GSLBNgrCpl7n2SUF8J2O7K/Utp
	 0CrQEMXKNPzy+87wRWsFevclLb+fhJP7eQEEwPPwbZ1B2oXitYVKERRDNeAp/jOl8lPcw
	 S0Y/PCULUuSnYLgYyGEY9pRs1AG9iOlBA6WFiYtGoE4u7/DqxReO3wm/2oS6pKrEv6lih
	 o3qERUoAn63T9LmCzGLXVy4PUrCLEfM/jCuAmbqg/vCEmtFDnPcGwz2jE5d1yJO2sSza0
	 S1oaZc71daojVViIt9YO+3iAeHIHz1hq4aChRHhJTI37vw0UupCpqZClolNbM/SoMPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bg4kT6+G;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A1D606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 02:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55A1D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bg4kT6+G
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso2106386f8f.3
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 18:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166822; x=1798771622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=84RC/sU6cBUFI0adTfKzRKtygYGEDXy7pOVmZoOyAWc=;
        b=Bg4kT6+GmMWeteM8VC6tC3RjZIi7ilYy9pswC2Bf6lcJoue1xIPi0rIKcItQ2wvZ0R
         JaApTjzwA4AcFsw5DIjPSp5PAo82rJTlkp4+f/i0Jk731CxBVnPVwXUYx/XrCZXp2rQp
         OFnuKiMKL195/4V//rrD3hAwTH1y3irTM2WvQRk5YxX2hqR4FxND2JdATapxQc5ZynCL
         dUd4aVlnRE1B5OCb92mx5oqT/6G/y6hRAMAKa2O/D2FeagDloMbdm7+4oxxeUWHVW2N1
         QrxUCO7MTnwQQYbZ0KkiN++midraJuHyAFilLfJgWd383pHZu+XoTSq1Y2NY56ym5+/h
         Vhfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166822; x=1798771622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=84RC/sU6cBUFI0adTfKzRKtygYGEDXy7pOVmZoOyAWc=;
        b=GuswrV9IqSUCDgzOuW25bspuoId9iWtKmHNWlN/ROVYa5Li/JNgiUg17qzm5ynYs8z
         jKf0LJY5DGouc/qtqx3vbjG/m/+aUgD3R6dG9Ntc7YrFFLQLbF1FMqAAX+w1WqPqWUax
         d7r2mJ1r8wS9vaAfkxnjjBQ+wVJPM0n5TsHBpAt+aWSYnh7pQ5NL+Vl6b123ZuJhw0m8
         p/oZYDxnVP+si8BZOcUZTjnT11BJdHqs+ljUwJKcCudkUygACSvAT7MJLv5iAAd6AO2U
         H4quW3PxznGjWe/qTjAaMup8d9KVetuVlzUIiOI9sKdaOcJPpphG7RQdOZbdv6h3EfbJ
         TXuA==
X-Forwarded-Encrypted: i=1; AL+hErGHlKRcs2NtdmRgfXezb7k9IgOUa5wucfnRSWemiT4QgDpPc+Re4nbQ7DXMw5blrEeofH4lUSSONSbQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHjVLUuDzPNT2W9/ZvPxEWoDJ2GHRm+8YykKewEDkiIubyEbCOv
	aoOKfDd1CoTyZpU5GTsh9kMEPwAIUwSwpj6Zhs6ArVWA6MUVrbX+Ar63
X-Gm-Gg: AZFdTZfH74h/slBRs9gJiZqfRVLivzrmTzXiQfBHFUcFFPIRUQYKwJOV5HbKQYAyoBn
	ra6usWlcR9irtezaGGg7PAJWL3Pcb7hU4TVARATMofLqq/SZyg0l7TOVRDZDJgQbK+4lM2OaouJ
	EcuxPrWgRVr+7b3izSxQgn2h5fi3cBQ7V9nSUlacsOgYKNzRjaBMSbKLeOsTlYiFqirLGhl3JdO
	o5xU2Wc/ANZ7LQ6V5Hix/6/lQ6Rq6yE5QGZNQT8hSj/X0ovz3YpRPhafREyM9Bqga6dgXPUFIt8
	mUNSQu2QlMyaahRf46NVoiIOt3fZh2yYX0Q+eaV7X+0f7f4XeXEiWFPirjov7KjmL/vW999Vlgc
	sXdRvaruGFxTKkHxC/XMWyXqKCFQZyabiGKL8+l+qxe8u58hXqwWJj9rhTVtw854oW/xRYaDN2S
	VaA6HJ15OxRmg2UovHFBXYrBefYyMBafN2h18DtKfO3nsqcqqiQm+O6kD2cHnxr63E0KviA73C/
	t/1Saw2aSqmfH3VxGfNiCuqOqEVeNDubpJRB9XYrH0bHTi+I4B47zSx6Xz+HCkA8lphy4AsOBsP
	wACFiQ3LxuMYU31q1JHzP+Vv3HzhvHDL7waHrUMh4Wnu5Cn6AzHqPdTEPR9XAjS0XQzHUFsi6nk
	UX/Biw1URhO0VVbla3+0HxjwjYFsBwL2cpgPHgnByuWRtsd5WoJxRVGzj
X-Received: by 2002:a05:6000:1868:b0:4a6:bc53:2466 with SMTP id ffacd0b85a97d-4effbcba6f2mr19386954f8f.16.1798166821722;
        Thu, 24 Dec 2026 18:47:01 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm41488697f8f.56.2026.12.24.18.46.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:47:00 -0800 (PST)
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
Subject: [PATCH v8 04/10] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Fri, 25 Dec 2026 03:46:35 +0100
Message-ID: <20261225024641.786815-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225024641.786815-1-mauriziocasciano7@gmail.com>
References: <20261225024641.786815-1-mauriziocasciano7@gmail.com>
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
index 44e82ae7c656b..a9b37c59d58d8 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -317,10 +317,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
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
