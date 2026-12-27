Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412774;
	b=v+vOE5Zpkr24Uj8wkyQdjJTKRAMDFoLv8B+ThmjWupOeWKtM/t7cb8zaUtCbGMixuegD
	 f71uTQhqwT6S0BBn8VpAWKnahxmbvfpMbg3ge9hxzjOOVhOuIBBOQ3pgKWWH2qdOZXhIH
	 53ygD8oMXRJDHJOf+ryLnbXkKCkBnJJsAQvslom36nXs2BGaupHT0+nXNv9naYqdhOY2d
	 nvVNWMIanelZ0Wl5r2kQOeStGYPRWd2VcxopwG+YPFALy6RlGKUo868Rg2L4KB37g3thu
	 W/fATHNb137RKNgc9KlUINeVgLdMzPNzY9r6LS6KXPW4GR9o5npNRAmc/91C9SCinQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412774;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m9yN++BlxCDeVqqt2oZCdCiT0m2p7qkAc+r35j4CIQo=;
	b=SGOCxbt7aziRa/G0wpeo1SuKEVSDfpAryCwSBgXXE+D5rU9Q2K+JpLJE3bi391EdPfLB
	 LkWAciYXBIj4kAxIweWoFHaax1nlaNMLu8blFjcRvxHWViebIb41HWkTYkGUWDNoWJf45
	 OIhKgUiZyEbj4EEtjx4DsidCHuHghljXJVdwreZ4WzhhLOHMs63Xd1UOmjm5q96ey/mGM
	 3mejGP69cvZH6IEyXsMHi3aFNfb+y40/cmvccwKBU8ZmEv23QjdVN0f+z8OaqtOdajNi2
	 GAIVsUzoTCsic5E9a4kbW9c1JaYId+MfkmsKZYY5nGq7UWGvkFD4QO2s/526Cdr0N2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kT9Hb+ph;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A2B606A31F
	for <linux-gpio@vger.kernel.org>; Sun, 27 Dec 2026 23:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kT9Hb+ph
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 311C01F000D9;
	Sun, 27 Dec 2026 23:06:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798412774;
	bh=m9yN++BlxCDeVqqt2oZCdCiT0m2p7qkAc+r35j4CIQo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kT9Hb+phV4C2gEUYR4jyON43Yw70g+VP/SzQ3N0KlIjFkHW1P+J/BGrZHO3BoQD69
	 Tm+NsFC80l4waWQl8acKtvUPNSlEQoMfLQdl/ITa/i0ztDM7ZGD2miwyYC5BCZf43a
	 d86c/qASt2VMVmgLpFn9GMb7eVOZknEoKPcdtskttAMBTpgl1Tth7WCVMdibCgWcRB
	 4eCnWx6ZCqyRm+7qMBnSGpAwAHKFn9TvD5A59d+iVf7CxA9vdHqtubp5R2D37ZYQVN
	 xWdhUX/oMzd/ddOferZztTo1WV3v2DNnClkSTQDpfxPF5plPrYtyfcy9H1711OfpwE
	 0GHQTg9Agt9yQ==
Message-ID: <sashiko-outbox-289852@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/4] gpio: mvebu: remove the chained bank handlers on
 unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261227225329.55358-3-rosenp@gmail.com>
References: <20261227225329.55358-1-rosenp@gmail.com>
 <20261227225329.55358-3-rosenp@gmail.com>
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
Date: Sun, 27 Dec 2026 23:06:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpio: mvebu: pending bank IRQ can unmask parent IRQ after
  handler removal
- [Low] gpio: mvebu: missing linux/rcupdate.h include for
  synchronize_rcu()
--

commit dc362674b4451e7c8c7dd48d225c18b30edb6f85
Author: Rosen Penev <rosenp@gmail.com>

gpio: mvebu: remove the chained bank handlers on unbind

This commit masks and clears all GPIO interrupts in
mvebu_gpio_remove_irq_domain() and removes the chained bank interrupt
handlers and handler data before tearing down the IRQ domain.

> diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
> index 93ede44b16d3b..f84889d24f5fd 100644
> --- a/drivers/gpio/gpio-mvebu.c
> +++ b/drivers/gpio/gpio-mvebu.c

[ ... ]

> @@ -1241,14 +1250,103 @@ static int mvebu_gpio_probe_syscon(struct platfo=
rm_device *pdev,

[ ... ]

> +	/*
> +	 * Wait for the chained handlers still running on other CPUs before
> +	 * removing them, as chained_irq_exit() may unmask the bank interrupt.
> +	 * synchronize_irq() cannot be used, as chained handlers do not mark
> +	 * the interrupt in progress, but they run with interrupts disabled.
> +	 */
> +	synchronize_rcu();

[Severity: Low]
Should drivers/gpio/gpio-mvebu.c include linux/rcupdate.h directly for
synchronize_rcu()?  Right now it compiles only through transitive
header inclusion.

> +
> +	for (i =3D 0; i < ARRAY_SIZE(mvchip->bank_irq); i++) {
> +		if (mvchip->bank_irq[i])
> +			irq_set_chained_handler(mvchip->bank_irq[i], NULL);
> +	}
> +
> +	/*
> +	 * A bank interrupt that was already pending may have entered the
> +	 * handler just before it was removed. Keep the handler data until it
> +	 * is done, as it needs mvchip to complete the interrupt.
> +	 */
> +	synchronize_rcu();
> +
> +	for (i =3D 0; i < ARRAY_SIZE(mvchip->bank_irq); i++) {
> +		if (mvchip->bank_irq[i])
> +			irq_set_handler_data(mvchip->bank_irq[i], NULL);
> +	}

[Severity: Medium]
Can a pending bank interrupt that enters mvebu_gpio_irq_handler() right
before irq_set_chained_handler(..., NULL) still leave the parent IRQ
unmasked?

CPU0                                 CPU1
mvebu_gpio_remove_irq_domain()
  synchronize_rcu()
                                     mvebu_gpio_irq_handler()
  irq_set_chained_handler(..., NULL)
    __irq_do_set_handler()
      mask_ack_irq(desc)
      irq_chip_pm_put(...)
      desc->handle_irq =3D handle_bad_irq
                                       chained_irq_exit()
                                         chip->irq_unmask()  <-- unmasked
  synchronize_rcu()

On Marvell parent irqchips without irq_eoi (Armada 370/XP MPIC, Orion
INTC, and ICU-SEI), chained_irq_exit() calls chip->irq_unmask() directly
without checking desc state.  Because nothing re-masks the parent IRQ
after the second synchronize_rcu(), it is left unmasked in hardware
while genirq marks it masked and disabled with handle_bad_irq()
installed, and after irq_chip_pm_put() has already dropped the parent
irqchip's PM reference.  If the bank line stays asserted or re-fires,
handle_bad_irq() will not mask it and can trigger an interrupt storm.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227225329.5535=
8-1-rosenp@gmail.com?part=3D2
