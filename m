Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166810;
	b=zuJqVNMkFZUT9CZT4AZG4ZL+ctqlxLf+dpr0QCkUoXJwkH2ttVfboXx2ZFSkxWQMjuFl
	 9K9lvapc1JixseQQ4aQK0fBGB7n8BQGc2frEjFGi8X4x8smia5girkY8ELvycW+hr+zFl
	 01/lBFI4ezuJi4KS1wb72Cko8qxN1HKyeP+N9zLLA3+2YSMjZZGEHHgdw8gyy/tyFnsVu
	 cFgiI19JZlRxS6zY8G62Pbxq7YTxfaEb70fmfe7xDQeFumc9rd9ZV/kqRcK21YKHNG+o5
	 YyNmdGobLegLabSqXd4M7qTsRBS0AEI2Pn5twd37lPeOHMr8f4x8dtP3YGTOizTwa0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C764hic+iFZdVEE/9OY9jK1cl6IogyI/e2bAlHbgEKU=;
	b=foRwMWZueQMnY49rRF5pKzRmLc15ki8A8VvJnziDufBaB36sSj+bHghoQNAPQSZlW03b
	 XRHuvkvAe1sKNg7Sc1qn91JFX6/bjgLZA3idtygAt+2KCi/8SEGNcclloOgfYaPfwGaDg
	 K2+i+How8uCq/04PxG3iFiOLonfUTteIUN9UPR6JXL1u63rdwtpaZdcl/xoVhFYoHd78I
	 3o5TbR9qi4HHt3Qa9RGrBXRjkc/JB45VllVIpM1OyuHvrmE/D3md5rp2iH2n6xfhPS0BY
	 YlIXfJ7w2MR2TnpZ4fNJQlhZDRMGqWyoYglFM/D1qMTInHyUFYuD/y8cBVJ5xmdE+wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kjlfl36b;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E84606A31F
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 02:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E84606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kjlfl36b
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso1385998f8f.1
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 18:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166809; x=1798771609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C764hic+iFZdVEE/9OY9jK1cl6IogyI/e2bAlHbgEKU=;
        b=Kjlfl36b9XfL2KzLFQC/wQtMX6zsW85H+zZb9yxf948q3nHuGe6sQ2Zvo/1mEGTRux
         /s9lEFGsaePxvCfDcD9ab7e2FUChrMfa+JRPVMqj6i1wtrBF7La7Juntx3WWN6Qf5fAd
         qVqfcKW9LQhJOLGskqw9ItgbtnwYmJShT9wR4Yg+UCLtxFHdvxJzLFEHtEFs66Kj4W23
         82JHJ/m7ZX9s1WulakTT1XbjSiY2qDtKLLxSyJoHTla5yNISRhqFuSLBjTNfK+kpsxf1
         Xi99XRImZc2AzpDbhAVf7BOmNucbCq3BaPCBfamJZEJFi3+AxbYl9FW+X8eJu/1Lyv/k
         ckCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166809; x=1798771609;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C764hic+iFZdVEE/9OY9jK1cl6IogyI/e2bAlHbgEKU=;
        b=ffwt+lshZpMRtGXPPK+qwOC5JPsFL7lpfFBGwRjEoYpjHqTiN2pE8uDyiwLvm4TkRt
         OBtBOC1BIlLaDLkFRhUFsKx/ynuGi3+u6QF1+b/AnueEYh9fmoKg5YATzBlBQJ3Le7LE
         YfyKz2qyGA/9sj7bt0V2TZqvNjPI8W40bV0ovGpmW1Y6aSetJJfpuWIaNUTgx4JcoEXb
         8QZs+5lvRaBohzSI82SLt/W7A4/ym8zTnzP33wskQYGvdflJGz+W4W8g8c4FPlUIROMg
         UPqqW/Za4m9GmFyYWR8AN8eNYxW3qPpPWAtF5Eh19iboCrZHktjWmlyIHq5TqhRZdjzl
         tU8A==
X-Forwarded-Encrypted: i=1; AL+hErH4fVX1rfDsfVrIDWQb5YjG0LSvprIS73ItBtP17+W++MGAxXbBACADXuhI0l9RHVA2uvpdQmYj1AyH@vger.kernel.org
X-Gm-Message-State: AB4q+uHvI0zfgd1d46b6QYIzGQ7A5bgBjTltW50UuKfzWUGlkU/tc0/L
	hHtV3JbGjh2mRDUSWSQUGKIkdsZeV6UPDsCIxX0srxB4yGOouuDrBHco
