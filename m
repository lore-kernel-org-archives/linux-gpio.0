Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796454439;
	b=KwBX/OeHcsGs0YzCG4CWolZdfNyV6XaQwU/mVkJUYAAXd1mCoS5Ifi48j1iEze16/NGZ
	 k+p7M53B4u5zjlfFJHjkEOeIgmYylhbKUUj0cN5VUBPjDGZgo9M0hwW9HQ8SifQ6vq5Rr
	 Wl6FRodZmXtmsbtyLhloxlRom03Ylmz5agl5qGXc5TwxwxH88ny1ROvi2JyBusEORUL4u
	 RgtjPrLhtA4qGCY//pJ7t796OF6z/jRpXNhcvXa9mVjtRI9YSvqqf1qMaggfuRMLnhdFS
	 d4hR0L2k8npR5BYx5NQqoLWHkyNetGSrJnDF4UrLvYIwLOMnQQcF+2aohPi2YYbzefQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796454439;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Q2XNELdYOR4Gz0/mv2FSxmQ+fsGtQiRG52t+oFM8BX4=;
	b=5G37QLbTTPc9cszsCUWYsiQUiJMzKXQVL2AUuki4YpdU3l+Yws0yIBeTRj4OVO23RTXB
	 gH/Rrc7GhSkAhNYh2ulUEBSUFEBiYLiMAI1kfmJ24W5+/Aoec9UzEb/+OOYkXKARuGM/x
	 G45pCs/c3Vy8M/jVxfZzoeG1Nfz8oaJEadsjF9toioas/Uq//2OyIHF57jK+i9SfVwHPh
	 AYTzC5KkEaoHcZdrWi1vKh7Adpn3/hi0H3IDN7Gmr8fe22A8h4UW//b1Rc49vzyLLFu9S
	 NtaIOPXELbuVApPk5WEcetX7K1fZKH4CAza0NTqhbte7Olq4UKBSm8ljNFznyh9yljQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oCN+qnat;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F41A606A322
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 07:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oCN+qnat
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A6661F0092B;
	Sat,  5 Dec 2026 07:07:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796454439;
	bh=Q2XNELdYOR4Gz0/mv2FSxmQ+fsGtQiRG52t+oFM8BX4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oCN+qnatIucnyCZKQxTz0Ix3Qm58dX++g76OpsHaTT6WCKGzEEz8WofFNlWgex+XQ
	 PjJh71MC5Z7mvhg5GlW/bXj64ZA3XuJwsOE02slWuvnjKJ0maiWIG9QAxH132llzIs
	 HAe3xSTahMz+TuAL6jbacjYX18hJHT67abISvsb5823CMZHY/Y1srJqsNK8s10TItq
	 KV4GHeyzI0aZr1auMspx9VKH6MWa1zNc911vg0Dh9ekuuHsI9axVLbEMO3mfpEWElF
	 N5DvPWqRNkNb0r8gros1D36kQ0ETshKZ397gLnaE0PZvGSY2q0vBBbGH7EwOK7jgQQ
	 Gjp6cjqo5WjRg==
Message-ID: <sashiko-outbox-251189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/5] gpiolib: add gpio_device_find_by_fwnode_args()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pufan Jin" <cyan2254650260@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261205064355.137581-2-cyan2254650260@gmail.com>
References: <20261205064355.137581-1-cyan2254650260@gmail.com>
 <20261205064355.137581-2-cyan2254650260@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 07:07:18 +0000
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] gpiolib: of_gpiochip_match_and_xlate() masks -EPROBE_DEFER
  with -EINVAL
- [Medium] gpiolib: gpio_device_find_by_fwnode_args() dispatches on
  provider fwnode
- [Low] gpiolib: of_gpiochip_match_and_xlate() casts away const on find
  data
--

commit e01202920088285e29b396ea7dcc2688a01bf0d4
Author: Pufan Jin <cyan2254650260@gmail.com>

gpiolib: add gpio_device_find_by_fwnode_args()

This commit adds gpio_device_find_by_fwnode_args() to resolve parsed
fwnode_reference_args into a struct gpio_device, chip-relative hardware
offset, and Linux lookup flags for OF and software nodes.

> diff --git a/drivers/gpio/gpiolib-of.c b/drivers/gpio/gpiolib-of.c
> index 9fc4eb7aee8ec..dd8a4b4e0508f 100644
> --- a/drivers/gpio/gpiolib-of.c
> +++ b/drivers/gpio/gpiolib-of.c

