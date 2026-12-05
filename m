Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796448303;
	b=FU6bpMyLj925LT+usflykWnMWMA7jn4YNrvxFbOdtkBuKUzg+z82nI0MAdTblBZaEO8u
	 4Jt4KyN+bs/itpaC69sHnJNJf+ibgMFn4dtojyHjBxg9csEVn8imNPLDzO6kfBobLoe7L
	 th+wmAnp/3a7o6yE2SyQdjVcShDnTUvE6sL79JPlf8xU3r59Hr6YOFpw6ifMBBNe5b4Ok
	 oR4ICQBTQN9Be6PMafqs3mGDbIodL+fBF5VI0uU6I6wZi399Dd3cMg+EWpFQgR2XwZzBu
	 5nPjd9IWzTskhP1hFOlPrjSKlJwRBKXUTZmUliEKbEQbV+kjQhH/EU0hGUodBT19J3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796448303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=b5nOWmA+A9t9kOWxfp7GbwctH0+ryM+O81hLCJ6XaN0=;
	b=mY6/NFJY550IJJQ4YLp9I+6YkuFUAuXKlMIoE5aQ7wMMzrAt9slpKANNQZoQUc9UZ7oH
	 UNU1PQHKebe+xsJWMaWMNrpbZwpWrwYGwJLW1hDAvIu4P7TiaWr45EvaRbnnfoY5ZupNk
	 sXOSO4JO/YyIeLfvvSnS5vHz53VTy2HFgUpV7vdr8AzSSr5NkTJv2UkBvzTuVxAV+J227
	 B51/DXBvZMvFON7CY1wYlIjiEIDZL2DsDBHz+xMWPS/krknPicCkYB05KzOGeRcb/ov3w
	 4UIgy0iBmFtPHul2A+S9UsbzgLiOHjXBkHfdCutu+586q3SNCaM22ucgbgPx5AxQCjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="i4rxb/iX";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB1C6606A322
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 05:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB1C6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i4rxb/iX
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so1092029a91.2
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 21:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796448302; x=1797053102; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b5nOWmA+A9t9kOWxfp7GbwctH0+ryM+O81hLCJ6XaN0=;
        b=i4rxb/iXjd7d2S21JM2NzVg5JcFdau520elYM4426Mimj8X8dPsOtxG2nkrkc/5RsF
         Z8nCX9KpD2a1Y3COgPkpXj0RErKZADcYkTwPZbwkZ8RkKD3Dsgr+owvqj98Irg/MvzJe
         u3I0h7IKDI0iBsIEZ8cAimWsDYJfVoE9J5cAqwJENwh59y9sR88xTYsoyg/3G3MUPl93
         kbjf0T8D68nPxeaXdTh6FlLBPugEGn7wjf5BA+9pdheWyDZxLVewxaI8fE5IH93zQAiJ
         ca92EyILySRTE9LVqVpkShEb8b0nI5yGxl0H6cj6jXJzntzOjHr79ZRJsjrmiaePwsbH
         czSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796448302; x=1797053102;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b5nOWmA+A9t9kOWxfp7GbwctH0+ryM+O81hLCJ6XaN0=;
        b=LKlSdWLD9CbqIjpBSaPn63mmMddLFt9xTPugAuoYLUHdzzprUB8M8Kb66fnW25IU0D
         TnUIOZIzvgiIPbb0f0bT2LjzWQraYDnrxxzwZMqFEcBZabrV9Q151zDuyIWF4/LVzqJ8
         0d4UHpqP1aA4yHFrI9rIh8kKX8rQv60f2oH3XQHiv9EDKX5J9c95ZrkBdOvd+h6esoFG
         gGVSsbjkRYcph3xO6n79ChVUju28vsoAM7qjfLN4sIQ0lyvepba70LSgn6CXGKgZFMmK
         44c4uuqMAvQiijQF95pV7jeW12vuJOq3vYZbDQZmQwKkCgOLEKGQaOfXpwqN8nAOJArC
         bcEw==
