Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241391;
	b=UcRqFs6lHPotwUrozQkNth1OqDcZTlegbj+Ybx0lEANgbBR7Tx5Rf/0V+Z2NgaS6q+MF
	 mbyV8TfXqJaYrJhlGMbxkwEX05zxrEhtPOv7J18+0WPhdWVz5436204B3fMjHCyC10WBi
	 Wco9Z6TMTZl0e7I3O58bwqcQ4aep5zvH4y1vqKu1KqmsIXL134lDQx0OJg3ZXGcKtqI53
	 6SbuE0fpkm68694/UGH93cVX3fa093bec//DMDq7nQfyGYcf1x42HuHs3S7HrvJmJf7pR
	 2soIknrtx73VwcjOCg+PJABj6FR0KzNCAvttr2plYmaVJeNt9dC/YFE1FqOuDD6fsyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=HvQRB7K7iN7s90C73nfJKNzZ49V6lTPziUa3RLgLWBU=;
	b=heuQ5JQy8yEeSzruCer1r2P35J6obqeSE7LlXn5DtlSui1WcSbG/1g9poFplp8M0Hrab
	 IlQf9Jjgk+/jSEm0+Zcm7k5VG0lYlylLYosrALHFbx+HQ+AO/rdgYmYc6dclHJlla3oFM
	 5oYBb+YTXxhOCWFx5mowkvMuaDmVYN6rAs8JoW0kaRMm2jXs85mg8LPGzjQyLEkDGJBFF
	 kTdKepcuA4KuOXFEFT1zzABmvNe0i6Io9CYlaxUkuAKRG/CYbzp851e3gCMs+k3QEGN+P
	 ZlJLAbbKMBQghRf7KvfuqiA58sE5Px70eMZIN4l2XeM2oWxKkq02oA/IETjKJItZLVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvoSF0pd;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C5775606A323
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 23:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5775606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvoSF0pd
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f7470ce351so37300855ad.1
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 15:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241390; x=1798846190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HvQRB7K7iN7s90C73nfJKNzZ49V6lTPziUa3RLgLWBU=;
        b=DvoSF0pd/WisS1Ggx6rUgP5e3epED50HvdHeidIHlV4rQVCKgltGQR2wWvlzkrxFYt
         58L9PMQ6IAOuu0KTWe+tbbW+MaS55SPPDaisw+AdSpaLCOIoV66t+jiJkPNir+7qzl3p
         KDvyR+x8r6S4tCUqrHwIOK2i8P16w/ubOZi3o+OInyFnVJSvbstvjJN6Mb1NySQypB0l
         JhqGFQpIsdsT+vehBCBexf8PXL6BUTb1HH7tB+cA614Sxe6WBnfcyqitN1QkxsOTCZbz
         HxnINo0lois9uhbi139q26mhrbJw1216K4il84jyU9eANVG05HchjwFWBEolHFxFydFx
         flUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241390; x=1798846190;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HvQRB7K7iN7s90C73nfJKNzZ49V6lTPziUa3RLgLWBU=;
        b=wnd+GCjhpasltb2Z0MRYEgM3xHcqhUgoUlnwEJgPcY10gznR55ThS30S0ZMKQqN6LA
         gHZ2KBG48FIc40zcgoyWXKA9fJe9V4AXNPJTBIf7X3i8w51tzglqD6NrdfXoRD6yfzEO
         pSzpQMiNp72VWHx3S5amg+n/hJgoVu1XAMQdpjIp+EBV2b7RSrahFbYiVo8hpvtfRwd9
         GkupWHMo4EZZwy0j8hOl40HveT1Nz9Uk42gTAhZGlMXVfuNM59JPlMUttdPaHPURxlhy
         Ntps458amlV305BmTe2YAB5AyOM9jCAzhVCc6n3qW0gQ5AzyLbt1Jhw524cpSuZWdUXv
         iVpQ==
X-Gm-Message-State: AB4q+uHQpwaueC9tvo0Xjmdm2gOwW/uhYr0XlnP1KmFE8LC86AqAjPCD
	Vidl9KSN8sgWE6R/i4AbLswPwg0ee4tfifXp3IRv1P4CdOFj3gAybi+B1IqDVw==
