Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412016;
	b=tkQYac/Y0qhqOMJoyMn9X5wmsmrKkmK4XgedobX4QNJzrwSMs4SinFdqrfvnylARfHsv
	 SD0qjkNRTQ8+ma7A4M7o6wxKCvCOicK0W4Uz17jjcPxoLAKe4wzeAe2xwy6uC03cPPiW9
	 fWJi90+JgnAT1QfILB+S3H9DudMutDL8gP6VisBc+rZMznQVO/aMWUW8N6DTEWboZkSVx
	 Wo9P77HYs1Rilq26YligctnmSrzkUIy2VHjRsfJ3StqnX+YCiTTMz3bG5IxB4m6PQXcdK
	 USjNg1Q2loUB6lEjZcYx+NzyB67nzlheHWyFIA1u6NvejBfwD/RV15m0Uxr5ZRw3SkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SzqSzPuII8nbWZwqbj57hyt/PdTThyO2/SfN21X23IY=;
	b=005w7nZFLzmGegkDB9GtfguZfHedZuVmkdW9l75Ur9ptoFyxyfSN1qNjgcK/9DY81VDn
	 fjVw2FQQUhlcr2Vj/ls+RpnPSzXo1pZgBNz1zqFOGQloDELWvwaSZ0mThuLlzDWkM8Wn1
	 MIu/vkLB0lQBR6NJEtxDGLONMgYR9X5t6IRtvESQoBs4w0W/gtkoWSd3RyezyJvU911Tl
	 e8G7mGleFP/KL3ZjzylqQLm9iZwzcCx5xQs/3WbNPornnsG2aX5Ww+HykL/NG8M+45dns
	 yH40+556lVTgDQYC3tjzeMDWuNKtSMyug6bhQi9w5HM/tOE4hE78zF8UmbVoHViPKQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W6T9ClIr;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0DD74606A31F
	for <linux-gpio@vger.kernel.org>; Sun, 27 Dec 2026 22:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DD74606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W6T9ClIr
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a3a7cb097so9082840eec.0
        for <linux-gpio@vger.kernel.org>; Sun, 27 Dec 2026 14:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798412015; x=1799016815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SzqSzPuII8nbWZwqbj57hyt/PdTThyO2/SfN21X23IY=;
        b=W6T9ClIrbFqHVlHFqAXugQF7gPvV6oy+xSeoIwJ/ysom8/cYT+dvtsnijfz/kCws/3
         reRRbEXmAFBuvw+gCoKm7ThX975SjQ7V2QznUvP+HpG8bfH1xsaCW6qhPxzggnjHBP6T
         9CN/fajdM7ycdSZhmhmFYAqEO0CJLUUwRaR1YrPQIlCdvrm7ejtNCupBi7tLvxjE45BM
         NQ6MqEiUB/PU7/1wz21i32BCOy5d3kQv9gjZqILpojrDt6iKEbWoAcBX/eQ3xN84xtbu
         yEyFXcYNE2ORmzSjsIz3cLrq2F+GCtEAUsFdOkaYX8E/pQ9dvJ5sDg4VunUMxgv5lv1t
         aUwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798412015; x=1799016815;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SzqSzPuII8nbWZwqbj57hyt/PdTThyO2/SfN21X23IY=;
        b=LuIo3Pi+Mo90xKxPnj50a0cxaqdlfwKioahu+L0BPOPmCdCQgQfizSq96yxV7uc6GW
         pDDTiyMvwIkv8gnaz7DKshwre+4d+uKIXlUOXp/OOsOcpTsLv2bKjRmWF28SGfHmMIJ3
         DxXP1+8WgoRE/sN3pTEkLVW8xbL+cePJypKNbET/WNfXRacdFNgDc4MiId1kEODoZPWv
         Tl1j48ZzwW8ih/QdPuNQQJgc5N3LFZ+pvHtNWNmKOuZV1/KHgbCU8TfMfdj4Cx/QYQ1q
         osFQ+cjpgUu6Dqzrio3X+bkoPzCmS9CAn9Ga2X1RV2xDK3ChTfl2KgViF47YroiAMy1W
         edMA==
X-Gm-Message-State: AB4q+uHFdYnq8GuuyyQyMJVYHC9jaBBE9FSZud0YIN/nmoac68oZjpf1
	e29dxXm4VzLQsFAezF8FQ3FpqBz55AnTN6bGl+P5VcCU7jd7FO8HaggD
