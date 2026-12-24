Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120818;
	b=nXu9B6ZmEG0pWhYlKTP/VmsPLgmGLRR8+e1c8c1hvJprXnQWXn2aK+SUx3YQv8q2CZkE
	 8odh7slY0xle7WKV5wbFylRt3DDuB/quLJ2ejWnMMesorTln65rNwDuDHMTYm6VG9amHG
	 KvU1n228AW/q0pcdBfqV2+ODOcF5D4nQkTKmSLAJurvkx9Zpu/R6C4J/V/1fO9XZwlwKG
	 9pnEwpij/2rg5Xv9gvn1dW/tLWD8jX4xCmkb1Dfs0f7w4qk4QpRltRMMDdQ53Yzzk8cVN
	 NuM2QBjO2uMF+PucXyXovKPchmezE7UT3hAmiJnHwfy/FxUt159BTr7TIUgxjE2iRuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120818;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BwPr+tfrd0tD6Dric10P9dJ1L1O45BxKJw1q2MvVQgE=;
	b=4xC/KymI2GZqjgzW2OvplPAHinn9hXmA86Fq4II/G0pQoZE95P6f/CyevInKEluz4CPE
	 oZu5JqEkhx9uh97T9sNYWoNS8jE24snQnb3YMPID60KjGcY4BHkD/fNY7a5hDgklwlPg2
	 AFh/IDwVpZGS2Y9CpKzpp0MJFq/wCRQRkGEW14rtvfaU9JkQLgh/zw9dhoFSDoi09G6KU
	 Kb3B9VVfW+cu4gnSO/NPHpN0tTaQhdLMPZOeSnTGvusOTDt2g8rTLjzE8YPHY2B7x6qlj
	 r0w/FtIn/i1hBr/LMA5dihXxHGW7fRTPBMagK8dq4HZk4zEKnAUJRngTDSO2nUY+NMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mebFvuRA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700B3606A327
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 14:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mebFvuRA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9C9A1F000D9;
	Thu, 24 Dec 2026 14:00:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798120818;
	bh=BwPr+tfrd0tD6Dric10P9dJ1L1O45BxKJw1q2MvVQgE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mebFvuRAlRmAxYP17X2I+YaRL4KSwHOdUvOmfIAolbAlUxWTb2ibe/PFgkDw5dg+2
	 UV+FPyOPGhYHcusGGZQQscdt51uAT8G7IzcwDEGviloEKAw9oGtBcBrQHabtT0DD0i
	 9dFg1y6QvVMWwBWx/zeXM6/BBDnXz/pbWyIjmVrPyqFAVFA15U1tX1FbNw0F4NMPrk
	 VKVivI/kTyZOLx08pW1LbSeb0gXzZPlEY/RR6WKSYAgJMaYVw+b2H+w0pDKGl8M6cq
	 NEbFbwtwIgqIkrX3Qi/8TJBOGnzLfFk1Ac9Tp2GPaqYwudHfyOsbRMDiGjPeO+FWV9
	 X2z+zIg6XLCeg==
Message-ID: <sashiko-outbox-287407@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pinctrl: renesas: rzg2l: Do not cache shared power
 source
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ramesh Shanmugasundaram" <ramesh.shanmugasundaram.vt@renesas.com>
Cc: linux-gpio@vger.kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261224135039.86458-1-ramesh.shanmugasundaram.vt@renesas.com>
References: <20261224135039.86458-1-ramesh.shanmugasundaram.vt@renesas.com>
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
Date: Thu, 24 Dec 2026 14:00:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pinctrl: TOCTOU race on power source and IOLH in
  rzg2l_pinctrl_pinconf_set()
- [Low] pinctrl: signed sentinel skips >INT_MAX args in
  rzg2l_pinctrl_pinconf_set()
--

commit 6be1254e7ae0ada7124a0a624389e4269722524b
Author: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>

pinctrl: renesas: rzg2l: Do not cache shared power source

This commit stops caching per-pin power source (except for pins without a
power source register) and drive strength, and instead reads the hardware
power source register when setting drive strength.

> diff --git a/drivers/pinctrl/renesas/pinctrl-rzg2l.c b/drivers/pinctrl/re=
nesas/pinctrl-rzg2l.c
> index ca2f36c46c391..4710f8979d961 100644
> --- a/drivers/pinctrl/renesas/pinctrl-rzg2l.c
> +++ b/drivers/pinctrl/renesas/pinctrl-rzg2l.c

[ ... ]

