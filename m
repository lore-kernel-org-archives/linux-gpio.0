Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655654;
	b=vm46BCY3Yv+dWJQe/kNEBBx5GoeM+0FQKdZ5c8muPdvuBJqhLeAlCmmp4MmM4X7CdzVy
	 Q7mpuYmcMYSvFQuYHnp3ZC12XnfQGUPAsUR1wVmSzRHU4gWQR71IIlhlrkNHI5/zh/6s7
	 Pn3nrRXt7jYUc4U6/Ka/myUPVmht3mIzpd5ybmU8XVml9soN12pxFzZqbUWYwyplQpA3U
	 mFN+av34qOkZuV1tJR7LV2VJfitwjTJIB/qqprav33DB5bG5S44m761llT0TZEVQjbcJX
	 3h77TImLV4l8RXN26/86asp8hyBkkWbhG/LeSguCs4q+aas0y7WMKHBHlQaCYTebZVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655654;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0ihrA5ed7Q/+m8O4SagWAI1NAmO8cnfTZEP5jcYR7xg=;
	b=hAH9FQgC/7YLQCvsIKB5Ei/Vi/tHWQRIpjSGX3z2wmfhLlHOUvez18+IExtrM7mxZwUl
	 UXk7XVfl1pkaxjvPIQpW8Zb49qf1xZdLyLmudfQIUAwZsrSEHjiIkNARSYvH95FlIv+W7
	 FNKe2sNDwGLBCpB+8Pt8CEW83KMh5Uy48zqMb/W4Iygkge/FZWX1E8n9vMCrKLo23mBND
	 kXBp49yC8jmIGoyTdWWBofQ02h9VhjKaS+/MXbipyOJGyKPt0Sm88bVSH/DIz6gEf4fwu
	 ltr0+rlkkOeZgnz1PZDSvggk/dK7xGoITqnUJ8uXD457N6cSkWHMAFULd4lvprZLUcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V5yYPYUg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 162E3606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 30 Dec 2026 18:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V5yYPYUg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 931921F00935;
	Wed, 30 Dec 2026 18:34:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655653;
	bh=0ihrA5ed7Q/+m8O4SagWAI1NAmO8cnfTZEP5jcYR7xg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V5yYPYUgddAb8NU5/6YZmB3ZVMYBytPqGCEwA8cJpRoYLZAz6Rj4/Lh90fmyNNHA/
	 2y4Ytvb536YcpZuQhkQ61uYfCUbisdvAnn9J8apQja7bT1vpqjALutcTOhf4u60fB9
	 YrrFeiHOEK8Kxt0LK7AsO+Y+26N+ayVz3IycSpbi/rJoS/bWaX+gJZLNUJ1SKZqoFO
	 8dDjNQOC7t/FdN2gM1vZ6DrygACKeThxbYTLxU//6pEuvcaARQJ2DDcxPbHVvVhG9g
	 V1m7wcdqLpPxNO78FGBTCXcv7Q/kaAvgIXXoAP434AdGgeELXKF+mY5xxqRat19epx
	 E/NY7htnQBGbg==
Message-ID: <sashiko-outbox-293191@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/7] regulator: bd71815: Fix double put of the LDO4
 enable GPIO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bongjin Jeong" <raum.jeong@ucgroup.io>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261230181612.669-8-raum.jeong@ucgroup.io>
References: <20261230181612.669-1-raum.jeong@ucgroup.io>
 <20261230181612.669-8-raum.jeong@ucgroup.io>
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
Date: Wed, 30 Dec 2026 18:34:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] regulator: bd7181x_probe() fails to build due to undefined
  __free(gpiod_put)
- [Medium] regulator: bd7181x_probe() breaks shared GPIO lookup with
  NULL consumer
--

commit 5a49d7472fa11742faafcd12974f9c07f4f1b81f
Author: Bongjin Jeong <raum.jeong@ucgroup.io>

regulator: bd71815: Fix double put of the LDO4 enable GPIO

This commit switches bd7181x_probe() from devm_fwnode_gpiod_get_optional()
to a non-devm fwnode_gpiod_get_index() lookup with __free(gpiod_put) and
no_free_ptr() so the regulator core owns the LDO4 enable GPIO without a
second devres put.

> diff --git a/drivers/regulator/bd71815-regulator.c b/drivers/regulator/bd=
71815-regulator.c
> index 4c2b20d1b2846..24f10123c2d18 100644
> --- a/drivers/regulator/bd71815-regulator.c
> +++ b/drivers/regulator/bd71815-regulator.c

[ ... ]

> @@ -571,12 +571,19 @@ static int bd7181x_probe(struct platform_device *pd=
ev)
>  		return -ENODEV;
>  	}
> =20
> -	ldo4_en =3D devm_fwnode_gpiod_get_optional(&pdev->dev,
> -						 dev_fwnode(pdev->dev.parent),
> -						 "rohm,vsel", GPIOD_ASIS,
> -						 "ldo4-en");
> -	if (IS_ERR(ldo4_en))
> -		return PTR_ERR(ldo4_en);
> +	/*
> +	 * Not devm: the regulator core takes over the descriptor when LDO4
> +	 * is registered. Until then it is put when probe returns.
> +	 */
> +	struct gpio_desc *ldo4_en __free(gpiod_put) =3D
> +		fwnode_gpiod_get_index(dev_fwnode(pdev->dev.parent),
> +				       "rohm,vsel", 0, GPIOD_ASIS, "ldo4-en");
> +	if (IS_ERR(ldo4_en)) {
> +		if (PTR_ERR(ldo4_en) !=3D -ENOENT)
> +			return PTR_ERR(ldo4_en);
> +		/* The GPIO is optional. */
> +		ldo4_en =3D NULL;
> +	}

[Severity: High]
Does __free(gpiod_put) compile?  __free() expands to __free_gpiod_put, but
there is no DEFINE_FREE(gpiod_put, ...) in include/linux/gpio/consumer.h or
elsewhere in the tree, so building drivers/regulator/bd71815-regulator.c
fails unconditionally.

Also, returning PTR_ERR(ldo4_en) leaves an ERR_PTR in ldo4_en on exit, so
any DEFINE_FREE(gpiod_put, ...) helper would need to guard with
!IS_ERR_OR_NULL(_T) to avoid passing an ERR_PTR to gpiod_put().

[Severity: Medium]
Can switching to fwnode_gpiod_get_index() break probing when rohm,vsel-gpios
is shared?

Previously devm_fwnode_gpiod_get_optional() passed &pdev->dev as the consum=
er
to gpiod_find_and_request(), whereas fwnode_gpiod_get_index() passes NULL.
With CONFIG_GPIO_SHARED enabled, gpiod_find_and_request() calls
gpio_shared_add_proxy_lookup(), which returns -EOPNOTSUPP for a NULL consum=
er.

Using gpiod_get_optional(pdev->dev.parent, "rohm,vsel", GPIOD_ASIS) avoids
devm ownership while keeping a non-NULL consumer device and dropping the
open-coded -ENOENT check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230181612.669-=
1-raum.jeong@ucgroup.io?part=3D7
