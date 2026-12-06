Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796527623;
	b=eqhir/zkb84XBLdi8aQJZ4oj6/36vbT0yb7Oyx0/fwEpkixgDmbRMTpjYZl/rfXueNGg
	 nyxhaBy1hoCmMHdaBrjuFiFmWsPXUs4w++nz0IHwmrhO68OOA1csrSijFZAL6KL8e1+zb
	 gBPh0LVD8QGUkUYwH5wT6I+dGY+lvbIsXfKg2VVRE3fY7hjR5/V0iRcak1+O+aEQy82qy
	 kX3akVq6SAyiOCniYYg3GmiAKsrnF8VJ990xuQvXwPIHxaU7b1z0biSbIw/V3x3QUyF1b
	 ZljyqS5rbVJO1sBtdo0gIMOntq4/XwqaaA8anm/AuYSaqsiEjWRzAhjsESj3K7W6w6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796527623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Rpb3+H4KpmrlHjJaSc8MrZ51I8i6i+NMDK4ADdSsmMU=;
	b=5RtTJEYIeN0KRf5MkiE6+3bqasl3gQOTlf164G0RUfsm5qS/rnGPPEBECUyezDS7Nouj
	 2ieDw9IcDy6RtpGBmssS1rUF3MouZahtjMbSdtxprelxq3VGplpeJ4/sP4plK/dxUHhZe
	 BXVPf9Rgcv7rMQEI7BH09zeJbwJXs5yC+WKhE7/kI0xP80D9DwJnIG+qBPhuLg+kwdGB+
	 DHlaWlzhGYlpSoOSBL6a0LOrneIeHfQHvYi/nN3pLzfTGPuJVILfZ5D7XsD/AvPd4nGvp
	 Yb49lPXE9kpJffrN9eazOZ+h06JQIcltWw4fbP3WDTT1BkY+reSPkzb6Hr8W3t2U7zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWl8QG1G;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35588606A33C
	for <linux-gpio@vger.kernel.org>; Sun,  6 Dec 2026 03:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35588606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWl8QG1G
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so1252348eec.1
        for <linux-gpio@vger.kernel.org>; Sat, 05 Dec 2026 19:27:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796527622; x=1797132422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rpb3+H4KpmrlHjJaSc8MrZ51I8i6i+NMDK4ADdSsmMU=;
        b=OWl8QG1Gw1rjClqYoOewYINJuZbKUDtTmvEBrT1cm5m0LCpY2wLaUxS2y2q1+qk3/9
         Ukh+h7NZUx6USOWBS4nwIzNiU/KNw8yOas1pDsGgWcu86UUlXR+5afuB+PYHqVRXVvxM
         Ted5YmgegVnKAXjBVjvuTbTNrrS6i8sd1z//kBZ3q03vdQWIgq+vWYdUrZCeaoa+/XOL
         1bXPtectSFAazHKUYkWBMib/VE1bQZ5XrcNXDOEG0Q+LE6mfg+wDJwC+KQO6tVIwfFOa
         wzqCDHDyOh3WV3VxQbvwkgHdHf1ukbmf2UqOKfpqAPgRbni3NHSaKnRYS/CJKUU8dkn8
         C1dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796527622; x=1797132422;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rpb3+H4KpmrlHjJaSc8MrZ51I8i6i+NMDK4ADdSsmMU=;
        b=nnu9hvHkqFZh+c0lPTKF4S80bAP3xyd0bvAlZlhccb8rriDSv731tr27TzxSzzc3g6
         /hKZcs1dq340JlZI4uR09GqgO8Ju7QIZIc2tbe0M+oKpFJULFwC8V6u5Pa0SMIaB5EwI
         60l+EvfMD4uR6kW5LsgSYJJmHcxxCHm3S2dgjx5OQqi1DJcFIYPp1nJ4l+TFn4ASu72j
         5+sm6eYarYPt4PCjh5tTiWMG+UhQZYn3dqWSv8m3uqJ4E0WPlFjucCuXxTGj6YnMNgP2
         V3af56o3IDuQhwK7gPLMKUnRQHQLop1adhNW7BlIMYYzQ9cuY2oLUoQ22UamOu1cEtDV
         T+QQ==
X-Gm-Message-State: AB4q+uGi96wyJsE1GvCavNMGD9LkR1mF8JUyNqhnhJv6wc2IvwNKIbCp
	9jIlg+WdPouMMOVmFhT2u42/X++kydgSgBpsnNIGKsjeNunPO7K3ayvs
