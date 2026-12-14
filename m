Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263374;
	b=R901CP63VBegCz+GRtpd/ZDNYNiqZl/h1hbhrrCSUyOCaUNFvn4DSlyZod4yzw6yi2rN
	 /ATLa8jgaz0OWCvSSVIbvclZVJj2SAyV6YfVOjXiB1Q75LID22Xp2RgQhOrnZHTxrkvnl
	 Y430eMK3xt3x98eU7VEQSUxVg0okXzNWxY5jLjSaBedl3Dcwk78o2eTNy+uuAHnBopAiL
	 vdbESBeRT/Ttqb7IuAZ4igKoNFZpsZVCox8fsoH9YpN1eLfd1VN3BN2TU+W5F69aONgKT
	 qo+8wF+OMmImJ17AcA6jMytTkiZQUHHIWZkQR3dHIN5tqApSZ1DXiCPEAtNgsSHJ71w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263374;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tuYrObA7qFqp1orPWVyThl6O/HmEWXw+ikfw83/Ah9Y=;
	b=zHADKegbuO4bJ7Gb77IgczOGaBVfql+ppdIeNlanlaCDvwnt41ibhnOZRAIXabHKEWaz
	 RAjFXRUNg/cEnCTyJTsGv7pQz0uQpK9PJO5EQRPYbaajXkz3tqUffOcHYawc8AIr7nSFs
	 GzM1T0/B3nVB8no4i/xo8L5lV6r03K80vIe6wwvozr0ypgX/UA4AR837+FHGmIRQ3rw/y
	 9+4T43afa6iaatO2ZqO2FATFu5E4+hL+1JTLoZcT34h0f3xLxTi5WUyDOSN59ZZW43ev3
	 9oMulWioapc+xZGWKP98Q3yrB1G3g2nvHMIacMj1jVD+MwUim3ucWxSwowYY052haKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWxFCqWM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA2F5606A327
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 15:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWxFCqWM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A0C11F01565;
	Mon, 14 Dec 2026 15:49:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263374;
	bh=tuYrObA7qFqp1orPWVyThl6O/HmEWXw+ikfw83/Ah9Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KWxFCqWML1kewJ3ty3ZrWSdUUTDw99ziTfTKWwCwAVaU/SSHE9A8I1nNXP+sReDKz
	 zNwrcDWthMLKZwkdBwVfcbxMTJkprIVkSKAAGMTSC15JphHGpwTRm/e/Hw8dlmAfQY
	 ZeAzgtP9spIQtVjcBQdbkltguXWwE2nOnxCm0G0ojxaTQhaO9+uOdp0rjsxlGDSseP
	 DbatkBuYsGLs+5c/rnt7Csdd7/dkCHrlc5FtUpJHT8EunC6xlX0zwWXZK5KNGkIXXo
	 pP02tThU7mkkkX4g4dd4zo3g9bgTc2yXavOAswDOek+pVaVXXXmRqEbjr2skWGy1WK
	 MZ4HpcsvIxJHQ==
Message-ID: <sashiko-outbox-268926@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/5] gpio: pca953x: Re-check level-triggered lines
 when enabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexey Charkov" <alchark@flipper.net>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261214-pca953x-level-reenable-v4-3-8ad94586bc57@flipper.net>
References: <20261214-pca953x-level-reenable-v4-0-8ad94586bc57@flipper.net>
 <20261214-pca953x-level-reenable-v4-3-8ad94586bc57@flipper.net>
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
Date: Mon, 14 Dec 2026 15:49:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpio: pca953x: pca953x_irq_bus_sync_unlock() wakes disabled
  parent IRQ
- [Medium] gpio: pca953x: UAF of chip in pca953x_irq_bus_sync_unlock()
  after unlock
--

commit ac20ed2b63eb854f43377b3ab0f3cbcdda162614
Author: Alexey Charkov <alchark@flipper.net>

gpio: pca953x: Re-check level-triggered lines when enabled

This commit wakes the parent IRQ thread from pca953x_irq_bus_sync_unlock()
whenever a level-triggered line is enabled or an enabled line becomes
level-triggered, so pending active levels are not missed.

> diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
> index 977dfb4aea204..a4aa84f93ec97 100644
> --- a/drivers/gpio/gpio-pca953x.c
> +++ b/drivers/gpio/gpio-pca953x.c

[ ... ]

> @@ -905,7 +918,15 @@ static void pca953x_irq_bus_sync_unlock(struct irq_d=
ata *d)
>  		pca953x_gpio_direction_input_unlocked(&chip->gpio_chip, level);
> =20
>  out:
> +	mutex_unlock(&chip->i2c_lock);
> +
> +	recheck =3D chip->irq_level_recheck;
> +	chip->irq_level_recheck =3D false;
>  	mutex_unlock(&chip->irq_lock);
> +
> +	/* The chip only interrupts on input changes: check the levels just ena=
bled */
> +	if (recheck)
> +		irq_wake_thread(chip->client->irq, chip);
>  }

[Severity: Medium]
Can irq_wake_thread() wake pca953x_irq_handler() while chip->client->irq is
disabled?

irq_wake_thread() wakes the threaded handler without checking
irqd_irq_disabled(), while pca953x_save_context() relies on
disable_irq(chip->client->irq) to quiesce the IRQ thread before enabling
cache-only mode and disabling chip->regulator in pca953x_suspend():

CPU0                            CPU1
pca953x_suspend()
  pca953x_save_context()
    disable_irq(client->irq)
                                enable_irq()
                                  pca953x_irq_bus_sync_unlock()
                                    irq_wake_thread(...)
                                pca953x_irq_handler()
                                  pca953x_irq_pending()
    regcache_cache_only(..., true)
  regulator_disable(...)
                                  handle_nested_irq()  <-- suspended

If pca953x_irq_handler() wakes after regcache_cache_only() is set,
pca953x_irq_pending() runs before the irqd_irq_disabled() check at the
bottom of the loop, failing volatile register reads with -EBUSY and
calling irq_finalize_oneshot() on the suspended parent IRQ controller.

[Severity: Medium]
Can reading chip->client->irq after unlocking chip->irq_lock cause a
use-after-free?

When enable_irq() reaches pca953x_irq_bus_sync_unlock(),
__irq_put_desc_unlock() has already released desc->lock, leaving
chip->irq_lock as the only lock blocking unbind teardown:

CPU0                            CPU1
enable_irq()
  ...
  pca953x_irq_bus_sync_unlock()
    mutex_unlock(&chip->irq_lock)
                                gpiochip_remove()
                                  gpiochip_free_remaining_irqs()
                                    free_irq()
                                devres_release_all()  <-- frees chip
    irq_wake_thread(chip->client->irq, chip)  <-- use-after-free

Calling irq_wake_thread() before releasing chip->irq_lock would avoid
dereferencing chip after the unlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-pca953x-le=
vel-reenable-v4-0-8ad94586bc57@flipper.net?part=3D3
