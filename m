Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091925;
	b=3355CE7gATsyBEUwq5cfWquu713eEkow/I8MSL2aMzWmixxGc8vHQLoXYpOl6DRIMa4c
	 SXIUjr39fZSroZFkzDVkkdzIvGZD+8nhTJ2GtG8nH6R9X8lQDV4kMnX4vdCGdZVZ+jxtH
	 ULViK63DxqWzt0GFOZJwrGbN0HeUpuBuiHumcz9QeDCzOfhKkKFk4hPBS1HjhaJGeZltH
	 EuCE3JePPpVlXoTuxEvU80YX/IwkM54/NCeQaiq/z3TyZqNaCzk/zQSkO3nmh/I0R2Qdy
	 SqEg44Li87nA3fd7GHxxesWC/U2fGQzCmgSELYegIPtWQBQLna0kQQSLO0/ckWFCoaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091925;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=spziBXkEWLkRlAv7tqgtBRZbXQawT2yUbZRwg4xYyv4=;
	b=vWpCl/4XNsL7TB7jyX3j9TrjxoyPMjy2ilPuhaxlrqCBNgnJM0XHJpM7ugmyIXpvYRR3
	 CRuUx9758S0MbYB5D7ZqQxdsHQygJzTNfa3exR/k+MZX5XbCbFQh/YvAcxrDviWNsZw3/
	 oeYrGNCknP/kS/57Zr3d8Wdu4pRN+tD5xHrsAelAWWAFX7dYXzLIDvtpWTByw+xkThcLp
	 crr4H1UZhQcZpQQdIz/XiA9/LLTJwx7im/FnLTTbFZCL99264NAz+YDtfGAs5yOFWowo8
	 gK7sdYdZQvhIZswfMsBnufYKQ8NXuf82AQIi0TK5G0J1E6IFX2ptwJDhVe7fk3kHtBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KVRzsfdh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA22606A336
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 05:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KVRzsfdh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42D421F000E7;
	Thu, 24 Dec 2026 05:58:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798091925;
	bh=spziBXkEWLkRlAv7tqgtBRZbXQawT2yUbZRwg4xYyv4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KVRzsfdh1Ncu5bhxF7ld2ixA0ijcuzrbrBbSXEHeC0pJOZiaDWP/TDLyGzCYs1kYe
	 4tRanBoiOTL7TB/kzw1tvDIwf1CKVoBllCNnL+rKpxGmVClRZL93TQWPgvHHDchVIh
	 9A0X6cQ12L9MOK8bsPGAoGh5ekfuhtYyGxOaWaTFTqHGWJXfohQyrNpexHbfgc253p
	 JUS5q2UlOjTFChJtOzmmIf60xGE8aknuVTJHGUIYJDC4z4aOje6Te4dwl4qxE/qBxl
	 fzQCl7llastzi6Gy2GUPkF4/2u+aHxI6j+/YVGv9m1ZajcLvOARiuaxanAPgV6JkXY
	 Vp3woIHhXwjQw==
Message-ID: <sashiko-outbox-286907@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/4] gpio: mvebu: remove the IRQ domain after the
 gpiochip
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261224054311.1173518-3-rosenp@gmail.com>
References: <20261224054311.1173518-1-rosenp@gmail.com>
 <20261224054311.1173518-3-rosenp@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 05:58:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpio: mvebu: unlocked mvebu_gpio_mask_irqs() races with IRQ
  unmask on unbind
- [Medium] gpio: mvebu: handle_bad_irq() storm and RCU deadlock on
  non-EOI unbind
--

commit 22fb50a6e8647fbe2f7d72dbed7484681b0143fd
Author: Rosen Penev <rosenp@gmail.com>

gpio: mvebu: remove the IRQ domain after the gpiochip

This commit registers the mvebu_gpio_remove_irq_domain() devm action before
the gpiochip so the IRQ domain is torn down after gpiochip removal, and
publishes mvchip->domain with smp_store_release() only after generic chip
setup completes so mvebu_gpio_to_irq() defers until then.

> diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
> index ada70d2d15fc7..1adbfabac7cbd 100644
> --- a/drivers/gpio/gpio-mvebu.c
> +++ b/drivers/gpio/gpio-mvebu.c

[ ... ]

> @@ -1287,6 +1293,9 @@ static void mvebu_gpio_remove_irq_domain(void *data)
>  	struct irq_domain *domain =3D mvchip->domain;
>  	unsigned int i;
> =20
> +	if (!domain)
> +		return;
> +
>  	for (i =3D 0; i < ARRAY_SIZE(mvchip->bank_irq); i++) {
>  		if (mvchip->bank_irq[i])
>  			irq_set_chained_handler(mvchip->bank_irq[i], NULL);

[Severity: Medium]
Can mvebu_gpio_remove_irq_domain() deadlock in synchronize_rcu() on Armada
370/XP and Orion/MV78200 when a bank handler is in flight during unbind?

On those SoCs, the parent interrupt controller (mpic_irq_chip or Orion PIC)
provides irq_mask and irq_unmask without irq_eoi, so chained_irq_exit()
unmasks the parent bank IRQ in hardware.

CPU0                              CPU1
mvebu_gpio_remove_irq_domain()    mvebu_gpio_irq_handler()
  irq_set_chained_handler(..., NULL)
    /* masks IRQ, sets handle_bad_irq */
  synchronize_rcu()               chained_irq_exit()
                                    chip->irq_unmask()
                                  handle_bad_irq()  <-- infinite loop
  /* blocks forever */

Because mvebu_gpio_mask_irqs() runs only after synchronize_rcu(), an assert=
ed
level-triggered GPIO line immediately re-triggers the unmasked bank IRQ.
Since handle_bad_irq() never masks the parent IRQ, CPU1 loops in hardirq
context and never reaches an RCU quiescent state.

On Armada XP and MV78200, mvebu_gpio_level_irq_mask() only writes the curre=
nt
CPU's per-CPU mask register, so free_irq() on CPU0 during gpiochip_remove()
does not clear CPU1's mask register.

Even if the line deasserts and avoids storming, nothing re-masks the parent
bank IRQ after synchronize_rcu(), leaving it unmasked in hardware while
disabled in software.

[Severity: Medium]
Can mvebu_gpio_mask_irqs() race with a concurrent IRQ unmask during unbind
and leave GPIO interrupts enabled in hardware?

In mvebu_gpio_remove_irq_domain(), mvebu_gpio_mask_irqs() writes the mask
registers without holding gc->lock or clearing ct->mask_cache_priv while the
mapped virqs still have the mvebu irq_chip callbacks attached until
irq_domain_remove_generic_chips().

CPU0                              CPU1
mvebu_gpio_remove_irq_domain()
  mvebu_gpio_mask_irqs(mvchip)
                                  enable_irq()
                                    irq_startup()
                                      mvebu_gpio_level_irq_unmask()
                                        <-- re-arms CPU1's mask reg
  irq_domain_remove_generic_chips()

Because irq_shutdown() increments desc->depth to 1 without detaching the
irq_chip, an unaware consumer calling enable_irq() in that window enters
mvebu_gpio_level_irq_unmask() (or mvebu_gpio_edge_irq_unmask()) and rewrites
ct->mask_cache_priv to hardware.

On MV78200 and Armada XP, the mask register helpers select the per-CPU
register using smp_processor_id(), so a mask re-armed on another CPU is nev=
er
cleared before unbind completes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224054311.1173=
518-1-rosenp@gmail.com?part=3D2
