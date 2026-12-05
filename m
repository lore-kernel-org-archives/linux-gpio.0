Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796440278;
	b=Sky3/Y7mHPCW96tQItt5nS2nHJSaL8Tqt5OITFJAtsGWbqSqsriVE4icudGWY38d6xRA
	 wbuEIvzHbGYaa50YBUM9EYl5xC+gWTCVSGUkIdKaSSrnPjlre4s3GAKBiPHfHlg1tJqgo
	 KoZPoh2P0zGyqHqmiJS8QZ2IaIWNJ/geXznXnGVcV0B/ryJM5s++7vS+NW9zpg+pkM0ag
	 +uSDIwHuVyQkiI+Ot1P7LXtkvPl2vizOsBWJz8S5X+UnavL1r0mnNenP/okiyP+tnr/yY
	 1GMgpA8FNnoHuVQ9/opqTPYwnxYpaL8Vye+mPRNTqhPnDRaG7EUS+Cx1FMnygxqnmGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796440278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eolTJet7XMV+5nGbdhNcqTxkAIifK6yZZrhYhHZCuns=;
	b=P1WU7Ah8bhREMjo9yduXJtHH9lQuPCtxXQq4yNApwtqSSnZrOOUqvrl95PB3bHjpx3ob
	 vv9vX0EptqmvW1kY1Fn52a9KukhEfmakog/tqabZ+y4WY5vujs4VGHjSJTiNMmLMmaenJ
	 I+wlOdt8CzIVP8C3QN6Fd/pd7Uv//qSEYId8ENLcW7H4BI4kaM0CrOcp/gByaSXX3nIwF
	 7sYVPplPaJFp+hxOdMTJYPHApAN9P2+kTbzjz4byo/z+0oh76QaiMD17a3mjAyq8VH/lb
	 y7cv4GaIgUWP23Qp5xKAMvWt01Mn7F1XSZJvaUlXDtCWcBD7t/hr8iI5sHBcGm4+xBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RjTpLZsV;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47BA7606A322
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 03:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47BA7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RjTpLZsV
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8df56ef2a1aso232504b3a.2
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 19:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796440277; x=1797045077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eolTJet7XMV+5nGbdhNcqTxkAIifK6yZZrhYhHZCuns=;
        b=RjTpLZsVI5XxXji3dpwDQSMBv57nhd9mYAZIJ++yrfFL7mltMOOAzsb2QFU0MhEihF
         pJIbX9ZZG7L6Mw3UnPcpTP7vUYdajpzwiyGDf/s0APW3Zq0e6KDPMKJKvxpmTMAAts7X
         6UuQCtUTK8Z5E8dgx/kN5UWPOzI2F57mMyi+7QmuVrFXj1lXKl6iWikBWAhemma6lsWM
         UmFfVM9vfG14EC3+OeNkQNxcqf21CYTR9oAzKIsjHCLqajaZXbfDkG9omzJ22JFfrhEq
         2r29JSX9MMgod5Y6e4fiJgCAp4v2W/XGn4SPwm+hFyAw6m7nfZJoPQCnYkeCWrlJGkgV
         kKlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796440277; x=1797045077;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eolTJet7XMV+5nGbdhNcqTxkAIifK6yZZrhYhHZCuns=;
        b=RByuXIfDzXNoSRRw8OskBjMQKv9vCkkF09Xekgz0fgslN+4DByWEFP6Vsoto0mFU9n
         DDJn73OnJIoB1PpQav/NCyLouITKO77Sn1QB2w2oYWzzCJK3xdALaaTL5//p7NzxJbOo
         eItioKmCzxDzrKU00Nv/ligVo+7+8hnahh+luhFQXjxYa9WPzCvb2UUVhunddgcItXwS
         CyV3S/lj7T63wkPmuOPXkak/3ZnlLgI9VjHiOYpfqkYNkimACOEWFeNS2BnPZSZk9CYn
         /WbevykDMO4JHMGYTGdgaX+5/UM/xgdgmBQU8nF6g0pXWJlVPRrUy1BRnbWiAt1mQttG
         0opg==
X-Forwarded-Encrypted: i=1; AL+hErHLcvkHtsdkxPLH1SxRyA1Dy/bUNnHvOj21iVQYflazMBMXcDYJPL7qdHAVHio4GfPlujuiz+uVuxPl@vger.kernel.org
X-Gm-Message-State: AB4q+uFsJFHp3hfl3JafAElMrYdeJu26ikewxghjLn3MUmzrrP7Oklut
	n8bJVPnQR6YvBj9pQUmKoG7DfwcNFDUNv7VGKGxMqMRhKkcsEE4jcYKl