X-Gm-Gg: AZFdTZf34Yr4sqQVDrH4fdqT372zepSlykrm97W62PV1RUCIPSWJjxqdZEKur/fhZFm
	MjJw2uoO15PaEGwcbDjYCungD/nNaXJhUhSdrMGAQp0p5a0WnWo2tqfnkvqUgDbsl89fCpgImyA
	d9KAxyDH2G2mpLLxMdcjUOUBSIMYaodPJazxbPkQugjQtvvjl/b7HcxkcbaZiQ7dlTxUV8tgoLF
	YsS6A+D06BarmwnDfjOugm5KaOVDrg+mrfYOqodBLmt6wPmlusLENi6ukmA6gZjy35ObWMraNIY
	bBO2+hi8Xu7+agy6M0lzvQm+bJrVl4B2sgyrFTIQZFigAk7FT50BEq/rF5PgOLZrGEylC8OiDn7
	wSS6jRBwEzVThCakUdTigizJkiGOKNA/nhgqZZl0Fiq/Q1lhVd+Nw/bDhAFf7+dPiS5YRRg8JsR
	cWFaegd6cFpdpRe4KZfJPFMB0PTRuKVleWb5ekufejXO40Y7HCcdSVvjgASB6w6r7O3hU7ArFUe
	zJoer78/Cif4+T7G67QqIa3bqHNpQKOjE19Il1XPFEKvl3uiiouXIPf5H1528fHO2ZaUezq96r9
	c2hcS2k7rnSxWwN9BhZv9vPG2eUhQjYuaujySPa+vWA7JveowHDz9AI=
X-Received: by 2002:a05:7301:d806:b0:386:a0cc:b97d with SMTP id 5a478bee46e88-38751fc5a8amr6755514eec.4.1796527622112;
        Sat, 05 Dec 2026 19:27:02 -0800 (PST)
Received: from kurosuda.i.sslab.ics.keio.ac.jp ([131.113.100.7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875220c35asm26631125eec.22.2026.12.05.19.27.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:27:01 -0800 (PST)
From: Hiroki Nakajima <3na7nanana@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] gpio: cadence: Restore irqsave locking for the generic chip lock
Date: Sun,  6 Dec 2026 12:26:08 +0900
Message-Id: <20261206032608.4004905-1-3na7nanana@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Commit 76045e90400b ("gpio: cadence: use lock guards") replaced
raw_spin_lock_irqsave() with guard(raw_spinlock), and commit
47ecff3839ca ("gpio: cadence: use new generic GPIO chip API") carried
this over as guard(gpio_generic_lock). The plain guard leaves local
interrupts unchanged while cdns_gpio_request() and cdns_gpio_free()
hold the generic GPIO chip lock.

cdns_gpio_irq_set_type() takes the same lock, and the IRQ core calls it
with the interrupt descriptor lock held. The GPIO interrupt flow handler
(handle_level_irq()) takes the descriptor lock in hard interrupt
context. If a GPIO interrupt arrives on a CPU that holds the chip lock
in cdns_gpio_request() or cdns_gpio_free(), while another CPU holds the
descriptor lock of that interrupt in irq_set_irq_type() and waits for
the chip lock, the two CPUs deadlock:

  CPU0                              CPU1
  ----                              ----
  lock(&chip->lock)                 lock(&desc->lock)
  <GPIO interrupt>                  lock(&chip->lock)
    lock(&desc->lock)

Use guard(gpio_generic_lock_irqsave) to restore the original locking.
cdns_gpio_irq_set_type() already runs with interrupts disabled, but it
is converted as well for consistency.

Found by static analysis; compile-tested only (not tested on hardware).

Fixes: 76045e90400b ("gpio: cadence: use lock guards")
Cc: stable@vger.kernel.org
Assisted-by: Gemini, Claude and OpenAI Codex
Signed-off-by: Hiroki Nakajima <3na7nanana@gmail.com>
---
 drivers/gpio/gpio-cadence.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpio/gpio-cadence.c b/drivers/gpio/gpio-cadence.c
index 6baa5d6cd167..e8b5ebd8d294 100644
--- a/drivers/gpio/gpio-cadence.c
+++ b/drivers/gpio/gpio-cadence.c
@@ -55,7 +55,7 @@ static int cdns_gpio_request(struct gpio_chip *chip, unsigned int offset)
 {
 	struct cdns_gpio_chip *cgpio = gpiochip_get_data(chip);
 
-	guard(gpio_generic_lock)(&cgpio->gen_gc);
+	guard(gpio_generic_lock_irqsave)(&cgpio->gen_gc);
 
 	iowrite32(ioread32(cgpio->regs + CDNS_GPIO_BYPASS_MODE) & ~BIT(offset),
 		  cgpio->regs + CDNS_GPIO_BYPASS_MODE);
@@ -67,7 +67,7 @@ static void cdns_gpio_free(struct gpio_chip *chip, unsigned int offset)
 {
 	struct cdns_gpio_chip *cgpio = gpiochip_get_data(chip);
 
-	guard(gpio_generic_lock)(&cgpio->gen_gc);
+	guard(gpio_generic_lock_irqsave)(&cgpio->gen_gc);
 
 	iowrite32(ioread32(cgpio->regs + CDNS_GPIO_BYPASS_MODE) |
 		  (BIT(offset) & cgpio->bypass_orig),
@@ -102,7 +102,7 @@ static int cdns_gpio_irq_set_type(struct irq_data *d, unsigned int type)
 	u32 mask = BIT(d->hwirq);
 	int ret = 0;
 
-	guard(gpio_generic_lock)(&cgpio->gen_gc);
+	guard(gpio_generic_lock_irqsave)(&cgpio->gen_gc);
 
 	int_value = ioread32(cgpio->regs + CDNS_GPIO_IRQ_VALUE) & ~mask;
 	int_type = ioread32(cgpio->regs + CDNS_GPIO_IRQ_TYPE) & ~mask;

base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
-- 
2.43.0

