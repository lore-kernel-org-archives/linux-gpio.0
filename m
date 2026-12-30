Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645795;
	b=AscDFYa7/BHBHBR4rCfY/CL+t2ePOv/zM/nzrFVpw8c9m2H59YBGjesBaSgnElWLwcQF
	 8fLIOHSaAbGpypbZLseThuInfl64n4sm33LxFzyUlZGAoHPNnDyLQrbO2QRgiwlaVqY7K
	 P35Dqqxs2ARMyQaMZVNx8sNkxPb/JAejKtAp1Ip4BG4J5O4JeIsYt2N76sUWAxN8Zu34G
	 vXnPt+hR6ZYxNId/S/7p4UIc7qN5rWRbdzm/hFD+R/ckxjyymUucp955fpVzXI544C7X6
	 Hp08T6IVp5NtPFMyBbfpxnkP702gm2PjxsX+kgBh3uZXU2GIYNNkoSbMhnQFqHDL39Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645795;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1Zcy7SRMB/GKbchBMKItD0Zt/Y93mKxTep86+i+FNdg=;
	b=w+0NYtVjVNcEwFoz6jcj3DCj3Uv8dnI+F6kCIC8Ae4wK6aFobIt/zwCpMtw3lN6H9VP4
	 OrhjDRGZN2v9ARFpP/Lbm8nLkq6qrhXCdcQbA+sC5xLhBnWthgxnf/b0WQAq7PlWkBCgv
	 idTvfvTsGDYHvfMyfIzcuxsc1juPQ06hZC8W52V0N8jky278vbT5ox/SWVdwvf90YNr+1
	 tk1xU500zhTzTAqVYaLkzJOQLAXvajJK9NAXuM9wN8wKUEqwyP1450+axQ9M7IhySSy1b
	 qwMOqmWD2LUHV0BChRWg8GAT9R2E9w6qU6Dtjk3lOlzHJVVYIrBVgJ+Kwq50g4R2Xtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O78N1NDD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC41606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 30 Dec 2026 15:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O78N1NDD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 687A61F000DA;
	Wed, 30 Dec 2026 15:49:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645795;
	bh=1Zcy7SRMB/GKbchBMKItD0Zt/Y93mKxTep86+i+FNdg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O78N1NDDFrTOds4+jgoi6tR0wdnUfV+8kYzgJaLIqz4POEFT89C7LSKbvqtrAVXNF
	 o/h1IzGkN2q62DD9ydI4rrRtUbfi/wP8886hpHkexykaE6fP/NkxoaL+AEHG3bRi28
	 t350PvMxcwOo3jYlL3JcRWL3XtFzU2iamMWbhEsDnXTFQkp3o+qdnPEI+e172Psb8f
	 8Uvq5vtsD9LnH0p+6Rwcjhg72dqFn8nB+34XUzfoz90S1kDgn05G1N4iMl8zu6mAl3
	 4yzeZs1ZcDswYocCpE7WM+iu480Nc6gJ/H/oDZaZ9Ajxr0kHcSxdHWnO2Zsgfz1Mcz
	 6uPdYhxmkt8sw==
Message-ID: <sashiko-outbox-293022@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/6] regulator: adp5055: Fix double put of the enable
 GPIOs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bongjin Jeong" <raum.jeong@ucgroup.io>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261230153818.1779-2-raum.jeong@ucgroup.io>
References: <20261230153818.1779-1-raum.jeong@ucgroup.io>
 <20261230153818.1779-2-raum.jeong@ucgroup.io>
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
Date: Wed, 30 Dec 2026 15:49:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] regulator: adp5055: fwnode_gpiod_get_index() breaks
  CONFIG_GPIO_SHARED
--

commit 7d12c02ef2a902c064440ad8f85efc87540e38ad
Author: Bongjin Jeong <raum.jeong@ucgroup.io>

regulator: adp5055: Fix double put of the enable GPIOs

This commit switches adp5055_of_parse_cb() from devm_fwnode_gpiod_get() to
fwnode_gpiod_get_index() so devres does not put the enable GPIO a second ti=
me
after the regulator core takes ownership of it.

> diff --git a/drivers/regulator/adp5055-regulator.c b/drivers/regulator/ad=
p5055-regulator.c
> index cb7314d57cc52..2f30362550abf 100644
> --- a/drivers/regulator/adp5055-regulator.c
> +++ b/drivers/regulator/adp5055-regulator.c
> @@ -205,9 +205,14 @@ static int adp5055_of_parse_cb(struct device_node *n=
p,
>  	id =3D desc->id;
> =20
>  	if (of_property_read_bool(np, "enable-gpios")) {
> -		adp5055->en_gpiod[id] =3D devm_fwnode_gpiod_get(config->dev,
> -						of_fwnode_handle(np), "enable",
> -						GPIOD_OUT_LOW, "enable");
> +		/*
> +		 * Do not use devm_* here: the regulator core takes over the
> +		 * lifecycle management of the GPIO descriptor.
> +		 */
> +		adp5055->en_gpiod[id] =3D fwnode_gpiod_get_index(of_fwnode_handle(np),
> +							       "enable", 0,
> +							       GPIOD_OUT_LOW,
> +							       "enable");
>  		if (IS_ERR(adp5055->en_gpiod[id]))
>  			return dev_err_probe(config->dev, PTR_ERR(adp5055->en_gpiod[id]),
>  					"Failed to get enable GPIO\n");

[Severity: Medium]
Does switching to fwnode_gpiod_get_index() regress shared enable-gpios lines
under CONFIG_GPIO_SHARED?

devm_fwnode_gpiod_get() passed config->dev as the consumer device to
gpiod_find_and_request(), whereas fwnode_gpiod_get_index() passes NULL.  Wh=
en
GPIOD_FLAG_SHARED is set on the descriptor, gpio_shared_add_proxy_lookup()
immediately returns -EOPNOTSUPP for a NULL consumer.

Because adp5055_of_parse_cb() also does not set GPIOD_FLAGS_BIT_NONEXCLUSIV=
E,
fwnode_gpiod_get_index() fails with -EOPNOTSUPP, causing
regulator_of_get_init_data() to discard the child DT constraints and regist=
er
the regulator without its enable GPIO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230153818.1779=
-1-raum.jeong@ucgroup.io?part=3D1
