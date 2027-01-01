Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761780;
	b=KYtbpmGi8L+f8+hdKlMtwsmvsePpstDmGtQAFjsssmjuSJaptVe6fzT/ckGYj8JdZ/TP
	 QbOvd5RWFPR+/lp08zhiga5/QHbHRc9TGMXNzfa9l571lO1PkYzb2GJYFcaPzS2y9r+FP
	 TxrcrW3tHvgketbO9sXMGdfrhIJ8aZZPTxatNBHMFNy6pM0u1pH/LAHy//8BsNSAGaarU
	 f6blKkADsxzj6w2xRijx8ZZwvjNsKS3kXbLJHU7oWC3QGY5R7NWwaCQ3cO/f1wp7lswhu
	 b9+5NQTVV5tSJbolR2Xi42OY9DmlhP02xYA6wrA3KZli2oSbIEDpF06UVID89c2GboQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761780;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ESohr45hwYfGnlsEB6Elz9h9j6l21VVbuA/iIHbJVU0=;
	b=ink0YSYoXmZtQqyaVLjfdKld5V8/owWdAK7aCzEEg4Q0+XWeP5I+IpID51GcDAr776wY
	 X66wqJ/sENjNjN52A+kt0Ct3BC2OfnVfFlgrnekv+RA3aZCxFMeesGlcea9NCcjvx6h7R
	 7i/FVPwRvTJZfljQW6DtgKOiAREz12vqAjM4DoHIWfo1MgqqTgl1yz5ej8NpK7uQLAQJv
	 DRLQmlxpkGTWkdCGlfH9A9/0SHP0IxJT8HiVNaZvfcxOnRgwENJOHV9V+aX6g6J6Dx0tx
	 8x2vf+est+DP1/8XcZCEq6sALNfdoycK0nwfDOniVOZ1P/feW/SWJRK8sNRxPsE8LHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4ZML6oZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0108606A684
	for <linux-gpio@vger.kernel.org>; Fri,  1 Jan 2027 00:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4ZML6oZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53F6D1F000C4;
	Fri,  1 Jan 2027 00:03:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798761780;
	bh=ESohr45hwYfGnlsEB6Elz9h9j6l21VVbuA/iIHbJVU0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I4ZML6oZwQvftQgljLk+aOdfT5BOoLe0OkZN6h4bhkrTtefmZynNbhZINlpr8CaEZ
	 kJZ9dn82qYQEN2rd5ISl/Ff2f3JWMK//m53Xhl2M8hKXClhtdK/KT0suulQxZBmr8L
	 m3b0ayv8DZzCLGyhjMD7TYRv1aBXaF6Fyg9rB+/L4kqC8YB2VyI3fUvFZL4OgpRI1t
	 1oVP8EPMULxZD+eezUbzPwqihdy7U5PxkR++hsOK3FlBGmj5gHDgZwi6l6v4zSpcth
	 PAWE4Nvj7RbJpRPrmsUxhMoUp6iHMpURSnQhN0gmhlhYK3kEj4/pgpKXJOFqQNzH4I
	 JKjgvclfMHq3A==
Message-ID: <sashiko-outbox-294333@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] gpiolib: set desc->gdev before the device is added
 to gpio_devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261231233118.996082-1-sashal@kernel.org>
References: <20261231233118.996082-1-sashal@kernel.org>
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
Date: Fri, 01 Jan 2027 00:02:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpiolib: premature gpio_devices publication exposes
  half-initialized chip
--

commit 6de56ea1f7b436c262056280f5f5cdb0dbd37c2f
Author: Sasha Levin <sashal@kernel.org>

gpiolib: set desc->gdev before the device is added to gpio_devices

This commit moves the initialization of desc->gdev in
gpiochip_add_data_with_key() ahead of gpiodev_add_to_list_unlocked() so
that descriptors have a valid gdev pointer before the device is visible
on gpio_devices.

> diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
> index cf21816121917..a32f39f2decff 100644
> --- a/drivers/gpio/gpiolib.c
> +++ b/drivers/gpio/gpiolib.c
> @@ -1271,6 +1271,13 @@ int gpiochip_add_data_with_key(struct gpio_chip *g=
c, void *data,
>  		goto err_put_device;
>  	}
> =20
> +	/*
> +	 * Walkers of the gpio_devices list dereference desc->gdev, so it must
> +	 * be set before the device is added to the list.
> +	 */
> +	for (desc_index =3D 0; desc_index < gc->ngpio; desc_index++)
> +		gdev->descs[desc_index].gdev =3D gdev;
> +
>  	gdev->label =3D kstrdup_const(gc->label ?: "unknown", GFP_KERNEL);
>  	if (!gdev->label) {
>  		ret =3D -ENOMEM;

[Severity: Medium]
Does setting desc->gdev before gpiodev_add_to_list_unlocked() still leave
a half-initialized gpio_device exposed to gpio_devices walkers?

gpiochip_add_data_with_key() still adds gdev to gpio_devices before
initializing desc->name, gdev->valid_mask, GPIOD_FLAG_IS_OUT, pin ranges,
hogs, and device_add().  Unlike gpio_device_find(), gpio_to_desc() and
gpiolib_seq_show() do not check device_is_registered(&gdev->dev).

Now that desc->gdev is non-NULL, a concurrent write to
/sys/class/gpio/export can bypass gdev->valid_mask and request reserved
or masked hardware lines before gpiochip_init_valid_mask() finishes:

CPU0                                    CPU1
gpiochip_add_data_with_key()
  gdev->descs[i].gdev =3D gdev
  gpiodev_add_to_list_unlocked(gdev)
                                        export_store()
                                          gpio_to_desc()
                                          export_gpio_desc()
                                            gpiochip_line_is_valid()
                                              valid_mask =3D=3D NULL -> true
                                            gpiod_request_user()
                                              <-- requests reserved line
  gpiochip_init_valid_mask()

Even inside gpiochip_init_valid_mask(), valid_mask is first published as
all-ones before reserved ranges and gc->init_valid_mask() clear invalid
lines, so gpiochip_line_is_valid() still returns true until that finishes.

Concurrent gpiolib_dbg_show() and gpio_name_to_desc() callers can also
data-race with gpiochip_set_names() writing desc->name, and a request
can race with the GPIOD_FLAG_IS_OUT initialization loop.

Until registration finishes, callers can also race with gdev->pin_ranges
setup (skipping pinctrl_gpio_request() in gpiochip_generic_request()) or
claim hogged lines before gpiochip_hog_lines(), failing registration
with -EBUSY.

Could gdev be added to gpio_devices after chip initialization completes,
or could the remaining walkers skip devices until
device_is_registered(&gdev->dev) is true?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231233118.9960=
82-1-sashal@kernel.org?part=3D1