X-Gm-Gg: AZFdTZd1M0LesgEzWuBtGQI6r3vdzgFmEh8zbtQjliPMGc9OQPMOA9k/Wu7IX8yhE15
	86FqUr6tmQpIoY2/sshfc+HOOr/N4gmns6k01oP0rnwHO7qAlbkQ0lOjZ8wXJOIW0nMWbqwWyNH
	Hk4XNn5aX28GtP+jAZzDYoYxACwINdE5I8EPrsO+L7smBaGA9QylmeEwe4tldNcnWO3pQTsaEdq
	g1l9MjyKyAYPSvdaLKUbtGNKsSfdp3f2N0kAG1wFRzR6V9HEkIEbe9z3xiTUt/LJ7HxTVNV9lRh
	6f3ACyAewxP7CwU8KzOTJGA7gOqkAm2PxBWBzmfGnPyia4vW+U1nBuPiYRUk2n4uC/11rspKNVt
	1Ar7J1MjjD4N5i5pj310/gAmN7n5FN80VzCO/42U6L6PJZHIVW4BJH75ZKFihKxfgCTMYX9j4gN
	KZM9J02/t/HLQo29hUhqdKSU5wQaRyQvFh7QmWzDgV837o5hxDqHPjuevGlfIyCU/GRsyy7CRlL
	Gl1uBtShLsk8e6+m5AJAA2cuDFN9cvkaCzWuMIYrC8FpMiRryS1L2CKB5pGKbg8MMM5TYCDr6Uw
	REHUKs36hRRbycAnWgc7x+y0LdtRVK1JhzSiGodhDAovQuh1k9R2+tCwgKwBnpKuzAXg1Y0/wM4
	CWZbPE9A8UAzJv26a/CPslfCwS9t8DdFLam4=
X-Received: by 2002:a5d:59c3:0:b0:4f1:4989:6efe with SMTP id ffacd0b85a97d-4f1498972efmr9710535f8f.16.1798166808557;
        Thu, 24 Dec 2026 18:46:48 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm41488697f8f.56.2026.12.24.18.46.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:46:48 -0800 (PST)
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
Subject: [PATCH v8 00/10] ASoC: Yoga Book headset buttons and GPIO handling
Date: Fri, 25 Dec 2026 03:46:31 +0100
Message-ID: <20261225024641.786815-1-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The Lenovo Yoga Book YB1-X91F/L uses RT5677 microphone bias for
TS3A227E headset buttons. Restore detection after a headset swap
during suspend and restore the amplifier outputs after codec reset.
The companion platform series instantiates the headset detector.
https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/

Please supersede v7.
https://lore.kernel.org/r/20261225011659.702203-1-mauriziocasciano7@gmail.com/

Changes since v7

- Finish deferred resume and leave D0 under the jack report lock
  before ASoC shuts down DAPM on poweroff.
- Wait for D0 if the card goes inactive during jack reporting.
  Keep that wait separate from bounded I/O recovery. Allow a
  resample after an IRQ fails at either latch or a later access.
- Release held buttons before replacing or detaching an online
  jack. Preserve the key map of a registered input device.
- Obtain the external speaker GPIO in machine probe so the driver
  core can retry when its controller appears. Keep the two codec
  GPIOs tied to the link runtime across card rebind.

Built each patch for x86 with W=1 and Sparse on sound/for-next
and cross-built the affected core and codec objects for ARM and
arm64. Ran Linux 7.4 QEMU tests with mock register I/O covering
failed interrupt reads, removal on the final retry, late jack
attachment, held buttons, codec rebind and an external GPIO
controller that probes after the machine driver.
Also checked deferred resume followed by poweroff and the loss
of D0 between a successful register read and a jack report.

Booted a Linux 7.4 integration build with the companion platform
changes on a Lenovo YB1-X91L. Verified card registration and an
empty-jack s2idle cycle with all three amplifier lines low before
and after suspend. With a JBL headset connected, verified one
play/pause press and release before s2idle and one after wake.
Removal cleared the jack state and disabled microphone bias.
No additional key events were recorded. No audio was played.

Sashiko reported the issues in v7. OpenAI Codex assisted with
analysis, implementation, tests and patch descriptions.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
