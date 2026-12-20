Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797807084;
	b=2jo2jGut4UFry6lfTHfdetMztQHY3s207H4Dy0B+q1B4RkcNxEpYyQLzHIo+WpQiRe7b
	 /f6hMuJh/vO7DuMGKeidwmNSuMTaMsLSOetX3xxU8s4P0sPreCw5SaMtO5eVoF9DjV2An
	 YC9KVpDPwDTCQYxgIfNIsRH7uW6k8eu9zhJ7psNKmLvFyaIjU2zsWYZFIeyQO+YI94bwk
	 tAaXVL35pxckEPvQolk8lzYY5JFexvZ+4eJra+LsvAVuVpNhgKhPdnPLweJY6oMenInwr
	 68zwb3h2vCohP/Xg+f7iiY1xHDQ14hBgdQbOjF76dn05K3xGxKCGBrGvunkmmapx8qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797807084;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UReulvqtG43m9keEZX+kktzViOD8OaeDOXCiA9yxrtk=;
	b=cs1PWS9VnJJ4kCvZ9CCohJI6a1jkCKRa085Kv0hGryhTXS4McaHabii4DAk50rwfOm/Y
	 blvR2jriHz7/mJb3/luGGcK4vfxhYJA83nz0Uh+CH9GRC0hBTyRmEKLwe7jnYNBTlmVAb
	 5wf9ibdQh6oFRwNwkeI8mRqcB45QiGG1qWHUK16xPxceR2TisgYpqqgxnOrY5piJKok7B
	 LSPtg1X5GdAPsj25owB7Gzwr/V3gGQ5n94w3YxSgaE0KBO5bsPQ3lbZYGJjPybsZLLonh
	 OAph/WPB9CIHhIhbq8dxIm5EFHe7EAzLs54lzbguAqBxPbbcc7KgyDEwmW3TaHDSwQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KuI5OBxa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A703606A31A
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KuI5OBxa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D6B91F000DB;
	Sun, 20 Dec 2026 22:51:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797807084;
	bh=UReulvqtG43m9keEZX+kktzViOD8OaeDOXCiA9yxrtk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KuI5OBxavQKGLoKunsyQwkGcqczp2BfBym4/TohyFLC+061VIUSMQld/oan2LFzjh
	 LiQGUe8Mr8Qb0KlxYTd1REAuc8YJKAfblCIpsbrNbVNihMYyJz5w6qDxDXXaWblShV
	 ZuHxyYPNAveaYmwEsM8WtZCySEAs9caWF/e6QsLNEE44ERxp1gxMhvrLariH3wLqOh
	 Z7oYfY34Zfx72d+A5UTuILRK33kzwcSaW7tRqDXBS/Q92ZcxdEOW5cyebTpAsaIJEf
	 Dx4b0w9Iie/p6B29vcZvCcDd4bkRnTo4UbAh5mU5dOzfjy1UYZdOq+M7UhgLnIfE/X
	 H2cgNY/vSl9mw==
Message-ID: <sashiko-outbox-280703@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] gpio: mvebu: remove the chained bank handlers on
 unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261220223921.262587-2-rosenp@gmail.com>
References: <20261220223921.262587-1-rosenp@gmail.com>
 <20261220223921.262587-2-rosenp@gmail.com>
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
Date: Sun, 20 Dec 2026 22:51:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpio: mvebu: missing IRQ sync in
  mvebu_gpio_remove_irq_domain()
- [Medium] gpio: mvebu: NULL mvchip return in mvebu_gpio_irq_handler()
  skips GIC EOI
--

commit a91ba5e34c07de0d0f58eaf1b91efc9892bb001c
Author: Rosen Penev <rosenp@gmail.com>

gpio: mvebu: remove the chained bank handlers on unbind

This commit updates mvebu_gpio_remove_irq_domain() to take the
mvebu_gpio_chip and clear the chained interrupt handlers for each bank
interrupt before removing the generic IRQ chips and IRQ domain.

> diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
> index cda84338e1eea..297f8d79a4f32 100644
> --- a/drivers/gpio/gpio-mvebu.c
> +++ b/drivers/gpio/gpio-mvebu.c
> @@ -1237,10 +1237,17 @@ static int mvebu_gpio_probe_syscon(struct platfor=
m_device *pdev,
> =20
>  static void mvebu_gpio_remove_irq_domain(void *data)
>  {
> -	struct irq_domain *domain =3D data;
> +	struct mvebu_gpio_chip *mvchip =3D data;
> +	int i;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(mvchip->bank_irq); i++) {
> +		if (mvchip->bank_irq[i])
> +			irq_set_chained_handler_and_data(mvchip->bank_irq[i],
> +							 NULL, NULL);
> +	}

[Severity: Medium]
Can clearing handler_data to NULL here cause mvebu_gpio_irq_handler() to
return without calling chip->irq_eoi() on GICv2-backed SoCs?

irq_set_chained_handler_and_data() clears handler_data before
__irq_do_set_handler() masks the parent IRQ and replaces desc->handle_irq.
If a bank interrupt fires on another CPU in that window,
mvebu_gpio_irq_handler() sees mvchip =3D=3D NULL and returns early:

CPU0                                 CPU1
irq_set_chained_handler_and_data()
  handler_data =3D NULL
                                     gic_handle_irq()
                                       mvebu_gpio_irq_handler()
                                         if (mvchip =3D=3D NULL)
                                           return;  <-- skips irq_eoi()
  __irq_do_set_handler(..., NULL)

On GICv2 platforms such as Armada 38x or Armada 8K, skipping
chained_irq_exit() omits chip->irq_eoi().  That wedges the CPU interface
priority in EOImode=3D0 or leaves the bank SPI permanently active in
EOImode=3D1.

Running chained_irq_enter() and chained_irq_exit() before returning on
mvchip =3D=3D NULL would avoid dropping the EOI.

> =20
> -	irq_domain_remove_generic_chips(domain);
> -	irq_domain_remove(domain);
> +	irq_domain_remove_generic_chips(mvchip->domain);
> +	irq_domain_remove(mvchip->domain);
>  }

[Severity: Medium]
Does this teardown race with an in-flight mvebu_gpio_irq_handler() on
another CPU and cause a use-after-free on mvchip and mvchip->domain?

irq_set_chained_handler_and_data() only holds desc->lock and does not wait
for a chained handler already running in hardirq context.  The generic
chips, IRQ domain, mvchip->regs, and mvchip are then freed while CPU1 is
still dereferencing them:

CPU0                                 CPU1
                                     mvebu_gpio_irq_handler()
                                       mvchip =3D irq_desc_get_handler_data=
()
mvebu_gpio_remove_irq_domain()
  irq_set_chained_handler_and_data()
  irq_domain_remove_generic_chips()
  irq_domain_remove()
devres_release_all()
  kfree(mvchip)
                                       regmap_read(mvchip->regs, ...)
                                         <-- use-after-free

On non-FastEOI controllers such as Armada XP MPIC, the in-flight handler
also ends with chained_irq_exit() -> chip->irq_unmask() after the parent
IRQ was masked, re-unmasking the detached bank IRQ into handle_bad_irq().

Masking the GPIO interrupt registers and waiting for in-flight hardirqs
(such as via synchronize_rcu(), since mpic_irq_chip has no
irq_get_irqchip_state for synchronize_irq()) before freeing the domain
would prevent both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220223921.2625=
87-1-rosenp@gmail.com?part=3D1
