Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997201;
	b=edcsESR4HUtAd2uo7zt5NMws6Hozml8sbVfYXa8k3yTWkcD8z1+CRvHG5n4S8bnLSPXR
	 YboePsSjS8APRoWTIh2vmiMQCjLUOgYACoDFoUgOeVaMhRYn2jv56VzRTeA/odPwwvLpW
	 uvKmyvdUz7DvW84RF0lOEKMf4mFbQT58lNlEQLvKYluqnZooU5SPiYBCIYY5u6NtJxKjI
	 tWC+AVjD+Fw6e9liL4han1/pVM56MiEYQjfoaOBViqGhKmVq6NBOXU8cIEsGHf59FEu4S
	 63ZxRa8lUg0GyzufCSTOfYKBubAt48gUHc3GmB5IMworZLXkw3lCjrdHijH2SEIcfUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997201;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=trYcbN3D0WOSS5IRMhE23D1gBAovLjh4+gZN0iVS3/g=;
	b=p8RLGLcNsEcgGrz6VYhb7bwY00RH1h4Gk08kncGUy8k4cgQC82T5b4tVrFPT/O3Vi3mM
	 0CbXlXmkMzFIE/5CfySd9DyJQ94Lg0iGS5FfjkDf2JJcRN8q4VzO+pbH2GFF3JF0vQ0Vz
	 yqJrn2EqbO1WTXlXh+f4sy36FFWzaHOmNAOZIX7ikkDPvJHy/i3O5LNZlr4ugsDsOgsOR
	 vblOnYc6OQM5LBtjNhHeJ0IHG8njHEz9KFEj9PUc2wklwKKple7sb/hWFax6EjQk5Lvb9
	 el8za7k8thUenus6MApNrxQA+jMbn94Ktu59EJ0LTyqZDUcMskw6NlzuOD27v+l85yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+xQcflC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D5E606A331
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 13:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+xQcflC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DECC1F00A07;
	Fri, 11 Dec 2026 13:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997201;
	bh=trYcbN3D0WOSS5IRMhE23D1gBAovLjh4+gZN0iVS3/g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C+xQcflCovnh6f+Iwvh9Y9SfTyYxBTj5hNZ8sG4Ilf1SkZQbPxC0Dw5QRNHAyrh41
	 zQGt3FNpIXHuBJ6Y0tOVLDpFrhyDKw/nAyD7qbWQCjsMufYhYsWSLOgEe/D1bZDxjT
	 nehQqeW5SnmdgegJfdojx77Kxi3VvnPoV7RPoOeM+Iuaki4o1lvY5CFR68aJxZR97R
	 93n7w3f3A/DDoWCQnqpefNNumlOfEXv4YB+KsRVmzEqKDUjVtu9dSNFIzFCcax4JOO
	 Nhm4sWjz0H8JYoeTmhSOqbiOk3t8ku++dgaRIBvOGKFtxbLSzLYnMOJd59R0Vd0kGT
	 PfU3kzZoILv5w==
Message-ID: <sashiko-outbox-263566@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] gpio: bcm-kona: Detach IRQ handlers and remove the
 domain on unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261211133814.20226-2-liguangshuo@mail.sdu.edu.cn>
References: <20261211133814.20226-1-liguangshuo@mail.sdu.edu.cn>
 <20261211133814.20226-2-liguangshuo@mail.sdu.edu.cn>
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
Date: Fri, 11 Dec 2026 13:53:20 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] gpio: bcm-kona: use-after-free of gpiodev in
  bcm_kona_gpio_remove()
- [Medium] gpio: bcm-kona: missing parent IRQ sync in
  bcm_kona_gpio_remove()
- [Low] gpio: bcm-kona: undisclosed spinlock init move in
  bcm_kona_gpio_probe()
--

commit 307987e073a73bd289b77f8bb380df4df11af7ad
Author: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

gpio: bcm-kona: Detach IRQ handlers and remove the domain on unbind

This commit adds a platform_driver remove callback to detach the parent
chained IRQ handlers, remove the GPIO chip, dispose of the IRQ mappings,
and remove the IRQ domain on unbind, and switches probe from
devm_gpiochip_add_data() to gpiochip_add_data().

> diff --git a/drivers/gpio/gpio-bcm-kona.c b/drivers/gpio/gpio-bcm-kona.c
> index a58084fd90200..abe8b687c8da7 100644
> --- a/drivers/gpio/gpio-bcm-kona.c
> +++ b/drivers/gpio/gpio-bcm-kona.c
> @@ -639,7 +639,8 @@ static int bcm_kona_gpio_probe(struct platform_device=
 *pdev)
