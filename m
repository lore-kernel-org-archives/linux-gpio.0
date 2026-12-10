Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911104;
	b=BVSVlWGWEe2it4gWV2EpRgvPqfuxP/pqMtBlLPMQ+01ctgktO2fuLtRIvBl/lgOjqBjn
	 8HhGm6GSf87VceG8eTei4EaHAxJybs4DL6NkqDg3toVqCLEh3ubwgvG9Azdnvi3hdLi8V
	 JhULL/048i6R+xBpaADynt5ExuNVzwBSrSNMnPX6FH2p0SNUzUkhpwglgQLZONByTDo7H
	 ZTkWPBbVWLLHcNamd8xG5pfmOoiJskjD7S7Z98QeilRFQX0yN0Nj8JtfjQwrt4ZUMhJAZ
	 eG8vKzbeYUEVrfV3Pv8Q8SIwHW6FTWUTihf6gKhbzbqcSOR2saMGkO2NfKxVuJmG4kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aQ3SQl6okTL4xhAE0SVXY7ZFwu58Se9hqJTOZhkr0/M=;
	b=aAkZfh6TQ6y5D6F1Hnmd+Ii0vrePBwFkr4Inaxp0GJUXC2uYMt38Ggl4bwMv7Tx+xtvq
	 ybmrhEGVHEa7+MTkGxxpfJuRPetODR5dC9hx4c62yk4yH0+gNQb1up410A06/YimHwhS1
	 sv48WVrgBdXQZKH0Tr+trgVpj7nQdlKpiVOQZDiuKnWof209XgLbrEC0bJRiutDIZlQ6O
	 tVCTia1jtAYJIN4bN00DPXu7+GBxlcdVgFC8uLvuiyDkJOSLCc0t+0n2f5RUhCd+WvoGT
	 jfslq1ABGzoKE3qafv0+J5XiW3Ue12aIIaQz9m/UOhqvvne1J+pkvL0HsEmVsJj1+qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TnNo0s1w;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D639606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 13:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D639606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TnNo0s1w
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so17957625e9.2
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 05:58:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911103; x=1797515903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aQ3SQl6okTL4xhAE0SVXY7ZFwu58Se9hqJTOZhkr0/M=;
        b=TnNo0s1wdZ4bGQZdP/lfm7yHopI89B4N4a/rviCnnhh+CexbF1cYGirikhVTzIjDsp
         RyHKIuENxDjOUqW0L6anBnFdz0CheVXmWgXnS1PyEbx6LDlk0/12iY04ary/dtNt3UQ/
         w5lusZ0ZPyKn15j6WwOabH8kBtEAgzZ9UiG1tL+FynLzXEN1F+0EMzKxQNeKliYdJtFM
         NGhhgy+lXLGa1BDqhmdZpUaRKGW+arwiWerdIjauqJH/gsfEGFF9co0O8zF+0Ldqirr/
         0DnYG6AQx0r5fesCXJaGkL5Rr4tPww7e/GkVblYEcUAxUu0kaZS04HIcv4oIvOslisZj
         wUGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911103; x=1797515903;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aQ3SQl6okTL4xhAE0SVXY7ZFwu58Se9hqJTOZhkr0/M=;
        b=JehZcTVNmx3KCV2/kurElwq4TM4wQJw8X4SXsFFKUKQSuOoSoc6qxuvqP7en/sY6A8
         mMHiQjJXuUsLO6EHHPfLCdJXSlG6iRo1Yua7bzP3WyQSQ/4BB2+JEOaNluA+Qoy1I/5s
         4vpzJ7skGdswrWFf85aGDI9xnGALCMCIsUWVk25dRmFJ7bn0VSswq4NVYaTYRkYYdkZs
         L+jlDgNsbuLC7El7/+xtTZnT4vPXnsCW23R/63RYfZqMOULTTqH/d9k2bfvvABOLBFPo
         tKitWfobth90hoq4weiI4NuHQTQf57icyqpmGV+WX6rbCni59EzESlYjTsUrhJ6OCEP3
         fP7A==
X-Forwarded-Encrypted: i=1; AL+hErG3yZ5Rp2eD8p17b8z6l6rGPGMiqEvaz8yO17kcWOODm4M4q3ozAEO1LXiqN4JWqsXfCbc4QA0nkAOp@vger.kernel.org
X-Gm-Message-State: APuU4Z/QNGveIBN3dwwHqu/CSS4JlHki0dS0N8ena2rdFmP0V9/8YIqt
	43i0KihDwBbSiKAzNaYnXLryFJWgMzwbPeY0IcK38EAILXWNK97+uOxe