X-Gm-Gg: AZFdTZdY/h191UoZGyULmV1Hyy2hVwLSNlssnJkH/Lo0OaDtxe5p2zXq1VJopRWb4ci
	jk21wnSSpHMxrQKtb1XfMo0KSw2BA/nxx/FAu6tHn7eawcSJPHOevZ7/L4KbKnH7beFPrIFjrVk
	anSSlpvO8Noy1A+8yv0aWyjIYaSb71Yn5KXi4mwAye6rAkFsaY2eN8sf2IyQj9K80PbZpgbVS9j
	+SDpsdBGBmErn6bg5LzYnPMrm2gr6gn6X6DShQ8H9kqqYfcxoa/5darR7kVlsLNUW6USnPT6fVp
	XWOtx7HFb4WlXeZXGtyBkqTSVgSOnipLBz2MS2KiDUOMlvVZ8jfHGxbdk1DR1XtNadDjjpokrwN
	TEqSy84FEqoOVwUWfP/BiTLxocXL0rKKPX3NGsmB0X9OGAmfLzWcOYuEm6q8kT+K17hDOpMENY2
	hMCowp8JoYUV2OiuQNn+wZY73TfCRcqE2/qLGyPMLAHJ5lfFKiVXqGgGA6ixDL379IpF0yCpRWG
	TWFcOIu2DmupMw5BUv1hO3uVmOiGoilaWIRbLjYqM1lLEZPfQeyUs3RUEcDCXE1KJ2Mkm1g2yqw
	dTTmqmS+3UuUKYV7RwIaEhAzWnXjXuqizFXockCuYjybjNm3KLJ/V+1F26F7IoPoVxvOOOCMBJe
	wn+93am6QfC5qSRHwtGmj/8JC3IBrbaWC2qYE7+MoMnvoJJ293utlIW6eSc2YVLpMDS0++0OZK1
	VLfQ==
X-Received: by 2002:a17:90b:1e42:b0:3b0:ad59:7199 with SMTP id 98e67ed59e1d1-3b5e06538b0mr3321547a91.32.1796440277482;
        Fri, 04 Dec 2026 19:11:17 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm12273663a91.6.2026.12.04.19.11.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:11:16 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	Rosen Penev <rosenp@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Thierry Reding <thierry.reding@gmail.com>,
	Ralph Sennhauser <ralph.sennhauser@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v2 0/5] gpio: mvebu: resume, PREEMPT_RT and PWM fixes
Date: Fri,  4 Dec 2026 19:11:06 -0800
Message-ID: <20261205031111.12306-1-rosenp@gmail.com>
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

Fixes for the irq mask restore on resume and for the PWM code.

Patch 1 extends commit
42269cdb3d3b ("gpio: mvebu: fix sleeping-while-atomic in mvebu_gpio_level_irq_mask()")
to Armada 7K/8K. There the
driver used the parent's syscon regmap, which has an ordinary spinlock,
so the mask/unmask callbacks still slept under the raw gc->lock on
PREEMPT_RT. The driver now maps the parent's range and uses its own
raw-locked regmap.

Patch 2 closes a race in resume. The mask registers were rebuilt from a
snapshot of the irqchip mask cache taken under gc->lock, but written
after the lock was dropped. A mask or unmask in between was lost.

Patch 3 stops the restore from masking a line that was masked at
suspend time but unmasked again before the GPIO driver resumed, for
example by enable_irq() in another driver's resume_noirq callback.

Patch 4 stops requesting the PWM's GPIO line under a spinlock, which
can sleep. Patch 5 makes the PWM state report only its own line's
enable bit.

The series is based on gpio/for-current, which has commit d8e27d042747
("gpio: mvebu: fix Armada XP per-CPU mask register save/restore").

Each patch builds with W=1 for arm (mvebu_v7_defconfig + PWM +
PREEMPT_RT + PROVE_LOCKING). None of them has been tested on hardware
yet.

Changes in v2:
- Move the Armada 7K/8K regmap patch first, so the resume patch no
  longer takes the syscon regmap's lock under gc->lock at any point in
  the series (review).
- New patch 3: keep lines unmasked during early resume unmasked
  (review).
- New patches 4 and 5: PWM fixes.
- v1: https://lore.kernel.org/linux-gpio/20261203225820.83277-1-rosenp@gmail.com/

Rosen Penev (5):
  gpio: mvebu: use a raw-locked regmap on Armada 7K/8K too
  gpio: mvebu: restore suspend-time irq masks under gc->lock
  gpio: mvebu: don't re-mask irqs unmasked during early resume
  gpio: mvebu: don't request the PWM GPIO under a spinlock
  gpio: mvebu: report the PWM line's own enable bit

 drivers/gpio/gpio-mvebu.c | 178 +++++++++++++++++++++++---------------
 1 file changed, 107 insertions(+), 71 deletions(-)


base-commit: f4379936003e4a233ed8d7b8ab299630bae85fec
-- 
2.56.1

