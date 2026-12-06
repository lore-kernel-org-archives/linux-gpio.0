Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549030;
	b=y+kzlIs+Rg2XZ8CpDRi6HM467ba0Qg+xm/YsIUCLbGQA/hB7x+wwCb/G5UemDDe2SUDm
	 Exobw/pKkVBzrIkiu7NMn6PAXg4HU3DJJrhQnAmERdoPuF4H7cQ/a5is9rLLkw68CnNkm
	 n027J79LdDvE2ezywmQKa6jyjEu4jsSBCberTEgcCipg72p49Iej+2OIBP3E5/OofVIC9
	 dM+MI1kNFZvXdIXDNJQ7/9s4LfwKMrzEHSlUag74WEHrfni6V8ouwGxUiJhMDcsrjOhQo
	 /68aMrN2KQARRPOQp2coMOYnDgAjt+GoNT27kmpmH78sA5MtVSof/J+3GVE7858Q7WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9VgwhTRanmwONXtJSo4dlKvs4hU8z4NR14bT1nwoM6k=;
	b=asTfrXeGTR2cKRQ7E2afnVw4/VXw3O8YXIfaqRN7uRELh3UKzqxk+u1Gs0yY+mDU7OJb
	 o4YvTX+vwoC7IXtC1pSguKaQpdBn3mQbaPgOU1tHtr9k38Dr0zH+lyNndP76ZMJkBiHr/
	 0eUua9W4U7pa5asz/dVYK/cB4fEUwyFHsv71/4vPYvQEamR+FyFIXCU0TIzOm8MJxkd8X
	 Ip6BHVYCO7E9x7UdNnf266BxQ443sGvagiWN5qPTaGBgpakih2jfOoy7KahQYz6ECh3zE
	 R4xWAANLe0HKVcASWPy+kKI/BDMm0dyw3dAx9LMoDttwNVoz7kt7vGZbRYEqQUsE5nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUhSO0xZ;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 851CA606A33D
	for <linux-gpio@vger.kernel.org>; Sun,  6 Dec 2026 09:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 851CA606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUhSO0xZ
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8ca6a12efd9so1280212b3a.1
        for <linux-gpio@vger.kernel.org>; Sun, 06 Dec 2026 01:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796549027; x=1797153827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9VgwhTRanmwONXtJSo4dlKvs4hU8z4NR14bT1nwoM6k=;
        b=dUhSO0xZucLENQ/R/dP2pezAzNxrL9RlnvRpg1MXxjFmwEZsy7Eftr+Up3UWQPAs3b
         qHcxGRoI4qPJRbDKQp2SVvmXD/7bROPjaRWdqcBX3Mpm29xd0iWc4+8PZaM7M1qaVNjX
         K2GBYez+nYFo1Ld2/whDoUYJKeZJ6ZsjuDkIzEw5BxDEKhD0oRU9CzBMnL3n4llE/e2h
         JzjSon7dl4hSwzvpC+isTr+Zp/84khHe0bXi7lAEmu9yRH1QayzL7KsnRsL+sEF5JGtv
         tYyM2rf4Zm+dHXzscftEWRXyyPQ9qsCehtyDgfJj9/Iqe9deLQpWqdHvv+Mpuh/dkhvS
         wHWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549027; x=1797153827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9VgwhTRanmwONXtJSo4dlKvs4hU8z4NR14bT1nwoM6k=;
        b=KuzD8aWkaQuCgZNGqWQ+BaaeJdoqN9RNqBnbvRPFT/C7DFGG5U12jh5TdrP0LJNW4S
         o3XgnH/pXfpbW9Fh1re5iRqNEBXIBptOt8abwUie6FX4B9tkPA2o5imVEOBKcOZGfDUh
         rIQux0v8cVsGXsoAwtfNkZTm5esxC76+c0Qqy8p0g8C341V20qAPKJ5fPHy0d7mDxtN1
         CbqkzeTcwzIjhi8gw338jBDcO2u/glToXy6j3rBNkKcPcXfuoGNKtzQH1EyohWAZvKBG
         Z4I/5yL2LWsCdn0IyEdR+BD+cT2amY9Kpaw20JYUp+V1cjNYTw1WfMzFvMwJW89U00IB
         hRRQ==
