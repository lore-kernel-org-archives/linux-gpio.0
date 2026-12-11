Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978728;
	b=IVEQ6AbooFk2Odwp9GT+Nz01/7oya2sEWR9RTztkZsnQf8pzMGPYUzPF3lfj3tmuCso9
	 LI0qxCFChVey+dquXGYSup0PhXaRUHlLtZMRhSWsMQleyphRVD+UTKFOBwzVrgarZUNNf
	 XjWtrEnJ9aEQhpjx7nJH62UQoGjUBpgfXY9veIGMtJ4MB5/Iwt3R1ISW/zaHqGeFtlufJ
	 SADqZtj+2dCqzDWzoMjSWOCUOpydAXAAEd6Ba3IX9lCfUMIB99PQMHu5KopdFYox0XO8n
	 j5uaWxKnUckVvKGWW+yIO0IhKV99CtSeEtE0d4T4tcT/lKj1vV7GBrV0We+IPESorKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978728;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XQyksGdml+PBIhfmXpZQwx5y8R4QjTf5Bwz+/O20xaM=;
	b=LXnFAeu9fVmD7LINEADr+UwQaNH6BgFBe+YJc1fdFp0tc+8/eq9dkr/SxlRNHdoXRLVr
	 J1+GJBwuYxedt4hq93WbJfTitUakiXZXQd/Rds46exiSK806P6QV1sUdXagmiLSBhzcDP
	 7p5p3wOw5UDkHtH/rvyce0pls/fJiundhNPOViCAWjZup4U/2r6fkxwXiC19R51JRvfxy
	 JL6IqbrxTkGOVCQXXJBlRNDx77yH55fGJ2yUj5GP7AQM2B1vq6dyvpldj4tqoFy4W6CwT
	 /MvMnDwaighNE9MIWOEvyOo+VrUTak/Azo1JnrjvlGgsmEErSW/uY7PXOdWVCrJHVMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l/W4npza";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 621E6606A68A
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 08:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/W4npza
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3EE51F0092B;
	Fri, 11 Dec 2026 08:45:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978728;
	bh=XQyksGdml+PBIhfmXpZQwx5y8R4QjTf5Bwz+/O20xaM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l/W4npzaAknS0tis+B/KctqyNtxhGt62EvHAzSSRhnpWX7Nbt4/eyV2sdipF8aRwG
	 3zH8f7Mb3sZdQCB+06JsUzqarHtMh8JsTyJmC7y1+8KiKiqbPgzzfS3EQ7Fx89WS5f
	 d1+V9mEX8byjmtpAi14W/MaMbnx5xAREtMcvOcqomx76/bn3Zpe4irPHt8F7Hn6YEj
	 d9sRkGMdC0bz2BQnsdqFD3I9yGmOirisYW6BDFho731MrlhlFPeQjtiuoVVQQZYVKe
	 V2PdVaZN6ub6PL7mAKTfUQTnVOcl84BMfoL/zxnq87Pm/bGN9fpAKaR49jg99ZXqWl
	 RO/xW+qRNS4RA==
Message-ID: <sashiko-outbox-262901@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pinctrl: intel: Mask and clear interrupts before
 requesting the IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Timur Mirzoev" <timurholcim@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261211-pinctrl-intel-mask-before-irq-v1-1-362347f5f59b@gmail.com>
References: <20261211-pinctrl-intel-mask-before-irq-v1-1-362347f5f59b@gmail.com>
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
Date: Fri, 11 Dec 2026 08:45:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pinctrl: intel: redundant girq->init_hw duplicates
  intel_gpio_irq_init()
--

commit 85af5a5ac9f8da79d5198e16a4b4593ee73f3622
Author: Timur Mirzoev <timurholcim@gmail.com>

pinctrl: intel: Mask and clear interrupts before requesting the IRQ

This commit calls intel_gpio_irq_init() in intel_gpio_probe() before
devm_request_irq() so that any GPIO interrupts left enabled and pending by
firmware are masked and cleared before the parent IRQ handler is
registered.

> diff --git a/drivers/pinctrl/intel/pinctrl-intel.c b/drivers/pinctrl/inte=
l/pinctrl-intel.c
> index 51a86975909cf..28aea8722dda5 100644
> --- a/drivers/pinctrl/intel/pinctrl-intel.c
> +++ b/drivers/pinctrl/intel/pinctrl-intel.c
> @@ -1406,6 +1406,14 @@ static int intel_gpio_probe(struct intel_pinctrl *=
pctrl, int irq)
>  	pctrl->chip.add_pin_ranges =3D intel_gpio_add_pin_ranges;
>  	pctrl->irq =3D irq;
> =20
> +	/*
> +	 * Firmware may leave GPIO interrupts enabled and pending, e.g. across
> +	 * a warm reboot. Mask and clear them before requesting the interrupt:
> +	 * the IRQ domain does not exist until the GPIO chip is registered, so
> +	 * the handler cannot dispatch them to the right IRQ yet.
> +	 */
> +	intel_gpio_irq_init(pctrl);

[Severity: Low]
Can girq->init_hw and intel_gpio_irq_init_hw() be removed now?

Keeping girq->init_hw =3D intel_gpio_irq_init_hw runs intel_gpio_irq_init()
a second time during devm_gpiochip_add_data() via
gpiochip_irqchip_init_hw().

Nothing between here and gpiochip_irqchip_init_hw() touches the interrupt
registers or can unmask a GPIO IRQ before the irqchip is added.  Since
girq->init_hw is optional and intel_gpio_irq_init_hw() has no other
callers, dropping both avoids the duplicate pass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-pinctrl-in=
tel-mask-before-irq-v1-1-362347f5f59b@gmail.com?part=3D1
