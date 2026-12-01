Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796144264;
	b=3ow8ldZP1FUv/gjhTzvEDG7J+TBcXXEvuiaqG+7Lfm6aFJcYKBEfNedLarunRKlx8ixa
	 wDCqpNIK952LKzQA78EEl4dVk6XCZMS1tsIe23iRo234DjBC5srMsAqSlrsFZC0zD1O9v
	 4mSrcskPLPJhyXHfj+CTYHl1QqBNFH4QXyPG7bq+7N+m541VBbXDWWRVlN4XSfyHdLKJa
	 rMWMj7CnrssGNcGbyjWs41dWVU9WM/8sPKCPXGxa34BLkikttlG0Fa1zFvo+4jW/XXabX
	 Oo+6aXyRWm4/35wgwXclTEK+bt2bjHOhc5TlS1/JPtO4v9SppBWh5OVBlzLimWi+e4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144264;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=el5SjiopwtrC1cR9sUX4ja4Mc3yFRIr9TJ/EeMt3/II=;
	b=esz3rmZlKh/jd0lT7U3HGFb3iYxOvdLaE5wMujKn17HNbq/V4d1dtIQSrGewIqIWKgWL
	 DaR96eqlPu/SH/BU+dy0liv60vvKd96CTJ9iWJdblCVh4Y4I1L8xI9AWFQCFUHaQ26b61
	 88E+JwJpX4ZPgCxuuaNd+ku6acoCSye6QBOVWFBgwKmGlsHxFZp92TbkTGNBSOSaO1IFl
	 R5q+iUZiUkrtaJERHD1fLXHd2AccPfuwADCCfVQXaOyDbPzYGQe84CMgdX4Fg1JtOWpbe
	 gLOHZbbdE0Vi8BGxC2uF9Zz1I6HWpFvBk9i713NIDbza1ri8cer6sAj2EzoALd/8NPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Ch5+XqYL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 600B0606A31A;
	Tue,  1 Dec 2026 16:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 600B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Ch5+XqYL
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 12B99200033;
	Tue, 01 Dec 2026 17:57:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796144257;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=el5SjiopwtrC1cR9sUX4ja4Mc3yFRIr9TJ/EeMt3/II=;
	b=Ch5+XqYLmkkumCVdUHV0QhYivoN/ia92g+6/5suyvJ26y0g02U7EEyZtWmDm/1qKMGIpEy
	hDPAxL+56n1p+C6oVwluQR9XMfbUpq48sLqobiIsI0Cpf/aHXWKkH7Vc1ybBHm6vaGMr2b
	oUhVffpjI6mP5xEU2rfkgiItIJuEBUxVuj+wtOcILEYk8+jJeHqbdYEC1KIHggM75xyZlz
	xWaf5VZzQhYhyuJP1/t1ZJdkNqAx+vrKolGyNZ8rgoaYmj70Na2WNIoiDLfPfUyk6lG+Gg
	Aqsd+HMv5IbRbq8JWB9Fky/YZYTr9EWuqBt3TvWFjXf9KbPjOA/iPd0C1CrGwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796144257;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=el5SjiopwtrC1cR9sUX4ja4Mc3yFRIr9TJ/EeMt3/II=;
	b=Wq7fcDMR74Pfbucr6uzdxLNu7KOevbYrvl1xgfkplvMYrGmIKUNfreoPcHmRkg62LPjxJY
	Vrg0sg/8ag+NBcZC4hEKlSlljLpnUxm8GiTezC5yRSJ3PvQS03HSJxjyiTFKamEoHot0H1
	bWHejN5lIkv3i40CzhMFwk6fRcp6piYy8KjNwASjjplxM9W1KxVD1cd+yE0ekKMqcVXYCy
	6rKQzpYbraoEQY/uGJ9eWmtGhGoiGKVcUVufDbNp+zhdUYnwTg3J8YzLUHKWoSEMkkqm7N
	RwzEbSNCpxjrr5L9E5TlMNF9ynB5rY1k01p2QBVxkgBMdUo70ZMeJl4g22+4WQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796144257; a=rsa-sha256;
	cv=none;
	b=cbBrT9YRf3KIgrWK2YcN/Ci9TF7AxvETgmFPQ7rtDLF8NpHjh4zmYYbRpNzZyT3cVn2OWb
	NfJ9p8RCIiwVQuOj0zlo0umR51r7XJVZL7Wh4hgkgd0hPYm67nP99L+0NY2HV2u2nAOfpn
	zPyOe5fBf+XI+NrWokxvuz0aCE1/e8wgfUkHXVLmRdRb7OZWELQdF17fFbzQIOuMdINUO6
	adAPTHM4WapjxxBXQtZHhAqoIeuF4mDdzUNvEokS5nkt23qRJFKba8+Ap7iFksxCgEzVWc
	sZNtWIrBkUIFh0v0T+pU18XDfDnKgpHXl9UGYcCby8w0YcduGxK9R8bvmnICmw==
Message-ID: <618fb869a169e5783a0e079f33db512b17b094ce.camel@pengutronix.de>
Subject: Re: [PATCH] reset: gpio: Keep reset-gpio device under the GPIO
 controller device
