Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412019;
	b=Yj7kwYr+JV5nDepctW14XlbFdEcu/WnerKnS4pmguT1uP47kT1hAFhz7qcNgOO23E/Ao
	 y2V6SSnqrBnL0tcOtsOvN9zFJ3txGaLf7gLL2opmOmpYl/SRp/U+FbWrSjnszdC3m7nDz
	 7s5UYZl53feC5KYbj5dyN0H2lqG9Y/cLBPIEkkyVz3615GvOhCkH8ctY24LnDg2Yn69+x
	 3fPXJc6mA07tb7iNTEUWV7uOfwv3I9Wx2NPpnSP3GbGhNi1aWqPPAFqIXtuaGaDZSv21n
	 YeO172e0O3SMGwUTvwACX5e9rffi8q2Mq40rq8o8S95ICPSi+k6PNMEq5wYM73loidQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4DnBUUxUGE2sABqJvPDpybYcK8mNGuVf/6zW5/eeGtc=;
	b=WIxvW9BhyZyOOXCUoDkthLZ8guHCPsVQR6c8nDNGHbQzJ9BWn12di7RBAU2OMScaHSNS
	 pfclLgQyhKPoP1l1IxIa5i0anyyGsUdMd9PHSsdUUgcxK+6KGxwUNE6SrT4O/A6YlGCHn
	 qrriUgbaSH+nPOmTyrXMSuiYMDic7QbbU5Jq26K/CZHJGl3y3NCDdjzNvr2y1RSJfRCbh
	 +LH+QeM6C9+I6P11sFN4FR16B3X7iRMPIg6sy9AGk6NbO1O3B10x/3rOfngCEZ5UKzRR6
	 6Cvda1ChH92D3YPrq8zSfLYuT/27XOLcJ5cgzjRmGIozeYIkCMYrriv03hmh9BvwbFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ks/F9NMv";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8C73D606A31F
	for <linux-gpio@vger.kernel.org>; Sun, 27 Dec 2026 22:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C73D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ks/F9NMv
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387486ad5abso8914120eec.0
        for <linux-gpio@vger.kernel.org>; Sun, 27 Dec 2026 14:53:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798412019; x=1799016819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4DnBUUxUGE2sABqJvPDpybYcK8mNGuVf/6zW5/eeGtc=;
        b=Ks/F9NMvISoIkh/mnTqRYIP+0ay/9Qa1yF/OETfQ1Ho+Q3lkA5a3hGEYW8F45J7JXU
         CQqzHEr57Honmj4y/+6+Ui7uK8XBZdQdqa6muXseDviWVo6f2kTmeIFMT9SGwUBNfMCS
         SIMH2NSrhQ2cMdAWMb+FK5TpBvg+Ce2yi/hiKY3tTUkyi4FsftOUsvEuzSyaUjDIW09S
         EJRG0NynSHrk7JuGn9wZjngDdkkC8BWbrdtHHZTQmD4EIxCC/umXSVQkHQiFWbwbhEDG
         JvcrivcK7woaznT/icELuyIhM1aSZ2L6TdYELCLrZ4vsGl9rQjG0rOQo649LOFIVmWYw
         t1Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798412019; x=1799016819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4DnBUUxUGE2sABqJvPDpybYcK8mNGuVf/6zW5/eeGtc=;
        b=o2GSDYbd5dB9qtUOW2T5gOoWIpNXREl0DRHGHNTbI/juY21yLV4eszNQwjMeIHm8vG
         LHYTcTSGmh9JKiufcJHU4PJq+RN+kD22NmjqzrtesXfvKvyKmRP8Er3hK1SXLG3/bBRW
         llJl+f1dS8lRPazb1rQFqqk8hZREvguiLH94ppL17A/MsTaCRDbOvH4VvWjuO8XU2dZJ
         C3V1Hw/QSPDdHxDfxxxBmETkfYKLHYoosiF9pnSuJMMRFtmVtOopytryzIARYxtHkt5i
         PlR+OaXf81fXrLSWB5IR/rtimE/GquymZq81D6nzeP47jV86hffS1F8/hUsY0z8VXw5i
         1HFw==
