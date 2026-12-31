Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712057;
	b=jqjfHAUDDOj4mdnqyPyI8HJkEF+dIxDrH0cwZoqDgaV0SfV7Kq3c+s/Z2hfUci44lpaq
	 DcU+tzQSluo/U11GOQKdqRtoGxn6E8RPVOzcoZs279OHVBYWmndTjnOBKbNJ501+e47nJ
	 yqwBASVdR4vSEsjMyJQf1krTHalhllIG7FgKs/OoPq+hkzoBYIpujjVLYGWzv33hU6wiM
	 Uqtez+1vUbCMMvxCwvUp7YVyO8rpYqiaUQ8sXbbf4HNNOndkb+pzOsShd9WHTVzzSpk8W
	 1cvaGUpLuPuxTZkrIGd2pipQI+ke0ofBR9Jl2DbfF2YuOjhAGJZwrX8RJRWTRUHKD3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712057;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VzFsULkgUfc7cVvRkdNmRKElr4fNqisbrRyZazj0U84=;
	b=O7Q2yp5XZl9WbfDIjick8PtbxhXlMlVQX2JaBhvr8iVhHjk67HYjQzKT9+mqb/McgWvk
	 BiJftMLFjgV7cfPwZp2O2FxRozTRhhcqQWFk8wzkpzjGD1oL84Ssx1Es9WZzeumM9vidZ
	 dhepYjn9ziFUBpEGgy0TxhoIfYFYhEGE64eqOolT5FobVFw5umnSur1hPBPcjFk0sb6MT
	 5e+59pNXOJG/Bx4pUMiKml3DmeHpdXBvYQFOXOCdMkJW8xosDTGCMez4G8lhG362DTNii
	 kh6uduY4JZ15O8fzMVUFmg0qF+fJrVpl/UxvsO6974bw9rni8cu6yk8VdyX6S3C7H9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IXEcoYow;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A872B606A31F
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 10:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IXEcoYow
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D9FF1F000DA;
	Thu, 31 Dec 2026 10:14:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798712057;
	bh=VzFsULkgUfc7cVvRkdNmRKElr4fNqisbrRyZazj0U84=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IXEcoYowL7flfOgzBRbZcKSKYOQZLIVm8Wj5Z1NRPJ6PQzOOde13J8s+6esEr8aQu
	 ZDpbIxRiJ/HXm7WVyig5Ch+UQB22FKNflRO+/lqyOyZeIcu17/zJUaIVl1RY6JiFvA
	 JnnJWt3NnRRO5PAv180I9MfqdhD4qqTbWNZU+ukO6V4wpX9qayuwYui2pFN45mG8QC
	 5FKkySCmWwMFiRePZRn/b6JQ0FC1AriYZTlRse30CzRU3oEysRiGpWf0X+G3PhdrFH
	 agGeZUSVkIlw+XaQLxH6Ri9nutyt5fKgG2R3tsF6shdT23Px4pZdlLiD1c2O2Cwbgk
	 zkhIAMYNAD3GQ==
Message-ID: <sashiko-outbox-293852@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] gpio: dwapb: Support several parental IRQs on ACPI
 platforms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tim Tang" <tim_tang@lecomputing.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261231-gpio-v3-1-5bbd9e2fea95@lecomputing.com>
References: <20261231-gpio-v3-1-5bbd9e2fea95@lecomputing.com>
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
Date: Thu, 31 Dec 2026 10:14:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpio: dwapb: ACPI nr_irqs check ignores shareability and
  duplicates
- [Low] gpio: dwapb: missing Fixes tag and inaccurate regression claim
--

commit ccb92b4a3721e02f7b7d6250afccae05465dbe23
Author: Tim Tang <tim_tang@lecomputing.com>

