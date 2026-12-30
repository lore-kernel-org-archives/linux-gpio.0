Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655147;
	b=u7/VIgtvjVKdjEG39nXgxA8ZxrqYhaZaEPUvu9yQYHkFhBfXu2mwey6bAI0MAy1eLAC1
	 MwqHbwQYGJ4ypqypSLmkpAyCl3oqEyQfRnIRhUVCUYrKN7jpl5+FCgWtUhgj1dtSvfdLY
	 nHG2QtzIAPGz7gsivslQ0pQXKfzr8mUn3TfjRK59wNpI3BVIyMeeLl7ZWpDjV736HmAPx
	 46bEA22P7ow44k+93YazexRn6GZ7dzCsiES7v0AwlBFjWFbLpbbj/h9TW9fhZxc5YNiVr
	 Ga5bBrzksVYU0km7JgZy+62y9//jR5Kcw7Fs6HrHSim4yPr5P9AVTqqoP+Pygfgeaqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655147;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1PJT1lxpUerdE8Y8l5Kp5gaMnFTBRs965+G3Xc7adzc=;
	b=fRkM6UGdZgHWPqbUQU8DH6G+LqlGI6fxTALbHbGS9g1xivkThY8jQrdtAxs1jZ4PsGny
	 JPALhLFYWxOH5kMyBgzEYTDNxD94cSwDVbwH36GdfEaHqW7kGf7uzQvT5SrEqWnMdCs1K
	 JcXBmITAJEMkj7jt5/jRW3XOlY/9vbRuKO1Kw2Gyq0iERshAhb9e40nL/gvZ/joNV3QLZ
	 pT0gcpMpsez2nmQIWM16m9osFntT/OTNulltqJzB2tE815NaDgMRzSpd/pMNw4eMh/010
	 P8wt03IZwcW50IbvQ2GpypKwSwNa16XGYGjyCxrPD299pXPF41AoDHl/BllIEU+XdcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LsLPB59L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2976606A685
	for <linux-gpio@vger.kernel.org>; Wed, 30 Dec 2026 18:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LsLPB59L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58BE81F000C2;
	Wed, 30 Dec 2026 18:25:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655146;
	bh=1PJT1lxpUerdE8Y8l5Kp5gaMnFTBRs965+G3Xc7adzc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LsLPB59L+6rH8xMfFaKgWKMUn6SzY8QJ0th6TPP8FxmzmZGwi40DwJxT6RrbXHNqw
	 NYjTNEAg27rraZL+7bLhjlsPe3C9LaRBmwmaP+XRzFztcD3+pFuzlBJt6pShyscD4Q
	 X9LOnZKfrc5fsaNwzHN8TWaO6IR8o1m1HkYha5wnUhttWcf3yOpK5nzTPNXmfBQ3WH
	 1U1sC66Tl2Y00TOig1bMVUhAi5zHguDTbZGb/dT6is88UT5GZoigrZe2W7wEPmTDJX
	 9SjNlvE9cmtGYDJRqRcezQNTdYVpXbSM8DfoN9boTz2ZI3C+A18zqs45wsLbbYQseD
	 6CoAiRwdR4Fqg==
Message-ID: <sashiko-outbox-293188@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/7] regulator: bd9576: Fix double put of the VOUT1
 enable GPIO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bongjin Jeong" <raum.jeong@ucgroup.io>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261230181612.669-7-raum.jeong@ucgroup.io>
References: <20261230181612.669-1-raum.jeong@ucgroup.io>
 <20261230181612.669-7-raum.jeong@ucgroup.io>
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
Date: Wed, 30 Dec 2026 18:25:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] regulator: bd9576: bd957x_probe() uses undefined
  __free(gpiod_put)
- [Medium] regulator: bd9576: fwnode_gpiod_get_index() breaks shared
  GPIO lookup
--

commit 15e8fd4a3c37d7bb0801baadf29b4bd1c560bad1
Author: Bongjin Jeong <raum.jeong@ucgroup.io>

regulator: bd9576: Fix double put of the VOUT1 enable GPIO

This commit switches VOUT1 enable GPIO acquisition in bd957x_probe() from
devm_fwnode_gpiod_get() to fwnode_gpiod_get_index() with a
__free(gpiod_put) cleanup handler, transferring ownership to the regulator
core via no_free_ptr() before registering VOUT1.

> diff --git a/drivers/regulator/bd9576-regulator.c b/drivers/regulator/bd9=
576-regulator.c
> index fcdaaa56e356e..3e39706d34a2b 100644
> --- a/drivers/regulator/bd9576-regulator.c
> +++ b/drivers/regulator/bd9576-regulator.c

[ ... ]

> @@ -902,6 +903,7 @@ static int bd957x_probe(struct platform_device *pdev)
>  	struct regmap *regmap;
>  	struct bd957x_data *ic_data;
>  	struct regulator_config config =3D { 0 };
> +	struct gpio_desc *en __free(gpiod_put) =3D NULL;

[Severity: High]
Does this fail to build because __free(gpiod_put) is not defined?

Nothing in include/linux/gpio/consumer.h or elsewhere in the tree defines
DEFINE_FREE(gpiod_put, ...), so __free(gpiod_put) expands to an undeclared
__free_gpiod_put and breaks compilation whenever CONFIG_REGULATOR_BD957X
is enabled.

If a DEFINE_FREE(gpiod_put, ...) helper is added, it will also need an
!IS_ERR_OR_NULL() guard because en holds an ERR_PTR() on the IS_ERR(en)
error return; otherwise, requesting the GPIO right before the registration
loop avoids needing __free(gpiod_put) altogether.

[ ... ]

> @@ -943,16 +945,17 @@ static int bd957x_probe(struct platform_device *pde=
v)
>  	vout_mode =3D device_property_read_bool(pdev->dev.parent,
>  					      "rohm,vout1-en-low");
>  	if (vout_mode) {
> -		struct gpio_desc *en;
> -
>  		dev_dbg(&pdev->dev, "GPIO controlled mode\n");
> =20
>  		/* VOUT1 enable state judged by VOUT1_EN pin */
> -		/* See if we have GPIO defined */
> -		en =3D devm_fwnode_gpiod_get(&pdev->dev,
> -					   dev_fwnode(pdev->dev.parent),
> -					   "rohm,vout1-en", GPIOD_OUT_LOW,
> -					   "vout1-en");
> +		/*
> +		 * See if we have GPIO defined. Not devm: the regulator core
> +		 * takes over the descriptor when VOUT1 is registered. Until
> +		 * then it is put when probe returns.
> +		 */
> +		en =3D fwnode_gpiod_get_index(dev_fwnode(pdev->dev.parent),
> +					    "rohm,vout1-en", 0, GPIOD_OUT_LOW,
> +					    "vout1-en");

[Severity: Medium]
Does switching to fwnode_gpiod_get_index() regress shared GPIO lookups for
rohm,vout1-en-gpios?

fwnode_gpiod_get_index() passes NULL as the consumer to
gpiod_find_and_request(), unlike devm_fwnode_gpiod_get().  Under
CONFIG_GPIO_SHARED, sharing rohm,vout1-en-gpios with another consumer
makes gpio_shared_add_proxy_lookup() return -EOPNOTSUPP and fail probe.

Using gpiod_get(pdev->dev.parent, "rohm,vout1-en", GPIOD_OUT_LOW) would
provide a non-NULL consumer device while still acquiring the descriptor
without devres.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230181612.669-=
1-raum.jeong@ucgroup.io?part=3D6