From: Philipp Zabel <p.zabel@pengutronix.de>
To: birk.skyum@pm.me
Cc: linux-kernel@vger.kernel.org, Bartosz Golaszewski	
 <bartosz.golaszewski@oss.qualcomm.com>, Krzysztof Kozlowski
 <krzk@kernel.org>, 	linux-gpio@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
Date: Tue, 01 Dec 2026 17:57:36 +0100
In-Reply-To: <20261201-reset-gpio-parent-devlink-v1-1-5195e8b377c4@pm.me>
References: <20261201-reset-gpio-parent-devlink-v1-1-5195e8b377c4@pm.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Di, 2026-12-01 at 17:28 +0100, Birk Skyum via B4 Relay wrote:
> From: Birk Skyum <birk.skyum@pm.me>
>=20
> reset-gpio auxiliary devices are persistent subsystem devices that are
> never removed, but they are created as children of the GPIO device
> (gpiochipN). That GPIO device is unregistered whenever the GPIO
> controller's driver unbinds and recreated when it binds again.
>=20
> On a Lenovo Yoga Slim 7x (X1E80100), the WSA884x speaker amplifiers
> share reset GPIOs on the LPASS LPI pin controller. Because that
> controller depends on clocks supplied by the audio DSP, it unbinds and
> rebinds whenever the ADSP restarts (such as after crash recovery,
> driver reload, or resuming from hibernation). The reset-gpio auxiliary
> devices are then left attached to the deleted GPIO device, subsequent
> probes fail with "really_probe: driver_sysfs_add failed", the speakers
> never acquire their reset line, and the sound card cannot return.
>=20
> Parent the reset-gpio auxiliary device under the GPIO device's parent
> (the GPIO controller device, which persists across driver unbind/rebind)
> when available, and add a DL_FLAG_AUTOPROBE_CONSUMER device link to it
> so the reset-gpio driver unbinds with the controller and probes again
> once it returns. Tested on a Lenovo Yoga Slim 7x across ADSP reloads
> and five consecutive hibernation cycles.
>=20
> Fixes: 46dae84a90f9 ("reset: make the provider of reset-gpios the parent =
of the reset device")
> Signed-off-by: Birk Skyum <birk.skyum@pm.me>
> ---
>  drivers/reset/core.c | 28 +++++++++++++++++++++++++---
>  1 file changed, 25 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/reset/core.c b/drivers/reset/core.c
> index 38e189d04..09bb7784c 100644
> --- a/drivers/reset/core.c
> +++ b/drivers/reset/core.c
> @@ -1015,7 +1015,7 @@ static int __reset_add_reset_gpio_device(struct fwn=
ode_handle *fwnode,
>  	struct property_entry properties[3] =3D { };
>  	unsigned int offset, flags, lflags;
>  	struct reset_gpio_lookup *rgpio_dev;
> -	struct device *parent;
> +	struct device *gdev_dev, *parent;
>  	int ret, prop =3D 0;
> =20
>  	/*
> @@ -1070,9 +1070,20 @@ static int __reset_add_reset_gpio_device(struct fw=
node_handle *fwnode,
>  	}
> =20
>  	lflags =3D GPIO_PERSISTENT | (flags & GPIO_ACTIVE_LOW);
> -	parent =3D gpio_device_to_device(gdev);
> +	gdev_dev =3D gpio_device_to_device(gdev);
>  	properties[prop++] =3D PROPERTY_ENTRY_STRING("compatible", "reset-gpio"=
);
> -	properties[prop++] =3D PROPERTY_ENTRY_GPIO("reset-gpios", parent->fwnod=
e, offset, lflags);
> +	properties[prop++] =3D PROPERTY_ENTRY_GPIO("reset-gpios", gdev_dev->fwn=
ode, offset, lflags);
> +
> +	/*
> +	 * The reset-gpio device is never removed, but the GPIO device goes
> +	 * away whenever the GPIO controller's driver unbinds, for example the
> +	 * LPASS pin controller when the audio DSP restarts. A reset-gpio
> +	 * device left under the old GPIO device can never bind again
> +	 * ("driver_sysfs_add failed"). Put it under the device that provides
> +	 * the GPIO controller instead, which stays, and link it to that
> +	 * device below so it follows the controller's driver.
> +	 */
> +	parent =3D gdev_dev->parent ?: gdev_dev;
> =20
>  	/* Not freed on success, because it is persisent subsystem data. */
>  	rgpio_dev =3D kzalloc_obj(*rgpio_dev);

This part is already covered by [1].

[1] https://lore.kernel.org/all/20261026-b4-reset-gpio-parent-to-gpio-contr=
oller-v1-1-11549e6ea930@oss.qualcomm.com/

Could you test if that fixes your issue?

> @@ -1097,6 +1108,17 @@ static int __reset_add_reset_gpio_device(struct fw=
node_handle *fwnode,
>  	if (ret)
>  		goto err_del_swnode;
> =20
> +	/*
> +	 * Unbind when the GPIO controller's driver unbinds and probe again
> +	 * when it is back, so the reset controller never holds GPIO

The comment above says reset-gpio is never removed. How can this be
true at the same time?

regards
Philipp