> @@ -1755,7 +1751,7 @@ static int rzg2l_pinctrl_pinconf_set(struct pinctrl=
_dev *pctldev,
>  	struct rzg2l_pinctrl *pctrl =3D pinctrl_dev_get_drvdata(pctldev);
>  	const struct pinctrl_pin_desc *pin =3D &pctrl->desc.pins[_pin];
>  	const struct rzg2l_hwcfg *hwcfg =3D pctrl->data->hwcfg;
> -	struct rzg2l_pinctrl_pin_settings settings =3D pctrl->settings[_pin];
> +	int power_source =3D -1, drive_strength_ua =3D -1;
>  	u64 *pin_data =3D pin->drv_data;
>  	unsigned int i, arg, index;
>  	u32 off, param;
> @@ -1797,7 +1793,7 @@ static int rzg2l_pinctrl_pinconf_set(struct pinctrl=
_dev *pctldev,
>  			break;
> =20
>  		case PIN_CONFIG_POWER_SOURCE:
> -			settings.power_source =3D arg;
> +			power_source =3D arg;
>  			break;
> =20
>  		case PIN_CONFIG_SLEW_RATE:
> @@ -1840,7 +1836,7 @@ static int rzg2l_pinctrl_pinconf_set(struct pinctrl=
_dev *pctldev,
>  			    !hwcfg->drive_strength_ua)
>  				return -EINVAL;
> =20
> -			settings.drive_strength_ua =3D arg;
> +			drive_strength_ua =3D arg;
>  			break;
> =20
>  		case PIN_CONFIG_OUTPUT_IMPEDANCE_OHMS:

[Severity: Low]
Can an unsigned pinconf argument above INT_MAX make power_source or
drive_strength_ua negative and silently bypass validation?

On 64-bit platforms, parse_fw_cfg() packs any 32-bit DT value into the
pinconf config, so an out-of-range value with bit 31 set converts to a
negative int here.  The later >=3D 0 checks then skip validation and
hardware programming, returning 0 instead of -EINVAL.

Using separate boolean presence flags or rejecting values above U16_MAX
before storing would avoid this.

> @@ -1888,38 +1884,42 @@ static int rzg2l_pinctrl_pinconf_set(struct pinct=
rl_dev *pctldev,
>  	}
> =20
>  	/* Apply power source. */
> -	if (settings.power_source !=3D pctrl->settings[_pin].power_source) {
> -		if (!rzg2l_ps_to_desc(settings.power_source, cfg))
> +	if (power_source >=3D 0) {
> +		if (!rzg2l_ps_to_desc(power_source, cfg))
>  			return -EINVAL;
> =20
> -		/* Apply power source. */
> -		ret =3D rzg2l_set_power_source(pctrl, _pin, cfg, settings.power_source=
);
> +		ret =3D rzg2l_set_power_source(pctrl, _pin, cfg, power_source);
>  		if (ret)
>  			return ret;
>  	}
> =20
>  	/* Apply drive strength. */
> -	if (settings.drive_strength_ua !=3D pctrl->settings[_pin].drive_strengt=
h_ua) {
> +	if (drive_strength_ua >=3D 0) {
>  		enum rzg2l_iolh_index iolh_idx;
>  		int val;
> =20
> -		iolh_idx =3D rzg2l_ps_to_iolh_idx(settings.power_source, cfg);
> +		/* Another pin may have changed a shared power source. */
> +		ret =3D rzg2l_get_power_source(pctrl, _pin, cfg);
> +		if (ret < 0)
> +			return ret;
> +
> +		iolh_idx =3D rzg2l_ps_to_iolh_idx(ret, cfg);
>  		if (iolh_idx =3D=3D RZG2L_IOLH_IDX_NA)
>  			return -EINVAL;
> =20
>  		ret =3D rzg2l_ds_is_supported(pctrl, cfg, iolh_idx,
> -					    settings.drive_strength_ua);
> +					    drive_strength_ua);
>  		if (!ret)
>  			return -EINVAL;
> =20
>  		/* Get register value for this PS/DS tuple. */
> -		val =3D rzg2l_iolh_ua_to_val(hwcfg, cfg, iolh_idx, settings.drive_stre=
ngth_ua);
> +		val =3D rzg2l_iolh_ua_to_val(hwcfg, cfg, iolh_idx,
> +					   drive_strength_ua);
>  		if (val < 0)
>  			return val;
> =20
>  		/* Apply drive strength. */
>  		rzg2l_rmw_pin_config(pctrl, IOLH(off), bit, IOLH_MASK, val);
> -		pctrl->settings[_pin].drive_strength_ua =3D settings.drive_strength_ua;
>  	}
> =20
>  	return 0;

[Severity: Medium]
Does reading the hardware power source without holding pctrl->lock across
the IOLH update open a TOCTOU race between pins sharing a selector?

pinctrl_select_state() -> pinctrl_commit_state() invokes
pinconf_apply_setting() without a controller-wide lock, so two concurrent
callers on pins sharing a power-source selector can interleave across the
unlocked gap between rzg2l_set_power_source(), rzg2l_get_power_source(),
and rzg2l_rmw_pin_config():

CPU0                                CPU1
rzg2l_pinctrl_pinconf_set()
  rzg2l_get_power_source() -> 3.3V
  val =3D rzg2l_iolh_ua_to_val(3.3V)
                                    rzg2l_pinctrl_pinconf_set()
                                      rzg2l_set_power_source(1.8V)
  rzg2l_rmw_pin_config(IOLH, val)   <-- writes 3.3V encoding at 1.8V

Even when CPU0 requests both power_source and drive_strength_ua, a
concurrent switch between rzg2l_set_power_source() and
rzg2l_get_power_source() can make rzg2l_ds_is_supported() fail with
-EINVAL or program an encoding for the wrong voltage.

Similarly, rzg2l_pinctrl_pinconf_get() reads the power source and IOLH
without pctrl->lock and can observe a torn pair.

Holding pctrl->lock across the power-source access, table lookup, and
IOLH update would serialize these operations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224135039.8645=
8-1-ramesh.shanmugasundaram.vt@renesas.com?part=3D1
