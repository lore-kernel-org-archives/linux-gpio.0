Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957325;
	b=NJSA1jKsIntNxmFYn+S0iGg4cVvqKKXzUCYtjtanHxvEs2ZoZL0tnzvU20kOruYpDSgS
	 djK7FrVmznlaxBSacI+Blt020L7kB9eDCwbJtHNEGAwqMrD84hGI268SxsQyXUvX8gBkh
	 IVLm0pQPL65ze1G812/rhGbfC7LgncdV+olFRkwZ5wMOCy2DC228xqKzt29AUS+Nyd0kf
	 Y5PNQhBZmO4FgFBNRd6XpfiGt7H2MM44nvdROU0kHSaVBM4cnC2TdkiMWZ6tqe/PhhjcB
	 PPONUykDOZfQxgGNJj3NeiPVhTEwM0lcaavfKL6e24CuQF6iTPW9ctPGCA48PehzY9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957325;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Zun8RGctzSTyWLR65W4L89G4lB4Lx7vfrMmzqO3E/Sw=;
	b=kaO/3IYNOXrdzitqbmxDDrQT4sXyiVLMkviQW+5dEYnOZlbYDM30QAJiMLm42E11h2tZ
	 1d2W8frjNy23jFL9Uefc2XKgfcPFzkjcZssbZlxz39TW9WL9RPyuFFKRSXCzlLP8UUI6G
	 tHx98tN202rqL6Z+tZ5rysRW87G4us7w2jioP7XaETsXEh3Dnxo7+Vs6Bv009ihwtht0M
	 WkT9iv37SPUMiS+02elmz1aJTW8FPXlOy4ErCAYQXRWKpd4RKcJG4f2YxTrE9i9pm9HLz
	 OucOpFroEwkesY2bc2dQYeDWOfJWWDa3kg+d9tCpNsUy5ECuFj35gt7s1mGcu2uDKTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bgvLgwAW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E007606A68D
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 02:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bgvLgwAW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B05091F00A07;
	Fri, 11 Dec 2026 02:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796957324;
	bh=Zun8RGctzSTyWLR65W4L89G4lB4Lx7vfrMmzqO3E/Sw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bgvLgwAWX2Z/84/T8y0ZpwygIbSb9+/pOZqPl4wfBaPLR8IXrRTsdfSmek4aubEdM
	 0G0+AYDYEO4tNL0Ln26+u6jrY706Qip/Gz6vbk3ratiQp8k4umaVmD870EV6TQsrk9
	 7OTeg9VwDCsCwSMUonk2qXPjV/BBMOBhoFyXYWgU/7PvsVFu7LyT8gJMHcKmBSWYxT
	 rLRCdiL/yvqn/buW3zlRHvBKG8IoG8c3RoWSWmDLVh2By8Jj5zkoUBeQUy8agmxHmI
	 DeJ4b35Hz4D+5nIMCPANUwi1h5f6imnirPHC/V9emjAh45Uz+Y+lUi4YoZ2FH41uNY
	 eYVHhOANLa4ow==
Message-ID: <sashiko-outbox-262400@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] pinctrl: single: Allocate context at probe time
Reply-To: sashiko-reviews@lists.linux.dev
To: "XueBing Chen" <chenxb_99091@126.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261211023451.188805-2-chenxb_99091@126.com>
References: <20261211023451.188805-1-chenxb_99091@126.com>
 <20261211023451.188805-2-chenxb_99091@126.com>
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
Date: Fri, 11 Dec 2026 02:48:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pinctrl: single: new -ENOMEM path in pcs_probe() leaks
  dangling OF property
- [Low] pinctrl: single: allocate saved_vals in pcs_probe() even if
  !CONFIG_PM_SLEEP
--

commit de4fd74cb548d914eccde2811ad25a81dc0760fc
Author: XueBing Chen <chenxb_99091@126.com>

pinctrl: single: Allocate context at probe time

This commit moves the allocation of pcs->saved_vals from
pcs_save_context() in the noirq suspend path to pcs_probe(), using
devm_kmalloc() with GFP_KERNEL.

> diff --git a/drivers/pinctrl/pinctrl-single.c b/drivers/pinctrl/pinctrl-s=
ingle.c
> index e351cdf50669a..2cf68b6559f51 100644
> --- a/drivers/pinctrl/pinctrl-single.c
> +++ b/drivers/pinctrl/pinctrl-single.c

[ ... ]

> @@ -1892,6 +1879,12 @@ static int pcs_probe(struct platform_device *pdev)
>  	}
> =20
>  	pcs->size =3D resource_size(pcs->res);
> +	if (pcs->flags & PCS_CONTEXT_LOSS_OFF) {
> +		pcs->saved_vals =3D devm_kmalloc(pcs->dev, pcs->size, GFP_KERNEL);

[Severity: Low]
Should this guard the pcs->saved_vals allocation with
IS_ENABLED(CONFIG_PM_SLEEP)?

pcs_driver sets .pm =3D pm_sleep_ptr(&pinctrl_single_pm_ops), so when
CONFIG_PM_SLEEP is disabled, pcs_save_context() and pcs_restore_context()
are unreachable.  Without the guard, every PCS_CONTEXT_LOSS_OFF instance
allocates an unused buffer and adds an unnecessary probe failure path.

> +		if (!pcs->saved_vals)
> +			return -ENOMEM;
> +	}

[Severity: Medium]
Can this early return leave pcs->missing_nr_pinctrl_cells dangling in the
device tree and sysfs?

Earlier in pcs_probe(), when CONFIG_PINCTRL_SINGLE is built-in and a DT
node omits #pinctrl-cells, pcs_quirk_missing_pinctrl_cells() allocates
pcs->missing_nr_pinctrl_cells via devm_kzalloc_obj() and links it into
np->properties and OF sysfs with of_add_property().

Returning -ENOMEM directly skips pcs_free_resources(), so
devres_release_all() frees the property while it remains live in the
device tree and sysfs.  A subsequent DT lookup or read of that sysfs
attribute via of_node_property_read() then triggers a use-after-free.

Jumping to free here is also unsafe because pcs->socdata.irq is still 0
(so pcs_irq_free() tears down IRQ 0) and of_remove_property() moves the
property to np->deadprops while devres still frees it.  Allocating
pcs->saved_vals before pcs_quirk_missing_pinctrl_cells() avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211023451.1888=
05-1-chenxb_99091@126.com?part=3D1
