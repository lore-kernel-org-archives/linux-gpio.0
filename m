Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560539;
	b=mactNNnF1VSmZk2rdRq30K9xpA7q5oUO/xXcyN6YEx+EZ8rYasr/rf2FtL4YbNbPMD0F
	 sij5+5Cwo2xtkGO6eAqSoVzH3y7+sIZ4dm5bw+WXhFDL6WGrApyPKOtzPbH3U3WlC9iNH
	 2oPmiSL6/fHgiwWTnLtDdBIdMruRP8v6tCKMS1ZsmRh213A11BkUpUpM2B61du9QYAont
	 yxRYjdIt4bYg94nQMw0aKZ6YPuCQGrn+KT5b9NfwfVRy1Cz/0UqatRmvwQroSzrD9E78x
	 /DDJYlJFiwVRTcO72/5NsfBQ625e1LU7n8p8/3nHDkA4WmAUERO996k9R7zNOI0dtZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560539;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7IsGNwPrBvrKl3nAE43UxOGtoLNVMkHDFQ6Hif/Hclc=;
	b=3kWm2RQOYrKkfrh4kuPa2bi7UlNDvApzs9+BR19Yz+p0xfi5bYh4I6MsjnVMM4gYaAg3
	 fEKjIGX0ffi1mmKOdn6BaVSpMFVW9VJWrfiDWHdsjTwAm9q4UXKDBNIuUmSLsu1e2oaBI
	 YoFBJWHCSLOnp0H4DimcZqhap9p9yOnpg58/OcMeT/JF2GIWrATkVh2veZf5CPMZ5WzSY
	 CZ0zROluOX9nzQaWeRAX24dF0z4IkwzT5yF9XTmuCAty+HGTHK+TJHe+ReaB+0iSGaACu
	 kYB+vRrCYkneTvFNWRAfRjzfLFAmTP/pn9RmSTc3Uc9K74mMgrN7I15VuXIVObIxHBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTVfAkgC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0847606A31D
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 02:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTVfAkgC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 517DB1F000D9;
	Fri, 18 Dec 2026 02:22:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797560538;
	bh=7IsGNwPrBvrKl3nAE43UxOGtoLNVMkHDFQ6Hif/Hclc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JTVfAkgCTs/+maLW67YLbr1wfD525H2uHowkYN7CuYIrbbF6VfgAYHNwp0rpDdMmI
	 b3dFX2Z42i2eOqFdMLccJ+aRQ6jRe2fYFPIWZtdn0b1miOvdzxtCq4VJ57srvX9vVU
	 o45mo1EvRZq1J31fiRetw7z9yGS4bg5tf+0OMORdEOJ0j9R8fUmAt5mtZQzziCgrhH
	 z7HUbjK8BUfWTcsGgim0dP//y34JqjGkPSUtvzU6/xV5KF+a6hzvlQHQpNkW0gLb5b
	 jOCMD28bXe9PGm4S/ukOjRXgAbTHx9Y7z9IZhKTH4fLewFtHZ4usKh7EWFTnoJ2tSJ
	 017TssY179AYw==
Message-ID: <sashiko-outbox-276564@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gpio: dwapb: Use chained IRQs for ACPI devices with
 several interrupts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tim Tang" <tim_tang@lecomputing.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261218-gpio-v1-1-4f5d7152e65a@lecomputing.com>
References: <20261218-gpio-v1-1-4f5d7152e65a@lecomputing.com>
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
Date: Fri, 18 Dec 2026 02:22:17 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] gpio: dwapb: unclosed block comment in dwapb_configure_irqs()
  breaks build
- [High] gpio: dwapb: missing Signed-off-by trailer in commit message
- [Low] gpio: dwapb: missing Fixes trailer for commit c1b291e96a6d
--

commit 8dd33fbf949634b099b46102cbf78f45dc2e3c7d
Author: Tim Tang <tim_tang@lecomputing.com>

> gpio: dwapb: Use chained IRQs for ACPI devices with several interrupts
>
> Since commit c1b291e96a6d ("gpio: dwapb: Unify ACPI enumeration checks
> in get_irq() and configure_irqs()"), every ACPI-enumerated DesignWare
> GPIO controller is assumed to have a single parental IRQ that may be
> shared with other devices. Only the first interrupt is requested, with
> IRQF_SHARED and dwapb_irq_handler_mfd(), and any other one is ignored.
>
> This does not hold for all platforms. The DW_apb_gpio IP can be
> configured with a dedicated interrupt output per Port A GPIO (see the
> GPIO_INTR_IO parameter in the databook), and the firmware then
> describes them as several Interrupt() resources in _CRS. The driver
> already collects all of them in dwapb_get_irq(), and the non-ACPI path
> installs a chained handler on each of them, but on ACPI the remaining
> ones are never requested. The GPIOs behind them can be configured as
> interrupt sources and gpiod_to_irq() succeeds, but their parental
> interrupts are never enabled, so the events are not delivered.
>
> Handle the interrupt as shared only when a single one is provided,
> which is the case the existing comment describes. When there are
> several, they are dedicated to the GPIOs, so use them as the parental
> IRQs the same way as in the non-ACPI case. Platforms that provide a
> single interrupt are not affected.
>
> ---
> Signed-off-by: Tim Tang <tim_tang@lecomputing.com>
> ---

[Severity: High]
The Signed-off-by trailer is placed below the "---" separator, so git
strips it when applying the patch.  Moving it above "---" will preserve
the required Signed-off-by tag in the commit message.

[Severity: Low]
This fixes a regression introduced by commit c1b291e96a6d ("gpio: dwapb:
Unify ACPI enumeration checks in get_irq() and configure_irqs()").  Should
this include:

  Fixes: c1b291e96a6d ("gpio: dwapb: Unify ACPI enumeration checks in get_i=
rq() and configure_irqs()")

> diff --git a/drivers/gpio/gpio-dwapb.c b/drivers/gpio/gpio-dwapb.c
> index 8020884489531..e8fb4b904252e 100644
> --- a/drivers/gpio/gpio-dwapb.c
> +++ b/drivers/gpio/gpio-dwapb.c
> @@ -496,8 +496,13 @@ static void dwapb_configure_irqs(struct dwapb_gpio *=
gpio,
>  	 * IRQ lane shared between several devices. In that case the parental
>  	 * IRQ has to be handled in the shared way so to be properly delivered
>  	 * to all the connected devices.
> -	 */
> -	if (has_acpi_companion(gpio->dev)) {
> +	 *
> +	 * The IP can also be configured with one interrupt per GPIO. Such
> +	 * lanes are dedicated to the controller, so when more than one
> +	 * parental IRQ is provided, handle them the same way as in the
> +	 * non-ACPI case.
> +	 * /
> +	if (has_acpi_companion(gpio->dev) && pirq->nr_irqs <=3D 1) {

[Severity: High]
Does the stray space in "* /" leave the block comment unclosed?  Without
"*/", the comment swallows the rest of dwapb_configure_irqs() and the
start of dwapb_gpio_add_port() up to the next comment closing delimiter,
breaking compilation of drivers/gpio/gpio-dwapb.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-gpio-v1-1-=
4f5d7152e65a@lecomputing.com?part=3D1