X-Gm-Message-State: AB4q+uGF0sDDS75xgRbOG+GYzkAWgrIQlKzLxsoCMWzNWVQKMiJjUGir
	uF3gTXRYIe5uO9pdu5ee2ySb6ahtnbx42Ou8J6i2wg0UwW5hy2Xvo7blzJ2MZA==
X-Gm-Gg: AZFdTZdl/DHVwLREtaMcFr5TzsA5Hz3WnQHzah2rHWWGilGDvXXu8hTnRqILGcdY17C
	y4jiY4fzRVoownJkYHAbCtzx8EqWGBYzDD5BBWzcPtM1z3naNCN295P9S9OAYOC7qcf0VpzjxEq
	nbefcdetQdW0L1AQd17RqKKkZCN3JRaIbmIPLieDGwR5eYk10u0rUZWfSBU/Z8QCqnvMnxxtFiS
	5GQCWZUiWFg2ypRnDiZpQCbS4fmDi5v95Kq+sz/cwznwpcxXMxEHcRREDU5YaVokoKkcg1WaRMn
	M5Ks+TgWYlLivl09BAyqQWTubOOInDRKHy9XDEBuGWfp7+pVNMQ7ab58ZoBvwMBg8yAQQ3A6U6w
	xTzPqsUOHtMi860tdPN84vWhH0pDgyOlZyMHbgcp+XNmDdvzflgRy7TLsiOyh4rqJibPTDQPQoe
	49R5azDP/WeuWxV5MMu9qOiYy2B3R8VYOCd8khF8VbPe9jOqroZ2lpvUmSBcSWIaEnxOf+SfJ+M
	bjybKVzu0JxWWPytrDGAQ1irbqwiebH7QzeFhgiJ49whg6YRZ5fFM98VA0Sy6sEu5csYF+8FBB2
	6nnCclW7hygLLujfmCOIIolou9AzKgMasQR+U5uw0Jbi+SyCvh6xuKqUFWSSZ4vRBfJNke75Y5R
	tvUkogkfU688qT9ohamiFfId+Vd6DP6TqFfoGd9Ut2ASELCn9Hmo3GGqItfsunpana4AcgEbhl2
	xfaAlSl/tEioSqEKeExbzqz9BNnYFEI3KIJelrrMGhNuyTWjl3iUmtTyrPX8w=
X-Received: by 2002:a05:7300:5415:b0:38a:c0ac:7432 with SMTP id 5a478bee46e88-38b278338b7mr25561483eec.19.1798412018579;
        Sun, 27 Dec 2026 14:53:38 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm20955804eec.6.2026.12.27.14.53.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:53:38 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Jason Cooper <jason@lakedaemon.net>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Uwe Kleine-König <u.kleine-koenig@pengutronix.de>,
	Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH v5 3/4] gpio: mvebu: mark the GPIO lines used as interrupts
Date: Sun, 27 Dec 2026 14:53:28 -0800
Message-ID: <20261227225329.55358-4-rosenp@gmail.com>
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

The generic irq_chips of the driver have no irq_request_resources() or
irq_release_resources(), so a requested interrupt never marks its line
as used for an interrupt. gpiochip_remove() then does not free the
interrupts consumers still hold, as gpiochip_free_remaining_irqs() only
looks at the lines that are marked. Unbinding the driver leaves those
interrupts requested on mappings that are about to go away.

Mark and unmark the line with gpiochip_reqres_irq() and
gpiochip_relres_irq(), as the gpiolib irqchips do.

gpiochip_reqres_irq() also marks the interrupt as enabled, which makes
gpiolib refuse to turn the line into an output. Clear that again with
gpiochip_disable_irq(), so that a consumer which disables its interrupt
before driving the line keeps working, and gpiolib allows the same
direction changes as before this patch. Tracking the enabled state from
the mask and unmask callbacks would not be enough, as disable_irq()
masks lazily and does not call them. Adding irq_enable() and
irq_disable() would make it mask right away, and an edge that arrives
while the interrupt is disabled would then be lost: unmasking clears the
edge cause, and genirq has not seen the edge to replay it.

The IRQ domain is removed after the gpiochip, so an interrupt can still
be requested once gpiochip_remove() has dropped its reference to the
gpio_device. Hold another one until the domain is gone. Such a request
then fails with -ENODEV, as the gpio_device no longer has a chip.

