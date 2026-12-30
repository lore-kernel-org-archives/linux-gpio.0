Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645567;
	b=D42zTz4PqAcTu5jTeepWqd/B9jva7cyzb2GIqPfGkd8ma3VczJhBhXnY2uJXYAFMUT/U
	 UVFkOqezPNWyjeqQizXcH9CKjMbIKWZQMuzu3ibZJBQXuS1Fa+8jjss5jxoOE6kvXKLVC
	 Wbt4quBHu2y1+1/BdyhuUekTicbErQyost6cGf41wpN1ssh58b4KKJmb5TxT+eB2HYxod
	 GfJBlVPfOklveWHwmxJ5QFDJGA7DZvrVnOj1lzaJ408HOA4iomgf7jry9SVFiJqTYkRN5
	 2r8QW4DnQj9xfyedKp+iPYhBaIeds8WvKn9LlAKwJcYg2DnfH5F7KhU4weoo/JQceRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645567;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r9Oy8i7vvgYEIHFtav391kLwz2nYeijXOgfjPTjyRW0=;
	b=c2h/Vz6VHpcG9F9I7oHa+06JAIJ369mbWKvcom9cchoNRUdiPYVww1rwdIGGhvfZw8Sf
	 UrgfCLYBpAUl6iab7TqxrkGjSLLB7tUoxfFihiHnx6MX1bbXFyxOFYZNolKutl8kFVBCF
	 +r3OM7mPvBtOoa4JFT7aNVYCDPhHhUaQqJmPr8AHReyMfIwEjBgi8kjTAtb40LaukA5JK
	 yh9A36Q1QSmMsRvmfIJJUPV/0Dkj8N5rO9VHeHGFSFyjG4z1my2eeR2dkk86KgfjkC1AL
	 IueEmqa/NNBN7Y+LG6LeoFzLmtrbCDzzpOQ7VZGsEjh1+HOeK2ldPS5UpwBKj5ZNpQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AwGIq66l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1962D606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 30 Dec 2026 15:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AwGIq66l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A284D1F000D9;
	Wed, 30 Dec 2026 15:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645566;
	bh=r9Oy8i7vvgYEIHFtav391kLwz2nYeijXOgfjPTjyRW0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AwGIq66lUsmQV6UQfZjail5Apz3CqZn6pP12ZFhe7N+dhLTl9kerkCIJPml+d9Bam
	 4mJlJtSi/mc4tEIhyZ8rM+ngCYV+f9F2XVy4GZaTieTFAHEeouoS9jHwZu8QhAohKZ
	 GKLdIv+V6cifUDbUpALvdq3PeKQVCUH26x8o1YUAVYNWlLWc6iXGn34ElQkBTcDNdJ
	 C+BIMSvSFD7hIwyODWwI+s6+ArXwIEcHPCp65SzBjVJ1IrB0adapGT+TsvG/8ahB1t
	 Ci5VUzmLSkePi5fJwNBm2YcyeDj73n+kghbKnDWHx+MyKfvykVQURlLA7tutRe0Oxc
	 NZz5cpOicjV9Q==
Message-ID: <sashiko-outbox-293003@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] regulator: tps65185: Fix double put of the
 vcom-ctrl GPIO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bongjin Jeong" <raum.jeong@ucgroup.io>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261230153818.1779-5-raum.jeong@ucgroup.io>
References: <20261230153818.1779-1-raum.jeong@ucgroup.io>
 <20261230153818.1779-5-raum.jeong@ucgroup.io>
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
Date: Wed, 30 Dec 2026 15:46:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] regulator: tps65185: new caller of deprecated
  devm_gpiod_unhinge()
--

commit ce181c064f88a7c234f17638c2db48c9def76ea4
Author: Bongjin Jeong <raum.jeong@ucgroup.io>

regulator: tps65185: Fix double put of the vcom-ctrl GPIO

This commit calls devm_gpiod_unhinge() on data->vcom_ctrl_gpio before passi=
ng
it via config.ena_gpiod to devm_regulator_register() so devres does not put
the GPIO descriptor a second time on unbind.

> diff --git a/drivers/regulator/tps65185.c b/drivers/regulator/tps65185.c
> index 33728e764eb55..af0bfe8a841c3 100644
> --- a/drivers/regulator/tps65185.c
> +++ b/drivers/regulator/tps65185.c
> @@ -421,6 +421,11 @@ static int tps65185_probe(struct i2c_client *client)
>  					     regulators[i].name);
>  	}
> =20
> +	/*
> +	 * The regulator core takes over the lifecycle management of the
> +	 * GPIO descriptor, so take it out of devres.
> +	 */
> +	devm_gpiod_unhinge(&client->dev, data->vcom_ctrl_gpio);
>  	config.ena_gpiod =3D data->vcom_ctrl_gpio;
>  	rdev =3D devm_regulator_register(&client->dev, &vcom_regulator_desc, &c=
onfig);

[Severity: Low]
Can tps65185_probe() request vcom-ctrl with non-devm gpiod_get_optional()
instead of adding a new caller of devm_gpiod_unhinge()?

devm_gpiod_unhinge() was deprecated in commit 686e54ea31f3 ("gpio: deprecate
devm_gpiod_unhinge()") to avoid accumulating new callers in the tree, and is
tracked for removal in drivers/gpio/TODO.

Because data->vcom_ctrl_gpio is unused outside tps65185_probe() and
devm_regulator_register() owns config.ena_gpiod on all paths, requesting
vcom-ctrl with gpiod_get_optional() (as in drivers/regulator/fixed.c) avoids
the deprecated helper and drops the unused vcom_ctrl_gpio field.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230153818.1779=
-1-raum.jeong@ucgroup.io?part=3D4
