Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338719;
	b=gLNRUrWn54281LTBIJ9FwZenvKUM9wNhNBrWBcbZ6lE0jLoU2A43G6hFMWKLsVbHSmBm
	 qYB6c1H+GRWHWYOdKdPCNJlK8BCoUjcYn7U0OCCDnJd2WGeWAfgf7LqLrxHk5NeEJ/DQ/
	 /4sv+0ToYm1nCwnV52x6mFHpLMLQHm2JkKsuhb6WVDirwCaY3eAGj8D9Sj20GkP4ckg09
	 VQgNx0Hz7UHLl4Yro8hRyC5m03In6muE8wR9N8Cl/2Q21cl6RiyqcJD9NgionST8ySa4D
	 /S2sWIh6TKDYFt2sbB5SQfFW6qM9q80HidKz4vjB0v/6xzxLFsr6ijn2/DtqRFejpDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fqq+GjdomL0xtcLYi4iQwPDWBL2EWiEJJCl/gFOdtUA=;
	b=cu1pksTzN++5Aei6qfa1pc+ZhmyrzXnx6jaWrei+zjcyjrfxKLmwn4cv6Nh2ruSKYkbI
	 dzWoOoMUGSGzNDoQ2Zevq6agYtyPoiEFDp6f6MCDjtfgrYbAAPrlpG21qiSUGzcdFs+Du
	 iPVSc9oTUgW74AXPz7hq59n9qD2kezpanzeAHFFGohooMO+d2MzNeS7+EbvICOOd9EL0M
	 aMEWY+rC9vXzYoL4m+oiKWl8qSqo1UXg1oHnTbeKwbmn17b6gphcOmYdtXmbJmHBmfEe6
	 Ev07WZQkemV4mvdMKmtuqhSUZOPUEWnwKdSj4zUvYFkI5oCaXiM/NDvALnHvbVOtSVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OQDqmKOn;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06DF3606A32C
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 22:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06DF3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OQDqmKOn
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so165743b3a.3
        for <linux-gpio@vger.kernel.org>; Thu, 03 Dec 2026 14:58:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796338718; x=1796943518; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fqq+GjdomL0xtcLYi4iQwPDWBL2EWiEJJCl/gFOdtUA=;
        b=OQDqmKOn8Jr/Njkr/HfzUtUabktwtdrJGP5E413qD7iwfSdqiDVIoJ8Rn0VZlPkIZz
         Sfv23T8+2BUf3zrW7jRBEK3C7mQu4X5ILjNUe3dmxrfUlFYAm3CjgAsmTGjUqeeqsqUA
         BzITfm5dI65+dP0MJV/nmOm2WX36I2Jfzpe/XUZ5E0/1elPgHZcDq8IyZJSARyORG7pB
         IoBc1q/mpj54B+0MY/MLEyMLq/rJE864RX5DK71C09r3zgVLw2MP/gWg/57sSL4ExyNb
         +0ExyjzCCC5a36mf0yS2FEqAG/lSzDUC1pwwwlL2FqnoLjJsM35gb7+zXcIk/fpZeGUW
         Pnbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796338718; x=1796943518;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fqq+GjdomL0xtcLYi4iQwPDWBL2EWiEJJCl/gFOdtUA=;
        b=NE5qFrpToRLqMaqiOh+BYwVQSaIkUQKqEFFNzRK3BVTSlg+Au+zgQ8YDRTviq5mRQz
         gay3BQlepo70zfu0GmrduihmRfcJOUC7Xhms0SkLjn56iY/R3H5JUPYRuDEaPEG6ZqUh
         nJC19xgfiWyXOp/KR9z0RGFM7wLIzx1GGaftA0jRMR0JQ3CfrByLvwOedSmYR1dsm2az
         poVNr5WhWaFpGrG2/KTiJRfs+Q1KcPsYK0u/L45n8WzR1J8F8x8fLQhYXO2UBQ5kmWHJ
         zIqTNzcuipAzRWQC3CkShtobvNAQ/I36eAgboHm2HR3OoahEvaNPSOqyXFLkytiB4aXp
         BQaw==
