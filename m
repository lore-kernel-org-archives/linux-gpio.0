Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193861;
	b=bgPYBbjqCG3dJEtnBPsAA9L2L+GTLQAVB/TGvdakrTLin/3uSJS1caq8W7X574ZxOfkh
	 YstT9+zbeUJf5mPy7FYPlTADm7NUAsp0uOqYuqTkHpOCIlQ8ZME8qDTkQxODFKtl/GUUp
	 1tRNygnrcmaMBnxFiyUyHBr7CYLwfwFS0M+8wBWKDe523JZqqL3LP5kIIWHOb/AgosWik
	 BQNvPzeIbEbQYb4gSBE2qNgM6LADzR6rJUAAune5WmjTLVIzFel5bBGJKidtrEez5gVHC
	 gKyA4nLHv44++yCso6KXg4k2273MgmBcpHBebpT9p+g8/MjD1lFgKhSbXYEI78E9mRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193861;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mzuiFQKKMLbptbpcjZjFAAR7KJrbSs8xC4958DsnYII=;
	b=2v4oL4OJm0X1YGfMYnSu6WX/HwmzDy4S+n2TubKzSaWG3/bspUqRTUtivIdk7K8kn0Pi
	 +Qe4xwwaAzB2DhygG2DnOxzDSOcAb2qzt8k/SX/QlhFz96oW3DzeTZiUXXjnNtZqzliQz
	 7zBFupeuCdY4fMT26f1t9hIgrOdfiSGocDQYiW8wI39bKd6QhhGVwPPuUVWr6NnMjtoTn
	 YXwXoBke7ydhQf1Y+ibwZaNqPUW9trPIPjixqrbe/DX9w3YxUH32pA2fUpd/HoNVavMiU
	 xpOqDmGts9Kw5DEl8Gfcp//iiTxfimY5bsXhsBRsC71ovhPSzaYte2ZSTJ088LF3Keg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2nxHXwC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E8C1606A31D
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 20:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2nxHXwC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C9F41F01562;
	Sun, 13 Dec 2026 20:31:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193860;
	bh=mzuiFQKKMLbptbpcjZjFAAR7KJrbSs8xC4958DsnYII=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Q2nxHXwCVXrRlGQjnZhe0yayNcTET79+irkzdEgniattf/RiibbePn2h0dDZAs4ng
	 ydXMnirS5YQ9TivYFeyniaR117JIj7/dD7FcHQGP3fJeo93Qsk/AJ9ZMvm7NqcsCQA
	 VleNU+hTRAKySZT+kd3w0IhZebx8Xw2PxC+cE1RQxRQhGAO6PGc33uUA4hn1IG2srO
	 UtFbWq4r2rgHljFwdIRSBSnWMSJjHnXKvRKEklvZgvzs6wH9P6eJDm2e1qgeaHwg8x
	 oLQRdzBYGGnCgova/DhQFJ2tKp1C2hTI06HHZd9HpTllnOnNYX6QABEKA3sGFxLXXs
	 3eFKC3zUJQtng==
Message-ID: <sashiko-outbox-267218@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gpio: stp-xway: properly mask reserved gpio on ar10 and
 grx390
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aleksander Jan Bajkowski" <olek2@wp.pl>, linux-gpio@vger.kernel.org
In-Reply-To: <20261213202409.1152181-1-olek2@wp.pl>
References: <20261213202409.1152181-1-olek2@wp.pl>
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
Date: Sun, 13 Dec 2026 20:31:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] gpio: stp-xway: wrong phy4 shift in xway_stp_hw_init() masks
  wrong GPIOs
--

commit 5419c702190cde85ff011c66f791f553b1b011aa
Author: Aleksander Jan Bajkowski <olek2@wp.pl>

gpio: stp-xway: properly mask reserved gpio on ar10 and grx390

This commit widens struct xway_stp::reserved from u8 to u32 and removes
the gpio < 8 check in xway_stp_request() so that hardware-driven GPIO
bits above 7 can be masked.

> diff --git a/drivers/gpio/gpio-stp-xway.c b/drivers/gpio/gpio-stp-xway.c
> index 78d6c78d4aab5..942ccfc16e26a 100644
> --- a/drivers/gpio/gpio-stp-xway.c
> +++ b/drivers/gpio/gpio-stp-xway.c
> @@ -88,7 +88,7 @@ struct xway_stp {
>  	u8 phy2;	/* 3 bits can be driven by phy2 */
>  	u8 phy3;	/* 3 bits can be driven by phy3 */
>  	u8 phy4;	/* 3 bits can be driven by phy4 */
> -	u8 reserved;	/* mask out the hw driven bits in gpio_request */
> +	u32 reserved;	/* mask out the hw driven bits in gpio_request */
>  };
> =20
>  /**
> @@ -152,7 +152,7 @@ static int xway_stp_request(struct gpio_chip *gc, uns=
igned gpio)
>  {
>  	struct xway_stp *chip =3D gpiochip_get_data(gc);
> =20
> -	if ((gpio < 8) && (chip->reserved & BIT(gpio))) {
> +	if (chip->reserved & BIT(gpio)) {
>  		dev_err(gc->parent, "GPIO %d is driven by hardware\n", gpio);
>  		return -ENODEV;
>  	}

[Severity: High]
Does xway_stp_hw_init() also need to shift chip->phy4 by 17 instead of 11?

drivers/gpio/gpio-stp-xway.c:xway_stp_hw_init() {
	...
	chip->reserved =3D (chip->phy4 << 11) | (chip->phy3 << 8) | (chip->phy2 <<=
 5)
		| (chip->phy1 << 2) | chip->dsl;
	...
}

Previously chip->reserved was u8 and xway_stp_request() checked gpio < 8,
so the shifted phy4 bits were truncated.  With this change, a lantiq,grx390
board setting lantiq,phy4 will reject requests for GPIOs 11-13 with -ENODEV
while leaving the PHY4 GPIOs 17-19 unmasked.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213202409.1152=
181-1-olek2@wp.pl?part=3D1
