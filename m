Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091730;
	b=Mye7Ge1j3wzjgPOwLRsG+wegSj/rrc0HytFQdsyBH+jTjzNG9pKgLWibZtrkuwiYWaS3
	 AmGSyhu8XasL/FMYtdcmU1M4oZZ/2lmfI23nAw9C67OwwHNZ3OTANONACL21Y2CUrDLtz
	 3j+ynlTmRH3go61sp/h+PqO8CIk4mT8WAuvQZXjaCkrzLIQEutAEk/OUoY1IzBWpp6piT
	 cBRkXUIN/iovn4Ywu8hQBRFb/L0EZJ1kXUaVNndSVvYB63lhsf1EmNuGMEalQ5IvwJVrk
	 33o9UqnOqYeKGjSdwD5aCroW/a1zEcyZPcso1r9Wh66uz7p4OOiKZPkQAYKAnxs8x3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091730;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iAnIBstd/NEOqXQD8x4Ip8WRqEhXafNUzDGi4A5AknE=;
	b=OTYXSUdqwGR50VAmb/qI/KpmV0KXgn6cZ3srs4y0fGm7Rf2VQHbWnOTD3Lqe+bddG6HU
	 35T9mAquWBRM3Q3nAIM0tguMUdWnvYTIII3azbXDXYtGiKlssbqdFxf+RKnQ6lVAJFB7q
	 iqyFxpoUNdPEEpC87JuLiR3WVK7Ji2fi1V1MQDsxUgG9Vbw6w2UPR2PJTASpmm6y8Zxsk
	 XZHIWRPy8+0anZcJuXYYZZMwfuF+y6OuClXyoOqL1ubFBTwD+fyjnQnfY8nMPI4+K8x7y
	 J5YKJez4LOGji4NfJkZnwB5yk4zbQ7IF8MpTS93lW5qKfcbdDx8VTu/3aI3+lLheNOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rdna0liG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DCEC606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 05:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rdna0liG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8581C1F000D9;
	Thu, 24 Dec 2026 05:55:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798091729;
	bh=iAnIBstd/NEOqXQD8x4Ip8WRqEhXafNUzDGi4A5AknE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rdna0liGbLuNGRAacZiCUojr3CE2OWoCL0f/PldGDiD+sr9iGMOPGqpMmKg1eCjaB
	 zbnFzUKayc8Ts8eqZXCSelpkXkMWhfu60gwW5uW+jg8RHgegMV5XIQrh01JxNP5Klx
	 zXSqiSrfohuxBRWSD3RLbQdCgU7uiX8mnYqUfk9Xkr+mOr3U/9ozZ2FMCz63wFBxUU
	 Nx5XkbyB2PUc7rvbBH/thRYsYlGOLfBH1wSeA6+vMvcyPbuCEkI1jClIjIe77HqkfM
	 JlyZE/2hOQ1wuMZ/0xlPwyM0OiY7bVKltBEh3J8mFLaBwCwpkD41UaXZvdIjZFMx/f
	 4V2bf9Rkfqy3Q==
Message-ID: <sashiko-outbox-286904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] gpio: mvebu: dispose of the IRQ mappings before
 removing the domain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261224054311.1173518-5-rosenp@gmail.com>
References: <20261224054311.1173518-1-rosenp@gmail.com>
 <20261224054311.1173518-5-rosenp@gmail.com>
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
Date: Thu, 24 Dec 2026 05:55:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpio: mvebu: UAF on freed gpio_device and orphaned irqaction
  on unbind
--

commit a9830472a8e8531b5c7bba536ea5d9b2621d4fd0
Author: Rosen Penev <rosenp@gmail.com>

gpio: mvebu: dispose of the IRQ mappings before removing the domain

This commit disposes of all mapped GPIO IRQs in mvebu_gpio_remove_irq_domai=
n()
before removing the generic IRQ chips and the IRQ domain.

> diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
> index 056de6f6153df..0db371489e2f6 100644
> --- a/drivers/gpio/gpio-mvebu.c
> +++ b/drivers/gpio/gpio-mvebu.c
> @@ -1338,6 +1338,9 @@ static void mvebu_gpio_remove_irq_domain(void *data)
>  			irq_set_handler_data(mvchip->bank_irq[i], NULL);
>  	}
> =20
> +	for (i =3D 0; i < mvchip->chip.ngpio; i++)
> +		irq_dispose_mapping(irq_find_mapping(domain, i));
> +
>  	irq_domain_remove_generic_chips(domain);
>  	irq_domain_remove(domain);
>  }

[Severity: Medium]
Can a concurrent request_irq() hit a use-after-free on gc->gpiodev before
irq_dispose_mapping() runs?

mvebu_gpio_probe() registers mvebu_gpio_remove_irq_domain() before
devm_gpiochip_add_data(), so devm tears down the gpiochip first.  Because
mvchip->domain is managed outside GPIOLIB_IRQCHIP, gpiochip_remove() frees
gdev while the IRQ mappings are still requestable via mvebu_gpio_irq_reqres=
().

CPU0                              CPU1
devm_gpio_chip_release()
  gpiochip_remove()
    gpio_device_put(gdev)
      kfree(gdev)
mvebu_gpio_remove_irq_domain()
  synchronize_rcu()
                                  request_irq()
                                    mvebu_gpio_irq_reqres()
                                      gpiochip_reqres_irq()
                                        gc->gpiodev->owner
                                          <-- use-after-free
  irq_dispose_mapping()

There is also a race if request_irq() passes gpiod_get_direction() inside
gpiochip_lock_as_irq() before gpiochip_remove() clears gdev->chip:
gpiochip_free_remaining_irqs() skips the line because GPIOD_FLAG_USED_AS_IRQ
is not yet set.

If gdev stays referenced (for example by a chardev fd), request_irq() then
installs desc->action after gpiochip_free_remaining_irqs() returns, and
irq_dispose_mapping() frees irq_desc with desc->action and any threaded IRQ
kthread still active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224054311.1173=
518-1-rosenp@gmail.com?part=3D4
