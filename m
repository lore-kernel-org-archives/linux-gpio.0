Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828156;
	b=lvBgDsOXOIYFdRm9r+IPbwDjBY3hyav1bkDFUAr7/uwTNi7mS0yYfMLJTN/YX5s0Leb6
	 kvrNDYL1PpdDykP9CslUB+7jJWZ+W81zopbMvVUqrWPngo1Ue6pm1fbO7yY6yhCVEyKc2
	 3arZP3L30E/BIYFTP6hjs9Kb/EduLd3FT5qg9CySqhJauiNQe35LKssbzoZYolGbdGbJn
	 FOKrQ80tmYjXErMdAJBVcZ7tjQqX1m1lLy4Rgw7ZV/yqAbG7g/Z4Obbs8oUc17F0acMNe
	 qJuOrjtft7+2Lri7ndlE17vlqOABL6rtbHdHtbFd7NuTGx5CultoKVzRkdPoDZW+ImQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828156;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z1GSUOZN6LqT9Mij+HTUJTBHw1Vq9VBMwkMny1TTHs0=;
	b=OUcQibgF0L9I/E+tjafuwpEHh9JJKr6Lrk1ASDNLfo/wYy3fMgdUgLQrUeH1/sO8sU+W
	 6uYLkntnbGVSDaveaXiomo5jIgEiOzw6Ro7RORsCxv5LcOffDghcrwhIX/jLsERrIwFuU
	 TLmDdRnTI3bvDuBmN3tghUZnOGnuP8lX848n7HJ1X6iNrGj877c0AlcpjGPe68kKuhny/
	 ZY/c4gpEAwOfu83V4ACDFvf6tmx5cYK1ee55dcdpR8X0A9asV6IyxQc/ZxdxpyGxPkzL0
	 lFvib936YibECrST2wkoVM2z/22DTVQxpZnUfvaSp+9L3MvZ7BQlWQhyAUlhWpPy1GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNxT3UHP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C6F606A31D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 14:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNxT3UHP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1C611F0092B;
	Wed,  9 Dec 2026 14:55:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828155;
	bh=z1GSUOZN6LqT9Mij+HTUJTBHw1Vq9VBMwkMny1TTHs0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=VNxT3UHPJ5Yzp01EAG6CNMI5EsB+cTMp0fTExK7hd/7oEvhbeoyhUmSaPLzW9yA4z
	 ejq0RAo7UmtUFjIRNgyYPKtcvlSvqq4GTsgTvX3VHwP9Zmg2Z5d62QUkWFFtOdbtPC
	 lk+csP1JN/EPeZmtLS9FweWhyW9AIwEgTYhQBhm5iYmluggsWNvtmoZd1OZ7YtweQO
	 T2hA3SAAtxFJXL7a9qmZtjxowGpHjn6ZK7bNcKAH4MnUCluhWSNyZ4xjU4U8qaZ865
	 6JN295A5fDirGDfiH3iLj3S8mlcUQ1sdt+INxNi2z/e0hjKPeVCd16oaTDwfXJL2ms
	 SztzqOE6HLxuw==
Message-ID: <sashiko-outbox-258979@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] gpio: pca953x: Fix TCA6418 interrupt handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maria Garcia" <mariagarcia7293@gmail.com>, linux-gpio@vger.kernel.org
In-Reply-To: <20261209143321.95348-3-mariagarcia7293@gmail.com>
References: <20261123113234.197852-1-mariagarcia7293@gmail.com>
 <20261209143321.95348-1-mariagarcia7293@gmail.com>
 <20261209143321.95348-3-mariagarcia7293@gmail.com>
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
Date: Wed, 09 Dec 2026 14:55:55 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] gpio: pca953x: pca953x_regcache_sync() unmasks TCA6418 IRQs
  before INT_LVL
- [Medium] gpio: pca953x: pca953x_irq_pending() drops TCA6418 IRQs on
  INT_STAT error
- [Medium] gpio: pca953x: missing TCA6418 CFG register setup in
  pca953x_irq_setup()
