Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895446;
	b=xhaQ4skLRgNb9+vdM/wokNmLEsLsC4G5aA7KQ49qC7ttaDSZ+23kdM3GZUDkxKshn+0E
	 pRQpVCxAdtCIqZXp6u/V3EKoLYZtkWbykHyyxOiUfEnoT8t7mrNACNryfYraddxURNBgp
	 4jLEdTrDCB3SRu9yV1st9/BVFX6jtmcKnebcvLktjmOL39vosEbAyKbttrbBi5SnzTu6D
	 uYSV5jJXTkKNUkp8VIJc8XeDphRemXGAG4DpbqTu8RdgvfDMreahHKuX+qMEw1cj4Vffa
	 gJD1iJTZ85UmXqNUqkxX2dBV7bfZCjMr0u3tlfu6TCUxzNN9KQAKiVSGGThymwVIsjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895446;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cLyTQNWdqvKc9EX6iqjOODrVHQvF6BET2BfNo+jXTfw=;
	b=LfSH56HoEqAQXV6HlskNlgau6AJv5dfaRLhjF7nR5tOoIYpccrOKd8KXZR0W0sesgAmV
	 GAglTWpRmiXvzLRqivU3USgauc9qU0of8fl8jO3Qt+TbKrAKhOyvbDzJSwPqQ5hsmYM75
	 jRB0p/Bdn/Qx20uBvjD29UpNJMv6666dV7OAqIjZDQ+iVpc1H3NOh6itMu0K03qBVITnn
	 MTD/9FRWnZCUl2dLifi2VVWQ1SIyB23fu85MgOQrmTwXmgoe2EbCW/jGrk5cZ5h0FRpCb
	 bdoaNZlvsoFPP0ePA5Nro22iwLI0oGbWh1FuR1xjMQewLTVOeB0E19gQrenjh9Snhyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUra0wCV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 946BD606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 09:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUra0wCV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D59B1F00A04;
	Thu, 10 Dec 2026 09:37:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895446;
	bh=cLyTQNWdqvKc9EX6iqjOODrVHQvF6BET2BfNo+jXTfw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=kUra0wCVjyEfe19rnuE3Q6GoMBMyOve2LW7ab61ZNJiU+fe/UFyon6gw24mTTATCo
	 Cj92XK/Y7BH/h8pGI8m5s8S5+b02Yl3cI4z6u0Oc1JCOfs38B9qJEXnAYjf+iDiDET
	 h4j8YzQeSdy/t18YTMuU3FKPrWhaYJ4SdDxouMLOa6O64iqe1+FGM6ew826u8kKBB7
	 MNZ0qobhtR3qWs/SDn6zuWv4A1ilMIq6+Yl99SHw5R50BVvLTNy4La7eqWLTzBI2NT
	 LBlANIzFNcWPmqVK7JmJvsNomqQGgN/C8A+wKvQj1j01bQ4pZW1y6OSasev81RJuir
	 +xViXOZBMad/g==
Message-ID: <sashiko-outbox-260693@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/4] gpio: shared: Replace open coded
 fwnode_is_gpiochip()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>, linux-gpio@vger.kernel.org
In-Reply-To: <20261210093024.842770-3-andriy.shevchenko@linux.intel.com>
References: <20261210093024.842770-1-andriy.shevchenko@linux.intel.com>
 <20261210093024.842770-3-andriy.shevchenko@linux.intel.com>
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
Date: Thu, 10 Dec 2026 09:37:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpio: split __free(fwnode_handle) declaration in
  gpio_shared_of_traverse()
--

commit c2a0564aef2862d5fa527414b9252382d03217b3
Author: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

gpio: shared: Replace open coded fwnode_is_gpiochip()

This commit replaces the open-coded gpio-controller property check in
gpio_shared_of_traverse() with fwnode_is_gpiochip(), switching the
loop-scoped cleanup variable from struct device_node to struct fwnode_handl=
e.

> diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
> index 7625f0ba16834..2d61cf21ab52f 100644
> --- a/drivers/gpio/gpiolib-shared.c
> +++ b/drivers/gpio/gpiolib-shared.c

[ ... ]

> @@ -187,7 +186,7 @@ static int gpio_shared_of_traverse(struct device_node=
 *curr)
>  			continue;
> =20
>  		for (i =3D 0; i < count; i++) {
> -			struct device_node *np __free(device_node) =3D NULL;
> +			struct fwnode_handle __free(fwnode_handle) *fwnode =3D NULL;
>  			char *con_id __free(kfree) =3D NULL;
>  			struct fwnode_handle *curr_fwnode;
> =20
> @@ -197,9 +196,8 @@ static int gpio_shared_of_traverse(struct device_node=
 *curr)
>  			if (ret)
>  				continue;
> =20
> -			np =3D args.np;
> -
> -			if (!of_property_present(np, "gpio-controller"))
> +			fwnode =3D of_fwnode_handle(args.np);
> +			if (!fwnode_is_gpiochip(fwnode))
>  				continue;
> =20
>  			/*

[Severity: Low]
Can fwnode be defined and initialized in a single statement after the
of_parse_phandle_with_args() error check?

include/linux/cleanup.h recommends defining and initializing __free()
variables at the point of acquisition rather than declaring them as NULL at
the top of a block.  Moving the definition to the assignment keeps the same
scope and avoids a no-op cleanup when of_parse_phandle_with_args() fails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210093024.8427=
70-1-andriy.shevchenko@linux.intel.com?part=3D2
