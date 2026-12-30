Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655167;
	b=XhsL95usKkiQFN3LMdvOoYZoRTAmV4kW1rOAJjJI/R0PrRLGE2E2DwEb+rbJ7HURsjmS
	 kYhgWcag4YsflErElxE47/hJXpYh1NqGkKnsWr0zaM8KbBiETo4OU3R0r0bW0TNgJz6xI
	 Yf2NBFDy64w3Y2g53nlZok8/Fp9EVe8Vzj1H2iTwgzY4ofdqOuLAm0dpAU8+mF5kKYtYX
	 /5CTNkW7NwpGO7cFPw+7De/UT4iYOakL4/JFO5OxyQFdk6awgH93wZejgcm4rhYuErlK6
	 dCMGt087tk2LZFryB6QbOAHLNNkZgvmj2PlQ4W1SYtxd+dM6N+pLVrik6xZ4W6HeV+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655167;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yrG0pONw+Fz7Ux16hO/Yg3f2mDpwRMYdEmLcS6nEHC0=;
	b=K2XmnC87YC9hyNiKOVK1v5xQUCTx3CL+lqwL4JKDutpBPAeiMPdNyDidwNOZlSSiEnra
	 qopNFFCZNkslZlyxl8pG8Q2k4D912AVPGoAW7OgGDT8GGRt9uzitWfk2r0WmhdwweITVd
	 qHHQ9LcoHwIYcxWvRffllj5HSLKDk9EwLh7l4ZEsZCsw+7ZgiOo04h2YRRtSW26VkDobj
	 B2nPUEChPt8QoMD41PN4Ytwvk36zn8IbrUr1JKjqR7GPgCm0jM9WPhyrMyjzleFu83Mj1
	 OdAkGXmOndzgN1d8w+LKkt+8ChevRRXP4Qxl70US+DYCDIZkMqb9t7eTIagPIN0CVFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WL1waSzV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73666606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 30 Dec 2026 18:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WL1waSzV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBB751F000C2;
	Wed, 30 Dec 2026 18:26:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655167;
	bh=yrG0pONw+Fz7Ux16hO/Yg3f2mDpwRMYdEmLcS6nEHC0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WL1waSzVi2jPATMzkXNWl4FIBoUscFgHBan15XmZKr517GV/iG9MmwP8kmjEZi3su
	 EWSfcuv6idJ9nhh1jvizXYWqLb3ug1MVLbQciAmtgPqnHgoS2kgFmMNFbXryP4/Uv6
	 IQ0OEPMusMi4CPa6gflDOPQHBneKrkojKQEoeZCqkJQH6KjlO5DNTDAiL6XD5m4Fqn
	 Z4c3Pf3EW0pkIso+Nli+PA7pHHDRSkz1ZKO/+g9K0wSoLvgSo/0wAFDzECsUkgZcZi
	 ib0aSUd6AZc+Vxw/aUSQyJhDWtNuEBirWChj8MoIXubKd7qucfM0W2pYNHD7jvfyID
	 kvhtZk/ZTCuZQ==
Message-ID: <sashiko-outbox-293189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/7] regulator: tps65185: Fix double put of the
 vcom-ctrl GPIO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bongjin Jeong" <raum.jeong@ucgroup.io>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261230181612.669-6-raum.jeong@ucgroup.io>
References: <20261230181612.669-1-raum.jeong@ucgroup.io>
 <20261230181612.669-6-raum.jeong@ucgroup.io>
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
Date: Wed, 30 Dec 2026 18:26:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] regulator: tps65185: build failure from undefined
  __free(gpiod_put)
--

commit 1ce8a13e5af37fa3783c82a6d8b3f0ab1796ba0c
Author: Bongjin Jeong <raum.jeong@ucgroup.io>

regulator: tps65185: Fix double put of the vcom-ctrl GPIO

This commit switches tps65185_probe() from devm_gpiod_get_optional() to
gpiod_get_optional() with __free(gpiod_put) so the regulator core alone puts
the vcom-ctrl GPIO once VCOM is registered, and removes the vcom_ctrl_gpio
field from struct tps65185_data.

> diff --git a/drivers/regulator/tps65185.c b/drivers/regulator/tps65185.c
> index 33728e764eb55..103d447365158 100644
> --- a/drivers/regulator/tps65185.c
> +++ b/drivers/regulator/tps65185.c

[ ... ]

> @@ -365,10 +364,15 @@ static int tps65185_probe(struct i2c_client *client)
>  				     PTR_ERR(data->wakeup_gpio),
>  				     "failed to get wakeup gpio\n");
> =20
> -	data->vcom_ctrl_gpio =3D devm_gpiod_get_optional(&client->dev, "vcom-ct=
rl", GPIOD_OUT_LOW);
> -	if (IS_ERR(data->vcom_ctrl_gpio))
> -		return dev_err_probe(&client->dev,
> -				     PTR_ERR(data->vcom_ctrl_gpio),
> +	/*
> +	 * Not devm: the regulator core takes over the descriptor when the
> +	 * VCOM regulator is registered. Until then it is put when probe
> +	 * returns.
> +	 */
> +	struct gpio_desc *vcom_ctrl_gpio __free(gpiod_put) =3D
> +		gpiod_get_optional(&client->dev, "vcom-ctrl", GPIOD_OUT_LOW);
> +	if (IS_ERR(vcom_ctrl_gpio))
> +		return dev_err_probe(&client->dev, PTR_ERR(vcom_ctrl_gpio),
>  				     "failed to get vcm ctrl gpio\n");

[Severity: High]
Does __free(gpiod_put) compile here?

include/linux/gpio/consumer.h does not define DEFINE_FREE(gpiod_put, ...),
and neither does any other file in the tree, so building tps65185.c fails
with an undeclared __free_gpiod_put cleanup function.

If DEFINE_FREE(gpiod_put, ...) is added to include/linux/gpio/consumer.h,
it should be available for both CONFIG_GPIOLIB=3Dy and CONFIG_GPIOLIB=3Dn a=
nd
guard the call with !IS_ERR_OR_NULL(_T), since vcom_ctrl_gpio can hold an
error pointer on the early return above.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230181612.669-=
1-raum.jeong@ucgroup.io?part=3D5
