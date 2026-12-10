Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924394;
	b=NK89Roh3GnvYFug3uu1SgKshsWYDAcqfh0lixJzO+M6DRsyVtQVsNM54Ko99QWonuRiV
	 1qEYuK4OuVZoEhEJYNCZHnDAwb2HiTxU4ls9oCY5Q+I1GVoL9FzRGmvjfuZ/7bVI1d1+Y
	 rz+ezqkwMD5K9wdp6zOmTrVLlJHhh/WaP0j3bGkjaMwi+TKLd8oNuGjh5BV6hOilBHlOj
	 cXpTTPvyiEa/m1zSDCiwwMMTi6tMtkT6uW1grkJ7akPmcUtOPU6kHBpQ1IrEh3P39/ehz
	 I/SRaKJvswjDnsrAv442f+X/Z6WprIIyWaByYvBc+KWnQaN/goERfmaC14N4r7QFIqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924394;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OJCOfxYAXyYh5Y7K008KboPm0XzCCg1K709EYcXh3yg=;
	b=UtMAMGCb4du/DHmkNwEnq2Q8hg6N5Dc86GIDFO57/eBfqnO0UiaR7Gbr72uvtbRzD1y+
	 XY9MSgGL4mM9nXc7BO308f7r177p8X6FOWedhQuHeBGRolDtvlJllISeerU+ht1Pk3ri3
	 Frv7eBfdQVmliO11w1WTmAsWeBnD4HRIv12WxQqboeLo0jhgn4gmoqZJhAZlYmD/wmrpP
	 I5iTxnBhhVMKXuC5R3m6Rt2wmhsu5JOMLSPfiOQfVhMJGcsfGH+WDyI9cdmEThmBRpfYM
	 ftsikgT53zogoVPYn09f/rvFiHr2qAkfq60A+wcVPP1Ew5V9al6RIIaQgNk4TbloYNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3JSw+m5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA414606A32F
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 17:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3JSw+m5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08CA51F00A07;
	Thu, 10 Dec 2026 17:39:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924394;
	bh=OJCOfxYAXyYh5Y7K008KboPm0XzCCg1K709EYcXh3yg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f3JSw+m5z4f2Ssd8WjX2NpaGxZWckgN9txuZrhBFWT3wFP8YAaVC2jzwBCS54/vaa
	 DhRmc9VfmvofT1/Q6k9oBBuyvFs704PuLRKS2hjg1yjK8g5QMoBhRQGpK5QCw1XITJ
	 bZF7cQKJLTiVa1Y5oOhnUZPww0r6M0V9xQcHkuF4SVSTvk6NPBqtp2XVxnaAHwUvPX
	 lhMuPva110Xt/d2ziD1Nkf0sMqQjZ7JpxDqnR++hP4z8jWNR/Z45e6WZuUhGYd6SSI
	 QpMcXlS7IDqBNCKlQQJCAn9dRWx440HGvVNMhsZNAmFhsbwP1O6o4ymVVe+gGqLz70
	 /WIuRcqRcunpw==
Message-ID: <sashiko-outbox-261762@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] pinctrl: berlin: add optional pinconf support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jisheng Zhang" <jszhang@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261210170630.7887-4-jszhang@kernel.org>
References: <20261210170630.7887-1-jszhang@kernel.org>
 <20261210170630.7887-4-jszhang@kernel.org>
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
Date: Thu, 10 Dec 2026 17:39:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pinctrl: berlin: berlin_pinconf_group_get() ignores
  PINCFG_SPU_10BIT
--

commit c089681dcaf7320c3b597a1bf98bba4a8fc80377
Author: Jisheng Zhang <jszhang@kernel.org>

pinctrl: berlin: add optional pinconf support

This commit adds generic pin configuration support (bias, drive strength,
input enable, Schmitt trigger, and slew rate) for 8-bit and 10-bit pad
configuration layouts in the Berlin pinctrl driver.

> diff --git a/drivers/pinctrl/berlin/berlin.c b/drivers/pinctrl/berlin/ber=
lin.c
> index 9337de1973af9..e6fd2092b29b4 100644
> --- a/drivers/pinctrl/berlin/berlin.c
> +++ b/drivers/pinctrl/berlin/berlin.c

[ ... ]

> @@ -177,6 +145,203 @@ static const struct pinmux_ops berlin_pinmux_ops =
=3D {
>  	.set_mux		=3D &berlin_pinmux_set,
>  };
> =20
> +static int berlin_pinconf_group_get(struct pinctrl_dev *pctrl_dev,
> +				    unsigned int group, unsigned long *configs)
> +{

[ ... ]

> +	switch (param) {
> +	case PIN_CONFIG_BIAS_DISABLE:
> +		if (conf_bits =3D=3D 10)
> +			enabled =3D !(val & PINCFG_PE_10BIT);
> +		else
> +			enabled =3D !(val & (PINCFG_PD_8BIT | PINCFG_PU_8BIT));
> +		val =3D 0;
> +		break;
> +	case PIN_CONFIG_BIAS_PULL_DOWN:
> +		if (conf_bits =3D=3D 10)
> +			enabled =3D (val & (PINCFG_PE_10BIT | PINCFG_PS_10BIT)) =3D=3D PINCFG=
_PE_10BIT;
> +		else
> +			enabled =3D val & PINCFG_PD_8BIT;
> +		val =3D enabled ? 1 : 0;
> +		break;
> +	case PIN_CONFIG_BIAS_PULL_UP:
> +		if (conf_bits =3D=3D 10)
> +			enabled =3D (val & (PINCFG_PE_10BIT | PINCFG_PS_10BIT)) =3D=3D
> +				  (PINCFG_PE_10BIT | PINCFG_PS_10BIT);
> +		else
> +			enabled =3D val & PINCFG_PU_8BIT;
> +		val =3D enabled ? 1 : 0;
> +		break;

[Severity: Medium]
Should the 10-bit bias cases in berlin_pinconf_group_get() also check
PINCFG_SPU_10BIT?

berlin_pinconf_group_set() clears PINCFG_SPU_10BIT alongside
PINCFG_PE_10BIT and PINCFG_PS_10BIT on every bias update, so strong
pull-up is part of the 10-bit bias state.

If a 10-bit pad boots with PINCFG_SPU_10BIT set and PINCFG_PE_10BIT clear,
berlin_pinconf_group_get() falsely reports PIN_CONFIG_BIAS_DISABLE as
enabled and PIN_CONFIG_BIAS_PULL_UP as disabled (-EINVAL).
PIN_CONFIG_BIAS_PULL_DOWN also fails to exclude PINCFG_SPU_10BIT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210170630.7887=
-1-jszhang@kernel.org?part=3D3
