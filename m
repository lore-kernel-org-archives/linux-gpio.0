Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241399;
	b=v9ipf2gZ5sBu4k1TXA1Of6UPpckdEynSc+pr75GXbBCXIybsepbFMGJl+0IRJ56KsD/t
	 P4ACW2ps+t7m5r4UVcDlVpJYvDb332FJPKDxlV6w6Hk2cE1fG0t/7JKtUdrCkgP8hNuzr
	 BEgx4bYm3m6no2X3cl2I7OluIeBgpul408FESO0KOyzis6jl6hStYt9djfkazje3zqEwA
	 qGy6QHD7QAM+4WNS65/Vx1NTpkQmTpbenL2gRwYC1GciCWzUPinUNimywmEA7w++rY4GB
	 i+gXb96CSPhkQua/xkfCKlutUdVcxHRnWlJeyGCfLEYhKJ0ddHLMVRFT0l6GARWMqcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zPYiZ9B8M87MF67CLUftx9BxUtS5pcm6dqJUpQnVIm4=;
	b=vj7W25/fcPeGrLBUSwROyYkXXNj7XoHChNmlt1AXBqj48g3xHmYMmGiZOj8mv0PqHUfy
	 ZbCiDcx06pryvASlP1pSLa8ot8isBfnwLq3i6nVxKBV0t0beLXvX0/VgRjLvjmy7YbylC
	 K0BGGHL7HHP30CdYCyw5aWxdOGha5DW4uOWKPpjeIiZzr12WtNk2lPbSFTLW2yGQ2pr/Z
	 qkvTzBkLENaSQKbY8tgj9NYHNyAIUmSJuHPAz8obPvphxCwTYyB2YX/yTLJDx37fWsmUW
	 c3Mit/Q4FWjHd7SrjFhLhSjCU9jEuNXmAgCXbP71g7P8/LpZHkJRAXUQGoGNJtlQ+aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VL5V/Ehw";
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 5CF9F606A329
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 23:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CF9F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VL5V/Ehw
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f715e64388so23707115ad.0
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 15:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241399; x=1798846199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zPYiZ9B8M87MF67CLUftx9BxUtS5pcm6dqJUpQnVIm4=;
        b=VL5V/Ehw7TKzR379lvIX85geS1gtK36KeVpyGN37i3uNZEOEhW0lVK+A8QpdOjO9Mc
         pelZJ24M9ttjuiS8oKW8LWjJrNvQQI3nwdf4wtUIDViHKT5yKRRHV88Rbm5h4pl08gjg
         sswkpGuD8Xeabq8aTpTP4Nas1BhimV5g5w7jp/z7NaTquS4y/cOmd5hy29inGBpt7lD4
         MNgkAOKCMhaJgS5/xn4j/6M67/bF9qxScULmVNPhFp7V9/CvGL0kMPllF79i+Xpn+guk
         PcspdE3lKPoYWTVzbGJyiVC0DdMOxPaQ3rzd928JGsxSm3W762h07V0n6+NizfZsM1sA
         2jTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241399; x=1798846199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zPYiZ9B8M87MF67CLUftx9BxUtS5pcm6dqJUpQnVIm4=;
        b=XxKMEqBVgfOGxGhSx8NgU3oHLJNj/RHoVGwu/lWPwv8d8NooKAyWwUQsypQ5BP2XSn
         mBd+Cew+qCVH6BYK9AXEhS25lY2Nv3JI7rN0gsK+ZRkhwrfwd/YU7AgaD1DVDvI6gnIc
         /woQJKQaEb64C/HIoFsaIjYWjK1AWLNtenCJwjrSGm+XgIqZmKxALFcR6KZRh2q8vMjP
         P5e4jifGpQLfXzdQq5fI3eRWgTGeIoiiMlzNQZ2uX6PpQAORtagZAfR9bHjB3tVrEnlN
         yJUMe2bR1TtsMpzelE+wycG9Bg66YJU6gE2wUhO/lFjxa3BJey8AmmvS9T4FKuwyFbjR
         Cg+Q==