> =20
>  	bcm_kona_gpio_reset(kona_gpio);
> =20
> -	ret =3D devm_gpiochip_add_data(dev, chip, kona_gpio);
> +	raw_spin_lock_init(&kona_gpio->lock);
> +	ret =3D gpiochip_add_data(chip, kona_gpio);

[Severity: Low]
Moving raw_spin_lock_init(&kona_gpio->lock) ahead of gpiochip_add_data()
fixes a probe-time lock ordering issue (DT GPIO hogs and device setup in
gpiochip_add_data() can acquire kona_gpio->lock), but the commit message
does not mention it.

It also remains after irq_domain_create_linear(), whose irq_chip
callbacks take kona_gpio->lock.  Should this be split into its own patch
initializing the lock before irq_domain_create_linear(), or at least
noted in the commit message?

[ ... ]

> +static void bcm_kona_gpio_remove(struct platform_device *pdev)
> +{
> +	struct bcm_kona_gpio *kona_gpio =3D platform_get_drvdata(pdev);
> +	unsigned int i;
> +
> +	for (i =3D 0; i < kona_gpio->num_bank; i++)
> +		irq_set_chained_handler_and_data(kona_gpio->banks[i].irq, NULL, NULL);

[Severity: Medium]
Can an in-flight bcm_kona_gpio_irq_handler() on another CPU crash or hit
a use-after-free during unbind?

irq_set_chained_handler_and_data(irq, NULL, NULL) clears handler_data
before replacing desc->handle_irq and does not wait for a running
chained handler to finish:

CPU0                                CPU1
bcm_kona_gpio_remove()
                                    bcm_kona_gpio_irq_handler()
                                      bank =3D irq_desc_get_handler_data(..=
.)
  irq_set_chained_handler_and_data(
      irq, NULL, NULL)
  ...
  irq_domain_remove(...)
    kfree(domain)
                                      generic_handle_domain_irq(
                                          bank->kona_gpio->irq_domain, ...)
                                        <-- use-after-free

If CPU1 enters the handler just before desc->handle_irq is replaced and
reads handler_data after CPU0 sets it to NULL, bank->kona_gpio->reg_base
triggers a NULL pointer dereference.  If CPU1 already read bank, it can
access the freed irq_domain and devres-managed reg_base/kona_gpio.

Masking the bank interrupts, calling irq_set_chained_handler(irq, NULL)
followed by synchronize_irq(irq), and clearing handler_data afterward
would prevent both races.

> +
> +	gpiochip_remove(&kona_gpio->gpio_chip);
> +	for (i =3D 0; i < kona_gpio->gpio_chip.ngpio; i++)
> +		irq_dispose_mapping(irq_find_mapping(kona_gpio->irq_domain, i));
> +
> +	irq_domain_remove(kona_gpio->irq_domain);
> +}

[Severity: Medium]
Does calling gpiochip_remove() before tearing down kona_gpio->irq_domain
leave gc->gpiodev open to a use-after-free?

Because this driver manages kona_gpio->irq_domain manually instead of
through GPIOLIB_IRQCHIP, gpiochip_remove() drops the last reference to
gdev and frees it while mapped virqs and the domain are still live:

CPU0                              CPU1
bcm_kona_gpio_remove()
  gpiochip_remove(...)
    gpio_device_put(gdev)
      gpiodev_release()
        kfree(gdev)
                                  request_irq(virq, ...)
                                    bcm_kona_gpio_irq_reqres()
                                      gpiochip_reqres_irq()
                                        gc->gpiodev->owner
                                          <-- use-after-free
  irq_dispose_mapping(...)
  irq_domain_remove(...)

In addition, a concurrent irq_create_of_mapping() for an hwirq already
passed by the disposal loop can trigger
WARN_ON(!radix_tree_empty(&domain->revmap_tree)) in irq_domain_remove().

Simply moving irq_domain_remove() ahead of gpiochip_remove() would break
gpiochip_free_remaining_irqs() -> bcm_kona_gpio_to_irq(); converting the
driver to struct gpio_irq_chip or setting .suppress_bind_attrs =3D true
would avoid this teardown race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211133814.2022=
6-1-liguangshuo@mail.sdu.edu.cn?part=3D1
