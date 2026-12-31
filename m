Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707505;
	b=zjTt5jjvK0ZVvUMyTOt5UtnfMt28Mp1O52eD2SnUvp/KzbWyoZybSlt3jbuXOJxxDHd8
	 UmxbWz0Fm3CI11sSTPt1HkzTr4GEs2eXA38e4zjrGESnMXLbI1a1i55UrkO4kmWYlrx3z
	 R/t46NxTiime4cYVWyCAHIsZHVReAAfk5OB8weNg3DmAnkV4A6FlSI0vEj800ZQMZWx15
	 X8omHQwIMTvZzthp4sA10fMEm1eBAIWic4pPsGF+tfmVWs5XkqTSm5grYSzXEMjuFWbQB
	 LHdh17Qz8JuIBUCElnBS6OrMjhZVh6GAnEtN0Qz+nCAtTOse+UzapPu4vsixAmiVcbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707505;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ev9GQ1Nu0HZBMXx35nEZVEkRMVhMIu+mgLviyqCbnok=;
	b=ELNDATY7+tlLlmUFrNYbeWcNg+/2HSpxrE8YwPDZeIYRF5idzBN/1wnMZ4Jt3AiaHLYt
	 /a6z9aq0sgTHktZqq9cFVUvsi/Oze/yoWHGS8V+qLw7EQIr8ZRR0/QzI2sVqIy5ohxRki
	 2Plt+xNTFySIs9N3hEcdBT/LHYh8gkCR2ksYvfkrHPI3CN22kx9cqKaIrJNa4FW2awOwA
	 mPnBAYL84EUTKhQhdMLF6Ma01CuDWJAx9l5nx88X5TFrGPCnC5pThwQjlaGm0H4tHfOnN
	 DsqrlR79aqfRjbmQhtOdgk/cJgv7ksH3/+HSO6snwJGU2MzexKBrDYCFsXuveaMjySg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aR7aDPrL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81853606A685;
	Thu, 31 Dec 2026 08:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aR7aDPrL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 293721F000DA;
	Thu, 31 Dec 2026 08:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798707505;
	bh=Ev9GQ1Nu0HZBMXx35nEZVEkRMVhMIu+mgLviyqCbnok=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aR7aDPrLKqoiPbhVQgbi4Da7zgVqkpjTntr749re8TVzNKsILZPCPxHddbYATeRdM
	 hMHqQ/cyhSVzkUU0w1mER0ERMiOsht6YZvMHYzKPRF72Cv40iqkukpw8pjw5CCNIGL
	 ruwl4BPcy1k/wLbJZujT/3fUk7O6ZxsneIXccnvz4IgkH/Qaxyd++BSNz//gWeNLme
	 qvh28BU1D2vdDixXi0E4vTBqPfe7HDBoj7+/sKILwb+IqbuEWqz78kdIHu7p3QytXp
	 x9J/aqtUdVhV9ZWSeFYZAgpItsEiOFOIT4H8nqogVvNHq/WGHjEoqXdAi5S+1UMdGX
	 Mdcv/Sv275RAg==
Message-ID: <sashiko-outbox-293766@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] pinctrl: ambarella: add SDIO IOMUX support for CV75
Reply-To: sashiko-reviews@lists.linux.dev
To: "Long Zhao" <longzhao@ambarella.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-b4-cv75-mmc-pinctrl-v1-2-0584847679f4@ambarella.com>
References: <20261231-b4-cv75-mmc-pinctrl-v1-0-0584847679f4@ambarella.com>
 <20261231-b4-cv75-mmc-pinctrl-v1-2-0584847679f4@ambarella.com>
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
Date: Thu, 31 Dec 2026 08:58:24 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] pinctrl: ambarella: silent main IOMUX fallback when
  sdio_iomux_base is NULL
- [Medium] pinctrl: ambarella: zeroed sdio_iomux_shadow clobbers bank-0
  boot mux state
- [Low] pinctrl: ambarella: amb_pinctrl_probe() ignores DT reg-names
  ordering
--

commit 9ecf87e99105f1a9e451a09e737a77d7d143a509
Author: Long Zhao <longzhao@ambarella.com>

pinctrl: ambarella: add SDIO IOMUX support for CV75

This commit adds support for the write-only SDIO IOMUX block on CV75 by
tracking its state in a shadow array, routing pins in configured SDIO
IOMUX ranges to that block, and committing whichever block was updated.

> diff --git a/drivers/pinctrl/pinctrl-ambarella.c b/drivers/pinctrl/pinctr=
l-ambarella.c
> index 75d3cc2c6fdfb..3c3dc483633a1 100644
> --- a/drivers/pinctrl/pinctrl-ambarella.c
> +++ b/drivers/pinctrl/pinctrl-ambarella.c

