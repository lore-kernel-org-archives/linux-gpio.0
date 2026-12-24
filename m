Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091003;
	b=lTCO6T7vnVszK9OJAMVCvIDwJr2rk0GlbNmLd6nLxR1KN8xqTJn8Haz5HqhipvNgBBWH
	 CWlGDi+rQD4hXOW2JGU+MDCuJkyAsafscrVCzS5MZDchdTPLjXB26Fe+ch8ZZSFxL4dUF
	 hUTks7hPhmtea1MEnG1frk64Wa1nTP8aclsrBs4sEzUhxchwM5cHQ7nygv+Ad3Jbs1PEf
	 BkMxTcZSGBFPfHO3u7NcfPudk7oZC/zjDYFqcthxkMszoIj+ttyQO7Eje+WCvxwQQS3iA
	 xGgpvrOSPoQGj4VavVfQnh+lwKTxqKCuz7s1H4JLooG/kh6tSGlhwjmBRNsC8/WMkmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8DKuywP8LXE68uIGlFLbnoWSJZRIqPz6odXEty7J750=;
	b=QXg8JclS9pI29QrpwTodeqM6sSHJG1ENUUbLUMvLeY77pXs6l8hHT2A/W+j6/WX7fXWV
	 vQb246eWj63pbMK64HgbWfqxYXh18TKpbr+pWkbgrvfuO+K4wzjRpVcvang9ZjnyEdWCH
	 G+CjutaTYCByY0P9k0t/VbjLYGRFxFpivAqRDQwPtRd6QJhQVr2u6os+SkxuTownESxu+
	 penBbWcLAjwVc3eYihD2RJUPt5cjFQEApUAoRHq8QXezAimRzgBU8ATjW+mJp9Q93Dbvb
	 k9+hvGXyOSxWe57ALzyE/3HyqAIdu2RuEfVBvUjY3PJJwO030QnUp0SYw+LhfAerBcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uSZSF5PH;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 573B3606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 05:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 573B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uSZSF5PH
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso1637205b3a.0
        for <linux-gpio@vger.kernel.org>; Wed, 23 Dec 2026 21:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798091003; x=1798695803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8DKuywP8LXE68uIGlFLbnoWSJZRIqPz6odXEty7J750=;
        b=uSZSF5PHElosreG7zbo9ACEJc3ZifapcqgWUEaoCBgscsdStzpTOzdv6vfzMuzgvt7
         gpTr9xfQVTVKfg8or0z6LATtgdKaHcFn3DXm0+T1fdwL5yVjLv4HC+ldX47xXNjUPeo9
         SRDL5mqsMBhMfGRt55pwxbJ/BzBQ62/Jztam+P0mH6gJBFj5prQED8AsUAP759NOChgg
         Lt1sdleSqTO+bCJrWKttU5OjuORd8euo5CYMOMq5byevjsPDRGXNhAhubJW5FXH3kTTa
         5yIYge/UnYXkyhRtbVu3TifyCkcV2CuXqhRIG8Dw//5k9zmjgy/LeOussXIm+IV+UDac
         /AJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091003; x=1798695803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8DKuywP8LXE68uIGlFLbnoWSJZRIqPz6odXEty7J750=;
        b=d7dlIO39nBdd2MI+Vg9/Qv2GU8qpTmrUBARbgFnMPT/9Vp7GVun82YvrwaMJ6D09cH
         wW7dzmCQl9OfcBazlPjTfrUjHagLeWF+Gskc5mm/UQ5TEP0J2gVkGgj5yIEAAnmUIRkz
         DV5dN6vFjLCnzLkuBTOt2tNqBOJAmelWxoUVnR9weDQGHgNJdWo/ntOpVf5jim8UNSks
         qrydgbURF54MNek8Iw9Ib17Sc80EQAf/RTxsyFWJdtAAjQQF0mem7cAefKCnBEQbx8E2
         /OZl0QmKY2cpMOmiyLGBT4BdkTIQClkB6UoK6AXDKAl8rfPBGP3b3JHa1Zqi4Sg3keS0
         /r4g==
X-Gm-Message-State: AB4q+uFAUt86DtEQ6Akvciq+wYD+BwIGg14xiSyuKicFxPp7Sul/389M
	91lxm3u+FrBC6Cfov7WSTbMZfPAuVHrWbN2MS7orGUrmDKUsQmE6jZus
X-Gm-Gg: AZFdTZeuN4+KcabGYcp/o/stpRH8jGPp0CavmfGvMefg4mS2TgxVUBxIGKFlX3ylumd
	H+F59DuwYN82tkjUzP1PqgraFvYtJ0PERZbUnSLkc94PjqrMx2VfVuFj25Pi0ENJHUZMfnqS/lg
	Ms5UVk26a0mP67bLA660/oPx+ZRvrTqHw6OKbGwRSfh6S385osKXf3x+NboT3U8yBy6LGhrAnTd
	Izo9D6QZgQBCnusSDH+r5oLJPJJ4HfQPOB/Eqhs4j/Jq4AbfVyAGSsCaxP5U4MjAzYFoDVUUXUX
	6BGA9d2SFYGHYIolPkbcZw/pjOGFs2qjGxNoaHsKEFh0XCte4kacVfheHrjkMn8nmGkFuBQN2Yc
	hF/rR6fH0OT8/IIypZHn2xhn+G9kkWyxpESrce/srJO8zYGeDkh9rjLU12e8rr14sLuTbxmMfyh
	QCu2A+hizLLEG8d9Vic6HjWaLIA6nuiIWB6A99V2z2ySnJST8CejEZ3E0BNZrnuTvEIyFx2K6Pv
	kulCvgSQpCvT9nzIAOV+1r0apmwQFVFI1iQQGM8LbBGjlT5KgXMxULiivYVl4d7XgN0atcU8W6k
	j9y6ssU26KE2nI4JKo5Lpl7EPXlBFu6ABktfnuCClo+zzZOfuturYxRlIb9L47TdJ+NdNrAVhHh
	kerFT5WNy5vHeSK4t3f9dg3xIBatwNhS+HZfK50c6Pfmoh2cnvfMs0904YjaGTI3O1ygI8BWtj3
	8KGfJo2/L9ObWtcD9Qe8m73EhT+2AvIhKK05b7XRu3kic1cuhPBobxSN4qrrY=
X-Received: by 2002:a05:6a00:2e92:b0:8f2:2768:25e2 with SMTP id d2e1a72fcca58-8f274c6bcfcmr7030604b3a.17.1798091002628;
        Wed, 23 Dec 2026 21:43:22 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm12598436b3a.35.2026.12.23.21.43.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:43:22 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Jason Cooper <jason@lakedaemon.net>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Uwe Kleine-König <u.kleine-koenig@pengutronix.de>,
	Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH v3 4/4] gpio: mvebu: dispose of the IRQ mappings before removing the domain
Date: Wed, 23 Dec 2026 21:43:11 -0800
Message-ID: <20261224054311.1173518-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224054311.1173518-1-rosenp@gmail.com>
References: <20261224054311.1173518-1-rosenp@gmail.com>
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
index 056de6f6153d..0db371489e2f 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1338,6 +1338,9 @@ static void mvebu_gpio_remove_irq_domain(void *data)
 			irq_set_handler_data(mvchip->bank_irq[i], NULL);
 	}
 
+	for (i = 0; i < mvchip->chip.ngpio; i++)
+		irq_dispose_mapping(irq_find_mapping(domain, i));
+
 	irq_domain_remove_generic_chips(domain);
 	irq_domain_remove(domain);
 }
-- 
2.56.1