X-Forwarded-Encrypted: i=1; AL+hErHIX9hw+fxMOIzH3FkOp+sCzjg4CZiOFrrun7qmx90uW8oEq9BmDgi4e1wHwLAFK4+w9oId0TQSKxQb@vger.kernel.org
X-Gm-Message-State: AB4q+uEiSFSTghzhHx0lHMSkZYD9QjajmDlevMXi6OVmh8zJrJoLzgWZ
	CnJOeSBRCWKCNocfjGWeGQsDT1OvrbFyr2MFUJxAkMRQIsfWA196Zyw1
X-Gm-Gg: AZFdTZcLKG0n7Ter0lEpPYENTP2D7x7wuwExVQ+/6U5ge0uXjDu6/opYbk4b05QZCFN
	wHHTNI1IZjJ4z/H/+1N5yKMDYQhZyy3GDTj7CrS9Qqy95ObpDQys4OQNe9M8wb5wJ4fynWL5HFd
	OIt7In2jnMFbK9i7OltdOyjv6o/W4Rf+bZz3FC0hWZOd8gBP5piHBRLPS7g+e0F3LfrjndtICZd
	9x9b2SSWZO3rJG+Htphap7sHn+4hK/Lw6WBsmYg3msMiRdUolYFZNAWyEtoUV+crCA5yRPASvSy
	/l/YE2A+/VjBR2lHEcvlQTYF2Qd788IhoWHNYw7V2YDmsVNoXEBhwZgkQPC1Pr8VJBRGUKe/kyV
	tgxvHFf2EfiGA0uAN/+t8QGqO7g5y5oU0bcH3qzTFOWbwTnvYYi4yF8Pvf2DOm3AGM7fP8fpwVO
	QTZvuenJ5RqM3DSLoMl8s8+01u9QLZ/jNmu5XhZhK45qC4kvRulZep/nD5cxF/jCLL9mlKTgbFr
	FquT9KpTx/qxmN6+2Xv90iD9VclPPmv1tLJtoMDtKTbh5PLiFSYFqx0ivL5TdBdnStO9comV32S
	ZTV0eyb6CLFZjDxiu4TIM5HwuJdBw47IZqi7yVEncIha7O/nwMM8NnuYsiHji7GcjxuPXN7eDRD
	h1/9MzqSGx8fMGotlMAhyQGEFHkMP+hvZzebn+yFdWYC2dAL6LqAVBYS6LT+0ySlTU07+u7wInh
	pzZA==
X-Received: by 2002:a17:90b:4d0b:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b5e0600d9cmr5724605a91.22.1796549026809;
        Sun, 06 Dec 2026 01:23:46 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166c7c72sm4475512a91.3.2026.12.06.01.23.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:23:46 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	Rosen Penev <rosenp@gmail.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Rob Herring <robh@kernel.org>,
	Thierry Reding <thierry.reding@gmail.com>,
	Ralph Sennhauser <ralph.sennhauser@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v3 0/5] gpio: mvebu: resume, PREEMPT_RT and PWM fixes
Date: Sun,  6 Dec 2026 01:23:36 -0800
Message-ID: <20261206092341.951083-1-rosenp@gmail.com>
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

Changes in v3:
- Patch 3: point Fixes: at b5b7b487431b ("gpio: mvebu: add
  suspend/resume support"), which introduced the re-masking, instead of
  02af7eac17bc (review).
- Add Linus Walleij's Reviewed-by to all patches.
- v2: https://lore.kernel.org/linux-gpio/20261205031111.12306-1-rosenp@gmail.com/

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