X-Gm-Gg: AZFdTZci3e4tkjnEwVqfQmpkp/DzKhTmVy1yjkHaohBFekLQUVNgROlDCt7vQxIdoLm
	Bgklh03EhFQpUHY/vgITD+aCeXrEqJP6IJEU3mQTlvaKk5WnwzhEPoFY/6I7827/jqrT0MWvzzb
	xVsd0E5Cvc6scKzdTMQT8RvjxO2CobpslJBnyY67eTglLLBF1hqvDgmkdMiSkX4sK1dpuUuqT0J
	mstYNnLcUSM43FGkDakQ9fHH7tUFBPOSP9bVCMbvWlBmUQIzVItzIxg4QLXk6Y9LYFpGuE/xcph
	twlGc5AkjSBUGFZ+VUre9GsY5buHtMQ2HA2Uyww/eZnpyeS3BwfpOqZiXLGQB52swXNci1Ihz2a
	TqZytmYAKrw8VUVh4AUBBvRf38SulkrULU8xJw78laChPbJccS+ASsy5APhTa4ikUzRtBME932C
	epgsGuOD9/1oYD919GkKH9AS0Kzi0vYtyN71Henoo+cpgkbDpiib4ClTt75UERr8YOt/bMqJXNI
	zhXBZrCdko7ph3mDLoxPXKoAsNZznjkc/GL6G89CDkODuzb3uBRHEAG/mwhcKy15tCpBhhNuhkE
	uF/3ESCDYw6RNRT77rMoy8ho/er5NOoD73zkbpD/P6YIxZBeqV4k10eeAJJxiw493QrSdZcddWA
	BPAn+QKebMPD5f18eac2HTABhL1j7TYfAGM/ttXSN7Z29lQJ1Rc4MitIIBxloVk45PRrUnv0aip
	gBUEdvsaIhXARwpHPFpLbYVvDSzWVf6+Vi+pThCpIwWHeXGhqLy2jMyYiewLg=
X-Received: by 2002:a17:903:41c5:b0:2f7:5f45:6194 with SMTP id d9443c01a7336-2f7723a1659mr119600475ad.58.1798241389966;
        Fri, 25 Dec 2026 15:29:49 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52d22fsm137224075ad.75.2026.12.25.15.29.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:29:48 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Uwe Kleine-König <u.kleine-koenig@pengutronix.de>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH v4 0/4] gpio: mvebu: fix IRQ teardown on unbind
Date: Fri, 25 Dec 2026 15:29:34 -0800
Message-ID: <20261225232938.746244-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The mvebu driver can be unbound through sysfs, but its interrupt
teardown only removes the generic chips and the IRQ domain. This
series fixes the rest of it.

Patch 1 makes unbind remove the gpiochip before the IRQ domain, and
makes ->to_irq() return -EPROBE_DEFER until the domain is set up.

Patch 2 removes the chained handlers of the bank interrupts. They were
never removed, so a bank interrupt after unbind ran the handler on the
freed mvebu_gpio_chip. It masks the GPIO interrupts for good, then waits
for handlers still running on other CPUs, before removing anything.

Patch 3 marks the GPIO lines used as interrupts, so that removing the
gpiochip frees the interrupts consumers still hold on them.

Patch 4 disposes of the interrupt mappings before the domain is removed.
Otherwise their descriptors leak and keep pointing to the freed domain.

Changes in v4 (from review of v3):
- Swap patches 1 and 2, so that the teardown of the chained handlers can
  rely on the generic chip being set up.
- Patch 2 (was 1): mask the GPIO interrupts first again, then wait for
  the grace period, and only then remove the chained handlers. In v3 a
  handler still running could unmask the bank interrupt after it was
  switched to handle_bad_irq(), and with a GPIO still asserted that
  never stops. A flag set under gc->lock now keeps the unmask callbacks
  from undoing the mask, be it from a running handler or from
  enable_irq().
- Patch 3: do not mark the interrupt as enabled in gpiolib, which made
  gpiod_direction_output() fail with -EIO even after disable_irq().
- Patch 3: hold a reference to the gpio_device until the IRQ domain is
  removed, so that a request_irq() after gpiochip_remove() fails with
  -ENODEV instead of using freed memory.