X-Forwarded-Encrypted: i=1; AL+hErELwXdx1R7vR0LYEkgTfmY+caBP1okybQUzHL0fi4tQwrU1BTxBEI+tt3GlSm0FeAwkS2P1qBpcFrIE@vger.kernel.org
X-Gm-Message-State: APuU4Z+g6V4Sb9k11VSBmlIsHujtodfpSUphiVe4mY0rhwM5AtJXTwTf
	RtUATliU9JcpVOvsyfyPhmQs0ErPWu66cHU67jXSREKrkVg+AB/5/k9R
X-Gm-Gg: AZFdTZd3bZ0/dsYzw6JGJ4uOu4TXFGpClU+6d1PdfVl9mG2pE4IQJTl8IQiEnrWt3wW
	/7FdPJdleikDq/RNvO7yQ4witPbpfBezHI3R4MpCgkHLqvDen/XJLOggJOR2yNJa15Kgqmj9RFQ
	CUcuAQvFemdxKs1YRWgtC0fJnNDOhrYYh0O/NSvfcgjOp5oIwL5rONuaaqAgJlVIbVAaHLsQkrP
	MEBxdz3selFt9vArk03kamhkK/fas7oxHRj7gbqsXqAiKUavl1sp3IFw6ktqbtxnXh2ff28YLxm
	d6l3CWSq56ERvckZgQqZ5eP4tUMY++EQJNSbinTnpB7R5lVjOWNqoCSE91OjcNm4YrBGcKIPEyK
	y6m/9dNEoUKApBiFwxqkSRE7qCFbfShyTu8Vc9L8zlepNUWm5r1EjIoPlCOKqAuAVc6oXaV/Ksp
	5mWrk5NSD756sMIeHO1FTCt/srrSZRllxVn28+gkSbxt5AawqXCSOfjj2ATrS9xlL+v8pXz++O0
	KtwyZPCNrP/pZ4RHcMtq3GGUCQl1b9J+7tuGx2FCQL8QrX+1vX1wNvbyrNzcRcjV0KOAgPGVlgv
	x7B2aVEPsUNd4MlODAfRM+hPGO0ykmcjPIDUXOE9r58c+KZnqdUC+pS1Gns6fUCY5A5C1rGp4fd
	/Zf8GpuZpZViqle0dYLMpyB1MDrsKP3T1pCm59I2oWJyghv/vDevPEZAsMVKhu8OM4OJfDKAzka
	QUMg==
X-Received: by 2002:a17:90b:5292:b0:3b4:ac3:8af2 with SMTP id 98e67ed59e1d1-3b5e0622d21mr10419a91.27.1796338717853;
        Thu, 03 Dec 2026 14:58:37 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1348e8a5sm301494b3a.47.2026.12.03.14.58.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:58:37 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Rosen Penev <rosenp@gmail.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH 0/2] gpio: mvebu: resume and PREEMPT_RT irq mask fixes
Date: Thu,  3 Dec 2026 14:58:18 -0800
Message-ID: <20261203225820.83277-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Two fixes for the irq mask registers.

Patch 1 closes a race in resume. The mask registers were rebuilt from a
snapshot of the irqchip mask cache taken under gc->lock, but written
after the lock was dropped. A mask or unmask in between was lost, and
could leave a level line unmasked behind genirq's back.

Patch 2 extends commit 42269cdb3d3b ("gpio: mvebu: fix sleeping-while-
atomic in mvebu_gpio_level_irq_mask()") to Armada 7K/8K. There the
driver used the parent's syscon regmap, which has an ordinary spinlock,
so the mask/unmask callbacks still slept under the raw gc->lock on
PREEMPT_RT. The driver now maps the parent's range and uses its own
raw-locked regmap.

The series is based on gpio/for-current, which has commit d8e27d042747
("gpio: mvebu: fix Armada XP per-CPU mask register save/restore") that
patch 1 builds on.

Each patch builds with W=1 for arm64 (defconfig + PREEMPT_RT +
PROVE_LOCKING). Neither has been tested on hardware yet.

Rosen Penev (2):
  gpio: mvebu: restore suspend-time irq masks under gc->lock
  gpio: mvebu: use a raw-locked regmap on Armada 7K/8K too

 drivers/gpio/gpio-mvebu.c | 114 +++++++++++++++++++++++---------------
 1 file changed, 70 insertions(+), 44 deletions(-)


base-commit: f4379936003e4a233ed8d7b8ab299630bae85fec
-- 
2.56.1

