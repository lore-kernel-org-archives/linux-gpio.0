Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241397;
	b=pj6rHvnIeStAJ/yjt2tsOT21dtbfAuK6X3GoY6G4fbM4mZ8O59vKSC/lfcGRg4hlK/zM
	 a7wz6Q+2KROMaXww0HFOACFoBJPE9g4uFi4nW4YWUpGUbUrf13cyjucDa8xkVg+CfOGTw
	 jU8p2bAjgzfaya31YRNU2gIJoa/K49n/gjWp6ttJqPXnaUIOGXZI1xYhhEtpEpA6/WXgp
	 dijSp+A8ovjC+05kMHaVc+ucE7IyErlzbRCt9ZoybsZR9qmuWWsImUPQ8N7FDBqGVe3I9
	 d/eFyCnHHTH8ImcbMc1R8TPZ36uW7LNz/dDKvGV5Q/4IWs/kHhfxdSJJXFTcifwFLSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jOFtoN7I8bXCIjXcbqu6w7gF9nTqGjt6luj2LzLeD7E=;
	b=oWvfx3wDVnQesgkLtegWLX0TmahC3Y836bEjenFPrOBt1LFKcuFrpmXjCapGHHyayrpc
	 ycX6/KLnuA9dKatxe9oEv5Lc0/Psd4H+YhRlD08+Vkk7RanncInpYBIzAvxZZHbT4swL4
	 fhbB/7TvZEEsxF1UJYXbPvOqFXg6m8++Aw1sTHkzB7g+izONtsE2YNB9wg9S6HVpDaZeC
	 xDPzg2fqPDPVdmOef5SLlFOL7BVceLMwAeKuQb7OtAVHPNIdRxhtsDgDh6kbGFcdhr6AA
	 E8U25jjy0NNnGuQ0T+mbHYz6HGHi6MSw80oevPOH1CADMxqAEsiNXctbHqaxbyZ8Aqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SqRMUcjb;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E7444606A320
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 23:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7444606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SqRMUcjb
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f5a03b2257so26076665ad.2
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 15:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241396; x=1798846196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jOFtoN7I8bXCIjXcbqu6w7gF9nTqGjt6luj2LzLeD7E=;
        b=SqRMUcjbFO9MzZ9XQzO1kja/my1QpK65Ux4jGYGf9AYwslooK2jGxz5DtyY+jznG1/
         9cV0V+LTnj/j3vkZDNhlwPyXRqY4ODa/ElgXiGOj/DmghrgqVi4s0eBhPDY1OBz7iLUr
         8ISb7jC1Hd7AQFv8ttkbxIgAoD/BNyusSqeY+UmjgC5kjeYDoJABG4gQktM0xlqOa6wk
         J+6cWSwTQYGglijJNG00q5ub9ywfbP24du4JheTqFPKajG82sWOu0BvAQXvFMNQchAoJ
         pNIlK8FgpU1uWdZYJ5WgRkv0cZEEMHblb2ao+ot0w2rhILdq0uIMjKPBJ5i9U6FcK4Tj
         4ikg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241396; x=1798846196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jOFtoN7I8bXCIjXcbqu6w7gF9nTqGjt6luj2LzLeD7E=;
        b=hI5PahUHZikU0pjdEowvQXB3oUvZXaZKS9MhUcz8G67m+LXO1XQfbLte0HQUWvZj/L
         VYwznYeSPg6sG7AITYeYwn/Gtks19m1crIzyaGeod3ZfsKZSPJTVJRM11phSO3Sl2jEV
         LnVdTr/HbEfuBfgjJXwWhVihfLqTdENL0NB4tDhFnWfHEI9MhQkIRkNklP8Vj1h6D/im
         j1pcPDcXJuGizhlf1TH7z9Fg2XINa+tjlJeLAVQ9VYZalOIM0k5UGHzjfBFa4FUUsmn9
         2KDZEl9RIeINNY8LD7A/2zJQY0BlCqLeLaHl/faOCoXrjnn3zYfoTqLg9JWoRjQnsIQx
         rYDA==
X-Gm-Message-State: AB4q+uHGB8CzwW+fsWoPxi1oMoHljtojmkWlPqGMR/H2/NCg0kqE4NrC
	sDTtOSuVCGRElWYaUrwSPc+kwry+k2evlX3eIC+ergBMNrD9p/uCe2Kh
