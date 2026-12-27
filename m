Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412021;
	b=HcVENJvZwpkqN9YZiLyUAholFgBRH5XPWcmgqoNU4E47pP2PSWMPOxEW9t1MDYfrcq6W
	 eFkDBd+68jN2USUUI5KfxllQHNvKjW2yzG1a4SUOT7DCqnd4LvvgHgCRlPhvZDRVa3FVF
	 0SjDrSyIyLXZcWZcgkTFfVS5+FocYL+REMIorXRNrB6uzQKZ9xBWl+rhNvgeqWNeES/vQ
	 Mz9ig7kolQlebX2svxnjhM2opMYng5Li3F9LTVfP85fTw6Ety8r40E4qTo/Tx3HhTIHAG
	 VMk/nMsG4psBnaq6UIHAI3KOoUISP/9B8Kg3wv1MZnTQPDJ9YjIpamIzeXoulx3Xezw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rsfzqOcOyI6QJGavOawrt9PWzVckxhQHbxo3Uo0TJd0=;
	b=wFDTKPrh7DzkYt12MfmuCVR+d/lzXgdRjdu33FztHgGoFbHgPFKiD/VvZO2JDyxKvfI5
	 n919AsCay8xRaW3RDWWvkiAqCWkcUH/nVsSeBT6QBvhZc41G0V4JAynmARY91ezpDycST
	 eFU1NVcVwsSijE58w5kZgDnnrkhIDWvhsZ4zV3Z9t1Emnlo0sfw0QjUAVOt0C27cc1/R+
	 QQ/iLVJrGUem3A9s8Wk/sP6+UVX325UkF2Ohpx6BXH70rHpo19TXooo8T0hNrTOd7MJ03
	 No2XE35x/3KKcxKP78Svcs31VM4p7J7mlV8ymSTsdV/PnPqygLsLvvZlxbp7yFD8x8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wbp5y9LL;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A6CF6606A31F
	for <linux-gpio@vger.kernel.org>; Sun, 27 Dec 2026 22:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6CF6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wbp5y9LL
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38adbe81e8dso5898377eec.1
        for <linux-gpio@vger.kernel.org>; Sun, 27 Dec 2026 14:53:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798412020; x=1799016820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rsfzqOcOyI6QJGavOawrt9PWzVckxhQHbxo3Uo0TJd0=;
        b=Wbp5y9LLNfFz0xYrgIbQwcYoUoiGEDxu2PfdJ0Q04+SxwuazOqT0nEYyLadMGtqEtS
         VWnRQMMyhTbqkYL9QjvQKQs0hdH9jSi2RnlOdqjwCj9DDmqg7dA95YRYpW1G2oVf7auG
         DluYxhnrpkTO7PnzhOupBq0uZI3q1DnYQkIhDmKJSNU/kKsS98QEzj5NlrHl4z27OeZN
         JznN4OwIGOCwsH8LQi/eOEdW9g31XiSVCu9lBxWOtgfTlkSlLpMiwR8Vyjl+KIQEpggr
         CkjKSjHqQkvZKFp8EKIXjgeDajNm51GHrXBqlU45y9BM+rPs9Ct/fPayL7aodVCoLGqt
         6Plw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798412020; x=1799016820;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rsfzqOcOyI6QJGavOawrt9PWzVckxhQHbxo3Uo0TJd0=;
        b=rrlRbs7m9xX5OJ4AA+IcarYpMMYhCspc4fZuGGpgpflc4e7HTYQlojUGKx4HjmUQqe
         qaR9WHq5BTPSPKPRZzdSrcPoT+35+KxGptlngcL8Sp+LrrwA5z/VGaxMi0IoQV2XYdWC
         eB6z0ZzdBiy/tHQpTmnd0qc0uD4/zTf9kF3hnbpuOHsRXnLa/c3oy4OXY+4mDIB1VBw+
         RkyA1KE4hv2W6B/X1Oa8jqsRTRUuCn6c9/u4WIMA5EexkU44si8MSx3YLhF1lrhMowAd
         2Y+seQbgFJOSavOAhz9beeSY8WCqNE431RMOEp5hH6WbgFFMtMAReXcUNjuhYZGnqES2
         yFIw==
