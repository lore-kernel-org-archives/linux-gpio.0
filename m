Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180977;
	b=jXBBSmoeGtE8S4qib0z0XeXFsxmNyu8ZukMxxYCMDflOLdinrASuQV68Z3jL7Hxj1eVG
	 8W4rLbngSFL/C4bRZWkX6x9Ez4qf+tzWICnawerRW92RLR8Q5Md0EmLlpZSLiVpFb9ZxB
	 N+rC+ou82MG51NdN93VhV4smtFKT+XI3miXRCXk7EyPE2Io4SZKXtaCM13ZBfAW9J9BEL
	 86zf3uDJs67NirCCZbryuSDUkQO9uDRtqrztnQb0wJ9jodPM2/fU3CE9Yi/1RwO0BbKjN
	 tqw3uQz2yMnJXdAcs6xezGr1SbGbGqMTiDLSZyt4YTkddYse8aQgqqIC+VegGPHwLJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180977;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f84cuMFD4fyC9ueiUddsjB8IEdcoYkY1BO6v59q+kiE=;
	b=goSHZtkEJeQwwpYJq7DrOiP9N8IbA9POq2JTCH8u6oJjSJBXsZWgSEyfqKfDE4kwBWnV
	 aZyWeWjMm5e/AeVGITmUIQlcFHaEQECZV7UwEdgT2sENgFR9ixLZMAMze13a0+u0E5/RF
	 8Cn/zy5vUoqj6JCpiwSvtRbFGm/fLHjDNIkW1qYP7gFloolgk5PClPuCK+83fUCyyfgmX
	 mCx5lbEKtbgdl1R5IdYdJzR4M1Pn5Bw0lBnvTmTqPQ+Sx6YCl1BnhaGOYgdBWamyGp51w
	 /QC+09A0fRwWKRNt+V3YhkxFBkM5BdSmup5IhJaKQ2h02woxYHJqBswzcbVLoc46KOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBPnBGFl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D489606A32E
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 16:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBPnBGFl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 689D61F00936;
	Sun, 13 Dec 2026 16:56:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180977;
	bh=f84cuMFD4fyC9ueiUddsjB8IEdcoYkY1BO6v59q+kiE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=HBPnBGFlM7Cn8eN7KnaV6cvXqtWqrTk0FwlH5SmGA8bgdyAbBJlgStxSrgMlMW95m
	 dUz3tUozY2UKwcVeC4PwHTEgJBz9PJwiOJkEoj7K6IoevFBN9HDSNDdWACD3c2egiH
	 33+FFMPs/EsYKn1gA8e+y+vRsHBiQHuJkKWk8Ed56TCD+eM1ryUjsaEJzDx/4zwsne
	 UU/MBH9YeApYyfT0HFAt1Q4bIm6MM7GmZrK4uMOSHqGw3FyrWcChccqHLikYLbDoWL
	 iimKMvZZeP3fPO4kH373BlHYNMHiQZNlqyW06zXm/ujXERX8q+fpqP74nZDp+WYZNQ
	 UG2IyYlEQ7BLg==
Message-ID: <sashiko-outbox-267000@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 7/9] gpio: mpc8xxx: Drop stale remove callback and
 mask IRQs before free_irq()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-gpio@vger.kernel.org
In-Reply-To: <20261213164134.3360665-8-lee@kernel.org>
References: <20261213164134.3360665-1-lee@kernel.org>
 <20261213164134.3360665-8-lee@kernel.org>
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
Date: Sun, 13 Dec 2026 16:56:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpio: mpc8xxx: mpc8xxx_irq_mask_all() omits MMIO readback flush
--

commit a83f37d91b37978af7474ea14c77b0f366fedf29
Author: Lee Jones <lee@kernel.org>

gpio: mpc8xxx: Drop stale remove callback and mask IRQs before free_irq()

This commit drops the stale mpc8xxx_remove() callback and adds a devm
cleanup action to mask and acknowledge all GPIO IRQs under a teardown flag
before free_irq() detaches from the shared parent interrupt.

> diff --git a/drivers/gpio/gpio-mpc8xxx.c b/drivers/gpio/gpio-mpc8xxx.c
> index 54ac69f96628e..c3c72b3949dda 100644
> --- a/drivers/gpio/gpio-mpc8xxx.c
> +++ b/drivers/gpio/gpio-mpc8xxx.c

[ ... ]

> @@ -320,6 +322,26 @@ static const struct of_device_id mpc8xxx_gpio_ids[] =
=3D {
>  };
>  MODULE_DEVICE_TABLE(of, mpc8xxx_gpio_ids);
> =20
> +static void mpc8xxx_irq_mask_all(struct mpc8xxx_gpio_chip *mpc8xxx_gc,
> +				 bool teardown)
> +{
> +	unsigned long flags;
> +
> +	raw_spin_lock_irqsave(&mpc8xxx_gc->lock, flags);
> +	if (teardown)
> +		mpc8xxx_gc->irq_teardown =3D true;
> +	gpio_generic_write_reg(&mpc8xxx_gc->chip,
> +			       mpc8xxx_gc->regs + GPIO_IMR, 0);
> +	gpio_generic_write_reg(&mpc8xxx_gc->chip,
> +			       mpc8xxx_gc->regs + GPIO_IER, 0xffffffff);
> +	raw_spin_unlock_irqrestore(&mpc8xxx_gc->lock, flags);
> +}

[Severity: Low]
Should mpc8xxx_irq_mask_all() read back GPIO_IMR or GPIO_IER via
gpio_generic_read_reg() before unlocking to flush posted MMIO writes?

On arm64 Layerscape and QorIQ SoCs (for example fsl-ls1028a, where GPIO
controllers share a level-triggered GIC line), ioremap() maps registers as
PROT_DEVICE_nGnRE, so the writes can remain posted after unlocking.

Without a readback, the shared line can still be asserted when free_irq()
detaches on unbind, causing a transient spurious interrupt on a sibling
controller.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213164134.3360=
665-1-lee@kernel.org?part=3D7