X-Gm-Gg: AZFdTZcgqWO3HcRSS8WYVp21aNjWJGopkf4JHnZ/qD0Tapjmr/XXHRMf02IVP9R+L1Q
	0SauNLPNiA7Dk+C+267pDv+ncKJfc5IO6tSXFxFno7mXHuzFjVPc5kNB2SCCNEtYbDgO3ptwdGV
	YLS/EtWUTwCER/c2GYGmpOO/DdptHEBTgbYKLp7qBbuxKxGsIKyweItonWS4WBrTijiu3DvkMSX
	7vX4DQTPuOei6GP9ITCXQueF6UjwSucFUA87tYws4wRZhhCD4duze+biRf5HIT1c/xRIgxU4DZ9
	Jh8/zJ4JLKxj7FEjtwVEqFfw2g1G3x0srUHKzJW+ivOCDSlvxeIEi7wILeisCV/8pmXL4cGjof5
	yxdCF6uYqZ4LghMoLa7s1gh4yxeN7I7hKFJZwRGmZEadCYyN1ZjgzBqhfqRUSjIFnob/ULrNJNg
	UOH3dCMljAoMB7dusYo8SfoH7WJn26ZAlli4C9rG7mYjttu19gS52yZ8kLATxe7z/xqoalWVFzf
	aUpS0Q9cIhW+xN3tyCxyq9ROPctJ8GR1tJESTnJjIFMXKHn7binRvP+zqrGThFrGu68TdCp/JxG
	trgI0aYTLkUDULWHk8nv23irraYKCb9kmHxzFi2m/NveYxrxn1EMXVCYWdXn6Zy7ENBfAuIqYcz
	uWUTD3iDZ2HK07W6Jq5nDs9H05KmOMrna0qvGSpWzl2oYymbFOcpOszvigdI2Rk1eyMvz8yk9kv
	FAbxFIsGhglhoVvZkmZeGzFlAR50NaeKbyNzhfQK4RRYLPoX+6z1tMQfhqWag=
X-Received: by 2002:a17:903:2284:b0:2f7:21f3:b6d with SMTP id d9443c01a7336-2f772376668mr113230425ad.40.1798241396283;
        Fri, 25 Dec 2026 15:29:56 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52d22fsm137224075ad.75.2026.12.25.15.29.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:29:55 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Uwe Kleine-König <u.kleine-koenig@pengutronix.de>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH v4 3/4] gpio: mvebu: mark the GPIO lines used as interrupts
Date: Fri, 25 Dec 2026 15:29:37 -0800
Message-ID: <20261225232938.746244-4-rosenp@gmail.com>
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
before driving the line keeps working. Tracking the enabled state from
the mask and unmask callbacks would not be enough, as disable_irq()
masks lazily and does not call them.

The IRQ domain is removed after the gpiochip, so an interrupt can still
be requested once gpiochip_remove() has dropped its reference to the
gpio_device. Hold another one until the domain is gone. Such a request
then fails with -ENODEV, as the gpio_device no longer has a chip.

Fixes: fefe7b092345 ("gpio: introduce gpio-mvebu driver for Marvell SoCs")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpio/gpio-mvebu.c | 40 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index ad6140e69eaa..48d9f8d11ba0 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -412,6 +412,34 @@ static int mvebu_gpio_to_irq(struct gpio_chip *chip, unsigned int pin)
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
@@ -1333,6 +1361,8 @@ static void mvebu_gpio_remove_irq_domain(void *data)
 
 	irq_domain_remove_generic_chips(domain);
 	irq_domain_remove(domain);
+
+	gpio_device_put(mvchip->chip.gpiodev);
 }
 
 static int mvebu_gpio_probe(struct platform_device *pdev)
@@ -1468,6 +1498,8 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	ct->chip.irq_unmask = mvebu_gpio_level_irq_unmask;
 	ct->chip.irq_set_type = mvebu_gpio_irq_set_type;
 	ct->chip.irq_set_wake = mvebu_gpio_set_wake_irq;
+	ct->chip.irq_request_resources = mvebu_gpio_irq_reqres;
+	ct->chip.irq_release_resources = mvebu_gpio_irq_relres;
 	ct->chip.flags = IRQCHIP_SET_TYPE_MASKED | IRQCHIP_MASK_ON_SUSPEND;
 	ct->chip.name = mvchip->chip.label;
 
@@ -1478,10 +1510,18 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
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
+	gpio_device_get(mvchip->chip.gpiodev);
+
 	/* Let ->to_irq() and the teardown see the domain only now. */
 	smp_store_release(&mvchip->domain, domain);
 
-- 
2.98.0

