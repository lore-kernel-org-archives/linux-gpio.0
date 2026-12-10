Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913217;
	b=NciUT8UJfNshpzbwWC5jihWnqaQVLCmgqdkFSsvj1kJqNd5b4rbFTozmPPTzfMtgCt1+
	 MOT+E2WKhrXIF10eBh8uqOOfrCR4Ol0csIW3ZpUbKK3BpDipLjVh+EntjQTAY3OHHzzvO
	 QgHDdcoBBakuyx6+5z0aDg7CY4dmkAKAtp2dTOwkp3FC4V7Vf61NRiaSo3PdJ4F6Gr1kF
	 h6yiia6REK7BU0wc8Q4Y7l0DnnhvTngxBA384s4BJCAMcyNkFq/hUBw1ieiV8+D4u8HBu
	 zuwrQ4li7n6r5NnrwfHQDEW62qwkKqxI+MNXxuxEJxf4657qHSh+r5J02h7IWSVuTBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913217;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=njme/ciHfyOrySnCEOJNbWmstqLAAB1D6g9OgpWcKJY=;
	b=TxCO+WpwrXC2zihLedlTs3gPayrfLjSidBb1nIPni2LdijTibR6ZOFKEktAFtTegkAg0
	 mtZhsWWacNeGOafsinAJBmHIc0WUyhjAcMwXXghZHFQYnzfNEQS7kkndJ5NWJTbShh9qb
	 sI7Jt/tU6IhoUFyxxjTBQjQjRMT1kg0DuLzy0OadNkEruzgnrmUiMGXs9Bint9NLqkm3T
	 GjEhqTm7urh4Q1VZI9Zd33gNtDBC7fioBplQ4d1ff9p95MyQ+/V/cliONF19WoMczF6f0
	 7/EAjcAe7wnnHPLCdicKNWLfTkmjh0wtzsp4ztv8NxXfWBiq/ByibVSx+3xG1uUKr4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mEeLnEUv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2999E606A32D;
	Thu, 10 Dec 2026 14:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mEeLnEUv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD2501F0092B;
	Thu, 10 Dec 2026 14:33:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913217;
	bh=njme/ciHfyOrySnCEOJNbWmstqLAAB1D6g9OgpWcKJY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mEeLnEUvq//oFYg6JcF+trWLrcG8M/nLn2X9Xb5HVE+/zYqqlfY7k6yEYcH1cFYYA
	 dbHhjykax3H8IiElwFpNxPp3fHJMq4IiSmamQpu6q7JI6EPjA3gfm82D/v52wlOWq8
	 FZ+4V/vfiqRruo2zjMzZ6jxdKE2rAP04shiT7L1lxopBndiu73s9cYdweeLwRn0gUN
	 Z9IOo7fG7v+r1FgFZKc5moKWgse+1bMUmlRlpHEUB4KgeT2E/S6dfF+0M9GZKvuK+b
	 kI8Lc5E7tvWn1bG2gQxREN9mFPcHL81nHCfSJg7XDOELGr6Y+SEs/x7stsS2RUMFVA
	 GnyOHMOyVafNQ==
Message-ID: <sashiko-outbox-261300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] ASoC: wm8962: add GPIO interrupt controller
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Laurentiu Mihalcea" <laurentiumihalcea111@gmail.com>
Cc: linux-sound@vger.kernel.org, linux-gpio@vger.kernel.org
In-Reply-To: <20261210135627.1031-3-laurentiumihalcea111@gmail.com>
References: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
 <20261210135627.1031-3-laurentiumihalcea111@gmail.com>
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
Date: Thu, 10 Dec 2026 14:33:36 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ASoC: wm8962: missing runtime PM breaks GPIO IRQ masking and
  idle delivery
- [High] ASoC: wm8962: UAF and NULL domain race in wm8962_irq() on
  gpiochip teardown
- [Medium] ASoC: wm8962: wm8962_init_gpio() registers irqchip when
  wm8962->irq is 0
- [Low] ASoC: wm8962: wm8962_irq_chip leaves .name and .irq_print_chip
  unset
--

commit d0db6acca4696b0672ff210e96b9a716c3625606
Author: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>

ASoC: wm8962: add GPIO interrupt controller support

This commit adds GPIO interrupt controller support for the WM8962 codec's
GPIO5 and GPIO6 pins under CONFIG_SND_SOC_WM8962_IRQ.

> diff --git a/sound/soc/codecs/wm8962.c b/sound/soc/codecs/wm8962.c
> index 8023ac36c83b8..5ea5b8d285777 100644
> --- a/sound/soc/codecs/wm8962.c
> +++ b/sound/soc/codecs/wm8962.c

[ ... ]

> @@ -3226,6 +3257,27 @@ static irqreturn_t wm8962_irq(int irq, void *data)
>  				   msecs_to_jiffies(250));
>  	}
> =20
> +#ifdef CONFIG_SND_SOC_WM8962_IRQ
> +	int nirq;
> +	struct gpio_chip *gc =3D &wm8962->gpio_chip;
> +
> +	if (active_1 & WM8962_GP5_EINT) {
> +		nirq =3D irq_find_mapping(gc->irq.domain, 4);
> +		if (likely(nirq > 0))
> +			handle_nested_irq(nirq);
> +		else
> +			dev_warn(dev, "Unmapped GP5 interrupt\n");
> +	}
> +
> +	if (active_1 & WM8962_GP6_EINT) {
> +		nirq =3D irq_find_mapping(gc->irq.domain, 5);
> +		if (likely(nirq > 0))
> +			handle_nested_irq(nirq);
> +		else
> +			dev_warn(dev, "Unmapped GP6 interrupt\n");
> +	}
> +#endif /* CONFIG_SND_SOC_WM8962_IRQ */