- [Low] gpio: pca953x: wrong TCA6418 register order in
  pca953x_irq_bus_sync_unlock()
--

commit 60ed741407bef04a1d168e41555895dbd34d2130
Author: Maria Garcia <mariagarcia7293@gmail.com>

gpio: pca953x: Fix TCA6418 interrupt handling

This commit adds TCA6418-specific interrupt configuration, status clearing,
and edge-type validation in pca953x_irq_bus_sync_unlock(),
pca953x_irq_set_type(), pca953x_irq_pending(), and pca953x_irq_setup().

> diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
> index 8d9f5563e222a..4f2414d1e1c6f 100644
> --- a/drivers/gpio/gpio-pca953x.c
> +++ b/drivers/gpio/gpio-pca953x.c
> @@ -910,6 +910,12 @@ static void pca953x_irq_bus_sync_unlock(struct irq_d=
ata *d)
> =20
>  		/* Unmask enabled interrupts */
>  		pca953x_write_regs(chip, PCAL953X_INT_MASK, irq_mask);
> +	} else if (PCA_CHIP_TYPE(chip->driver_data) =3D=3D TCA6418_TYPE) {
> +		/* 0 =3D falling edge, 1 =3D rising edge */
> +		pca953x_write_regs(chip, TCA6418_GPIO_INT_LVL, chip->irq_trig_raise);
> +
> +		/* Unmask enabled interrupts */
> +		pca953x_write_regs(chip, TCA6418_GPIO_INT_EN, chip->irq_mask);
>  	}

[Severity: Medium]
Does pca953x_regcache_sync() also need a TCA6418_TYPE branch to restore
TCA6418_GPIO_INT_LVL before TCA6418_GPIO_INT_EN on resume?

When pca953x_suspend() powers down chip->regulator, the hardware resets to
falling-edge polarity (0x00).  On resume, pca953x_restore_context()
re-enables chip->client->irq and calls regcache_sync(), which restores
cached registers in ascending address order and therefore writes
TCA6418_GPIO_INT_EN (0x1a..0x1c) before TCA6418_GPIO_INT_LVL (0x26..0x28).
This transiently unmasks rising-edge lines with falling-edge polarity and
then flips polarity while unmasked, which can trigger spurious interrupts
or miss edges during resume.

[ ... ]

> @@ -917,6 +923,10 @@ static void pca953x_irq_bus_sync_unlock(struct irq_d=
ata *d)
>  	if (ret)
>  		goto out;
> =20
> +	/* (in/out logic is inverted on TCA6418) */
> +	if (PCA_CHIP_TYPE(chip->driver_data) =3D=3D TCA6418_TYPE)
> +		bitmap_complement(reg_direction, reg_direction, gc->ngpio);
> +
>  	bitmap_or(irq_mask, chip->irq_trig_fall, chip->irq_trig_raise, gc->ngpi=
o);
>  	bitmap_or(irq_mask, irq_mask, chip->irq_trig_level_high, gc->ngpio);
>  	bitmap_or(irq_mask, irq_mask, chip->irq_trig_level_low, gc->ngpio);

[Severity: Low]
Can writing TCA6418_GPIO_INT_EN before switching output pins to input
trigger spurious interrupts on open-drain lines?

gpiochip_lock_as_irq() allows an open-drain pin that is currently driven
low as a hardware output to be locked as an IRQ.  Unmasking
TCA6418_GPIO_INT_EN before pca953x_gpio_direction_input_unlocked()
releases the line lets the pull-up drive it high while a rising-edge IRQ
is already enabled.

Separately, during pca953x_irq_shutdown() both chip->irq_trig_raise and
chip->irq_mask are cleared, so writing TCA6418_GPIO_INT_LVL first flips a
rising-edge pin to falling edge while it is still unmasked in
TCA6418_GPIO_INT_EN, allowing a falling edge in that window to trigger a
spurious interrupt or IRQ_NONE.

[ ... ]

