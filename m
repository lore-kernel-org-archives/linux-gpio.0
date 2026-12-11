Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985292;
	b=awoMaCTbAklndPCkMD1hqgVzLDPkl1/mTiRHck1yaAImc4pgVZJFYBxKePHttgYKK5Yu
	 tQyPzjOSxxTsBh6i67aPfSRB9OgWkSDtA08V8Of1mlwrPk+L79SM8sIPLbyc/jqhqME/Z
	 8B+21cMCIW5AxuaUF2x+iZQsNjHkJ9aEBYgqREY9Lw9YARO+5sdfebX5FCNbYpuv8/bXp
	 HmxDhhrM34lx3Run3PB9SGykmy0/8FJTUlHLuZQ1+fKRks/aDwXZsBpRFkcy+37V2pPEZ
	 53oXloLuvFK65hVM/z+JAL8vg5RS/exeGvg/OSk4+5211rlliKqofFmGbVdj261/cXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tuIb4VVoqWBCc9aSFzRfX1PJsZSje8bwbavJRX8af9Y=;
	b=gM91WkmdKLnuszd5deYGxA2v0fmnj2XC5Ov75glj+7M2rNmJkG+TfUbzmPW+LmvCU1hs
	 rADkn0YS0SFa6Tnd/AO2ihDxxZEOmRvEMxdsxjwrFJQW9j1HRc9ag/STwJZVPZcdn4NEe
	 k6iWYsSWoNhQFoS5F/H6LeFq4SptCAB/IY/AmXxOWAdGzjBQbnX6DJPXw0bbBmqRgSWl9
	 t2vTerzNI2xAJrKz/XqttG62rqoduT/5KBVHR46ygxQTBr0hse+8a71bn8ruJe4tUw5BG
	 w494GHQfgKITyW1KvoEOXdanDvDezjYb01J/ECm+Eu88vUqWCcrNdvVuJjIDdg/b+LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pZGDCZZf;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A7A606A31D
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 10:34:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A7A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pZGDCZZf
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso4505445e9.0
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 02:34:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985289; x=1797590089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tuIb4VVoqWBCc9aSFzRfX1PJsZSje8bwbavJRX8af9Y=;
        b=pZGDCZZfg2l3lH76EmtHeUpxxn/JYEt5ijfBKbduX4iJoficSU8Ce/9/j8QU4e/ecH
         9Z1tUlap+qmj0DNiPigt0TVsGJzjcrz5eeccuYTDeonituj9x2r/ozVw3VXmdIK/LDNz
         URx8KQOlDI4n1NT6R1MJTc3ag8MwbP4uKTqb7IGYulMcgfID8U5XkYr9hVmS2xN+IT2j
         33oSEomZrC6udtURiQ56QRRp92aVV97AVwXROcBr4unNoD4cEWDesitjiB5N9gKl0Bx4
         5ZFOqwU93UzHmf/ku9rNQQcpHs1VTyLcTQEDsSg9jGxBvod7KxB4VyLHVifwcxkqKjDy
         sqZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985289; x=1797590089;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tuIb4VVoqWBCc9aSFzRfX1PJsZSje8bwbavJRX8af9Y=;
        b=TMqoxNtwP/xsHFNJsNhhLqLEIm1d9/l9JSzVqBBp8fveMO5tb2sF2KiXM+Hwp3PGSl
         qDg3MA4nulWdhpoUhm+Gk0hTsOT2BtxYkgyB3Tpsc9hWf/inF7MUCV4+Me3qqq/3X4JB
         sFVlF97Aqn/+V2qqnQVS7K4+CAHq5ysbzDkiLD8KOMuFqKsEBEmQUwEuAowOkNV/879N
         FQ4zDtEPttA0XVx81T8pS+GotxdsTlZjomvFvT/JUAhA9M34BNhnoMSpVeOve/IR6NKa
         oCzgYk/MnaeNOUL1xVHSmeoHWAlYvHm0Qxk78GrEasEDBLkZUmyIwOvvjEV41EzjalQG
         fNnw==
