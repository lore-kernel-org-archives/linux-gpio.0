Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598858;
	b=el+41abyQD4/c5GZFM3KZPngLLwudC7SDn2muf0rr5MGROfWFQhzRkhEtjfJl3MDGb9y
	 Y3jCuFeuwQp1KrqDbJgyup9IcbY6c5enIFSCpYX1SOm4wJ1TtzEYmLBnztW78YXPpE7de
	 rL2sFKmIntUqALPvhlRfv4YNGZpRqv6No+yDzYX/NqydSiwzTb7mDR02NnBU3/Vzj2vi0
	 WfuW+Xv2vIoHfx3VX7a79iWWIjygCOOS7nZpB2Mxri+qXNnIxlHSEGeg9M4p9k6Hy82j/
	 KK51Tn1gi21/50HmfaIaXsm9+eRDaox+RNSZyMbBaukQVke45d7ibZp0qR2yzFGSopQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598858;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=co2j+BzMZrSH/sSx/RTrNNKeDpInXstgC1LWFp7aSi4=;
	b=YaExT07rFup/EIDmQYmDljXlgroP05dHJG5PUaARg/tuXi89WRsE5X7FQzaqF3WV688h
	 Kh21aAvOAYoMYBOJcbCywF2F8cx+myjKkW9G0hipqKqDI3eqYJeqkMh6ZMp/M21reuQyX
	 BpZ4+FY2i1904obkz5skGPSnpTT9sKp80sEGtcVVfTmWyPUkyOi+MbpS5LGheiopHyGRL
	 SPl3zmqtQAuWdRqE5mV1uMeWHyE6jVSCeV6AVslf4pxwcB41sravecW1cyLYUcRxGRlcp
	 0etgmBg8Fd8adUxN2WRKYntO7EuDq4IIQ7rKWK+p4iF5dEu1Aws+mVYomckJAT1HVWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAaY47qf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA82606A6AF
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 13:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAaY47qf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69D8B1F000DE;
	Fri, 18 Dec 2026 13:00:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598857;
	bh=co2j+BzMZrSH/sSx/RTrNNKeDpInXstgC1LWFp7aSi4=;
	h=From:To:Cc:Subject:Date;
	b=SAaY47qfbXEfntdocKsik2mAhReuDiW6bOrm5jvijtcR9TH+T9wAw4Ztkgp2GkUCn
	 jhspvDNUxe02oIyJHGBsZDlVGKEaE1UcLP5scWeh3VortHzqWnsdNsbNCO5N5gjSrv
	 aVp/bJJbCGzvfgdGDBTZ1KJCXMN2DBHIU4d5Uni/ASuMZxFVrNj4ZJm6Hw62gkyLRk
	 NZOZHaUcry4Iw5u0dErH35W1rU4kbNES4daExKawYbIU/DlvqWg/hHZQSNpGgdUVSf
	 cfuadliPqdt7M0MA1SkXIrIajbXFz0ZzhY8vFW4pWeymBVu4rjxOrn2lQCI2PZH89Y
	 2JuTVU83/VAqg==
From: Sasha Levin <sashal@kernel.org>
To: Bamvor Jian Zhang <bamv2005@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH v2] gpio: mockup: mark the chip as sleeping
Date: Fri, 18 Dec 2026 08:00:56 -0500
Message-ID: <20261218130056.2898721-1-sashal@kernel.org>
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

gpio_mockup_get_multiple() and the other value, direction and request
callbacks of gpio-mockup take chip->lock, which is a mutex. The chip
does not set can_sleep, so gpiolib treats it as safe to use in atomic
context. A GPIO aggregator over gpio-mockup lines then takes the mutex
under its spinlock:

  BUG: sleeping function called from invalid context at kernel/locking/mutex.c:623
  in_atomic(): 1, irqs_disabled(): 1, non_block: 0, pid: 265, name: gpio-hammer
   __mutex_lock+0x9b/0x1450
   gpio_mockup_get_multiple+0x44/0x1a0 [gpio_mockup]
   gpio_fwd_get_multiple+0x1c6/0x330 [gpio_aggregator]
   gpio_fwd_get_multiple_locked+0x8c/0xc0 [gpio_aggregator]

Set can_sleep so gpiolib knows the chip sleeps.

Found with slockdep.

Fixes: 9212492f6eea ("gpio: mockup: add locking")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
v2: shorter commit message, no code change.
v1: https://lore.kernel.org/all/20261217130413.2741290-1-sashal@kernel.org/

 drivers/gpio/gpio-mockup.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/gpio-mockup.c b/drivers/gpio/gpio-mockup.c
index 0e37d2369b782..80115edcae5da 100644
--- a/drivers/gpio/gpio-mockup.c
+++ b/drivers/gpio/gpio-mockup.c
@@ -448,6 +448,7 @@ static int gpio_mockup_probe(struct platform_device *pdev)
 	gc->label = name;
 	gc->owner = THIS_MODULE;
 	gc->parent = dev;
+	gc->can_sleep = true;
 	gc->get = gpio_mockup_get;
 	gc->set = gpio_mockup_set;
 	gc->get_multiple = gpio_mockup_get_multiple;
-- 
2.53.0