X-Forwarded-Encrypted: i=1; AL+hErG/n4YDd41qRXfPNvBRW9McTHc9Y+ajgjIGn9C4Hiig3F+8Aw7MYkHO9PCbA/TsUf6NgqDB6uYi0PH4@vger.kernel.org
X-Gm-Message-State: AB4q+uHmRmdMM/PjcfeFuPRHq2Z1STVzdWSHzaH/VqVKV1x0GnnYEqOG
	N0XjDoLUBMRuuTYMAOtAlA1k9zkLPvEwOLsff4hR5OPyas1s0sBuG5jmmq6y5VJD5w==
X-Gm-Gg: AZFdTZfSHwLQU5GbFNSK2dFrorzQ9wP/8pYD8jUMtNgSyC3Ya/Wfp75x7DS0gj6IP+e
	K364qF85vVQcyBG8u+EgaFt5R+n4Pq/CnHrxlPBsRHxjqmcjG6QpzRvThjjyOvRLIjJXn5ChlSp
	+v69OsHpcoae/Oxinke1hELHkg0TyaleFfBc0tmos8+ow7Vu4bt3IcQ5RVCfTM0ZocJn8pGa6XF
	WWBTUPiT2SJpKeMCu+Z4lpqqkuG2WO0rdQQqc3vP9TQxu5/4QQRcX7DZ0TR+sf/ebJKGA/Ntm9I
	P1vdL5+ZieLVaFYw2P+tp2KCEFEXGTNb3kdjezdd/yOoWQmE3sikE0MoHA5LvaxyhtEilgDWGsx
	Efw12DCrmn1/kLS7PubkOihlb2wCnKs4twiQslyQYxNpV/+dadlzayk+3GKghct5hgBnafueGDm
	oG/Yudm+YU56ikQtepmItV2SyCaIiJhMibSBzhJCsfatBcU0WbUAaKcf5zjz7Yv7Ye8qZhypBsm
	qfRWX5esJnESw6fakmQ1HC5bLP/vQMXgH4sP4Sm2Irci5aNgfClV4gn2jpuOehKmmv4kb8L8NAq
	XdOd+mcW+OkoYGVZhItsgs5PC55c02koSv1JYHGPWl0PaypsnLYyIYCJIkqtH6qz7M5tE/NypUd
	p603vE5NxKJH0TIXQyRUEOWMGyaH8mYxSS/d1ec4Ny7C3wLh+s/yPx7olBarQPhVSa0ml2j3uuR
	27viNkOmyw
X-Received: by 2002:a17:90b:590f:b0:3b3:b36e:8c40 with SMTP id 98e67ed59e1d1-3b5e067e6bcmr3610447a91.62.1796448301388;
        Fri, 04 Dec 2026 21:25:01 -0800 (PST)
Received: from google.com (196.126.197.35.bc.googleusercontent.com. [35.197.126.196])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm12378959a91.16.2026.12.04.21.24.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:24:59 -0800 (PST)
Date: Fri, 4 Dec 2026 21:24:56 -0800
From: Benson Leung <bleung@google.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Benson Leung <bleung@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>, patches@opensource.cirrus.com,
	linux-gpio@vger.kernel.org, chrome-platform@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH 6/6] gpio: cros-ec: Fix firmware node reference count
 underflow
Message-ID: <axOgJ-HVH6bam_qk@google.com>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
 <20261202-gpio-arizona-fwnode-fix-v1-6-3899179bf9d1@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="BSZNOvbqVpHSGCqg"
Content-Disposition: inline
In-Reply-To: <20261202-gpio-arizona-fwnode-fix-v1-6-3899179bf9d1@gmail.com>