[ ... ]

> +static bool amb_sdio_iomux_pin(const struct amb_pinctrl *ipc, unsigned i=
nt pin)
> +{
> +	const struct amb_pinctrl_data *data =3D ipc->data;
> +
> +	if (!ipc->sdio_iomux_base)
> +		return false;
> +
> +	for (unsigned int i =3D 0; i < data->sdio_iomux_nranges; i++) {
> +		const struct amb_pin_range *range =3D &data->sdio_iomux_ranges[i];
> +
> +		if (pin >=3D range->start && pin <=3D range->end)
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
> +/*
> + * Returns true when the pin lives in the SDIO IOMUX block, so the caller
> + * knows which block to commit.
> + */
> +static bool amb_pinmux_set_altfunc(struct amb_pinctrl *ipc, unsigned int=
 pin,
> +				   u32 altfunc)
> +{
> +	unsigned int bank =3D PINID_TO_BANK(pin);
> +	unsigned int offset =3D PINID_TO_OFFSET(pin);
> +	void __iomem *base;
> +	bool sdio;
> +
>  	if (bank >=3D ipc->data->nr_banks)
> -		return;
> +		return false;
> +
> +	sdio =3D amb_sdio_iomux_pin(ipc, pin);
> +	base =3D sdio ? ipc->sdio_iomux_base : ipc->iomux_base;

[Severity: Medium]
Can an SDIO-range pin silently program the main IOMUX block when
sdio_iomux_base is NULL?

amb_pinctrl_probe() allows probe to succeed without the optional second
reg window on a legacy single-window CV75 DT.  Because amb_sdio_iomux_pin()
returns false immediately when sdio_iomux_base is NULL before checking
sdio_iomux_ranges, requesting muxing or GPIO for any pin in 0..17 writes
to and commits iomux_base while returning 0.

Checking sdio_iomux_ranges independently of sdio_iomux_base and returning
an error (such as -ENODEV or -EOPNOTSUPP) before modifying any registers
would avoid misrouting those pins.

>  	for (unsigned int i =3D 0; i < 3; i++) {
>  		unsigned long data;
> =20
> -		data =3D readl_relaxed(ipc->iomux_base + IOMUX_REG(bank, i));
> +		/*
> +		 * The SDIO IOMUX block is write-only, so its content is
> +		 * tracked in a shadow. The main block can be read back.
> +		 */
> +		if (sdio)
> +			data =3D ipc->sdio_iomux_shadow[bank][i];
> +		else
> +			data =3D readl_relaxed(base + IOMUX_REG(bank, i));
> +
>  		__assign_bit(offset, &data, altfunc & BIT(i));
> -		writel_relaxed(data, ipc->iomux_base + IOMUX_REG(bank, i));
> +
> +		if (sdio)
> +			ipc->sdio_iomux_shadow[bank][i] =3D (u32)data;
> +
> +		writel_relaxed(data, base + IOMUX_REG(bank, i));
>  	}

[Severity: Medium]
Does the zero-initialized sdio_iomux_shadow clobber bootloader mux state
for other pins in bank 0 on the first SDIO commit?

Both sdmmc0 (pins 0..8) and sdmmc1 (pins 9..17) share bank 0, and gpio0
maps pins 0..31.  On the first mux or GPIO request for any pin in 0..17,
writing and committing the zeroed bank-0 shadow resets all untouched pins
in 0..17 to altfunc 0 (GPIO), de-muxing an active boot sdmmc0.

[ ... ]

> @@ -481,6 +535,12 @@ static int amb_pinctrl_probe(struct platform_device =
*pdev)
>  	if (IS_ERR(ipc->iomux_base))
>  		return PTR_ERR(ipc->iomux_base);
> =20
> +	if (platform_get_resource(pdev, IORESOURCE_MEM, 1)) {
> +		ipc->sdio_iomux_base =3D devm_platform_ioremap_resource(pdev, 1);
> +		if (IS_ERR(ipc->sdio_iomux_base))
> +			return PTR_ERR(ipc->sdio_iomux_base);
> +	}

[Severity: Low]
Should amb_pinctrl_probe() look up resources by reg-names instead of
hardcoding positional indices 0 and 1?

Commit "dt-bindings: pinctrl: ambarella: add CV75 SDIO IOMUX registers"
defines reg-names as an unordered enum (iomux, sdio-iomux), so listing
sdio-iomux first is schema-valid.  Positional indexing then swaps the two
bases, reading the write-only SDIO block and writing to the wrong block.

Mapping by name when reg-names is present, and falling back to indices 0
and 1 only when reg-names is absent, would match the binding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-b4-cv75-mm=
c-pinctrl-v1-0-0584847679f4@ambarella.com?part=3D2