[ ... ]

> @@ -779,6 +797,71 @@ struct gpio_desc *of_gpiochip_get_hog_desc(struct gp=
io_chip *chip,
>  	return desc;
>  }
> =20
> +struct of_gpio_xlate_ctx {
> +	const struct of_phandle_args *gpiospec;
> +	unsigned int offset;
> +	enum of_gpio_flags of_flags;
> +	int err;
> +};
> +
> +static int of_gpiochip_match_and_xlate(struct gpio_chip *gc, const void =
*data)
> +{
> +	struct of_gpio_xlate_ctx *ctx =3D (void *)data;

[Severity: Low]
Should of_gpiochip_match_and_xlate() cast away const on data to pass
results out of gpio_device_find()?

Commit faf6efd2e5e2 ("gpio: constify opaque pointer in gpio_device_find()
match function") constified that parameter to keep match callbacks
side-effect free, following 762c2e46c059 ("gpio: of: remove
of_gpiochip_and_xlate() and struct gg_data").

Reusing of_find_gpio_device_by_xlate() and translating under gdev->srcu
would keep matching pure and avoid duplicating the OF matching logic.

[ ... ]

> +	ret =3D gc->of_xlate(gc, ctx->gpiospec, &of_flags);
> +	if (ret < 0) {
> +		ctx->err =3D ret;
> +		return 0;
> +	}

[ ... ]

> +	gdev =3D gpio_device_find(&ctx, of_gpiochip_match_and_xlate);
> +	if (!gdev)
> +		return ERR_PTR(ctx.err);

[Severity: Medium]
Can overwriting ctx->err here mask -EPROBE_DEFER with -EINVAL on
multi-bank OF GPIO controllers?

Drivers like spacemit_gpio_probe() register multiple gpio_chips against one
OF node in a loop, and of_gpio_threecell_xlate() returns -EINVAL for pins
on another bank.

If a consumer probes after bank 0 registers but before the target bank
does, bank 0 overwrites ctx.err with -EINVAL and the consumer fails
permanently instead of deferring.  of_get_named_gpiod_flags() avoids this
by returning -EPROBE_DEFER whenever of_find_gpio_device_by_xlate() fails.

[ ... ]

> diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
> index fe2d67c5f8a47..aeed9322ef88f 100644
> --- a/drivers/gpio/gpiolib.c
> +++ b/drivers/gpio/gpiolib.c
> @@ -1586,6 +1586,38 @@ struct gpio_device *gpio_device_find_by_fwnode(con=
st struct fwnode_handle *fwnod
>  }
>  EXPORT_SYMBOL_GPL(gpio_device_find_by_fwnode);

[ ... ]

> +struct gpio_device *
> +gpio_device_find_by_fwnode_args(const struct fwnode_reference_args *args,
> +				unsigned int *offset, unsigned long *lflags)
> +{
> +	if (!args || !args->fwnode)
> +		return ERR_PTR(-EINVAL);
> +
> +	if (is_of_node(args->fwnode))
> +		return of_gpio_device_find_by_fwnode_args(args, offset, lflags);
> +
> +	if (is_software_node(args->fwnode))
> +		return swnode_gpio_device_find_by_fwnode_args(args, offset, lflags);
> +
> +	return ERR_PTR(-ENOENT);
> +}

[Severity: Medium]
Should gpio_device_find_by_fwnode_args() dispatch on the consumer fwnode
rather than the provider node args->fwnode?

Software-node GPIO references can target OF or ACPI GPIO controllers (as
supported by software_node_get_reference_args() and
swnode_get_gpio_device()) while still encoding Linux enum gpio_lookup_flags.

Dispatching on args->fwnode misroutes a software-node reference to an OF
controller into of_gpio_device_find_by_fwnode_args(), where
of_convert_gpio_flags() turns GPIO_OPEN_DRAIN (0x2, matching
OF_GPIO_SINGLE_ENDED) into GPIO_OPEN_SOURCE and drops GPIO_OPEN_SOURCE.

It also returns -ENOENT for software-node references targeting an ACPI
controller.  Matching gpiod_find_by_fwnode() by passing the consumer fwnode
to this exported API would select the right translator.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205064355.1375=
81-1-cyan2254650260@gmail.com?part=3D1