X-Forwarded-Encrypted: i=1; AL+hErFCLSQo9PI6Eehd191rqMxTCnQahQ6VYJgveF8Zs5Vm7Zl8ZZNGktQVwA9oIA3Gf6EsFvlcDDqs/p4c@vger.kernel.org
X-Gm-Message-State: APuU4Z9rOdQZInwvXzlUFPFY/vWleMjiOoR0amrI1I7fBFNuyHqy/Je1
	Zs2HhyUoYSvsFq9IYT2ZFeuMF5xTtad7bsqPdUXc82tibvQhGxeBXgNI
X-Gm-Gg: AZFdTZeA6RwNhqR6NTNJA7II8TUL0F0gogLzhE644EyjjeS16uq0ai7wR7As/2Bw6xH
	m3we+6vKbSG8lk7o/iWdDqsSdASv5pVuA7jhCSt/FogOu/4hWHR8eewfZggtr5OSYT1NrLv63rk
	O4Fiw9DozSbN0O1ig3iLfUnYc1dJHrQGqoi779X8iPOMOsXsUmIM1Yb0jdqV8zMsDD3r9X55z44
	Dwm5YVNP+6LmjFKcLPlHj47ly+BhYpz07/Y5aCyClZRMwwQDk5xO8EodEjrj5HQ0M/I1Itdlfx1
	uqBWxncgTxV6VhwGY8j6FJhR9/Eqs/UWpGlgW9OK5Io7BaTCgMOzC7UnrZsMbb5Gk8Z1wKZz7c0
	cr2g0uETVBRNIcDlgcMijTCs1FKKfjK3z7Rs3uIZcy0P1EU2P0stZHos4KVENBfjvqBD57ZpmUc
	qwqt/UjBEwlfzbj3iU64oy0y7PzvePXo9lYKGgVSH4HiRBy0BzPwYeLfEhtv/6853fR9n2Df4P0
	ySoeHLpoKHXBdMofWqBrcogjf6TK4lmyVFyuUSE4kN7cG8tFuYgtrBfyVgVR27AJDyPxgr2EIQd
	pS3NFwFdzEdq8nubgfFQK35GuISlYFqPTvZtNXMI631Hbgsatqnll1ggaDZRpVS/Wg==
X-Received: by 2002:a05:600c:548e:b0:4bc:2986:a8c0 with SMTP id 5b1f17b1804b1-4bc2c077a88mr21640335e9.0.1796985288939;
        Fri, 11 Dec 2026 02:34:48 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af86f5sm19751135e9.3.2026.12.11.02.34.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:34:48 -0800 (PST)
Date: Fri, 11 Dec 2026 10:34:47 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, linux-kernel@vger.kernel.org,
 linux-gpio@vger.kernel.org
Subject: Re: [PATCH 3/5] pinctrl: berlin: add optional pinconf support
Message-ID: <20261211103447.794636e6@pumpkin>
In-Reply-To: <20261210170630.7887-4-jszhang@kernel.org>
References: <20261210170630.7887-1-jszhang@kernel.org>
	<20261210170630.7887-4-jszhang@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 11 Dec 2026 01:06:24 +0800
Jisheng Zhang <jszhang@kernel.org> wrote:

I spotted an odd return value, then found a few more things.

