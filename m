Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000302;
	b=e1D4ShvSEwKGn6/gkTgKdtxB4C/WAzz9TuThiysPETC8djCZg8XHomNmIvncnI+QJRSR
	 dqK2EA9lhcoVUtqRK5HbVl50z+cWuA8ezKNixG0ZLp5RewV57A6m+OXmMjO9K48v2cC5Q
	 PYaZzctHFPmc6l3dH3D9M5+VKhaQwY4rbKWSJ4ae2CoIZFfXopehw1I6XXtPYPMyHC+Qa
	 QTgYn/0yJbrzINjzVyuh2AGSK3Xjr5Tal6kx9xrmsQpFsi66ZEk4usYIhNRWfFdf0n05L
	 1rQMpmdw26zsOghDk4jKS/NXl8dnEwuntdGi0KuVoTyCH9t+zXE77VH6Ovl+RGXyWPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000302;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3LHyoTvnkZ3oz0YloNj8rgycudKstWnLwq6apv+3VG4=;
	b=aw1qFXypYyFf/8K7fCP5sRgVAL5RQPTS8zNbaqBRd6erbgtKhl5Lpwzdzx76N8mVkBRG
	 tnqX8qqNhpGzev0seiJDuFoz1PKIbyPbjdH+PfFWCwwf8bKjP3KnOAss3QwkCRZM5ZH/g
	 RCTDMSmruLVqXDu6ldNWqZbp3dP/uj+io5iXrmhsq7dGhvFLL/qZ2ByIKP4Iqke/Ty6mT
	 VZLLgBtvygGGhKQeejwmB8HQ2flx3PXXTLUzI8g9841EOSJt0rD8qgLNHeyIwbZI+RsLj
	 PpKAG8H+SM8252yAayQ88yJviNhRJC5coewVIGzOA+XUNnReZjYVDgt4N6m58kqxaHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUa7+ZsM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CF3606A335
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 14:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUa7+ZsM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CDD61F01562;
	Fri, 11 Dec 2026 14:45:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000302;
	bh=3LHyoTvnkZ3oz0YloNj8rgycudKstWnLwq6apv+3VG4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GUa7+ZsMtttH195GnTaoR2qOUSd8a0sgPm2bYF7zTz8Vb0JLlNTZbN9o0rH3jceHu
	 KQkEZx78J4uZlWbV5CQ7tIRcjKEM7mUi08lHJDwehxCTIs0Kyn4jCuiQ5MGhhUwurU
	 NepPD00e9kgYbQpKZOFMtrwZN90ZBwacE3ccuqhMSmO+e0mClvxUHgiArlPDSHEV4d
	 tRCXX4f4qnAIUoMP74hk9s62bmb0tDFK00+b7BNRd7y8ysSe1gMa2gkdvtMfOFOEBl
	 x87ofh4koHlw38BjTMHg3FR1r2ZVLby1x42UQXh/iRJuHpfdTx5JtbkE0ZxvaR3KKs
	 lQIjeTHwVdhjg==
Message-ID: <sashiko-outbox-263724@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] pinctrl: intel: Request the IRQ after registering
 the GPIO chip
Reply-To: sashiko-reviews@lists.linux.dev
To: "Timur Mirzoev" <timurholcim@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261211-pinctrl-intel-mask-before-irq-v2-1-e5bce16d4c98@gmail.com>
References: <20261211-pinctrl-intel-mask-before-irq-v2-1-e5bce16d4c98@gmail.com>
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
Date: Fri, 11 Dec 2026 14:45:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] pinctrl: intel: pad IRQs unmasked before devm_request_irq() on
  probe
- [Medium] pinctrl: intel: shared IRQ freed before gpiochip_remove()
  masks pads
--

commit 139a7a52c70598be05329740a0789f7ad9fb57d1
Author: Timur Mirzoev <timurholcim@gmail.com>

pinctrl: intel: Request the IRQ after registering the GPIO chip

This commit moves the devm_request_irq() call in intel_gpio_probe() from
before devm_gpiochip_add_data() to after it so that the GPIO IRQ domain
is created and intel_gpio_irq_init_hw() masks and clears pad interrupts
before the parent interrupt handler is registered.

