Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831601;
	b=v8cRxMRRQJu/gNEwBHOAhB3Vy4H4YDfqNKe1e+4HXPgfY0J9Z08mV4e+hszbkerqy2Yb
	 RZrUgah9ShXo8eOigO8lrdCGk9//g0xDLVGfHqeDzzwuuBiJonF3KsJh+KBaGKj0n98Md
	 Gz5FncYNbOjMc5oYuEPuXBJO4M7bttJyd54in1fzgNsdZEpWVr7IMf4XtS/2jZ4DS0+bD
	 KWv59MReQXdXl/63+5iH8lqY1x/Ito0KWZxM5sUwOIbl0YlQ/oOJ9siU7k68spEXZR82F
	 6qz90BvyZJoeNzXT581x7baVU42jMfX/OOnKYQnxqbsh599Q9eZ1T36jfsCaiTY8h3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831601;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TZaK1sY/dTSVf79h87U7+Y9yhrlwknd6Opxi0KlHyoo=;
	b=pSx/IUA3dsX2k/ZyU9+B3D+gdXEtvn7THatfB8kGHT3zVuxJFmvKC8GXvdF2wvvPBonj
	 YOkcN5iVWYobZRu2E4s1LnqqJUq7YwbwgcwGbooAplGHp2o15nlIwPRGfAIYrmSkY3osW
	 xYm6t6QwBduLeueOU6777zmNFv80lAIUXbepmpPV+34/aEtXiAmyoTDc+DrsN4Zd19M+W
	 QiNvI9gFmGWUyD+XJR7b9sf27vbpixv1Tjg42vj+QBv+otkayNHNElY+BLcu1qG02cTlL
	 +YTIkEBJEOllC8fyaR8Qq0UdvTqPT0GghyhUY2sU2fVz0MVRvkG6vnCZM9vlzxNnzHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I6Kavr//";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C952606A32F
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6Kavr//
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E78D71F0092B;
	Wed,  9 Dec 2026 15:53:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831601;
	bh=TZaK1sY/dTSVf79h87U7+Y9yhrlwknd6Opxi0KlHyoo=;
	h=From:To:Cc:Subject:Date;
	b=I6Kavr//XzhaFshZ5RONl5+DCtEQzCys+T+5sIp5vATWGLM2o72+niS2LHQQlgnLx
	 zzfGUDM/Cz4n3Sa6RAO8esVRjBRwN6dHCL7wwsuqAiNBIjv7o5N7zVSaQNFFrG6Bhs
	 EFRR2qwOFleBA3f8Pbuk0+o/YIssGLRuxSv6K3fogUrq/dcLCSjJMh092KI1U0X3/h
	 BrOGDzgjN/HY/vw5vvMx1N0VUXVOduQsxSIKSBYSg5mMi4FG3IQohdxhU+6XaphZb0
	 /aqznUDF/WKO8m7gKNtE1PQ00Gj11NnTP3zGYAmdDZyNmeBmUOPp6C8maM/s8Uehbt
	 v8QNY90wZzUSA==
From: Michael Walle <mwalle@kernel.org>
To: William Breathitt Gray <wbg@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Petar Stepanovic <pstepanovic@axiado.com>,
	SriNavmani A <srinavmani@axiado.com>,
	Prasad Bolisetty <pbolisetty@axiado.com>,
	Tzu-Hao Wei <twei@axiado.com>,
	Karthikeyan Mitran <kmitran@axiado.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Michael Walle <mwalle@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Long Zhao <longzhao@ambarella.com>,
	Joseph Telaak <joseph@telaak.dev>
Cc: linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 00/14] gpio: regmap: IRQ domain cleanups
Date: Wed,  9 Dec 2026 16:52:58 +0100
Message-ID: <20261209155314.2686390-1-mwalle@kernel.org>
X-Mailer: git-send-email 2.47.3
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

The gpio-regmap provides two different variants to attach an IRQ
domain to the gpio-regmap instance, either via .irq_domain or via
.regmap_irq_chip. The former even has a small window where a
consumer requesting an interrupt leads to a NULL pointer
dereference. This also came up during sashiko reviews [1].

It turns out, that it is impossible to create an external IRQ domain
without a race while the gpio-regmap instance isn't created yet.
That is because it will already use the gpio-regmap provided
callbacks. Thus, with this patch series, gpio-regmap will now
provide callbacks for the individual drivers to create an IRQ domain
when all necessary fields are filled and to remove it again.

To move even further and cover the most common use case of having a
regmap-irq domain, gpio-regmap now provides helpers that can be
used in the .create_irq_domain() callback.

We need Long Zhao's patch [2] not only for ACPI but also for the
regmap-irq handling. If the IRQ domain is removed before the
gpio_chip, gpiochip_remove() would use the already freed domain to
free the remaining interrupts.