Fixes: fefe7b092345 ("gpio: introduce gpio-mvebu driver for Marvell SoCs")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpio/gpio-mvebu.c | 42 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index f84889d24f5f..d5a8b15bf0a5 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -117,6 +117,8 @@ struct mvebu_gpio_chip {
 	struct regmap     *percpu_regs;
 	int		   bank_irq[4];
 	struct irq_domain *domain;
+	/* Reference held until the IRQ domain is removed */
+	struct gpio_device *gdev;
 	int		   soc_variant;
 
 	/* Set on teardown to keep the GPIO interrupts masked, under gc->lock */
@@ -412,6 +414,34 @@ static int mvebu_gpio_to_irq(struct gpio_chip *chip, unsigned int pin)
 /*
  * Functions implementing the irq_chip methods
  */
+static int mvebu_gpio_irq_reqres(struct irq_data *d)
+{
+	struct irq_chip_generic *gc = irq_data_get_irq_chip_data(d);
+	struct mvebu_gpio_chip *mvchip = gc->private;
+	int ret;
+
+	ret = gpiochip_reqres_irq(&mvchip->chip, irqd_to_hwirq(d));
+	if (ret)
+		return ret;
+
+	/*
+	 * Only mark the line as used for an interrupt. disable_irq() is lazy
+	 * and does not call ->irq_mask(), so a line marked as enabled would
+	 * refuse to become an output even with its interrupt disabled.
+	 */
+	gpiochip_disable_irq(&mvchip->chip, irqd_to_hwirq(d));
+
+	return 0;
+}
+
+static void mvebu_gpio_irq_relres(struct irq_data *d)
+{
+	struct irq_chip_generic *gc = irq_data_get_irq_chip_data(d);
+	struct mvebu_gpio_chip *mvchip = gc->private;
+
+	gpiochip_relres_irq(&mvchip->chip, irqd_to_hwirq(d));
+}
+
 static void mvebu_gpio_irq_ack(struct irq_data *d)
 {
 	struct irq_chip_generic *gc = irq_data_get_irq_chip_data(d);
@@ -1349,6 +1379,8 @@ static void mvebu_gpio_remove_irq_domain(void *data)
 
 	irq_domain_remove_generic_chips(domain);
 	irq_domain_remove(domain);
+
+	gpio_device_put(mvchip->gdev);
 }
 
 static int mvebu_gpio_probe(struct platform_device *pdev)
@@ -1484,6 +1516,8 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	ct->chip.irq_unmask = mvebu_gpio_level_irq_unmask;
 	ct->chip.irq_set_type = mvebu_gpio_irq_set_type;
 	ct->chip.irq_set_wake = mvebu_gpio_set_wake_irq;
+	ct->chip.irq_request_resources = mvebu_gpio_irq_reqres;
+	ct->chip.irq_release_resources = mvebu_gpio_irq_relres;
 	ct->chip.flags = IRQCHIP_SET_TYPE_MASKED | IRQCHIP_MASK_ON_SUSPEND;
 	ct->chip.name = mvchip->chip.label;
 
@@ -1494,10 +1528,18 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	ct->chip.irq_unmask = mvebu_gpio_edge_irq_unmask;
 	ct->chip.irq_set_type = mvebu_gpio_irq_set_type;
 	ct->chip.irq_set_wake = mvebu_gpio_set_wake_irq;
+	ct->chip.irq_request_resources = mvebu_gpio_irq_reqres;
+	ct->chip.irq_release_resources = mvebu_gpio_irq_relres;
 	ct->chip.flags = IRQCHIP_SET_TYPE_MASKED | IRQCHIP_MASK_ON_SUSPEND;
 	ct->handler = handle_edge_irq;
 	ct->chip.name = mvchip->chip.label;
 
+	/*
+	 * The interrupts can be requested until the domain is removed, which
+	 * is after the gpiochip is, and that needs the gpio_device.
+	 */
+	mvchip->gdev = gpio_device_get(mvchip->chip.gpiodev);
+
 	/* Let ->to_irq() and the teardown see the domain only now. */
 	smp_store_release(&mvchip->domain, domain);
 
-- 
2.98.0