X-Gm-Message-State: AB4q+uHIwRTMEbapJm4UGxRvkEMPDAVAUa1iW7BXteHdCCUb9XuiGrt0
	Ces9xeYEK4D+KBJPhu6vsL5lhCMoUz/OoMefxGKZv5YTxZeqXuY73bBR
X-Gm-Gg: AZFdTZfzYFCLlehdLPpovoIWnXBoRB4iol5zPHczCJUGoIbkXhwFhfNNH6qguB70MYD
	vNyrXipyprmXWQWfb7PwIc2X+T3L4Kjk3TxX9zSa6R8Q+dc8uQ9VztuiI1C4rNvTbst4h1Z86DV
	uhjL+WE2Y89qrHZMT+TossW4aQPRInUJMooQD0i6t3fowCmT/q0npGDolvrn+pfepwT7SxhcNbl
	9fEsHXImRhPzLLdHi5QMzMjTMvGUh2t0ygcELMrQpTaPi3BFRX5IavieQrsAXLOYChAVK6zkCcm
	fYiCax188no7Klem74zb6iZef9f6FkPFK8IjJmOr37+0j6+ff2sHc9ZLu2tKc2c/ChPAMcGieNN
	m7DMKLGfieh1c9XVnHNVy9G6cDyrldnRPeIZY/X+00CREbwnqpJ1MJkIZPttZoopVG4OV1ZViEI
	lpsI/4ZV7m4Na1LrGuUez2NSNgNSc12FK2AcrVlR/p5ixovLQCfLuvgak32/VhAJ2UMmnjRPTYb
	GhgtWBv/Z7c5Ci+FnKHsYpvBCyy9ugYwy+8LAsIG2oTE9V/9pgXnZWhyE+/44BQG4AMlQBR0ulK
	qEGabOHatfweejng0G6ztc4OvdLExUOEfiiFbrhKGfHMwKWwDWsy73If9JvxsW4fEuMexdo270q
	i0i1dcbKehClkk8V/cH5yvJQjH8ayzho5lXVzNkTDXJSw6E6gwZ+hU7Dv+jUgTIXXA/wnObYffK
	wFSkTD/5VKMrEdXghtIqgWXN98AvfdblodbJknro6oFAPd70tAAZrVyLMgcxQ=
X-Received: by 2002:a17:903:94b:b0:2f7:6079:d5f4 with SMTP id d9443c01a7336-2f7722ca8d0mr107349205ad.25.1798241398714;
        Fri, 25 Dec 2026 15:29:58 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52d22fsm137224075ad.75.2026.12.25.15.29.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:29:58 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Uwe Kleine-König <u.kleine-koenig@pengutronix.de>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH v4 4/4] gpio: mvebu: dispose of the IRQ mappings before removing the domain
Date: Fri, 25 Dec 2026 15:29:38 -0800
Message-ID: <20261225232938.746244-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225232938.746244-1-rosenp@gmail.com>
References: <20261225232938.746244-1-rosenp@gmail.com>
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

The devm action added by commit 644ee70267a9 ("gpio: mvebu: fix irq
domain leak") removes the generic chips and the IRQ domain on unbind,
but leaves every interrupt mapped through mvebu_gpio_to_irq() or a DT
consumer in place. irq_remove_generic_chip() only resets their chip and
handler, so the descriptors leak and their irq_data still points to the
freed domain.

Dispose of the mappings before the generic chips and the domain are
removed, as gpiolib does for its own irqchips. The gpiochip is removed
before this action runs, and with the lines locked as interrupts,
gpiochip_remove() has already freed the interrupts consumers still held
on them.

Fixes: 644ee70267a9 ("gpio: mvebu: fix irq domain leak")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpio/gpio-mvebu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 48d9f8d11ba0..badb9b2131a7 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1359,6 +1359,9 @@ static void mvebu_gpio_remove_irq_domain(void *data)
 							 NULL, NULL);
 	}
 
+	for (i = 0; i < mvchip->chip.ngpio; i++)
+		irq_dispose_mapping(irq_find_mapping(domain, i));
+
 	irq_domain_remove_generic_chips(domain);
 	irq_domain_remove(domain);
 
-- 
2.98.0

