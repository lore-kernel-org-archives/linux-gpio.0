Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762750;
	b=dg6yu1k/Ip88syA8H4gmDALPNQhSCYs3gnsA8qBE96ITmXlJNYWxi4o8/IxCeOcL1Afo
	 8x1MzoKQx83DooL3Eax8E9g+oa9Tz0anBZ7oYsvUXmoWw8+FLq2jUfZTDepPrD7ZgH8mZ
	 j/7V7Oq2+pfLGey3sHaoidWsQBwuApP3IDtBe2/k8ZK+76vmy6qZl4YLP1811c1yv26/1
	 JGOIAVDOfAY0MDugCr4js48dOGMyre9x3JtLiqDHlk1uy3Q4Vap6ogOTioroXc87XKueP
	 7rTIU/A1roarHv9+DFz6O7sAlwFTefHYlvP5nTSb22TZ1jB+H70MzPP8MK1j2VADuYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762750;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eYBI215lygRIkSe+VpLDtS4D1oevYNbPdps6j8aX9a4=;
	b=5q4m+j3NhNTxA9Q9VcAvcGJaQxktcR7j7TZ/B12cMJlVmFSvuP9+66XwRSWo0gVBHvXY
	 7xdCM60yXjYlRWNWZoluuRiaD4+fffS6VhfGf0A0DV0LqaElILrxEYvz+B32PkTfilvq/
	 D+BOVtTypxevrokBAf6FMNoUz6TlDxvwWKLsIqYjItB7N5/EP9Wvd96e457W1qssU8cVL
	 KMaYIWopZ8DTKkt2diFfJ17/u7gx8Pmm0NrcK+DYUGPWMVgpq7MY3QuT+8r7MQsk3b3Sx
	 wGzGWox+wM0VMTR0cX13bUQ2oq+qEAVfm6khUtCO7zzl23p/D5o7OB/Ywlf+kIv3yrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UggBdnM5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E29606A683
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 10:32:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UggBdnM5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99BC21F000D9;
	Sun, 20 Dec 2026 10:32:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797762749;
	bh=eYBI215lygRIkSe+VpLDtS4D1oevYNbPdps6j8aX9a4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UggBdnM5Uz8pMJU+OjgjWeD0XZlv/TBLmuNCw9MY7UcRHixVLMFRg2rpEVtByRXYG
	 S3ee9igOOHlMc3VPKNyle736DKZ5VxRBTbKyz+CaNo6jCEvJhsfZQ1pV1eXzvZD9z/
	 4TYKWkIQrZRdi6YZWIzoFsvD5kAgp7r66WOAjjPSo57OtCSvVa6dvbwhUi4H6zte9R
	 iJ4M/dWNsNDCEy0WKrN1Fk4PwCXIbnFn5X08MbN2PrjhSkG2wJsExfjcTGZnxdzrf7
	 zHRPA2PYv00RIlaLQs1gLhe43T3ne3rCgzP3cSN3IA9ry1Yixs4whGYGXxqvVVvuqk
	 4ff4defb2SvXw==
Message-ID: <sashiko-outbox-280260@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/9] gpiolib: shared: match reset-gpio against
 translated entry offset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pufan Jin" <cyan2254650260@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261220101410.70485-7-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com>
 <20261220101410.70485-7-cyan2254650260@gmail.com>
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
Date: Sun, 20 Dec 2026 10:32:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: shared: gpio_shared_dev_is_reset_gpio() does not bind
  gdev to entry
--

commit 464e9092cb2d42945260dc83ff9d7d943843d4bf
Author: Pufan Jin <cyan2254650260@gmail.com>

gpiolib: shared: match reset-gpio against translated entry offset

This commit reworks gpio_shared_dev_is_reset_gpio() to resolve the
reset-gpio software node via gpio_device_find_by_reference() and match
the resolved offset against entry->offset instead of comparing raw
devicetree arguments.

> diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
> index 8736045ef551b..8c7562a3df31f 100644
> --- a/drivers/gpio/gpiolib-shared.c
> +++ b/drivers/gpio/gpiolib-shared.c

[ ... ]

> @@ -405,62 +407,24 @@ static bool gpio_shared_dev_is_reset_gpio(struct de=
vice *consumer,

[ ... ]

> +	struct gpio_device *gdev __free(gpio_device_put) =3D
> +		gpio_device_find_by_reference(reset_fwnode, "reset-gpios",
> +					      &aux_args, &offset, NULL);
> +	if (IS_ERR(gdev))
> +		return false;
> =20
> -		fwnode_handle_put(ref_args.fwnode);
> -		fwnode_handle_put(aux_args.fwnode);
> +	scoped_guard(mutex, &entry->lock)
> +		match =3D (gpio_device_to_device(gdev) =3D=3D parent) &&
> +			(aux_args.fwnode =3D=3D entry->fwnode) &&
> +			(offset =3D=3D entry->offset);

[Severity: Medium]
Can gpio_shared_dev_is_reset_gpio() match a reset-gpio device to the
wrong bank's gpio_shared_entry on multi-bank controllers?

gdev is resolved from consumer's software node, and consumer->parent is
set to gpio_device_to_device(gdev) in __reset_add_reset_gpio_device(),
so gpio_device_to_device(gdev) =3D=3D parent only checks consumer
self-consistency and never verifies that entry belongs to gdev.

struct gpio_shared_entry only stores fwnode and offset, with no
gpio_device pointer or bank_id.  On multi-bank controllers that register
multiple gpio_chip instances under one firmware node (such as
gpio-brcmstb), each bank uses overlapping bank-relative offsets.

If two banks have shared entries at the same bank-relative offset, all
three conditions match on the wrong bank's entry.  That can bind
ref->fwnode to the wrong shared entry and drive the wrong GPIO line
(while leaving the other bank's lookup failing with -ENOENT).

Storing the owning gpio_device or bank_id in struct gpio_shared_entry
and matching it against gdev here would distinguish banks sharing one
fwnode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220101410.7048=
5-1-cyan2254650260@gmail.com?part=3D6
