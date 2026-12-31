Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683169;
	b=v7CvMXVJ18KiGzMSKnRufXID0ww7tL/Ti4mQjcBU83XLW9ZedP0H+xsifh5atF+4HwAt
	 N0I+uw5MT0rFqpHo2o+wtLpmeN27JEUNVd+2jhvL1nL+eBQGqp0gG32woFHlhmHkGRe06
	 X4/86/nQeYrEtD0HdR7puvVK8S1eMdtMnXa41fh437/4MXfRe5kmtkbbxqseOFyd8bUkw
	 rnK+v71vzK/AC9Hdo7GRlOw83xSBZDJFYmz2D96YOnytM4+mg9hDkRIGIiXENUYtX5FsJ
	 BMYaWIt9MV2LiZMW7wMmOvT0oyAxl9KM2rKjZir8rHKZIal2As/wbfWIpVm2k0aqHHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683169;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sFurfijap2r72vh+xtGlTeHoQo/tuv4JQXzpxETjXf8=;
	b=KF9FoD5APmsSOlz5ozdsz8aGNQQR+tsiVip2oMLEOZS3g3M3JSaSq1cdtbuqNYwf/VnS
	 Q/B3DTojxaMVpAE7W+upUeCo+lZYXJDTPQsmRTjcbXfZn3IAgPd+KuyqZJHJjLkjGpQnc
	 +kGd8rbgz6Lfjng+CIRqCEH4+WDlC7nPpcXei/tKMRTROXF9jIpMOpHQVBIDGeao1jtwh
	 hIDQGCYRkzUxPdemwkfJlEoGXaSouWRlKtax7iSj++22U7qymJEL4/ZB4xgf2/NtBFTGR
	 9xLn+y/i12NDEU4vLJLstLjSROqpSqIGMdnpP9VTOmE+nBob83gZhslrlqt4k7gWRFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1LzhD76;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7E0606A697
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 02:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1LzhD76
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3DD91F000DA;
	Thu, 31 Dec 2026 02:12:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798683169;
	bh=sFurfijap2r72vh+xtGlTeHoQo/tuv4JQXzpxETjXf8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S1LzhD76adCsjgo0hNuI9nS0P6G+hsEY2IkORiE9dahjkfHg5Ox8JpX/YGrydvwyn
	 RHLukW1x75VdZn1jNLrGp6acgO9LxmO/FFh6Y/E2sJzU5awbEzpKgwO6+ngmUucNxr
	 q8ls1jZk/JhM4hakExx2sOAaHLjDdsX+wpEabcdB4TMs/hytHCggYNuEtsDwGqQSNR
	 umqK2N5dt1RwwIPGjjUgZY9G1xm9RMUSMauA+IcI2Lj1FEXPMfjOujnD0wgsE6LJL4
	 UGiuyjet8G5YpX7pFEA0ptTgCxFI4pkfFOVbn3fa7Ry1rzOuO16MV9pwqweQydWN+U
	 s/FGJ+MI3oVfw==
Message-ID: <sashiko-outbox-293485@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] gpiolib: set desc->gdev before the device is added
 to gpio_devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261231020143.320491-1-sashal@kernel.org>
References: <20261231020143.320491-1-sashal@kernel.org>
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
Date: Thu, 31 Dec 2026 02:12:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpiolib: early desc->gdev init lets gpio_to_desc() bypass
  valid_mask
--

commit 81aec5ebe51187c5f87f21454ca837be58190fa9
Author: Sasha Levin <sashal@kernel.org>

gpiolib: set desc->gdev before the device is added to gpio_devices

This commit moves the initialization of each descriptor's gdev pointer in
gpiochip_add_data_with_key() to right after gdev->descs is allocated,
before the device is added to the gpio_devices list.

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
Can setting desc->gdev before gpiodev_add_to_list_unlocked() let a
concurrent caller bypass valid_mask?

gpiochip_init_valid_mask() still runs after the device is added to
gpio_devices.  Until it finishes applying reserved ranges and
gc->init_valid_mask(), gdev->valid_mask is NULL or all ones, so
gpiochip_line_is_valid() returns true for every line.

CPU0                              CPU1
gpiochip_add_data_with_key()
  descs[i].gdev =3D gdev
  gpiodev_add_to_list_unlocked()
                                  export_store()
                                    gpio_to_desc()
                                    export_gpio_desc()
                                      gpiochip_line_is_valid() -> true
                                      gpiod_request_user() <-- reserved line
  gpiochip_init_valid_mask()

This lets /sys/class/gpio/export call gc->request() and
gc->get_direction() on firmware- or TrustZone-reserved pins before
valid_mask and pin ranges are initialized, and export a reserved line to
userspace once gpiochip_setup_dev() finishes.

Can gdev be added to gpio_devices after gpiochip_init_valid_mask() and
the remaining descriptor initialization complete?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231020143.3204=
91-1-sashal@kernel.org?part=3D1
