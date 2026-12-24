Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091002;
	b=kHxFNMvNzU6BOigOWkBJf/59TPTltWY8o9BJZ1/1htIGJde+Q9rvfuWP9d6xyTgN4Yhx
	 nUA0j8ZxXAfkV6aA4t2JjHbs6/ai1662B3W+O2YOM5Tzkl+azmtEz2nrUIQ3nKlg4gekX
	 FszUzR+OVDkyz0nPwSTe0d43AV/HR65s1uqN9hlFWXBQ8Xopl7vdrf3/9cz5h9OR92TPB
	 Yfl2YCffMAucqCOtGg5WfTX+54voEGpQ7a5bgQZ4U4lv1Z6TD07K9KBUNPTTthc2ER6Bc
	 CUrFXBHD2LMAcLFsNxv5V5/FhjQHTo70PHDQklkXFeu59RCSw9xnsbuoLYWqWD4yoGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6KZAx/qW2GvsiOv8zlRrrUgNBfHOjFIn11t5vRXpMoQ=;
	b=mpMWqtlpuPyO4UmbQsNQpG6d/WzCPCCdTUUZbtqcGx/UTNg5mWccLYxcYq/5EoVLFj+D
	 sXRPWF76HrltdkUxwTLFo5+CESy19DzTlLnKgs+vcy/itGTHhyne1SBz8jSPiMmFKGY1j
	 N1qKow7pwWgTDZ9gvRVBXVSJljg/NZb4AOVhnotFQCFd6nyM/6kEhrRqwJq/oqYdE+Gld
	 lNB/AQ6Z0gaL2U+LRe4hCCjWrkK7g2TXrJVuLdxYAhdf20eYTIRA4EY+oYk9KqjEo272r
	 J+ZeaY4dCe0YeqfXeZjK4o62W50214DMb3FL4e8p616ofTmsxOWv2qYyiPMr1HHUfUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WuqneSGi;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id ECDA1606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 05:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECDA1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WuqneSGi
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f738ca2c22so16782115ad.2
        for <linux-gpio@vger.kernel.org>; Wed, 23 Dec 2026 21:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798091001; x=1798695801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6KZAx/qW2GvsiOv8zlRrrUgNBfHOjFIn11t5vRXpMoQ=;
        b=WuqneSGiPZSX7WDrT7jbCPiLJigZjz0SgI9CukTIretZ8BFrIyi3NxN1U6hKA5pPy7
         3vAbZWL4aN3yUFAxrYbmmeHvwBWmUr18NPMYjTkQ0P6ADI/oTzgkJkItaHLpFOIjLCCk
         kPLPSYYNztdxPhPf/5lyMI4f4Ueso3jEOhvSHUKbZQqkJoZpriIJ/4zqPbjdDDgkYR1+
         BQR3Rvp0Q1Ld7x356vV6vA4vYbEcRtDyf9Wtx2b+bwKnP5n/wlimkom2eE/zKqB1FwHM
         r9ff6QX49B8IKaj+e68fUmOcT7Z4U9vIyFAOM30P0QDf91C79UQlszTK7kD/eDLUKBFs
         ny6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091001; x=1798695801;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6KZAx/qW2GvsiOv8zlRrrUgNBfHOjFIn11t5vRXpMoQ=;
        b=2bhkPoLV3ADEZuo+gb5j72SI5/UubMrFgFW9wwCO0CIaRmWlUWM5+TBu8K5gCa1g+v
         ccapRMIGv7TQq9pp2NmhgfXMNO3+1n2GwvW3p6LrxSGYqIJ2ZKRPIKBmNv1C7b+qk8te
         jSfP3fHjOU42jj9NocHIb/TTyU3+vd5OinuddNeZOIElZg81zwyHcxmS8PiRQLgcjhP1
         8MKMg1SFMmSHggjrm8NxbODBrG1PneI3P1FmoYt9301Df2BDIZwEbv2zyiBoML1obIbI
         tt3zRe9fJFuXszrY2hDsATMM41fTZoWQ/E+7dRH1DZSVtspV0vaFGSt6YOrWOvBy6fW/
         anmA==
X-Gm-Message-State: AB4q+uFfYTc9L5GktmbK7bXf59qkTpmhPKPmUKeFQenmAnIUDX8xigSE
	lARHNmS3xB2+hTKrwGSHvut1d9ZiBUnrNjIluktehIVX3CLtxoZM4JQ5
