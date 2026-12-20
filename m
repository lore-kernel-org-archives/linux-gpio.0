Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797807479;
	b=YWGtq4IV+7GN1cuUoI8PtKAJxAQj4k6Gu1xDFfgN3zAQegwAunEAgts3qeaIy/AXfIAt
	 qX4Q2Jog1Q55IkVRub4XqZVOSeR7kHMeXN5Pt8u0HceBpcQoLe2Wlko7wYSkm1/LB21u1
	 fx3+fNVET/VT8k2bQ9YvxfNGhFoydvChP7xbr8XhxkFOU/awqIMSzGrGu98lYcPM/jYtE
	 mj/EhDl9pX5KVLPoDC7prGfJofnqUE4qY75hzGRp9V0UBfjwONrD0eZ7frVWI8XCTSs/N
	 4xpjmOolTqG1kpTsm2xoIUegXVvi9VfOjCchVnsBp5w7VTQvzMe0QfHIBqcMVjILtFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797807479;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zAOh/GgiDy5luJAdRzQWj2quo+gDFD93zwg85KmS9ug=;
	b=1Bcz30AP7HlfvPp0nR2lygMZi0mNLLIcofJo8xchs9K0le2P7JbOQm2AGMoTIKiD8f0T
	 zXcNuWot+s0JgqGkORibz/pedsIYCvwSAfYdcWLyz1RWfSGWIEPc0o3rUFHl2ZvksXnjd
	 YWtNIy7das6qb1krNqnQ3GzOrK33yFLIVK6rulkdUkNr/0Da406jAzzk7B1xcKoA/8+e9
	 VYB9GLyf+ROiYBS0nWC08uEyBUPRlKYg/YhAQrj+XAid0e/yZOK6FFDa5j9HE2oeM8bfX
	 N1/z74b2sajpJxcDU61e0ucRTKZ9J/mHzU8UDkTc1pMVbdpMJ6hiDEODDsAT1nOJTBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUhsJzCA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F33606A31A
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUhsJzCA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78D3B1F000D9;
	Sun, 20 Dec 2026 22:57:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797807478;
	bh=zAOh/GgiDy5luJAdRzQWj2quo+gDFD93zwg85KmS9ug=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YUhsJzCAXXPC8uRBaf2tQ4ezWVTA1Qao3fmCGrpgR68oIIr8gY3ARFSC+AFDovogc
	 1iacQwRQQHSHpiNUhjmHdT/8tLm1U0sb4zcuI5lbeD60o9tOkhZixKQF1Yzqd2lx+C
	 oQSSVtaE+Rn+IaVKEu5iMkVzp5ySG369yhebKI1s9jpYLtGFpBy/9qL0D7R2Bva/YU
	 C46QjQFNGpQ36dh+rZoy+NEZ6v+P8LWQRf70TgEejpYst72iflXiBA10y9QdZf7PXu
	 VYMtsJlXmlQzEjt36wGt4GbpxRCsLEVX8b5u49pIMC1kJWEpYgvhSrNhYsXttaLkop
	 rHA5TLYZR8mIg==
Message-ID: <sashiko-outbox-280706@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] gpio: mvebu: dispose of the irq mappings before
 removing the domain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261220223921.262587-3-rosenp@gmail.com>
References: <20261220223921.262587-1-rosenp@gmail.com>
 <20261220223921.262587-3-rosenp@gmail.com>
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
Date: Sun, 20 Dec 2026 22:57:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: mvebu: irq_dispose_mapping() runs before
  gpiochip_remove() on unbind
--

commit cfe44e1799a21c6b9994b635cef5fb9bf261733f
Author: Rosen Penev <rosenp@gmail.com>

gpio: mvebu: dispose of the irq mappings before removing the domain

This commit disposes of all IRQ mappings in mvebu_gpio_remove_irq_domain()
before removing the generic chips and the IRQ domain on driver unbind.

> diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
> index 297f8d79a4f32..ded428d46a5ee 100644
> --- a/drivers/gpio/gpio-mvebu.c
> +++ b/drivers/gpio/gpio-mvebu.c
> @@ -1246,6 +1246,9 @@ static void mvebu_gpio_remove_irq_domain(void *data)
>  							 NULL, NULL);
>  	}
> =20
> +	for (i =3D 0; i < mvchip->chip.ngpio; i++)
> +		irq_dispose_mapping(irq_find_mapping(mvchip->domain, i));
> +
>  	irq_domain_remove_generic_chips(mvchip->domain);
>  	irq_domain_remove(mvchip->domain);
>  }

[Severity: Medium]
Does this dispose of irq_desc entries before gpiochip_remove() has torn
down active line IRQs?

In mvebu_gpio_probe(), mvebu_gpio_remove_irq_domain() is registered after
devm_gpiochip_add_data(), so devres runs it before gpiochip_remove() on
unbind.  With an active /dev/gpiochipN edge-event client,
irq_dispose_mapping() deletes and RCU-frees the irq_desc first.

When gpiochip_remove() then calls free_line_irq(), irq_has_action() sees a
NULL irq_desc and skips free_irq().  That leaks the irqaction and leaves
the threaded IRQ kthread running with dangling pointers to the freed
irq_desc and cdev state.

This regression is fixed later in the series by commit "gpio: mvebu: set
up the irq domain before registering the gpiochip", so ordering that patch
before this one avoids breaking bisect and standalone backports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220223921.2625=
87-1-rosenp@gmail.com?part=3D2
