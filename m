Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836685;
	b=q+i3/g9scmTX3JhltfKzIavF6rOfMbgYTxCKOb+sF1ga9o5rMXoftb/ZBNJl+krj/VfV
	 vCPSCELerOVrMR3KKahzei1lcWydmAo4eWyQSfIF+IJLY2zcZ9Z9CsQkiPBQFbb6GyyfZ
	 0nCQFQ6LkH8ga/oe7KranznzLoE6M8s8l8CdT9URS/fFDdAdq3Dqbvo66ReLbUxLJoDeC
	 nM32ZlMHxF7UnAAIyOkwdI6An4JRXbjyGYWD0u0tiknuplKRyI7zHrqVg7O9XtqfEeFAO
	 6BptK/4PAyipIY8YBUCMVn3V6e4K7R0Kbqcv+jEHK8iM5Nn1II3XPDnt10WGZzs2TUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836685;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GMMJNhtn+8k4XMRW16srY0M2q4jtHFAGGYdyWlCoDao=;
	b=kunlV96ZKp4YBuI+UezVyvOMcEhLJkVbxvUFpVI+cXHd0Sdn9K2Gc3dVekousreNVxjY
	 ttkZVO3+UtdqB+haqji7y1e6SC/lDjFnqFNQ512rBB0eb/BdSDj7KptGtmtnSswgMgddI
	 OCo0+s1bTM/m8dC/woLOr1oP8A9nwWcD3MYd0UMfnIYvN9ltMoFLl50TSC3DtCp3BXBu4
	 VfJkyYEEewSuwDU5Y/pkuxGNWF+dLdllqD2slaEIxgaL59OWHX9GDV3hcau2oYafkPAWO
	 /onT4WRw7q1Tw46iGZ3zfCpjqOAKAkF0cJk1Zwy8fr+c8fmtNmxtacUCDUrZzXTd/4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSYqB16R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD75606A31D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 17:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSYqB16R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39E491F0092B;
	Wed,  9 Dec 2026 17:18:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836685;
	bh=GMMJNhtn+8k4XMRW16srY0M2q4jtHFAGGYdyWlCoDao=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PSYqB16RE1c+g2EMvj+x6lT91tu9lHpLvM39NNJD4WIMjhwgw2iTg7vAY0Jz5iwnm
	 7Q55S/5Jlsn0IBpbDiXCiVr6U+5/MKP4FEVpthMYo2QxdjWjBP46Iqjhj/+B1e0gIi
	 8k9kb5eY9c2PLxEV4TcBZuZRyr8Uli4GqNeE0zQy2gvMkr2OO15oxIFaWn6R5CqEXR
	 q4V7tYCzl3rUx6tZm94vb/1pn9RjxGoUqe2BgJTESB/bfIjs3Y1+DGwE6/Od7oZQx8
	 D/TGSGm89wSpVlcdX/guk4cUqCMuAySdtKF18W91kiV36O0zG29Y01UT6Wuo9J0s0d
	 +iuLQHkAsfU1Q==
Message-ID: <sashiko-outbox-259258@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 3/3] pinctrl: mpfs-mssio: check bank lockdown before
 trying to modify pin configurations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Conor Dooley" <conor@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261209165355.3775544-9-conor@kernel.org>
References: <20261209165355.3775544-6-conor@kernel.org>
 <20261209165355.3775544-9-conor@kernel.org>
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
Date: Wed, 09 Dec 2026 17:18:04 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] pinctrl: mpfs-mssio: mpfs_pinctrl_pinconf_group_set() omits
  lockdown check
- [High] pinctrl: mpfs-mssio: mpfs_pinctrl_set_mux() ignores
  set_pin_func() error
- [Medium] pinctrl: mpfs-mssio: mpfs_pinctrl_check_lockdown() omits
  odd-pin bit shift
- [Low] pinctrl: mpfs-mssio: stray semicolon after
  mpfs_pinctrl_check_lockdown()
- [Low] pinctrl: mpfs-mssio: mpfs_pinctrl_check_lockdown() runs before
  pin check
--

commit ca4b64e1d1a5159426024824d4de358766cce4e2
Author: Conor Dooley <conor.dooley@microchip.com>

pinctrl: mpfs-mssio: check bank lockdown before trying to modify pin config=
urations

This commit adds mpfs_pinctrl_check_lockdown() to read the bank lockdown bit
before updating pin muxing or pin configuration, returning -EPERM when
lockdown is active.

> diff --git a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c b/drivers/pin=
ctrl/microchip/pinctrl-mpfs-mssio.c
> index e531b4ab71eb7..badab24288515 100644
> --- a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
> +++ b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
> @@ -269,6 +269,21 @@ static int mpfs_pinctrl_pin_to_iocfg_offset(unsigned=
 int pin)