X-Gm-Gg: AZFdTZcmGHlOZDBmx1ihFitHRc9N4OqY0UKzBfwVZKjhJe8M9+icb75mlRb5a+Lc3+8
	FD8Qnt/y91QK2nL2vF7atFs4TfKXvOds/OqLmPlEfSRd1SIRHQrEcYujuysmRgLD+41vklvhcew
	1d5WLoqdaxQEzZQqSZ4bN0WQVAm/ow/nbwmgKkvR3CheYHVlrH7vzDnXb7o6p1xuEo/zsXeYSwz
	XPJOKXzFTzCGeNb23aNmrYE905binfh/KqdgiJ/JW/pFjF3oMlhEFMFxpRCJNTxghnekLYC64R8
	E5ICVEf+s0p2/k8aJZrqORKZoeWTSmSDj759bjZ7wgAAZwbridNJXRQ5IEtehckaAzKm9BhHaZv
	zsXM7ZV9nJydWmHsPoUvmXwNqOYevZOfS1obsqC/FtCibvTlxJ4l7+1EcwDki0rkt/T09JLfxrN
	UV+hf2zEdUB04Lv6idyMzYVE7aQ2+C4hT1jwnMqS8Z9FsREXxPJkKHYi68Hjks1o6KmLz15lpN+
	VZYBXGirPz8B11niFAvTP3HAmXFajPF0K+S0Fx313aH5nrnxzTdpSn0hsUsT7Va8E7VDykfuIJj
	2tJN46Uo3vmGyCWUO7Xlzvu6kxIqF9aThKeRrl4OOZmdGIQHYhjwipedExzaq7AGSE4DfbgGRN0
	gV60DJAItzsmLIErGFkrQi2ThcoATvThLNgdeW1RlXB0h6s6HTXT7reP/eiWbaVCOEc018cltpW
	focTULk2iP0IhStcg3p7e/TfEcWV/r56BwleDvh6x0rZswZwaFSEwJtwygFzE=
X-Received: by 2002:a17:903:41c3:b0:2e9:5714:6079 with SMTP id d9443c01a7336-2f7722fe7efmr74605175ad.31.1798091001272;
        Wed, 23 Dec 2026 21:43:21 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm12598436b3a.35.2026.12.23.21.43.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:43:20 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Jason Cooper <jason@lakedaemon.net>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Uwe Kleine-König <u.kleine-koenig@pengutronix.de>,
	Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH v3 3/4] gpio: mvebu: lock the GPIO lines used as interrupts
Date: Wed, 23 Dec 2026 21:43:10 -0800
Message-ID: <20261224054311.1173518-4-rosenp@gmail.com>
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

The generic irq_chips of the driver have no irq_request_resources() or
irq_release_resources(), so a requested interrupt never marks its line
as used for an interrupt. gpiolib then lets the line be driven as an
output under it, and gpiochip_remove() does not free the interrupts
consumers still hold: gpiochip_free_remaining_irqs() only looks at the
lines that are marked. Unbinding the driver leaves those interrupts
requested on mappings that are about to go away.

Lock and unlock the line with gpiochip_reqres_irq() and
gpiochip_relres_irq(), as the gpiolib irqchips do.

Fixes: fefe7b092345 ("gpio: introduce gpio-mvebu driver for Marvell SoCs")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpio/gpio-mvebu.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 1adbfabac7cb..056de6f6153d 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -409,6 +409,22 @@ static int mvebu_gpio_to_irq(struct gpio_chip *chip, unsigned int pin)
 /*
  * Functions implementing the irq_chip methods
  */
+static int mvebu_gpio_irq_reqres(struct irq_data *d)
+{
+	struct irq_chip_generic *gc = irq_data_get_irq_chip_data(d);
+	struct mvebu_gpio_chip *mvchip = gc->private;
+
+	return gpiochip_reqres_irq(&mvchip->chip, irqd_to_hwirq(d));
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
@@ -1459,6 +1475,8 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	ct->chip.irq_unmask = mvebu_gpio_level_irq_unmask;
 	ct->chip.irq_set_type = mvebu_gpio_irq_set_type;
 	ct->chip.irq_set_wake = mvebu_gpio_set_wake_irq;
+	ct->chip.irq_request_resources = mvebu_gpio_irq_reqres;
+	ct->chip.irq_release_resources = mvebu_gpio_irq_relres;
 	ct->chip.flags = IRQCHIP_SET_TYPE_MASKED | IRQCHIP_MASK_ON_SUSPEND;
 	ct->chip.name = mvchip->chip.label;
 
@@ -1469,6 +1487,8 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	ct->chip.irq_unmask = mvebu_gpio_edge_irq_unmask;
 	ct->chip.irq_set_type = mvebu_gpio_irq_set_type;
 	ct->chip.irq_set_wake = mvebu_gpio_set_wake_irq;
+	ct->chip.irq_request_resources = mvebu_gpio_irq_reqres;
+	ct->chip.irq_release_resources = mvebu_gpio_irq_relres;
 	ct->chip.flags = IRQCHIP_SET_TYPE_MASKED | IRQCHIP_MASK_ON_SUSPEND;
 	ct->handler = handle_edge_irq;
 	ct->chip.name = mvchip->chip.label;
-- 
2.56.1