X-Gm-Message-State: AB4q+uHUlM9WW/t4f105wlq7ekOQQ06RkiHEbxzmbZYKZU/nQiLYyawV
	PWiGQPbqmZ/iQUz5c6KW65byK8mGHAyLF13Qw7ppIGJK44ZSKsHw2YVN
X-Gm-Gg: AZFdTZckkO37ui7Jc/M5wc1GdUngvmDbNyf642pd/ciPoadA5uEZSX/HYIuCYwW1bFn
	Fz9fLDnfFnL3lX3i+wyWVU/DqCYsKCcjkcJx3DufBissi5sqq0PlNvJy4/43vXjHeVhiq89SwQ9
	9h8SPOzFXQ7/jPJzQgBbYWRU50oa8nMwRQvkIoPqyPfoqpMlrPHnOW2RNxkxPaZ3X5D/TSIa+NG
	lfLjc/sXIMOOkoEYjkSQt6ybA0LiRJKc7gaiKF5ggFYk6LW5cZasK/ubtVc2r2pFYtXgaxzlAZa
	j01xZ7quEnTeAFf1r42Qwh2eJIdn2d9u3AYidy5XwmKYUB/I6QFBpRlYdXNkm0YwehM27AbJB7k
	bz7lDYz4qbmmuzeOsBPCHPYATmfqD89Vt/cG/DkIveGHfNLY5L/rbbKaiASZmE3AjI0UpjEkhil
	BdkPP+IprzLJzBg89sIRy2ay37yI0XkRH53Rl6ISaJJvA5P3aFnboXrXb6gtYqxIm+IS4h1j8Xx
	7pY95fnG2VCQXHRMaGrBVXuUf2t5YWin52PHhlSdFJAQPmyD5RS43T4QtJgkcurpugK2faw84Cg
	R1gZqUNVgP3DBT8Y3XugCQpYJnmyAiALXtXf3rZJiU44hNyjVYbTRrUOGsHGWr1TnRUJ+I+nAIH
	Ec4ojKz/B9D/q52OgIcRal03NSEtJKieLvau6fjy3mdtCMbvJorXoHSEfyk+GNgMO4PDNbCbavm
	ErYX+asaDnUHkE8tRQPK0ZFcFiTMJC6kLvUsnpSvNZGk/6AWiUqDiC+AUQG0qx/EWtIgYTVrk2T
	r0D/6vc
X-Received: by 2002:a05:7300:434b:b0:386:b494:864e with SMTP id 5a478bee46e88-38b277e6304mr26212572eec.15.1798412019776;
        Sun, 27 Dec 2026 14:53:39 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm20955804eec.6.2026.12.27.14.53.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:53:39 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Jason Cooper <jason@lakedaemon.net>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Uwe Kleine-König <u.kleine-koenig@pengutronix.de>,
	Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH v5 4/4] gpio: mvebu: dispose of the IRQ mappings before removing the domain
Date: Sun, 27 Dec 2026 14:53:29 -0800
Message-ID: <20261227225329.55358-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227225329.55358-1-rosenp@gmail.com>
References: <20261227225329.55358-1-rosenp@gmail.com>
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
index d5a8b15bf0a5..831420915ae3 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1377,6 +1377,9 @@ static void mvebu_gpio_remove_irq_domain(void *data)
 			irq_set_handler_data(mvchip->bank_irq[i], NULL);
 	}
 
+	for (i = 0; i < mvchip->chip.ngpio; i++)
+		irq_dispose_mapping(irq_find_mapping(domain, i));
+
 	irq_domain_remove_generic_chips(domain);
 	irq_domain_remove(domain);
 
-- 
2.98.0

