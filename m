Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512655;
	b=Rjqk9R7W0CCrfzsqhPCUhcW/8Ufsgrgq5gOkOI4MW+kMPKjOou3fIZwV0STu/fA/lU24
	 m5PvyyjF4DOySqztBHn8DTG9Q5B4zAdU9mqetI5Msms6CgLc8CNaOvJC3Kn2YixU7PjYV
	 BYUzL1ASFJCHID87UI/PWHD5gCmyleYf4pKf/OxAaRiJjyy3OiORRYMxwQTZIEcTbMFgX
	 uR6fycFvefH+EE8C8+TeD+J5rCnQnytQlWCdRDiFl50jwVUJPw8wAPTnM371EXheNfpHL
	 7A7p9TijxMX50aMGSZMoDu+7gX7fzmGEraYPG8gadG89EW/DCOnOuK5Q4zWOteQWg3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512655;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1jlTfbaZSWjsYGi3ML1eaUwaHcwzagMQxv5eYVRAh7s=;
	b=YbVbgyXLXr3W2VS205BfZBqMmSj5+1E2w6CyTXt+WyntSm7lCRVbrM3tYGQPYzmnntgi
	 rVttZ9lXlL2zeeiI4/Yoh3Sxe9RF+iK0mCDQQJ7kUjPKE1wbczJ14UJqrrqv+KKKoj78n
	 ND42N7QVPfouWOUrH61jPZRGHu6I1STzH6O4RbLd5EUz1n/vSr4g3cHFqo/oiJ1G0Oosb
	 IV9MazqB6TVEpSrGRLF4O3fqibrjXg4JZYC0xTYXLgH7FHu1T29XC9jGpyQJ/cqTL2uiZ
	 oetciGR9YR/mk/OZnh5tI5FaSmrRr9yrdE60BGOzWMRQA9WUKHCvG0QXQ7mj7YL2m2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZ0CuKJW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01E2606A323
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 13:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZ0CuKJW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14A6B1F00936;
	Thu, 17 Dec 2026 13:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512654;
	bh=1jlTfbaZSWjsYGi3ML1eaUwaHcwzagMQxv5eYVRAh7s=;
	h=From:To:Cc:Subject:Date;
	b=HZ0CuKJWJCZnwdZYwV4BnsljIpa7xARIsoFo7bYuVDY16oTiov5M8Ncue50oyFcQe
	 oSeKZwkfSLWcUNd67jCnkWkwqgKZhRpcSSJVRyaNU/LIpv8IH9qcVOjSpKRK3fkRFf
	 vS6LHHrSXyOAnIbxIC2eVZK6Pcmkd39UO4pRp6TaVmn79/1woOv6jV5b4POg9vGVVB
	 RKnPL6fLl7z89PkTIUVIdWFdiMMhVKgngZ+obZNJV6HyIfzAorr6Gw2od4R1WlGsR2
	 FXLhT4WX4l+18QmCvOBTh8z8iUBdhSmtGwN1wJSJ5yUnQ6TPRRScpPsk8dyzsqJ3v/
	 8DM+kyaI5dXlA==
From: Sasha Levin <sashal@kernel.org>
To: Bamvor Jian Zhang <bamv2005@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH] gpio: mockup: mark the chip as sleeping
Date: Thu, 17 Dec 2026 08:04:12 -0500
Message-ID: <20261217130413.2741290-1-sashal@kernel.org>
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

gpio-mockup takes a mutex in its value, direction and request
callbacks but does not set can_sleep, so its users may call it in
atomic context. The GPIO aggregator does: when all lines of a forwarder
are on non-sleeping chips, it takes a spinlock with interrupts disabled
around gpiod_get_array_value() and gpiod_set_array_value(). Reading or
setting lines through the character device of an aggregator built over
gpio-mockup lines then takes the mockup mutex in atomic context:

  BUG: sleeping function called from invalid context at kernel/locking/mutex.c:623
  in_atomic(): 1, irqs_disabled(): 1, non_block: 0, pid: 265, name: gpio-hammer
  preempt_count: 1, expected: 0
  locks held by gpio-hammer/265: 4, on CPU#1:
   #2: ff11000002946240 (&fwd->slock){....}-{3:3}, at: gpio_fwd_get_multiple_locked+0x7b/0xc0 [gpio_aggregator]
  Call Trace:
   <TASK>
   dump_stack_lvl+0x54/0x70
   __might_resched+0x339/0x490
   __mutex_lock+0x9b/0x1450
   gpio_mockup_get_multiple+0x44/0x1a0 [gpio_mockup]
   gpio_chip_get_multiple+0xaf/0x370
   gpiod_get_array_value_complex+0x440/0xc80
   gpio_fwd_get_multiple+0x1c6/0x330 [gpio_aggregator]
   gpio_fwd_get_multiple_locked+0x8c/0xc0 [gpio_aggregator]
   gpio_chip_get_multiple+0xaf/0x370
   gpiod_get_array_value_complex+0x440/0xc80
   linereq_ioctl+0x1569/0x18c0
   __se_sys_ioctl+0xb1/0x100
   do_syscall_64+0x15d/0x480
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

Lockdep reports the same pair as an invalid wait context, and the set
path through gpio_mockup_set_multiple() hits it too. Setting this up
takes root, but afterwards every read or write through the aggregator's
character device triggers it. If the mutex is contended, for example by
a write to a line's debugfs file, the task can schedule while atomic. The
*_atomic debugfs attributes of gpio-virtuser take the same mutex from
hard interrupt context on gpio-mockup lines.

Set can_sleep, as gpio-sim does. The aggregator then makes its
forwarder a sleeping chip and uses its mutex, gpio-virtuser refuses the
atomic attributes, and the character device and sysfs interfaces
already use the sleeping accessors.

Found with slockdep.

Fixes: 9212492f6eea ("gpio: mockup: add locking")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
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

