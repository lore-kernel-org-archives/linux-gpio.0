Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721737;
	b=3EjqGbLTZUpbeGNa3lMsTVvQSRnfTb1b7DcrRKhBuKoW06D/1i/YlRspThIBocp0mQvB
	 u+OnHkJoa9UjFCLFKdL0ZIv1j58f6zpv0z2yD1F5FzN+PONvX5FEzy8nxzHy+4UkSrMba
	 DRo5IUNwl4inpz/GbytREvqt7ube+f4hmie0areStSOvOlBStjNi/N1uqtbaCW3KdapQe
	 dbAw/w3fqkOhLhvTKMEa+PpgWxHpMzYTWJXF+dnhNr1az6vqzdZwc7cRolxYuskO1Y0GC
	 XbFQbWas89r020zPhG7K+grD3IMWY8qzYpOVWVdxnubau0FX3Kq4YgpbJkqR8LlNHAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721737;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CeoHT+V4Q6Jyppo4jFw7O+oqBFvToIF2VfVg52YgUWE=;
	b=jnTXB7Z/ABcH29uMWguC4hufAzWUXTO/+IiCXnhNPURhkA2Upel4FkdqW/W+7pB16oIF
	 i0ZcbIFv936ePJ2DYRWGvzwKoI2iW+TS58hTIe6VP5eUCZX7OWErPy/su4soAfBZc1sRR
	 37H/7HtPZtw7oI9NOGaXVBgG68/1YRzVsY1Srtcx0DocbbN4wXPhY+uauEIX64GUqI211
	 3rsfmxeqGJq/64kPsthUug2UwTBKdKDK5hedmy4XKg16uO7NqEus7xGWM9xc/AOUbVF03
	 nJ2KOguQcK3hok7ki74XOb+eHQxqkplUk+FAbMR5I2qVW+NH7JN4OC1d8fe9FLpb4vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2Gs5zzx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217C3606A32F
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 09:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2Gs5zzx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D6241F00A04;
	Tue,  8 Dec 2026 09:22:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796721736;
	bh=CeoHT+V4Q6Jyppo4jFw7O+oqBFvToIF2VfVg52YgUWE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O2Gs5zzxphXH11TQYKXFblbMNPVJDmp0adE9nO3TxlcbLiJuCzuCSPGfom2UpxSAR
	 YBHSnCJ5Yysh2r3w3wRM9HyjrVa2mBzbRqGGHaZeTV8f6M4i1O2iu6z+SNOFYIJQtX
	 0Uv5wpbr/iUT6FN74OPsJ/0jOgBsPNVVTmx17yDi95GeOm3tCT8ukacE5SiJ1UOrtk
	 ov2T69hM2LoNJkwN9XYmm7D06mCrFGryESdU7iGvUEK17Zovs1bjmyvROUfdfru1Gr
	 yZTRPBY5hZo+FIFVaXg0GofmePJPYGAPlOs8Yz5M5DTEQgkObKxFzef7ZvEVErGO9M
	 8L5WusdywV+5Q==
Message-ID: <sashiko-outbox-256069@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] reset: gpio: Parent the reset-gpio device to the
 GPIO controller's parent
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abel Vesa" <abel.vesa@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261208-b4-reset-gpio-parent-to-gpio-controller-v2-1-01946141c189@oss.qualcomm.com>
References: <20261208-b4-reset-gpio-parent-to-gpio-controller-v2-1-01946141c189@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 09:22:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] reset: gpio: use-after-free of unreferenced parent->parent on
  device add
- [Medium] reset: gpio: pinning gdev->dev.parent leaks dynamic parent
  devices
--

commit ba05492671aed7b1b9dec09da3545e4444865643
Author: Abel Vesa <abel.vesa@oss.qualcomm.com>

reset: gpio: Parent the reset-gpio device to the GPIO controller's parent

This commit reparents the reset-gpio auxiliary device from the GPIO
controller device to its parent device when one exists, and drops the
parent fwnode check in gpio_shared_dev_is_reset_gpio().

> diff --git a/drivers/reset/core.c b/drivers/reset/core.c
> index 0bff49d9b5586..7a16baed87a01 100644
> --- a/drivers/reset/core.c
> +++ b/drivers/reset/core.c

[ ... ]

> @@ -1185,7 +1185,15 @@ static int __reset_add_reset_gpio_device(struct fw=
node_handle *fwnode,
>  		goto err_put_fwnode;
>  	}
> =20
> -	ret =3D reset_create_gpio_aux_device(rgpio_dev, parent);
> +	/*
> +	 * The GPIO controller device goes away when its parent is unbound,
> +	 * which would leave the reset-gpio device without a place in sysfs.
> +	 * Hang it off the parent instead, which stays registered and gets a
> +	 * new GPIO controller device when it is bound again. Fall back to the
> +	 * GPIO controller device if it has no parent.
> +	 */
> +	aux_parent =3D parent->parent ?: parent;
> +	ret =3D reset_create_gpio_aux_device(rgpio_dev, aux_parent);
>  	if (ret)
>  		goto err_del_swnode;

[Severity: High]
Can parent->parent be freed before reset_create_gpio_aux_device() runs?

gpio_device_find_by_fwnode() only pins &gdev->dev and exits gdev->srcu
before returning.  gdev->dev only holds references on gdev->dev.parent
until device_del(&gdev->dev) drops them while leaving dev->parent
non-NULL.

Across the sleeping allocations and mutex_lock() before
reset_create_gpio_aux_device(), a concurrent unregister of a removable
GPIO controller parent (such as an I2C or MFD device) can free it:

CPU0                                CPU1
__reset_add_reset_gpio_device()
  gpio_device_find_by_fwnode()
    gpio_device_get(gdev)
    /* drops gdev->srcu */
                                    device_unregister(P)
                                      ... -> gpiochip_remove()
                                        synchronize_srcu(&gdev->srcu)
                                        device_del(&gdev->dev)
                                          put_device(P)
                                      put_device(P) /* frees P */
  aux_parent =3D parent->parent
  reset_create_gpio_aux_device()
    device_add(&adev->dev)
      get_device(dev->parent)       <-- use-after-free

To use gdev->dev.parent safely, a reference would need to be taken with
get_device() while synchronized against gpiochip_remove() (for example
under gdev->srcu while gdev->chip is non-NULL) and dropped after
reset_create_gpio_aux_device() returns.

[Severity: Medium]
Does attaching the reset-gpio auxiliary device to parent->parent leak
dynamically unregistered parent devices?

device_add() and kobject_add_internal() take device and kobject
references on aux_parent that are never dropped because reset-gpio
auxiliary devices are never unregistered.

When a dynamically registered parent such as an I2C GPIO expander (for
example pca6416 on imx8mp-ab2.dts when i2c3 is unbound) is unregistered,
its refcount stays non-zero and its release callback never runs,
permanently leaking the device and its resources.

Unregistering aux_parent also recursively removes adev's sysfs directory
via kernfs_remove(), so re-registering the controller with the same
fwnode reuses the existing rgpio_dev and still fails reset-gpio probing
in driver_sysfs_add() with -ENOENT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-reset-g=
pio-parent-to-gpio-controller-v2-1-01946141c189@oss.qualcomm.com?part=3D1