X-Gm-Gg: AZFdTZe9hPzuwPt9/cmohkIe7R8rfh+ZcmWNhF2I9ZZYdlxb56L8d19udvpGelb8LrM
	evkdtdcPPP9tMaf9ijVjqlKjxqdLsx5+GPzPLFeAlVoOQCioWc4MBMkogep7XKyBP3CjNVXWKJx
	KsSgYn9P7u0VififoJ3X5gMYJeFYjSrzSCVKDUlJzPMRYyHCqWRfBtBbMCYqlFoftf1131t054w
	FjTD3AkTw9OYbrrWeyjVH4vNRhiuMJ4R6LV7QjGPUd0CShBgH0edsG5I750iqfXRwoNFd8CM5Gr
	EF5pk62mI15HWr7H3aWRoy3fIXE0cV/yWOYoxqYu4AVwZX4E44mUMVQM52sSIfP6zVI735TF7OS
	Xbbn0oBzwlOr5+wA7JqLoIBtlnkdp8mDKOeQ8MNTyR8rDhCWjbrlH9TAbAVw9sCrrkWE6lA8vRG
	jiwzrU8+JV9FWZtr71tpA66HoVPwNFYP2YWnar109ssuAf3toxtei3ksZGg2bFgvSmwbTuZp1rr
	IrwCnL6lbhy9GN7loVWN6LnIgMqjCHwN/40rnyf7Tu4+OYHRa73LSmtabsmkfgjOs3QuBFPY98C
	IiVO6sbJAjjmzGUu7wroQf3TYaZwMt6VHCvIA1pnMVey/TzTF8wSOzfDag==
X-Received: by 2002:a05:600c:c48f:b0:4bb:aa4f:c027 with SMTP id 5b1f17b1804b1-4bc0ec7006fmr117027995e9.0.1796911102366;
        Thu, 10 Dec 2026 05:58:22 -0800 (PST)
Received: from SMW032656.wbi.nxp.com ([128.77.115.158])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc22d52ecbsm26185425e9.3.2026.12.10.05.58.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:58:22 -0800 (PST)
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	elena.popa@nxp.com,
	cosmin.stoica@nxp.com
Cc: patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 0/2] ASoC: wm8962: make GPIO-based HP detection work
Date: Thu, 10 Dec 2026 15:56:25 +0200
Message-ID: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>

Hello everyone,

This series contains a little bit of a mix of patches (2 features and 1
bug fix) that are needed to (partially) make the headphone detection
using the GPIO2 and GPIO5 pins work on NXP's MR-NAVQ95 board.

A little bit about the setup:

I'm using a MR-NAVQ95 board. This uses the codec's GPIO5 pin to detect
if the headphones are plugged into the jack and the GPIO2 pin to signal
if a codec interrupt has occurred.

Also, the WM8962 codec has an external XTAL tied to the XTI/MCLK pins and
is configured to use the FLL as the MCLK source.

For this to work, I've confiured GPIO5 as a GPIO input and GPIO2 to
operate in IRQ mode (i.e. IRQ function) using the "gpio-cfg" DT property.

About the patches:

1) ASoC: wm8962: implement GPIO .get callback

- needed because the soc-jack core needs to be able to read the value of
the headphone detection pin (i.e. GPIO5).

2) ASoC: wm8962: add GPIO interrupt controller support

- needed because the soc-jack core needs to be notified whenever an IRQ
was raised by the codec (which would happen if GPIO5 changes its state).

3) ASoC: wm8962: fix interrupt mis-firing during runtime_resume()

- fixes an annoying issue that would cause some unwanted transitions on
the codec's IRQ line. This would sometimes make the downstream IRQ
controller think an interrupt was raised by the codec.

Apart from this, there's still an issue with the FLL lock interrupt, which
I haven't managed to get working right yet. What I've tried is enabling
SYSCLK after configuring and enabling the FLL but this doesn't seem to do
the trick all the time since there's still some cases in which the IRQ
doesn't fire. The datasheet doesn't seem to specify the conditions under
which said interrupt should fire?

---

v1 -> v2:

* removed patch 3 for now. Said patch was supposed to fix an issue with the
downstream PCAL (i.e. because of the ~50% DBVDD codec IRQ line transitions,
the PCAL IRQ would remain forever asserted), which, lately I haven't been
able to reproduce using the NEXT tree. Still need to fix the FLL lock IRQ
issue so will do more testing in the meantime and see if we still need it.

* link to v1: https://lore.kernel.org/linux-sound/20261127170039.663-1-laurentiumihalcea111@gmail.com/

---

Laurentiu Mihalcea (2):
  ASoC: wm8962: implement GPIO .get/.direction_input callbacks
  ASoC: wm8962: add GPIO interrupt controller support

 sound/soc/codecs/Kconfig  |   7 ++
 sound/soc/codecs/wm8962.c | 233 +++++++++++++++++++++++++++++++++++---
 2 files changed, 224 insertions(+), 16 deletions(-)

-- 
2.53.0