> Add pin configuration support for newer Synaptics SoCs.
>=20
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> ---
>  drivers/pinctrl/berlin/Kconfig  |   1 +
>  drivers/pinctrl/berlin/berlin.c | 270 ++++++++++++++++++++++++++------
>  drivers/pinctrl/berlin/berlin.h |  18 +++
>  3 files changed, 237 insertions(+), 52 deletions(-)
>=20
> diff --git a/drivers/pinctrl/berlin/Kconfig b/drivers/pinctrl/berlin/Kcon=
fig
> index 548b9005d3cc..70458def2f00 100644
> --- a/drivers/pinctrl/berlin/Kconfig
> +++ b/drivers/pinctrl/berlin/Kconfig
> @@ -3,6 +3,7 @@ if (ARCH_BERLIN || COMPILE_TEST)
> =20
>  config PINCTRL_BERLIN
>  	tristate
> +	select GENERIC_PINCONF
>  	select PINMUX
>  	select REGMAP_MMIO
> =20
> diff --git a/drivers/pinctrl/berlin/berlin.c b/drivers/pinctrl/berlin/ber=
lin.c
> index 9337de1973af..e6fd2092b29b 100644
> --- a/drivers/pinctrl/berlin/berlin.c
> +++ b/drivers/pinctrl/berlin/berlin.c
> @@ -7,22 +7,38 @@
>   * Antoine T=C3=A9nart <antoine.tenart@free-electrons.com>
>   */
> =20
> +#include <linux/bitfield.h>
>  #include <linux/io.h>
>  #include <linux/mfd/syscon.h>
> +#include <linux/minmax.h>
>  #include <linux/module.h>
>  #include <linux/of.h>
>  #include <linux/of_address.h>
>  #include <linux/of_device.h>
> +#include <linux/pinctrl/pinconf-generic.h>
> +#include <linux/pinctrl/pinconf.h>
>  #include <linux/pinctrl/pinctrl.h>
>  #include <linux/pinctrl/pinmux.h>
>  #include <linux/platform_device.h>
>  #include <linux/regmap.h>
>  #include <linux/slab.h>
> =20
> -#include "../core.h"
> -#include "../pinctrl-utils.h"
>  #include "berlin.h"
> =20
> +#define PINCFG_DS_10BIT		GENMASK(3, 0)
> +#define PINCFG_IE_10BIT		BIT(4)
> +#define PINCFG_PE_10BIT		BIT(5)
> +#define PINCFG_PS_10BIT		BIT(6)
> +#define PINCFG_SL_10BIT		BIT(7)
> +#define PINCFG_SPU_10BIT	BIT(8)
> +#define PINCFG_ST_10BIT		BIT(9)
> +#define PINCFG_DS_8BIT		GENMASK(2, 0)
> +#define PINCFG_IE_8BIT		BIT(3)
> +#define PINCFG_PD_8BIT		BIT(4)
> +#define PINCFG_PU_8BIT		BIT(5)
> +#define PINCFG_SL_8BIT		BIT(6)
> +#define PINCFG_ST_8BIT		BIT(7)