> gpio: dwapb: Support several parental IRQs on ACPI platforms
>
> The DesignWare APB GPIO IP supports either a combined interrupt
> output or dedicated outputs for each Port A GPIO (GPIO_INTR_IO).
> The latter is already supported with non-ACPI firmware, where all
> interrupts are used as parental IRQs.
>
> With ACPI, the driver assumes a single IRQ shared with other
> devices (as on typical Intel platforms) and requests only the
> first _CRS IRQ with IRQF_SHARED. Additional IRQs collected by
> dwapb_get_irq() are not requested, leaving GPIOs using those
> lines unable to deliver interrupt events despite successful
> gpiod_to_irq() calls.
>
> The new LECARC Bluedot arm64 SoC uses ACPI (LECA0001) to
> enumerate DesignWare APB GPIO controllers, each with eight
> dedicated GIC IRQs described in _CRS. Previously, only the
> first IRQ was requested, leaving the others unusable as
> interrupt sources. There was no working configuration to
> regress.
>
> Use shared handling only when a single ACPI parental IRQ is
> provided. When multiple IRQs are present, use them as dedicated
> parental IRQs, as in the non-ACPI path. Single-IRQ platforms
> remain unaffected.
>
> Signed-off-by: Tim Tang <tim_tang@lecomputing.com>

[Severity: Low]
Is the claim that there was no working configuration to regress accurate?

Commit e6ca26abd376 ("gpio: dwapb: Add support for 1 interrupt per port A
GPIO") added multi-IRQ ACPI support with pp->irq_shared left false, so
dwapb_configure_irqs() registered chained handlers for all collected IRQs.

Commit c1b291e96a6d ("gpio: dwapb: Unify ACPI enumeration checks in
get_irq() and configure_irqs()") removed pp->irq_shared and forced all
ACPI devices onto the single-IRQ IRQF_SHARED path.  Should this include:

  Fixes: c1b291e96a6d ("gpio: dwapb: Unify ACPI enumeration checks in get_i=
rq() and configure_irqs()")

> diff --git a/drivers/gpio/gpio-dwapb.c b/drivers/gpio/gpio-dwapb.c
> index 8020884489531..009ec4e5fbf6e 100644
> --- a/drivers/gpio/gpio-dwapb.c
> +++ b/drivers/gpio/gpio-dwapb.c
> @@ -496,8 +496,13 @@ static void dwapb_configure_irqs(struct dwapb_gpio *=
gpio,
>  	 * IRQ lane shared between several devices. In that case the parental
>  	 * IRQ has to be handled in the shared way so to be properly delivered
>  	 * to all the connected devices.
> +	 *
> +	 * The IP can also be configured with one interrupt per GPIO. Such
> +	 * lanes are dedicated to the controller, so when more than one
> +	 * parental IRQ is provided, handle them the same way as in the
> +	 * non-ACPI case.
>  	 */
> -	if (has_acpi_companion(gpio->dev)) {
> +	if (has_acpi_companion(gpio->dev) && pirq->nr_irqs <=3D 1) {
>  		girq->num_parents =3D 0;
>  		girq->parents =3D NULL;
>  		girq->parent_handler =3D NULL;

[Severity: Medium]
Can checking pirq->nr_irqs <=3D 1 alone install a chained handler on a
shared ACPI IRQ?

On ACPI, acpi_dev_irq_flags() exposes shareability via
IORESOURCE_IRQ_SHAREABLE on the platform resources, which this driver
ignores.  dwapb_convert_irqs() also copies pp->irq[] without
deduplication, so repeated or multiple shared _CRS IRQs make nr_irqs > 1.

The chained-handler path runs irq_set_chained_handler_and_data() ->
__irq_do_set_handler(), setting IRQ_NOREQUEST and overwriting
desc->action with &chained_action.  That breaks interrupts for any other
device sharing the IRQ and makes later IRQF_SHARED requests return -EINVAL.

Inspecting IORESOURCE_IRQ_SHAREABLE and deduplicating pirq->irq[], while
preserving the single-IRQ shared fallback for platforms like Intel Quark
MFD, would avoid clobbering shared IRQs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-gpio-v3-1-=
5bbd9e2fea95@lecomputing.com?part=3D1