> diff --git a/drivers/pinctrl/intel/pinctrl-intel.c b/drivers/pinctrl/inte=
l/pinctrl-intel.c
> index 51a86975909cf..c27a2086a659d 100644
> --- a/drivers/pinctrl/intel/pinctrl-intel.c
> +++ b/drivers/pinctrl/intel/pinctrl-intel.c
> @@ -1406,16 +1406,6 @@ static int intel_gpio_probe(struct intel_pinctrl *=
pctrl, int irq)
>  	pctrl->chip.add_pin_ranges =3D intel_gpio_add_pin_ranges;
>  	pctrl->irq =3D irq;
> =20
> -	/*
> -	 * On some platforms several GPIO controllers share the same interrupt
> -	 * line.
> -	 */
> -	ret =3D devm_request_irq(pctrl->dev, irq, intel_gpio_irq,
> -			       IRQF_SHARED | IRQF_NO_THREAD,
> -			       dev_name(pctrl->dev), pctrl);
> -	if (ret)
> -		return ret;
> -
>  	/* Setup IRQ chip */
>  	girq =3D &pctrl->chip.irq;
>  	gpio_irq_chip_set_chip(girq, &intel_gpio_irq_chip);
> @@ -1430,7 +1420,17 @@ static int intel_gpio_probe(struct intel_pinctrl *=
pctrl, int irq)
>  	if (ret)
>  		return dev_err_probe(pctrl->dev, ret, "failed to register gpiochip\n");
> =20
> -	return 0;
> +	/*
> +	 * Request the interrupt only now, when the IRQ domain exists and
> +	 * ->init_hw() has masked and cleared any pad interrupts left enabled
> +	 * by firmware.
> +	 *
> +	 * On some platforms several GPIO controllers share the same interrupt
> +	 * line.
> +	 */
> +	return devm_request_irq(pctrl->dev, irq, intel_gpio_irq,
> +				IRQF_SHARED | IRQF_NO_THREAD,
> +				dev_name(pctrl->dev), pctrl);
>  }

[Severity: High]
Can moving devm_request_irq() after devm_gpiochip_add_data() unmask pad
interrupts in GPI_IE before intel_gpio_irq() is registered on a shared
parent IRQ?

When the driver probes after late_initcall_sync (such as a modular build
or driver rebind), acpi_gpio_deferred_req_irqs_done is true.  Inside
devm_gpiochip_add_data(), gpiochip_add_irqchip() calls
acpi_gpiochip_request_interrupts() synchronously, which requests ACPI
_AEI interrupts and calls intel_gpio_irq_unmask() before
devm_request_irq() runs:

intel_gpio_probe()
  devm_gpiochip_add_data()
    ...
      acpi_gpiochip_request_interrupts()
        request_threaded_irq()
          intel_gpio_irq_unmask()  /* sets GPI_IE */
          <hardirq>
            sibling_irq_handler() -> IRQ_NONE
            note_interrupt()       <-- disables shared IRQ after storm
  devm_request_irq(..., intel_gpio_irq, ...)

On platforms where multiple controllers share a level-triggered parent
IRQ line, an asserted pad immediately fires on the already-enabled shared
IRQ while intel_gpio_irq() is not yet installed.  Sibling handlers return
IRQ_NONE until note_interrupt() disables the shared IRQ as spurious,
breaking interrupts for all controllers sharing that line.

[Severity: Medium]
On unbind, does registering devm_request_irq() after
devm_gpiochip_add_data() now free intel_gpio_irq() while pad interrupts
are still unmasked in GPI_IE?

Because devres runs release actions in reverse order, free_irq() removes
intel_gpio_irq() before gpiochip_remove() executes its blocking
synchronize_srcu() calls and finally masks active pad interrupts in
gpiochip_free_remaining_irqs() and acpi_gpiochip_free_interrupts():

device_unbind_cleanup()
  devm_irq_release()
    free_irq(irq, pctrl)           /* removes intel_gpio_irq() */
  devm_gpio_chip_release()
    gpiochip_remove()
      synchronize_srcu(...)
      <hardirq>
        sibling_irq_handler() -> IRQ_NONE
        note_interrupt()           <-- disables shared IRQ after storm
      gpiochip_free_remaining_irqs()
      gpiochip_irqchip_remove()    /* masks GPI_IE */

If a pad interrupt asserts during that teardown window on a shared parent
IRQ, remaining sibling handlers return IRQ_NONE until note_interrupt()
disables the shared IRQ for all other controllers sharing that line.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-pinctrl-in=
tel-mask-before-irq-v2-1-e5bce16d4c98@gmail.com?part=3D1