X-Gm-Gg: AZFdTZdu5ZZrGhSkiw3VK7Ly2vjx4Z5E+HoBIvxChn2WHOfOn6gYlgKnGwZZfpBG1jL
	dFqIZ6+AlTJ0hC72flbjrEZTyTlo/tdl3aEVwFlDa92EgcOaxPywZ5VOcOGLmqNMaJGhmfrbLZu
	JYQrhndPtk+GCoIKboGi3OXDnnxSTUZGVD7qwLY8zi2HJXCCfhKkCrmcchDW4QoczC5EyTGQa1R
	wkT5tXpamDQetj5XemWFuB5NFO5u6L1HyQwK6hM6Nhx3Iho5D8o2I/lEjk6fRwvspTR5vZf0Yve
	KmcD8nugh28YzA3huDoCGA7NQhOuY8InmgPTTG9y5AhtUZzbaYK3roB6tkw7Vl+9gfTMgKIldRS
	NrfDkAvq+uWI/tFWIprM42dNplWGYLy1SxiKmtNVv34GHsGnyK3puDVZDbCDsvl+9ruZCR6jZR3
	Cv6+3ZYg7QS64+nOqaJdYKwAmEb1omH0aRKkE/i4IDemP4cANsTHoK4ptCJ43/02ZUG4izPXf21
	SI2Rp1L32cE+fBogdkLpOHS3wa2/AI1zbTGK7rUVM8QUzG3D2K61buN9Wn8915mlXvgRKExZUSK
	pjmh8bZNYgV58hxzkB3hmZZ29v9cWswb32sPX/LzAPtLBVU5X0VGjDMxtmESiGdMZrirQSEjy5a
	vOXHeXtvzB2ecHxdZ5yE2Sl9X4AaMDIG8ikcN/T2W/TV31SENoi7XTGNRD1J/djvQYoYjqwBwmz
	oEW6Ht4Uc3RtBN8ICEM4yI7WCU8gjx7BIV3bOnMR4mDhxFatCrk2PSZWSgHRA=
X-Received: by 2002:a05:7301:688a:b0:38d:2379:77c8 with SMTP id 5a478bee46e88-38d2379a3bbmr12215546eec.30.1798412014891;
        Sun, 27 Dec 2026 14:53:34 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm20955804eec.6.2026.12.27.14.53.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:53:34 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Jason Cooper <jason@lakedaemon.net>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Uwe Kleine-König <u.kleine-koenig@pengutronix.de>,
	Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH v5 0/4] gpio: mvebu: fix IRQ teardown on unbind
Date: Sun, 27 Dec 2026 14:53:25 -0800
Message-ID: <20261227225329.55358-1-rosenp@gmail.com>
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
freed mvebu_gpio_chip. It masks the GPIO interrupts for good, and waits
for handlers still running on other CPUs both before and after removing
the chained handlers.

Patch 3 marks the GPIO lines used as interrupts, so that removing the
gpiochip frees the interrupts consumers still hold on them.

Patch 4 disposes of the interrupt mappings before the domain is removed.
Otherwise their descriptors leak and keep pointing to the freed domain.

Changes in v5 (from review of v4):
- Patch 1: the commit message wrongly said that unbind tears down the
  bank handlers. Add a Fixes: tag for the commit that added the devm
  action.
- Patch 2: clear the mask cache on teardown. The mask callbacks write
  all of it back, so masking one line could unmask the others again.
- Patch 2: read a mask register back to flush the writes, and wait for a
  second grace period after removing the chained handlers, for a bank
  interrupt that was already pending. Clear the handler data only after
  that, so that such a handler still does its irq_eoi().
- Patch 3: keep the pointer to the referenced gpio_device in the driver
  data, so that the teardown does not read it from the gpio_chip.
- Patch 3, not changed: the interrupt is still not marked as enabled in
  gpiolib. The driver never had that output check, so nothing is lost.
  irq_enable() and irq_disable() would make disable_irq() mask right
  away, and an edge that arrives while disabled would be lost, as
  unmasking clears the edge cause. The commit message now says so.
- Patch 3, not changed: a request_irq() in flight during the unbind, see
  the last item for v4. It covers both races reported in
  mvebu_gpio_irq_reqres(): it runs under the request_mutex of the
  descriptor, which a driver cannot take. gpiochip_irqchip_remove() does
  not exclude it either.
- Link to v4: https://lore.kernel.org/linux-gpio/20261225232938.746244-1-rosenp@gmail.com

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
board. With v5:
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
without one could not be reproduced. That part, the late request_irq()
and enable_irq(), and the two handler races fixed in v5 are from review
only.

An AI coding assistant (Claude Code, Claude Opus 5.5 and 5.6) was used
to review the teardown path, write the patches and the test modules, run
the tests on the WRT3200ACM, and draft the commit messages and this
cover letter.

Rosen Penev (4):
  gpio: mvebu: remove the IRQ domain after the gpiochip
  gpio: mvebu: remove the chained bank handlers on unbind
  gpio: mvebu: mark the GPIO lines used as interrupts
  gpio: mvebu: dispose of the IRQ mappings before removing the domain

 drivers/gpio/gpio-mvebu.c | 225 ++++++++++++++++++++++++++++++--------
 1 file changed, 177 insertions(+), 48 deletions(-)


base-commit: 27791b886049fc664dc2cb1cd517807f0895450b
-- 
2.98.0