I'd reduce the common part of those names and expand the two
characters that describe the bits.
There isn't a namespace issue since they are in a .c file (or
a pretty private .h file if they need to be shared.
=20
> +
>  struct berlin_pinctrl {
>  	struct regmap *regmap;
>  	struct device *dev;
> @@ -47,59 +63,11 @@ static const char *berlin_pinctrl_get_group_name(stru=
ct pinctrl_dev *pctrl_dev,
>  	return pctrl->desc->groups[group].name;
>  }
> =20
> -static int berlin_pinctrl_dt_node_to_map(struct pinctrl_dev *pctrl_dev,
> -					 struct device_node *node,
> -					 struct pinctrl_map **map,
> -					 unsigned *num_maps)
> -{
> -	struct berlin_pinctrl *pctrl =3D pinctrl_dev_get_drvdata(pctrl_dev);
> -	struct property *prop;
> -	const char *function_name, *group_name;
> -	unsigned reserved_maps =3D 0;
> -	int ret, ngroups;
> -
> -	*map =3D NULL;
> -	*num_maps =3D 0;
> -
> -	ret =3D of_property_read_string(node, "function", &function_name);
> -	if (ret) {
> -		dev_err(pctrl->dev,
> -			"missing function property in node %pOFn\n", node);
> -		return -EINVAL;
> -	}
> -
> -	ngroups =3D of_property_count_strings(node, "groups");
> -	if (ngroups < 0) {
> -		dev_err(pctrl->dev,
> -			"missing groups property in node %pOFn\n", node);
> -		return -EINVAL;
> -	}
> -
> -	ret =3D pinctrl_utils_reserve_map(pctrl_dev, map, &reserved_maps,
> -					num_maps, ngroups);
> -	if (ret) {
> -		dev_err(pctrl->dev, "can't reserve map: %d\n", ret);
> -		return ret;
> -	}
> -
> -	of_property_for_each_string(node, "groups", prop, group_name) {
> -		ret =3D pinctrl_utils_add_map_mux(pctrl_dev, map, &reserved_maps,
> -						num_maps, group_name,
> -						function_name);
> -		if (ret) {
> -			dev_err(pctrl->dev, "can't add map: %d\n", ret);
> -			return ret;
> -		}
> -	}
> -
> -	return 0;
> -}
> -
>  static const struct pinctrl_ops berlin_pinctrl_ops =3D {
>  	.get_groups_count	=3D berlin_pinctrl_get_group_count,
>  	.get_group_name		=3D berlin_pinctrl_get_group_name,
> -	.dt_node_to_map		=3D berlin_pinctrl_dt_node_to_map,
> -	.dt_free_map		=3D pinctrl_utils_free_map,
> +	.dt_node_to_map		=3D pinconf_generic_dt_node_to_map_group,
> +	.dt_free_map		=3D pinconf_generic_dt_free_map,
>  };
> =20
>  static int berlin_pinmux_get_functions_count(struct pinctrl_dev *pctrl_d=
ev)
> @@ -177,6 +145,203 @@ static const struct pinmux_ops berlin_pinmux_ops =
=3D {
>  	.set_mux		=3D &berlin_pinmux_set,
>  };
> =20
> +static int berlin_pinconf_group_get(struct pinctrl_dev *pctrl_dev,
> +				    unsigned int group, unsigned long *configs)
> +{
> +	enum pin_config_param param =3D pinconf_to_config_param(*configs);
> +	struct berlin_pinctrl *pctrl =3D pinctrl_dev_get_drvdata(pctrl_dev);
> +	const struct berlin_desc_group *group_desc =3D pctrl->desc->groups + gr=
oup;
> +	bool enabled;
> +	u32 val;
> +	int ret;
> +	u8 conf_bits =3D group_desc->conf_bits;
> +
> +	if (!conf_bits)
> +		return -ENOTSUPP;
> +
> +	ret =3D regmap_read(pctrl->regmap, group_desc->conf_offset, &val);
> +	if (ret)
> +		return ret;
> +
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
> +	case PIN_CONFIG_DRIVE_STRENGTH_UA:
> +		if (!pctrl->desc->drive_strengths_ua)
> +			return -ENOTSUPP;
> +		enabled =3D true;
> +		if (conf_bits =3D=3D 10)
> +			val =3D FIELD_GET(PINCFG_DS_10BIT, val);
> +		else
> +			val =3D FIELD_GET(PINCFG_DS_8BIT, val);
> +		if (val >=3D pctrl->desc->num_drive_strengths)
> +			return -EINVAL;
> +		val =3D pctrl->desc->drive_strengths_ua[val];
> +		break;
> +	case PIN_CONFIG_INPUT_ENABLE:
> +		if (conf_bits =3D=3D 10)
> +			enabled =3D val & PINCFG_IE_10BIT;
> +		else
> +			enabled =3D val & PINCFG_IE_8BIT;
> +		val =3D enabled ? 1 : 0;
> +		break;
> +	case PIN_CONFIG_INPUT_SCHMITT_ENABLE:
> +		if (conf_bits =3D=3D 10)
> +			enabled =3D val & PINCFG_ST_10BIT;
> +		else
> +			enabled =3D val & PINCFG_ST_8BIT;
> +		val =3D enabled ? 1 : 0;
> +		break;
> +	case PIN_CONFIG_SLEW_RATE:
> +		if (conf_bits =3D=3D 10)
> +			enabled =3D val & PINCFG_SL_10BIT;
> +		else
> +			enabled =3D val & PINCFG_SL_8BIT;
> +		val =3D enabled ? 1 : 0;
> +		break;
> +	default:
> +		return -ENOTSUPP;
> +	}
> +
> +	*configs =3D pinconf_to_config_packed(param, val);
> +	return enabled ? 0 : -EINVAL;

That pair looks strange to me.
Why save the parameter value and then return an error (mostly) if the
parameter is zero.

All the (conf_bits =3D=3D 10) conditionals are a pain as well.
Someone shoot the hardware designers for adding bits in the middle.

Did you try converting the 8 bit form to the 10 bit one before
processing (and after for set below).

> +}
> +
> +static int berlin_pinconf_group_set(struct pinctrl_dev *pctrl_dev,
> +				    unsigned int group, unsigned long *configs,
> +				    unsigned int nconfigs)
> +{
> +	struct berlin_pinctrl *pctrl =3D pinctrl_dev_get_drvdata(pctrl_dev);
> +	const struct berlin_desc_group *group_desc =3D pctrl->desc->groups + gr=
oup;
> +	u8 conf_bits =3D group_desc->conf_bits;
> +	unsigned int num_strengths;
> +	u32 mask =3D 0, val =3D 0;
> +	unsigned int i, j;
> +
> +	if (!conf_bits)
> +		return -ENOTSUPP;
> +
> +	for (i =3D 0; i < nconfigs; i++) {
> +		enum pin_config_param param =3D
> +					pinconf_to_config_param(configs[i]);

No need to split.

> +		u32 arg =3D pinconf_to_config_argument(configs[i]);
> +
> +		switch (param) {
> +		case PIN_CONFIG_BIAS_DISABLE:
> +		case PIN_CONFIG_BIAS_PULL_DOWN:
> +		case PIN_CONFIG_BIAS_PULL_UP:
> +			if (param !=3D PIN_CONFIG_BIAS_DISABLE && arg > 1)
> +				return -EINVAL;
> +
> +			if (conf_bits =3D=3D 10) {
> +				mask |=3D PINCFG_PE_10BIT | PINCFG_PS_10BIT |
> +					PINCFG_SPU_10BIT;
> +				val &=3D ~(PINCFG_PE_10BIT | PINCFG_PS_10BIT |
> +					 PINCFG_SPU_10BIT);
> +				if (param !=3D PIN_CONFIG_BIAS_DISABLE && arg) {
> +					val |=3D PINCFG_PE_10BIT;
> +					if (param =3D=3D PIN_CONFIG_BIAS_PULL_UP)
> +						val |=3D PINCFG_PS_10BIT;
> +				}
> +			} else {
> +				mask |=3D PINCFG_PU_8BIT | PINCFG_PD_8BIT;
> +				val &=3D ~(PINCFG_PU_8BIT | PINCFG_PD_8BIT);
> +				if (param !=3D PIN_CONFIG_BIAS_DISABLE && arg)
> +					val |=3D param =3D=3D PIN_CONFIG_BIAS_PULL_UP ?
> +						PINCFG_PU_8BIT : PINCFG_PD_8BIT;
> +			}
> +			break;
> +		case PIN_CONFIG_DRIVE_STRENGTH_UA:
> +			if (!pctrl->desc->drive_strengths_ua)
> +				return -ENOTSUPP;
> +			num_strengths =3D min_t(unsigned int,
> +					      pctrl->desc->num_drive_strengths,
> +					      conf_bits =3D=3D 10 ?
> +					      FIELD_MAX(PINCFG_DS_10BIT) + 1 :
> +					      FIELD_MAX(PINCFG_DS_8BIT) + 1);

Rather than bound the count, adjust the error test below.
I'd have thought that test shouldn't fail since the drive strengths
are (probably) hardware dependant as is the 8/10 bit config flag.
It there are more than 16 there is definitely a bug somewhere.

> +			for (j =3D 0; j < num_strengths; j++)
> +				if (pctrl->desc->drive_strengths_ua[j] =3D=3D arg)

Would it be better to use an ordered compare?
(Assuming the hardware values are increasing - which I'd expect.)

> +					break;
> +			if (j =3D=3D num_strengths)
> +				return -EINVAL;
> +
> +			if (conf_bits =3D=3D 10) {
> +				mask |=3D PINCFG_DS_10BIT;
> +				val &=3D ~PINCFG_DS_10BIT;
> +				val |=3D FIELD_PREP(PINCFG_DS_10BIT, j);
> +			} else {

You could check for j > 8 here.

> +				mask |=3D PINCFG_DS_8BIT;
> +				val &=3D ~PINCFG_DS_8BIT;
> +				val |=3D FIELD_PREP(PINCFG_DS_8BIT, j);
> +			}
> +			break;
> +		case PIN_CONFIG_INPUT_ENABLE:
> +			if (conf_bits =3D=3D 10) {
> +				mask |=3D PINCFG_IE_10BIT;
> +				if (arg)
> +					val |=3D PINCFG_IE_10BIT;
> +			} else {
> +				mask |=3D PINCFG_IE_8BIT;
> +				if (arg)
> +					val |=3D PINCFG_IE_8BIT;
> +			}
> +			break;
> +		case PIN_CONFIG_INPUT_SCHMITT_ENABLE:
> +			if (conf_bits =3D=3D 10) {
> +				mask |=3D PINCFG_ST_10BIT;
> +				if (arg)
> +					val |=3D PINCFG_ST_10BIT;
> +			} else {
> +				mask |=3D PINCFG_ST_8BIT;
> +				if (arg)
> +					val |=3D PINCFG_ST_8BIT;
> +			}
> +			break;
> +		case PIN_CONFIG_SLEW_RATE:
> +			if (conf_bits =3D=3D 10) {
> +				mask |=3D PINCFG_SL_10BIT;
> +				if (arg)
> +					val |=3D PINCFG_SL_10BIT;
> +			} else {
> +				mask |=3D PINCFG_SL_8BIT;
> +				if (arg)
> +					val |=3D PINCFG_SL_8BIT;
> +			}
> +			break;
> +		default:
> +			return -ENOTSUPP;
> +		}
> +	}
> +
> +	return regmap_update_bits(pctrl->regmap, group_desc->conf_offset, mask,=
 val);
> +}
> +
> +static const struct pinconf_ops berlin_confops =3D {
> +	.is_generic =3D true,
> +	.pin_config_group_get =3D berlin_pinconf_group_get,
> +	.pin_config_group_set =3D berlin_pinconf_group_set,
> +};
> +
>  static int berlin_pinctrl_add_function(struct berlin_pinctrl *pctrl,
>  				       const char *name)
>  {
> @@ -286,6 +451,7 @@ static const struct pinctrl_desc berlin_pctrl_desc =
=3D {
>  	.name		=3D "berlin-pinctrl",
>  	.pctlops	=3D &berlin_pinctrl_ops,
>  	.pmxops		=3D &berlin_pinmux_ops,
> +	.confops	=3D &berlin_confops,
>  	.owner		=3D THIS_MODULE,
>  };
> =20
> diff --git a/drivers/pinctrl/berlin/berlin.h b/drivers/pinctrl/berlin/ber=
lin.h
> index 7e7096842eda..6d9af5ea4cb8 100644
> --- a/drivers/pinctrl/berlin/berlin.h
> +++ b/drivers/pinctrl/berlin/berlin.h
> @@ -20,14 +20,32 @@ struct berlin_desc_group {
>  	u16				offset;
>  	u8				bit_width;
>  	u8				lsb;
> +	u16				conf_offset;
> +	u8				conf_bits;
>  	struct berlin_desc_function	*functions;
>  };
> =20
>  struct berlin_pinctrl_desc {
>  	const struct berlin_desc_group	*groups;
>  	unsigned			ngroups;
> +	/* Drive current in microamps, indexed by the hardware selector. */
> +	const u32			*drive_strengths_ua;
> +	unsigned int			num_drive_strengths;

If you swap those over you lose two 32bit pads.
Probably doesn't make much difference but it is good practise.

David

>  };
> =20
> +#define BERLIN_PINCTRLCONF_GROUP(_name, _offset, _width, _lsb,		\
> +		_conf_offset, _conf_bits, ...)				\
> +	{								\
> +		.name =3D _name,						\
> +		.offset =3D _offset,					\
> +		.bit_width =3D _width,					\
> +		.lsb =3D _lsb,						\
> +		.conf_offset =3D _conf_offset,				\
> +		.conf_bits =3D _conf_bits,				\
> +		.functions =3D (struct berlin_desc_function[]){		\
> +			__VA_ARGS__, { } },				\
> +	}
> +
>  #define BERLIN_PINCTRL_GROUP(_name, _offset, _width, _lsb, ...)		\
>  	{								\
>  		.name =3D _name,						\