>  	return 16 * (pin % 2);
>  }
> =20
> +static int mpfs_pinctrl_check_lockdown(struct mpfs_pinctrl *pctrl, unsig=
ned int pin)
> +{
> +	int reg;
> +	u32 val;
> +
> +	reg =3D mpfs_pinctrl_pin_to_iocfg_reg(pin);
> +	regmap_read(pctrl->regmap, reg, &val);
> +	if (FIELD_GET(MPFS_PINCTRL_LOCKDN, val)) {

[Severity: Medium]
Should val be shifted right by mpfs_pinctrl_pin_to_iocfg_offset(pin) before
testing MPFS_PINCTRL_LOCKDN?

Each 32-bit register holds two 16-bit pin entries, with odd pins at bit 16,
as handled in mpfs_pinctrl_pinconf_get().  Without the shift, odd pins read
the sibling even pin's lockdown bit instead of their own, causing missed
lockdown checks or spurious -EPERM when the two entries differ.

> +		dev_err(pctrl->dev, "Cannot set pinctrl for a locked down bank (pin %u=
)\n", pin);
> +		return -EPERM;
> +	}
> +
> +	return 0;
> +};

[Severity: Low]
There is a stray trailing semicolon after the closing brace of
mpfs_pinctrl_check_lockdown().

[ ... ]

> @@ -302,9 +317,13 @@ static const struct pinctrl_ops mpfs_pinctrl_ops =3D=
 {
>  static int mpfs_pinctrl_set_pin_func(struct mpfs_pinctrl *pctrl, u8 pin,=
 u8 function)
>  {
>  	struct device *dev =3D pctrl->dev;
> -	int reg, offset;
> +	int reg, offset, ret;
>  	u32 func, mask;
> =20
> +	ret =3D mpfs_pinctrl_check_lockdown(pctrl, pin);
> +	if (ret)
> +		return ret;

[Severity: High]
Does mpfs_pinctrl_set_mux() propagate this -EPERM return value?

mpfs_pinctrl_set_pin_func() is only called from mpfs_pinctrl_set_mux(), whi=
ch
discards its return value and unconditionally returns 0.  As a result,
pinmux_enable_setting() skips its error rollback path, leaving the pins
claimed and desc->mux_setting active even though muxing was blocked.

Checking lockdown for all pins in the group in mpfs_pinctrl_set_mux() before
modifying any pin would also avoid partial mux updates if a group spans an
unlocked pin and a locked pin.

> +
>  	reg =3D mpfs_pinctrl_pin_to_iomux_reg(pin);
>  	offset =3D mpfs_pinctrl_pin_to_iomux_offset(pin);

[Severity: Low]
Can calling mpfs_pinctrl_check_lockdown() before validating reg and offset
cause an out-of-range syscon read?

pinctrl_generic_pins_function_dt_subnode_to_map() does not bounds-check pin
numbers, and debugfs pinmux_select_write() calls set_mux() without
pin_request().  An out-of-range pin makes mpfs_pinctrl_pin_to_iocfg_reg()
read an unrelated syscon register instead of returning -EINVAL.

In addition, mpfs_pinctrl_check_lockdown() ignores the return value of
regmap_read(), leaving val uninitialized on the stack if the read fails.
Moving the lockdown check after the reg < 0 || offset < 0 check and checking
regmap_read() avoids both issues.

[ ... ]

> @@ -553,6 +572,10 @@ static int mpfs_pinctrl_pinconf_set(struct pinctrl_d=
ev *pctrl_dev, unsigned int
>  	u32 val, bank_voltage =3D 0;
>  	int ret;
> =20
> +	ret =3D mpfs_pinctrl_check_lockdown(pctrl, pin);
> +	if (ret)
> +		return ret;

[Severity: High]
Doesn't mpfs_pinctrl_pinconf_group_set() also need the lockdown check?

mpfs_pinctrl_ops uses pinctrl_generic_pins_function_dt_node_to_map(), which
maps Device Tree pinconf entries as PIN_MAP_TYPE_CONFIGS_GROUP.
pinconf_apply_setting() dispatches those directly to
mpfs_pinctrl_pinconf_group_set(), bypassing mpfs_pinctrl_pinconf_set().

Because neither mpfs_pinctrl_pinconf_group_set() nor
mpfs_pinctrl_pin_set_config() checks lockdown, Device Tree pin configuration
updates still attempt to write the pin and bank voltage registers and return
0 instead of -EPERM.

Checking lockdown for every pin in the group before writing any registers
would prevent this and avoid partial updates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209165355.3775=
544-6-conor@kernel.org?part=3D3
