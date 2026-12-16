Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387275;
	b=39qUyrnXv/xPSi5f1JaQjGQ6+rg9m2Carr5mspQN4SVFkUO/+V8styZB/5RE18Kr6d6S
	 QSWLWl5TNi2W2OBZ1ZkW6s7NUpW9skaU1JdB79Ub6tIWSa5HK8IAEArUkUHHJcGQ5Q7Ky
	 wZfvABNqGOtksx2bT596m0K2emAtKBzBsIn2aYc28SFgd9OjsBt18vfYKp+MbB4OYxB5x
	 YLmDTxklsTlN8umEEU69iC7E8xaNJ0+fpgsp6wG4h8V3xWns5pSuzokUGR4zkjo2K0U+m
	 VxN/GaoNKaBp2a1xSAe6nft2ZLcK0l+e+DLtjyimOPhaomEOL+S12er5bepufEJVz9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387275;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jZ0NsSeHx88klp2KBz+bTpYp+8G0bNjaK1lSuZA/deg=;
	b=41rumUay9Vg6qCUH+UVprwiEB3jVNgwY17h4sCkbBS7uNYxQlXidleYghNOutBs6t31X
	 h+rDXI4qlEy9gLmpGUNkdevEANXhhU0TtXZFmsslnsyvrzpNwSR4zyj265ehNiceYToCS
	 6BkzGNbGh08Y9HI8ph/0GDa/DXgwrmIDbyflwCozi/k3WxHhXxrzXY9FLcSqCuklTYXwA
	 vBLRVZ9VXE0eo/M4ED/iCN+nOTSH4DwbfUzJVytQ4wW/dWiPoJ47jhvgBMPCJ//+k40IE
	 9gQyiuDgFp+bYoLE2K8WAtZbiws43bzM5L59B8oypiOhXfZj6BN22cB7HEGAhShvglA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mASFeEKf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 453D3606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 02:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mASFeEKf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB6A11F01562;
	Wed, 16 Dec 2026 02:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797387274;
	bh=jZ0NsSeHx88klp2KBz+bTpYp+8G0bNjaK1lSuZA/deg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mASFeEKfng6iM7bkoJ0etgcU2Eg6OyC2rqfLtHt7kO0AhrF5LoM1HAXQdaI6BgaIO
	 vEMbVV8d8J9sVzTbNz7/6YHjIblpfFmO7AxrOLJl3kdJiC80Oq3wdhrCTK9gvMRJvW
	 qUaWjms9Hr5kP2sAQ5G+1kTFq3848O0klszDeolb7KwnVUNos0fRS3gfO9UTPEHK4J
	 Htjty2wY/+9bwxMKzLgJPfz8dO6hJ3vAW3q/Y0wVpOEGfkwPByvIBKteZcj+NIPybO
	 1xjve0O3VAqP2xan/j2tdz0z9OhfZtvE8vD0xQ0/LUi+oK3O2GfvC/67mjzdwrlmrC
	 4HzEPHVY9DUkQ==
Message-ID: <sashiko-outbox-271858@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] pinctrl: armada-xp: restore the MPP
 configuration in the noirq phase
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261216020641.12973-3-rosenp@gmail.com>
References: <20261216020641.12973-1-rosenp@gmail.com>
 <20261216020641.12973-3-rosenp@gmail.com>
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
Date: Wed, 16 Dec 2026 02:14:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] pinctrl: armada-xp: comment and commit message misstate GPIO PM
  phase
- [Low] pinctrl: armada-xp: missing Fixes trailer for commit
  12149a20b863
--

commit a52550236a445519c2c9275e10cb9569ee92ce6c
Author: Rosen Penev <rosenp@gmail.com>

> pinctrl: armada-xp: restore the MPP configuration in the noirq phase
>
> The MPP registers are restored by the legacy platform .resume callback,
> which runs in dpm_resume().  By then dpm_resume_noirq() has already
> called resume_device_irqs(), which unmasks the GPIO interrupts, and the
> drivers with noirq callbacks have restored their state, all with the
> pins still muxed as the reset or the bootloader left them.
>
> Move the save and restore to noirq callbacks through dev_pm_ops, as
> commit f4f1b0746912 ("pinctrl: armada-37xx: change suspend/resume time")
> did for Armada 37xx.
>
> Within the noirq phase, devices resume in dpm_list order and suspend
> in reverse, and dpm_list follows device registration order.
> of_platform_populate() registers the devices in device tree order, and
> in every Armada XP device tree pin-ctrl@18000 comes before the
> gpio@18100, gpio@18140 and gpio@18180 nodes.  So the pin controller
> resumes before the GPIO controllers and suspends after them.  Nothing
> else enforces this: the GPIO nodes have no gpio-ranges, so fw_devlink
> creates no link between them.  A deferred probe moves a device to the
> end of dpm_list, but only a GPIO controller can defer here, and that
> keeps it after the pin controller.
>
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

[Severity: Low]
This fixes a suspend/resume ordering bug introduced when suspend/resume
support was added.  Should this include:

  Fixes: 12149a20b863 ("pinctrl: mvebu: add suspend/resume support to Armad=
a XP pinctrl driver")

> diff --git a/drivers/pinctrl/mvebu/pinctrl-armada-xp.c b/drivers/pinctrl/=
mvebu/pinctrl-armada-xp.c
> index ee2d8c54ed89f..59255ac26da85 100644
> --- a/drivers/pinctrl/mvebu/pinctrl-armada-xp.c
> +++ b/drivers/pinctrl/mvebu/pinctrl-armada-xp.c

[ ... ]

> @@ -628,13 +627,23 @@ static int armada_xp_pinctrl_probe(struct platform_=
device *pdev)
>  	return mvebu_pinctrl_simple_mmio_probe(pdev);
>  }
> =20
> +/*
> + * Restore the MPP configuration in the noirq phase, before
> + * resume_device_irqs() unmasks the GPIO interrupts and before the GPIO
> + * controllers and other IO drivers restore their state in the noirq
> + * phase.
> + */
> +static const struct dev_pm_ops armada_xp_pinctrl_pm_ops =3D {
> +	NOIRQ_SYSTEM_SLEEP_PM_OPS(armada_xp_pinctrl_suspend,
> +				  armada_xp_pinctrl_resume)
> +};

[Severity: Low]
Do the Armada XP GPIO controllers actually restore their state in the
noirq phase?

In drivers/gpio/gpio-mvebu.c, mvebu_gpio_driver uses legacy platform
.suspend and .resume callbacks rather than noirq PM ops, so
mvebu_gpio_suspend() and mvebu_gpio_resume() run in the regular
dpm_suspend() and dpm_resume() phases.

Both this comment and the third paragraph of the commit message describe
the GPIO controllers as running in the noirq phase, with only dpm_list
ordering separating them from the pin controller, when the PM phase
boundary already orders them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216020641.1297=
3-1-rosenp@gmail.com?part=3D2
