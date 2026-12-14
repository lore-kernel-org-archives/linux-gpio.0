Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248988;
	b=JjQ0JJl0cC83zazFwg4lFd5lGjyIs4tsHGhs0P6yaIjW1MBQ5+9FxpYRgD2qhY/FYFLu
	 JutJaYCbDT1O/TFRPtMYW0CRwiAhxBBKXzGSQzz/a5KZBh7ZwjmEVaYWftKcyyVaMWL9y
	 oBIEoRx2pscOMWHeAMmG05THVS/jQtqUD/VLOF9YsdaIBKw1oL3yV3R4ffpJ6+DAXHBXA
	 1nr7geqJuas1we+rzOymZpSbvUWryXacAvvwa8p1BdJLGtQCINH/ainxQKbdw0uNPWakc
	 JtjX8YmZsmrJhCWHnedpFO8yzSQLmsKw8v38MjGHEAxVyiq9NnSM5P8DKiElM24aFaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248988;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rJ+glC7WTRH/t9b0ozYhI4sBkn1U0UPlNTbp6fqgVnE=;
	b=IwUTI1QXGwfqckvgKazbhdNpSaIvFjfpILo8i0JQo1FPb4Q2l5jGHps56TYYfaFdL2yU
	 JhJhjWIOpof+x/++D9GkdwH4LtePUbjr6ANLeGqIAkgQDUYq4/Yml8uOnpXuUN+K/sfmE
	 +Pi+JNKynFF60XkZy2RZVF7tpvyaIzeOFCcY5lK+/rrkvTUyLKr18BYvFMeiKszsIzd0d
	 jJOT3Yq8p+sw9vl7bviMtj/0d8aXa8j1d6/NkU/OkL9oTGQifh33/7RlhRdxWU0eKPRb2
	 j/ikGG6JulXAq4iqIFdtevPPCnB+FPnixgbpQkRBn25qvZM9Wu2c5jLpg5ls7PNCR1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljxb4THG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A63C606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 11:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljxb4THG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF4BA1F00936;
	Mon, 14 Dec 2026 11:49:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248988;
	bh=rJ+glC7WTRH/t9b0ozYhI4sBkn1U0UPlNTbp6fqgVnE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ljxb4THGzl/t4vg1OVrXtM3y5U6R7/0qVqP5Ofnpk3c9FneugvEKOfnFJX6IKd1//
	 nGBhCfpPRc/XyiOy58KQclEghS/zx3kO+EziUb/2rsMgFUt+bxl8BLYa27Up5V+8Lc
	 sX0ayE6hCJcn0P01QByVdKCeFvlfkE0NW0/THlgY8Iixri8LEOD1O9pNdfrV8W3kSF
	 liI/rG2JHd8QrPf3wN5/ORbc8rNUpcAVDpFH4Pp62ETh+JC9OknBm2Qps5PxYp9F8G
	 Lww/z179yngJel0YbRiogDgDC2GfpOy2GBtgV86yASHkBTJy0zJzql1arCBAza0QJN
	 mITdh0LwDfn/g==
Message-ID: <sashiko-outbox-268485@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gpio: octeon: Expose lines 20-23 on CN30XX, CN31XX and
 CN50XX
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imre Kaloz" <kaloz@kernel.org>, linux-gpio@vger.kernel.org
In-Reply-To: <20261214114051.3127-1-kaloz@kernel.org>
References: <20261214114051.3127-1-kaloz@kernel.org>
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
Date: Mon, 14 Dec 2026 11:49:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpio: octeon: bit_cfg_reg() accesses MMIO past 0x100-byte DT
  resource
--

commit fcae4af853364f429e69f6c64081465ffefe951b
Author: Imre Kaloz <kaloz@kernel.org>

gpio: octeon: Expose lines 20-23 on CN30XX, CN31XX and CN50XX

This commit increases chip->ngpio from 20 to 24 in octeon_gpio_probe() on
CN30XX, CN31XX, and CN50XX SoCs.

> diff --git a/drivers/gpio/gpio-octeon.c b/drivers/gpio/gpio-octeon.c
> index bfa1eaee5836f..f8fede47d943a 100644
> --- a/drivers/gpio/gpio-octeon.c
> +++ b/drivers/gpio/gpio-octeon.c
> @@ -104,7 +104,11 @@ static int octeon_gpio_probe(struct platform_device =
*pdev)
>  	chip->owner =3D THIS_MODULE;
>  	chip->base =3D -1;
>  	chip->can_sleep =3D false;
> -	chip->ngpio =3D 20;
> +	if (OCTEON_IS_MODEL(OCTEON_CN30XX) || OCTEON_IS_MODEL(OCTEON_CN31XX) ||
> +	    OCTEON_IS_MODEL(OCTEON_CN50XX))
> +		chip->ngpio =3D 24;
> +	else
> +		chip->ngpio =3D 20;

[Severity: Low]
Does exposing lines 20-23 access MMIO past the 0x100-byte DT resource
mapped in octeon_gpio_probe()?

In arch/mips/boot/dts/cavium-octeon/octeon_3xxx.dtsi, the
cavium,octeon-3860-gpio node declares reg =3D <0x10700 0x00000800 0x0 0x100=
>,
and octeon_gpio_probe() maps that window via
devm_platform_ioremap_resource() without checking resource_size().

Configuring direction on lines 20-23 calls bit_cfg_reg(), which returns
offsets 0x120-0x138 and extends the unreserved writes past 0x100 (already
present for lines 16-19).  MIPS64 ioremap returns a direct XKPHYS address
so this does not fault today, but the range is never declared or reserved.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214114051.3127=
-1-kaloz@kernel.org?part=3D1