All the users of regmap-irq are switched over to these new helpers.
Finally, the last patch removes the old variants.

There is one change in behavior: sl28cpld, ws16c48 and 104-idi-48
now lock their interrupt lines and cannot switch to output while
they are locked. The remaining ones already used the locking or now
use the _nolock() variant and retain their current behavior.

Also, resource management is hard. I didn't find a good/simple way
to have a correct ordering for releasing the resources. So we now
mandate that there must not be any device resource managed
functions/allocations in the .create_irq_domain(). It has to be
undone manually using the .remove_irq_domain() callback.

Furthermore, rtd1625 and axiado didn't dispose their mappings;
that's fixed, too.

I've done a quick smoke test on the sl28 board. The core was also
tested by Long Zhao with a modified pl061 driver. The axiado
(together with the core) was tested by Petar.

[1] https://lore.kernel.org/r/20261123040142.48880-1-joseph@telaak.dev
[2] https://lore.kernel.org/r/20261118-cv75-gpio-v15-3-e3c563673fe1@ambarella.com

Changes in v3:
 - gpio-regmap: use PTR_ERR_OR_ZERO(), comment why
   .create_irq_domain() isn't stored in struct gpio_regmap (Andy)
 - rtd1625, axiado-sgpio: use irq_domain_create_linear() instead of
   open coding it (Andy)
 - rtd1625: instead of testing irq == 0, put the number of
   interrupts into the private data and use that for the loop (Andy)
 - collected any tags

Changes in v2:
 - new patch "gpio: regmap: use the correct number for .ngpio_per_reg"
 - add a .remove_irq_domain() callback and use it for rtd1625 and
   axiado-sgpio. reported by sashiko
 - rtd1625: split interrupt setup into fetching the info in probe
   and setting it up in the callback. reported by sashiko
 - max7360: make the callback look nice and keep the irq lookup and
   the regmap_irq_chip setup in probe.
 - add Fixes tags
 - new gpio_regmap_add_irq_chip_nolock() for devices where
   hwirq != gpio offset, use it for idio-16, pcie-idio-24 and
   104-dio-48e
 - collected any tags. Andy, due to some major changes, I threw some
   away.

v2: https://lore.kernel.org/r/20261127145232.814492-1-mwalle@kernel.org
v1: https://lore.kernel.org/r/20261126153600.299724-1-mwalle@kernel.org

Long Zhao (1):
  gpio: regmap: remove gpiochip before tearing down irqchip

Michael Walle (13):
  gpio: regmap: use the correct number for .ngpio_per_reg
  gpio: regmap: add callbacks to handle IRQ domains
  gpio: rtd1625: create the IRQ domain from the gpio-regmap callback
  gpio: axiado-sgpio: create the IRQ domain from the gpio-regmap
    callback
  gpio: regmap: add helpers to add a regmap-irq chip
  gpio: max7360: create the regmap-irq chip from the gpio-regmap
    callback
  gpio: sl28cpld: create the regmap-irq chip from the gpio-regmap
    callback
  gpio: idio-16: create the regmap-irq chip from the gpio-regmap
    callback
  gpio: pcie-idio-24: create the regmap-irq chip from the gpio-regmap
    callback
  gpio: ws16c48: create the regmap-irq chip from the gpio-regmap
    callback
  gpio: 104-idi-48: create the regmap-irq chip from the gpio-regmap
    callback
  gpio: i8255: create the regmap-irq chip from the gpio-regmap callback
  gpio: regmap: remove irq_domain and the regmap-irq configuration

 drivers/gpio/gpio-104-dio-48e.c  |  31 +++++---
 drivers/gpio/gpio-104-idi-48.c   |  38 +++++++---
 drivers/gpio/gpio-axiado-sgpio.c |  71 +++++++++++-------
 drivers/gpio/gpio-i8255.c        |   3 +-
 drivers/gpio/gpio-i8255.h        |   8 ++-
 drivers/gpio/gpio-idio-16.c      |  28 +++++---
 drivers/gpio/gpio-max7360.c      |  35 +++++++--
 drivers/gpio/gpio-pcie-idio-24.c |  36 +++++++---
 drivers/gpio/gpio-regmap.c       | 119 ++++++++++++++++++++++++++-----
 drivers/gpio/gpio-rtd1625.c      |  88 ++++++++++++++---------
 drivers/gpio/gpio-sl28cpld.c     |  34 ++++++---
 drivers/gpio/gpio-ws16c48.c      |  36 +++++++---
 include/linux/gpio/regmap.h      |  49 +++++++++----
 13 files changed, 413 insertions(+), 163 deletions(-)

-- 
2.47.3