- Not changed: a request_irq() already past the check for the chip when
  gpiochip_remove() runs can still end up with its action on a mapping
  that is being disposed of. genirq has nothing a driver could use to
  exclude that, and the gpiolib irqchips have the same window.
- Link to v3: https://lore.kernel.org/linux-gpio/20261224054311.1173518-1-rosenp@gmail.com

Changes in v3 (from review of v2):
- Patch 1: remove the chained handlers and wait for the grace period
  before masking the GPIO interrupts. A handler still running could
  unmask a level interrupt again from the mask cache, and its
  chained_irq_exit() unmask the bank interrupt on a parent chip without
  irq_eoi(); with every GPIO interrupt masked afterwards, nothing can
  raise the bank interrupt. mvebu_gpio_mask_irqs() now writes the masks
  before clearing the edge cause.
- Patch 2 reworked: keep the IRQ domain set up after the gpiochip and
  the PWM, and only register its devm action before the gpiochip, so
  the domain is still removed after it. A deferral from the pinctrl
  gpio-ranges or from mvebu_pwm_probe() now comes before the domain
  exists, so the clock deferral hoist from v2 is dropped. The domain is
  published to ->to_irq() only once its generic chips are set up.
- New patch 3: gpiochip_remove() only frees the interrupts on lines
  marked as used for interrupts, which this driver never did. The
  domain now exists only after the gpiochip is registered, so
  gpiochip_reqres_irq() always has a gpio_device.
- Patch 4 (was 3): reword, as the consumer interrupts are now freed by
  gpiochip_remove() before the mappings are disposed of.
- Link to v2: https://lore.kernel.org/linux-gpio/20261221231734.26516-1-rosenp@gmail.com

Changes in v2 (from review of v1):
- Patch 1: mask the GPIO interrupts and remove the chained handlers
  before clearing their data, then wait for an RCU grace period, so a
  handler still running on another CPU neither sees NULL data and skips
  its EOI nor uses the freed mvebu_gpio_chip. The mask-and-clear
  sequence from probe moves into mvebu_gpio_mask_irqs() for this.
- Swap patches 2 and 3.
- Patch 2: return the clock's -EPROBE_DEFER before the IRQ domain is
  set up.
- Style fixes from review; say IRQ instead of irq in the commit
  messages.
- Link to v1: https://lore.kernel.org/linux-gpio/20261220223921.262587-1-rosenp@gmail.com

Tested on a Linksys WRT3200ACM (Armada 385) with the driver built as a
module against an OpenWrt 6.18 kernel, on the first GPIO bank. Before
the series, each unbind and rebind leaked the two gpio-keys interrupt
descriptors, and raising a bank interrupt after unbind crashed the
board. With v4:
- the descriptor count stays flat over 10 cycles with gpio-keys rebound
  in between;
- unbinding with gpio-keys still bound frees its interrupts, and an
  interrupt raised after unbind is ignored;
- unbinding 10 times while a level interrupt fires about 290000 times
  per second, and stays asserted from another CPU after the unbind,
  gives no stall or warning;
- gpiod_direction_output() works after disable_irq() and with
  IRQF_NO_AUTOEN, where v3 returned -EIO;
- the interrupt delivery tests (all trigger types, plus about 490000
  edges with disable/enable churn) pass without loss.
The GIC on this SoC has an irq_eoi(), so the storm on a parent chip
without one could not be reproduced. That part, and the late
request_irq() and enable_irq(), are from review only.

An AI coding assistant (Claude Code, Claude Opus 5.5 and 5.6) was used
to review the teardown path, write the patches and the test modules, run
the tests on the WRT3200ACM, and draft the commit messages and this
cover letter.

Rosen Penev (4):
  gpio: mvebu: remove the IRQ domain after the gpiochip
  gpio: mvebu: remove the chained bank handlers on unbind
  gpio: mvebu: mark the GPIO lines used as interrupts
  gpio: mvebu: dispose of the IRQ mappings before removing the domain

 drivers/gpio/gpio-mvebu.c | 207 +++++++++++++++++++++++++++++---------
 1 file changed, 159 insertions(+), 48 deletions(-)


base-commit: 27791b886049fc664dc2cb1cd517807f0895450b
-- 
2.98.0