[Severity: High]
Can wm8962_irq() hit a use-after-free on gc->irq.domain when the gpiochip
is removed?

wm8962_i2c_probe() calls devm_request_threaded_irq() before
devm_snd_soc_register_component(), so on device removal or ASoC card
unbind, wm8962_remove() tears down the gpiochip while wm8962_irq() is
still active.  wm8962_free_gpio() calls gpiochip_remove() without masking
WM8962_IM_GP5_EINT | WM8962_IM_GP6_EINT or synchronizing wm8962->irq, and
freeing the child IRQs only waits on child threads, not the parent
wm8962_irq() thread:

CPU0                                CPU1
----                                ----
                                    wm8962_irq()
                                      wm8962_irq_status_masked(...)
wm8962_remove()
  wm8962_free_gpio()
    gpiochip_remove()
      gpiochip_irqchip_remove()
        irq_dispose_mapping()
        irq_domain_remove()
          kfree(gc->irq.domain)
                                      irq_find_mapping(gc->irq.domain, 4)
                                        <-- use-after-free

If irq_find_mapping() completes just before irq_dispose_mapping(),
handle_nested_irq() can also dereference a NULL irq_desc.  In addition, if
gc->irq.domain is NULL during card rebind, irq_find_mapping() falls back
to irq_default_domain and can invoke an unrelated system IRQ.

Masking GP5/GP6 interrupts and calling synchronize_irq(wm8962->irq) before
gpiochip_remove() (and guarding gc->irq.domain while the gpiochip is
absent) would avoid this race.

[ ... ]

> +static void wm8962_irq_bus_sync_unlock(struct irq_data *d)
> +{
> +	struct gpio_chip *gc =3D irq_data_get_irq_chip_data(d);
> +	struct wm8962_priv *wm8962 =3D gpiochip_get_data(gc);
> +	u32 val;
> +
> +	bitmap_to_arr32(&val, wm8962->irq_mask, WM8962_MAX_GPIO);
> +
> +	regmap_update_bits(wm8962->regmap,
> +			   WM8962_INTERRUPT_STATUS_1_MASK,
> +			   WM8962_IM_GP5_EINT | WM8962_IM_GP6_EINT,
> +			   val);
> +
> +	mutex_unlock(&wm8962->irq_lock);
> +}

[Severity: High]
Will unmasking and delivering GPIO5/GPIO6 interrupts work when the codec
is runtime-suspended?

At the end of wm8962_i2c_probe() and in wm8962_runtime_suspend(), the
driver puts wm8962->regmap into cache-only mode and disables the codec
regulators and MCLK.  Because wm8962_irq_bus_sync_unlock() does not resume
the device and wm8962_init_gpio() does not call irq_domain_set_pm_device()
on the IRQ domain, regmap_update_bits() only updates the regcache while
suspended and the powered-down codec cannot generate GPIO interrupts when
audio is idle.

Even on boards with always-on regulators, wm8962_irq() calls
pm_runtime_resume_and_get(), which runs wm8962_runtime_resume() ->
wm8962_reset() and clears volatile WM8962_INTERRUPT_STATUS_1 before
wm8962_irq_status_masked() reads it, dropping the interrupt as IRQ_NONE.

Calling irq_domain_set_pm_device() on the IRQ domain with component->dev
after gpiochip_add_data() (or managing runtime PM in custom IRQ resource
callbacks and wm8962_irq_bus_sync_unlock()) would keep the codec active
while GPIO IRQs are in use.

[ ... ]

> +static const struct irq_chip wm8962_irq_chip =3D {
> +	.irq_mask		=3D wm8962_irq_mask,
> +	.irq_unmask		=3D wm8962_irq_unmask,
> +	.irq_bus_lock		=3D wm8962_irq_bus_lock,
> +	.irq_bus_sync_unlock	=3D wm8962_irq_bus_sync_unlock,
> +	.flags			=3D IRQCHIP_IMMUTABLE,
> +	GPIOCHIP_IRQ_RESOURCE_HELPERS,
> +};

[Severity: Low]
Does wm8962_irq_chip need .name set (for example, "wm8962")?  With both
.name and .irq_print_chip left NULL on an IRQCHIP_IMMUTABLE chip,
/proc/interrupts prints "-", /sys/kernel/irq/<N>/chip_name is empty, and
irq debugfs and __setup_irq() error logs print "(null)".

[ ... ]

> @@ -3599,6 +3718,15 @@ static void wm8962_init_gpio(struct snd_soc_compon=
ent *component)
>  	else
>  		wm8962->gpio_chip.base =3D -1;
> =20
> +#ifdef CONFIG_SND_SOC_WM8962_IRQ
> +	struct gpio_irq_chip *girq =3D &wm8962->gpio_chip.irq;
> +
> +	girq->threaded =3D true;
> +	girq->init_valid_mask =3D wm8962_irq_init_valid_mask;
> +
> +	gpio_irq_chip_set_chip(girq, &wm8962_irq_chip);
> +#endif /* CONFIG_SND_SOC_WM8962_IRQ */

[Severity: Medium]
Should this gpio_irq_chip setup be guarded with if (wm8962->irq)?

wm8962_i2c_probe() treats the parent IRQ as optional and clears
wm8962->irq if requesting it fails.  Registering wm8962_irq_chip
unconditionally lets consumers request GPIO5/GPIO6 IRQs instead of
getting -ENXIO, even though no handler is installed to deliver them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210135627.1031=
-1-laurentiumihalcea111@gmail.com?part=3D2