--BSZNOvbqVpHSGCqg
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 02, 2026 at 10:45:51PM -0800, Dmitry Torokhov wrote:
> cros_ec_gpio_probe() attaches the underlying EC protocol device's
> firmware node to the child platform device using device_set_node()
> without taking a reference. On teardown, platform_device_release() drops
> a firmware node reference and removes any attached software node,
> underflowing the protocol device's reference count and prematurely
> tearing down an attached software node.
>=20
> Take a reference with fwnode_handle_get() when attaching the protocol
> device's firmware node if the platform device does not already have one,
> and register cros_ec_gpio_put_fwnode() via devm_add_action_or_reset()
> before devm_gpiochip_add_data() to clear the platform device's node and
> drop the reference. Because devres runs in LIFO order, the GPIO chip and
> acpi_gpiochip_remove() on the parent device finish before the node is
> cleared, and device_del() unbinds the driver before
> device_platform_notify_remove() and platform_device_release().
>=20
> This preserves ACPI companion attachment for acpi_gpiochip_add(), which
> inspects the parent device while cros-ec-dev does not propagate it,
> while gpio_chip.fwnode is also assigned explicitly.
>=20
> Fixes: f837fe1bffe6 ("gpio: Add ChromeOS EC GPIO driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>

Reviewed-by: Benson Leung <bleung@chromium.org>

> ---
>  drivers/gpio/gpio-cros-ec.c | 26 ++++++++++++++++++++++++--
>  1 file changed, 24 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/gpio/gpio-cros-ec.c b/drivers/gpio/gpio-cros-ec.c
> index d06d74bd86d8..4a77ff3acd54 100644
> --- a/drivers/gpio/gpio-cros-ec.c
> +++ b/drivers/gpio/gpio-cros-ec.c
> @@ -155,18 +155,39 @@ static int cros_ec_gpio_ngpios(struct cros_ec_devic=
e *cros_ec)
>  	return response.get_count.val;
>  }
> =20
> +static void cros_ec_gpio_put_fwnode(void *data)
> +{
> +	struct device *dev =3D data;
> +	struct fwnode_handle *fwnode =3D dev_fwnode(dev);
> +
> +	device_set_node(dev, NULL);
> +	fwnode_handle_put(fwnode);
> +}
> +
>  static int cros_ec_gpio_probe(struct platform_device *pdev)
>  {
>  	struct device *dev =3D &pdev->dev;
>  	struct device *parent =3D dev->parent;
>  	struct cros_ec_dev *ec_dev =3D dev_get_drvdata(parent);
>  	struct cros_ec_device *cros_ec =3D ec_dev->ec_dev;
> +	struct fwnode_handle *fwnode =3D dev_fwnode(cros_ec->dev);
>  	struct gpio_chip *gc;
>  	int ngpios;
>  	int ret;
> =20
> -	/* Use the fwnode from the protocol device, e.g. cros-ec-spi */
> -	device_set_node(dev, dev_fwnode(cros_ec->dev));
> +	if (!dev_fwnode(dev) && fwnode) {
> +		/*
> +		 * Use the fwnode from the protocol device, e.g. cros-ec-spi,
> +		 * so acpi_gpiochip_add() sees its ACPI companion. Clear it on
> +		 * unbind so platform_device_release() does not drop a parent
> +		 * reference or tear down a shared software node.
> +		 */
> +		device_set_node(dev, fwnode_handle_get(fwnode));
> +		ret =3D devm_add_action_or_reset(dev, cros_ec_gpio_put_fwnode,
> +					       dev);
> +		if (ret)
> +			return ret;
> +	}
> =20
>  	ngpios =3D cros_ec_gpio_ngpios(cros_ec);
>  	if (ngpios < 0) {
> @@ -180,6 +201,7 @@ static int cros_ec_gpio_probe(struct platform_device =
*pdev)
> =20
>  	gc->ngpio =3D ngpios;
>  	gc->parent =3D dev;
> +	gc->fwnode =3D fwnode;
>  	ret =3D cros_ec_gpio_init_names(cros_ec, gc);
>  	if (ret)
>  		return ret;
>=20
> --=20
> 2.56.1.915.g69d5ec7298-goog
>=20
>=20

--BSZNOvbqVpHSGCqg
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQQCtZK6p/AktxXfkOlzbaomhzOwwgUCaxOgKAAKCRBzbaomhzOw
wohvAQDSiLlFpD/OG8BAZlcL05ynlkv6m93xKhomlYbbvifk6gEA9uadbKyPMICD
ihc6skQ8dz1KtU33EgJQVyd7ShSeJQI=
=7Smg
-----END PGP SIGNATURE-----

--BSZNOvbqVpHSGCqg--