> @@ -1002,6 +1020,28 @@ static bool pca953x_irq_pending(struct pca953x_chi=
p *chip, unsigned long *pendin
>  			return false;
>  	}
> =20
> +	if (PCA_CHIP_TYPE(chip->driver_data) =3D=3D TCA6418_TYPE) {
> +		unsigned int stat;
> +
> +		ret =3D regmap_read(chip->regmap, TCA6418_INT_STAT, &stat);
> +		if (ret || !(stat & TCA6418_INT_STAT_GPI))
> +			return false;
> +
> +		ret =3D pca953x_read_regs(chip, TCA6418_GPIO_INT_STAT, pending);
> +		if (ret)
> +			return false;
> +
> +		/* Clear GPI_INT in INT_STAT */
> +		ret =3D regmap_write(chip->regmap, TCA6418_INT_STAT,
> +				   TCA6418_INT_STAT_GPI);
> +
> +		if (ret)
> +			return false;
> +
> +		bitmap_and(pending, pending, chip->irq_mask, gc->ngpio);
> +		return !bitmap_empty(pending, gc->ngpio);
> +	}

[Severity: Medium]
Does returning false when regmap_write() to TCA6418_INT_STAT fails drop
already-captured interrupts?

TCA6418_GPIO_INT_STAT is clear-on-read, so once pca953x_read_regs()
succeeds, pending holds the only record of which pins triggered.  On a
transient I2C write failure, returning false causes pca953x_irq_handler()
to skip dispatching those events and return IRQ_NONE without logging.
Logging the write error while still masking and returning pending would
avoid losing those interrupts.

[ ... ]

> @@ -1113,19 +1153,36 @@ static int pca953x_irq_setup(struct pca953x_chip =
*chip, int irq_base)
>  	if (!(chip->driver_data & PCA_INT))
>  		return 0;
> =20
> -	ret =3D pca953x_read_regs(chip, chip->regs->input, irq_stat);
> -	if (ret)
> -		return ret;
> +	if (PCA_CHIP_TYPE(chip->driver_data) =3D=3D TCA6418_TYPE) {
> +		/* Ensure all interrupts are masked and stale flags cleared */
> +		bitmap_zero(irq_stat, gc->ngpio);
> +		ret =3D pca953x_write_regs(chip, TCA6418_GPIO_INT_EN, irq_stat);
> +		if (ret)
> +			return ret;
> +		ret =3D pca953x_read_regs(chip, TCA6418_GPIO_INT_STAT, irq_stat);
> +		if (ret)
> +			return ret;
> =20
> -	/*
> -	 * There is no way to know which GPIO line generated the
> -	 * interrupt.  We have to rely on the previous read for
> -	 * this purpose.
> -	 */
> -	ret =3D pca953x_read_regs(chip, chip->regs->direction, reg_direction);
> -	if (ret)
> -		return ret;
> -	bitmap_and(chip->irq_stat, irq_stat, reg_direction, gc->ngpio);
> +		/* Clear TCA6418_INT_STAT */
> +		ret =3D regmap_write(chip->regmap, TCA6418_INT_STAT,
> +				   TCA6418_INT_STAT_GPI);
> +		if (ret)
> +			return ret;
> +	} else {

[Severity: Medium]
Should pca953x_irq_setup() also configure register 0x01 (CFG) with
GPI_IEN (BIT(1)) and INT_CFG (BIT(4))?

The TCA6418 register map matches the sibling TCA8418
(drivers/input/keyboard/tca8418_keypad.c) and ADP5588
(drivers/input/keyboard/adp5588-keys.c), where CFG resets to 0x00.
Without GPI_IEN set, GPIO interrupts do not assert the external INT pin
after a cold reset or power-off suspend/resume; without INT_CFG set, an
interrupt arriving between reading TCA6418_GPIO_INT_STAT and clearing
TCA6418_INT_STAT will not generate the 50 us deassert-and-reassert pulse
needed for edge-triggered host IRQs.

Permitting non-volatile read/write access to register 0x01 in
tca6418_check_register() and programming those bits here would also let
regcache_sync() restore CFG on resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209143321.9534=
8-1-mariagarcia7293@gmail.com?part=3D2
