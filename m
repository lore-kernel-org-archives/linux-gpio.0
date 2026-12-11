Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006951;
	b=D14mowimrAplBTf4jIcNefYeQQEz69B+/+YpNDzzpX0GiQI0EBLHA5/rI7whqHZc8oPu
	 fMUe6g6jKtSV6iQp64PmJZUxcbJMEFkk/U6vw6wTvSER7YsfWp0iAEak1NFXRIEusAMYT
	 NnXyWbMjY6i+1taiJCymekSAJuL1Jl2UuYg70VRiiO1tJ7THu4+/KfDVuZwg8+8DttXap
	 QCONSyxk1I2uhJP8nsH4hjV6cp/zadXfRyktBUf5oRA8wbWV7hgmf+bWDAfcpby7gjkox
	 cJlrwlJQQrtjQemUEl8HvPfms6Lix5SY/Y1ccuGaOg2TlvnVDKeJSJWNzSrP1uxPfWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006951;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=/Usg3RW/BfjiqQ8x7Vuw68uRFsclWvGZMek+uBSjHik=;
	b=B2rf5SIFpSTvo50Pq8PzbN9XjAHJl03P9si/fFQuYLBsqG6IKIOK+z2NtCcgPYwEax2U
	 ZDAkSmPOdAZ1L0/jHV7czl4cRkj/7fSV/so2mLAthyHDnIWY94aZJ4Xcpg8zYos8k7GbT
	 Tz37FKoQ3mGIUmLRU+SXcrM+exotZYxBjUEupzu/1Ef9pvXTWtm16GfU1ghKq76QsRR09
	 i5mRhmu/jdMmw+Nah3Pqw5wiNMXFQ0cN+1/pSerwEs/kPJcdC/Pb+zZOKAQ+YtAjFxchj
	 mi08pxgkF5T6irBX7nr8cEIY0juDTyhSzkD23Xs2cPlM/NjjfWhU9Xs53wWlDW8zMzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJzKzoyP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF58606A329;
	Fri, 11 Dec 2026 16:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJzKzoyP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAE031F01562;
	Fri, 11 Dec 2026 16:35:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006951;
	bh=/Usg3RW/BfjiqQ8x7Vuw68uRFsclWvGZMek+uBSjHik=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BJzKzoyP8m7nhsNu+BOfCscj7XGGCII1EEtU76BDzv1xv3sN0O4ujFgpHps6e5adN
	 JuzpZB1J8xUjZ+gts2IHJK7LOk/FOr7X8kCI7CBk2AKFQE44SMGDUd4dc1P5aaT3Nb
	 4zhAgH9ju8AHA3rW3hQHAbfYKkQAbnkWcwNud79vhBoVDRVSAnqH23ySisG5lDCJ5T
	 tPcr/GF5IwpY73QTTLdAP7zUHdQ3QppUw5FGS78lNnQLqtY9CjRnopiad36oREjV2l
	 x4UmOoLjRJRDvBiQ3welnU+wS0yuGlIqR/UJi4mRRDqyo2V3vV1C5CAfu3K8qLYfhO
	 zw527YSnB9DFg==
Date: Sat, 12 Dec 2026 00:15:26 +0800
From: Jisheng Zhang <jszhang@kernel.org>
To: David Laight <david.laight.linux@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: Re: [PATCH 3/5] pinctrl: berlin: add optional pinconf support
Message-ID: <axwhnq0PREZXqCaP@xhacker>
References: <20261210170630.7887-1-jszhang@kernel.org>
 <20261210170630.7887-4-jszhang@kernel.org>
 <20261211103447.794636e6@pumpkin>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211103447.794636e6@pumpkin>

On Fri, Dec 11, 2026 at 10:34:47AM +0000, David Laight wrote:
> On Fri, 11 Dec 2026 01:06:24 +0800
> Jisheng Zhang <jszhang@kernel.org> wrote:
> 
> I spotted an odd return value, then found a few more things.
> 
> > Add pin configuration support for newer Synaptics SoCs.
> > 
> > Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> > ---
> >  drivers/pinctrl/berlin/Kconfig  |   1 +
> >  drivers/pinctrl/berlin/berlin.c | 270 ++++++++++++++++++++++++++------
> >  drivers/pinctrl/berlin/berlin.h |  18 +++
> >  3 files changed, 237 insertions(+), 52 deletions(-)
> > 
> > diff --git a/drivers/pinctrl/berlin/Kconfig b/drivers/pinctrl/berlin/Kconfig
> > index 548b9005d3cc..70458def2f00 100644
> > --- a/drivers/pinctrl/berlin/Kconfig
> > +++ b/drivers/pinctrl/berlin/Kconfig
> > @@ -3,6 +3,7 @@ if (ARCH_BERLIN || COMPILE_TEST)
> >  
> >  config PINCTRL_BERLIN
> >  	tristate
> > +	select GENERIC_PINCONF
> >  	select PINMUX
> >  	select REGMAP_MMIO
> >  
> > diff --git a/drivers/pinctrl/berlin/berlin.c b/drivers/pinctrl/berlin/berlin.c
> > index 9337de1973af..e6fd2092b29b 100644
> > --- a/drivers/pinctrl/berlin/berlin.c
> > +++ b/drivers/pinctrl/berlin/berlin.c
> > @@ -7,22 +7,38 @@
> >   * Antoine Ténart <antoine.tenart@free-electrons.com>
> >   */
> >  
> > +#include <linux/bitfield.h>
> >  #include <linux/io.h>
> >  #include <linux/mfd/syscon.h>
> > +#include <linux/minmax.h>
> >  #include <linux/module.h>
> >  #include <linux/of.h>
> >  #include <linux/of_address.h>
> >  #include <linux/of_device.h>
> > +#include <linux/pinctrl/pinconf-generic.h>
> > +#include <linux/pinctrl/pinconf.h>
> >  #include <linux/pinctrl/pinctrl.h>
> >  #include <linux/pinctrl/pinmux.h>
> >  #include <linux/platform_device.h>
> >  #include <linux/regmap.h>
> >  #include <linux/slab.h>
> >  
> > -#include "../core.h"
> > -#include "../pinctrl-utils.h"
> >  #include "berlin.h"
> >  
> > +#define PINCFG_DS_10BIT		GENMASK(3, 0)
> > +#define PINCFG_IE_10BIT		BIT(4)
> > +#define PINCFG_PE_10BIT		BIT(5)
> > +#define PINCFG_PS_10BIT		BIT(6)
> > +#define PINCFG_SL_10BIT		BIT(7)
> > +#define PINCFG_SPU_10BIT	BIT(8)
> > +#define PINCFG_ST_10BIT		BIT(9)
> > +#define PINCFG_DS_8BIT		GENMASK(2, 0)
> > +#define PINCFG_IE_8BIT		BIT(3)
> > +#define PINCFG_PD_8BIT		BIT(4)
> > +#define PINCFG_PU_8BIT		BIT(5)
> > +#define PINCFG_SL_8BIT		BIT(6)
> > +#define PINCFG_ST_8BIT		BIT(7)
> 
> I'd reduce the common part of those names and expand the two
> characters that describe the bits.

I just used HW naming, then people can match them with the HW doc
when reading the code.

> There isn't a namespace issue since they are in a .c file (or
> a pretty private .h file if they need to be shared.
>  
> > +
> >  struct berlin_pinctrl {
> >  	struct regmap *regmap;
> >  	struct device *dev;
> > @@ -47,59 +63,11 @@ static const char *berlin_pinctrl_get_group_name(struct pinctrl_dev *pctrl_dev,
> >  	return pctrl->desc->groups[group].name;
> >  }
> >  
> > -static int berlin_pinctrl_dt_node_to_map(struct pinctrl_dev *pctrl_dev,
> > -					 struct device_node *node,
> > -					 struct pinctrl_map **map,
> > -					 unsigned *num_maps)
> > -{
> > -	struct berlin_pinctrl *pctrl = pinctrl_dev_get_drvdata(pctrl_dev);
> > -	struct property *prop;
> > -	const char *function_name, *group_name;
> > -	unsigned reserved_maps = 0;
> > -	int ret, ngroups;
> > -
> > -	*map = NULL;
> > -	*num_maps = 0;
> > -
> > -	ret = of_property_read_string(node, "function", &function_name);
> > -	if (ret) {
> > -		dev_err(pctrl->dev,
> > -			"missing function property in node %pOFn\n", node);
> > -		return -EINVAL;
> > -	}
> > -
> > -	ngroups = of_property_count_strings(node, "groups");
> > -	if (ngroups < 0) {
> > -		dev_err(pctrl->dev,
> > -			"missing groups property in node %pOFn\n", node);
> > -		return -EINVAL;
> > -	}
> > -
> > -	ret = pinctrl_utils_reserve_map(pctrl_dev, map, &reserved_maps,
> > -					num_maps, ngroups);
> > -	if (ret) {
> > -		dev_err(pctrl->dev, "can't reserve map: %d\n", ret);
> > -		return ret;
> > -	}
> > -
> > -	of_property_for_each_string(node, "groups", prop, group_name) {
> > -		ret = pinctrl_utils_add_map_mux(pctrl_dev, map, &reserved_maps,
> > -						num_maps, group_name,
> > -						function_name);
> > -		if (ret) {
> > -			dev_err(pctrl->dev, "can't add map: %d\n", ret);
> > -			return ret;
> > -		}
> > -	}
> > -
> > -	return 0;
> > -}
> > -
> >  static const struct pinctrl_ops berlin_pinctrl_ops = {
> >  	.get_groups_count	= berlin_pinctrl_get_group_count,
> >  	.get_group_name		= berlin_pinctrl_get_group_name,
> > -	.dt_node_to_map		= berlin_pinctrl_dt_node_to_map,
> > -	.dt_free_map		= pinctrl_utils_free_map,
> > +	.dt_node_to_map		= pinconf_generic_dt_node_to_map_group,
> > +	.dt_free_map		= pinconf_generic_dt_free_map,
> >  };
> >  
> >  static int berlin_pinmux_get_functions_count(struct pinctrl_dev *pctrl_dev)
> > @@ -177,6 +145,203 @@ static const struct pinmux_ops berlin_pinmux_ops = {
> >  	.set_mux		= &berlin_pinmux_set,
> >  };
> >  
> > +static int berlin_pinconf_group_get(struct pinctrl_dev *pctrl_dev,
> > +				    unsigned int group, unsigned long *configs)
> > +{
> > +	enum pin_config_param param = pinconf_to_config_param(*configs);
> > +	struct berlin_pinctrl *pctrl = pinctrl_dev_get_drvdata(pctrl_dev);
> > +	const struct berlin_desc_group *group_desc = pctrl->desc->groups + group;
> > +	bool enabled;
> > +	u32 val;
> > +	int ret;
> > +	u8 conf_bits = group_desc->conf_bits;
> > +
> > +	if (!conf_bits)
> > +		return -ENOTSUPP;
> > +
> > +	ret = regmap_read(pctrl->regmap, group_desc->conf_offset, &val);
> > +	if (ret)
> > +		return ret;
> > +
> > +	switch (param) {
> > +	case PIN_CONFIG_BIAS_DISABLE:
> > +		if (conf_bits == 10)
> > +			enabled = !(val & PINCFG_PE_10BIT);
> > +		else
> > +			enabled = !(val & (PINCFG_PD_8BIT | PINCFG_PU_8BIT));
> > +		val = 0;
> > +		break;
> > +	case PIN_CONFIG_BIAS_PULL_DOWN:
> > +		if (conf_bits == 10)
> > +			enabled = (val & (PINCFG_PE_10BIT | PINCFG_PS_10BIT)) == PINCFG_PE_10BIT;
> > +		else
> > +			enabled = val & PINCFG_PD_8BIT;
> > +		val = enabled ? 1 : 0;
> > +		break;
> > +	case PIN_CONFIG_BIAS_PULL_UP:
> > +		if (conf_bits == 10)
> > +			enabled = (val & (PINCFG_PE_10BIT | PINCFG_PS_10BIT)) ==
> > +				  (PINCFG_PE_10BIT | PINCFG_PS_10BIT);
> > +		else
> > +			enabled = val & PINCFG_PU_8BIT;
> > +		val = enabled ? 1 : 0;
> > +		break;
> > +	case PIN_CONFIG_DRIVE_STRENGTH_UA:
> > +		if (!pctrl->desc->drive_strengths_ua)
> > +			return -ENOTSUPP;
> > +		enabled = true;
> > +		if (conf_bits == 10)
> > +			val = FIELD_GET(PINCFG_DS_10BIT, val);
> > +		else
> > +			val = FIELD_GET(PINCFG_DS_8BIT, val);
> > +		if (val >= pctrl->desc->num_drive_strengths)
> > +			return -EINVAL;
> > +		val = pctrl->desc->drive_strengths_ua[val];
> > +		break;
> > +	case PIN_CONFIG_INPUT_ENABLE:
> > +		if (conf_bits == 10)
> > +			enabled = val & PINCFG_IE_10BIT;
> > +		else
> > +			enabled = val & PINCFG_IE_8BIT;
> > +		val = enabled ? 1 : 0;
> > +		break;
> > +	case PIN_CONFIG_INPUT_SCHMITT_ENABLE:
> > +		if (conf_bits == 10)
> > +			enabled = val & PINCFG_ST_10BIT;
> > +		else
> > +			enabled = val & PINCFG_ST_8BIT;
> > +		val = enabled ? 1 : 0;
> > +		break;
> > +	case PIN_CONFIG_SLEW_RATE:
> > +		if (conf_bits == 10)
> > +			enabled = val & PINCFG_SL_10BIT;
> > +		else
> > +			enabled = val & PINCFG_SL_8BIT;
> > +		val = enabled ? 1 : 0;
> > +		break;
> > +	default:
> > +		return -ENOTSUPP;
> > +	}
> > +
> > +	*configs = pinconf_to_config_packed(param, val);
> > +	return enabled ? 0 : -EINVAL;
> 
> That pair looks strange to me.
> Why save the parameter value and then return an error (mostly) if the
> parameter is zero.

Fixed in v2.

> 
> All the (conf_bits == 10) conditionals are a pain as well.
> Someone shoot the hardware designers for adding bits in the middle.

I can't agree with you any more ;)

> 
> Did you try converting the 8 bit form to the 10 bit one before
> processing (and after for set below).

The bit layout of 8bits and 10bits are different, I can unify them
but then I need to do some decoding, so I keep the conditionals in v2.

> 
> > +}
> > +
> > +static int berlin_pinconf_group_set(struct pinctrl_dev *pctrl_dev,
> > +				    unsigned int group, unsigned long *configs,
> > +				    unsigned int nconfigs)
> > +{
> > +	struct berlin_pinctrl *pctrl = pinctrl_dev_get_drvdata(pctrl_dev);
> > +	const struct berlin_desc_group *group_desc = pctrl->desc->groups + group;
> > +	u8 conf_bits = group_desc->conf_bits;
> > +	unsigned int num_strengths;
> > +	u32 mask = 0, val = 0;
> > +	unsigned int i, j;
> > +
> > +	if (!conf_bits)
> > +		return -ENOTSUPP;
> > +
> > +	for (i = 0; i < nconfigs; i++) {
> > +		enum pin_config_param param =
> > +					pinconf_to_config_param(configs[i]);
> 
> No need to split.

Fixed in v2

> 
> > +		u32 arg = pinconf_to_config_argument(configs[i]);
> > +
> > +		switch (param) {
> > +		case PIN_CONFIG_BIAS_DISABLE:
> > +		case PIN_CONFIG_BIAS_PULL_DOWN:
> > +		case PIN_CONFIG_BIAS_PULL_UP:
> > +			if (param != PIN_CONFIG_BIAS_DISABLE && arg > 1)
> > +				return -EINVAL;
> > +
> > +			if (conf_bits == 10) {
> > +				mask |= PINCFG_PE_10BIT | PINCFG_PS_10BIT |
> > +					PINCFG_SPU_10BIT;
> > +				val &= ~(PINCFG_PE_10BIT | PINCFG_PS_10BIT |
> > +					 PINCFG_SPU_10BIT);
> > +				if (param != PIN_CONFIG_BIAS_DISABLE && arg) {
> > +					val |= PINCFG_PE_10BIT;
> > +					if (param == PIN_CONFIG_BIAS_PULL_UP)
> > +						val |= PINCFG_PS_10BIT;
> > +				}
> > +			} else {
> > +				mask |= PINCFG_PU_8BIT | PINCFG_PD_8BIT;
> > +				val &= ~(PINCFG_PU_8BIT | PINCFG_PD_8BIT);
> > +				if (param != PIN_CONFIG_BIAS_DISABLE && arg)
> > +					val |= param == PIN_CONFIG_BIAS_PULL_UP ?
> > +						PINCFG_PU_8BIT : PINCFG_PD_8BIT;
> > +			}
> > +			break;
> > +		case PIN_CONFIG_DRIVE_STRENGTH_UA:
> > +			if (!pctrl->desc->drive_strengths_ua)
> > +				return -ENOTSUPP;
> > +			num_strengths = min_t(unsigned int,
> > +					      pctrl->desc->num_drive_strengths,
> > +					      conf_bits == 10 ?
> > +					      FIELD_MAX(PINCFG_DS_10BIT) + 1 :
> > +					      FIELD_MAX(PINCFG_DS_8BIT) + 1);
> 
> Rather than bound the count, adjust the error test below.
> I'd have thought that test shouldn't fail since the drive strengths
> are (probably) hardware dependant as is the 8/10 bit config flag.
> It there are more than 16 there is definitely a bug somewhere.
> 
> > +			for (j = 0; j < num_strengths; j++)
> > +				if (pctrl->desc->drive_strengths_ua[j] == arg)
> 
> Would it be better to use an ordered compare?
> (Assuming the hardware values are increasing - which I'd expect.)
> 
> > +					break;
> > +			if (j == num_strengths)
> > +				return -EINVAL;
> > +
> > +			if (conf_bits == 10) {
> > +				mask |= PINCFG_DS_10BIT;
> > +				val &= ~PINCFG_DS_10BIT;
> > +				val |= FIELD_PREP(PINCFG_DS_10BIT, j);
> > +			} else {
> 
> You could check for j > 8 here.

Above three commens are addressed in v2.

> 
> > +				mask |= PINCFG_DS_8BIT;
> > +				val &= ~PINCFG_DS_8BIT;
> > +				val |= FIELD_PREP(PINCFG_DS_8BIT, j);
> > +			}
> > +			break;
> > +		case PIN_CONFIG_INPUT_ENABLE:
> > +			if (conf_bits == 10) {
> > +				mask |= PINCFG_IE_10BIT;
> > +				if (arg)
> > +					val |= PINCFG_IE_10BIT;
> > +			} else {
> > +				mask |= PINCFG_IE_8BIT;
> > +				if (arg)
> > +					val |= PINCFG_IE_8BIT;
> > +			}
> > +			break;
> > +		case PIN_CONFIG_INPUT_SCHMITT_ENABLE:
> > +			if (conf_bits == 10) {
> > +				mask |= PINCFG_ST_10BIT;
> > +				if (arg)
> > +					val |= PINCFG_ST_10BIT;
> > +			} else {
> > +				mask |= PINCFG_ST_8BIT;
> > +				if (arg)
> > +					val |= PINCFG_ST_8BIT;
> > +			}
> > +			break;
> > +		case PIN_CONFIG_SLEW_RATE:
> > +			if (conf_bits == 10) {
> > +				mask |= PINCFG_SL_10BIT;
> > +				if (arg)
> > +					val |= PINCFG_SL_10BIT;
> > +			} else {
> > +				mask |= PINCFG_SL_8BIT;
> > +				if (arg)
> > +					val |= PINCFG_SL_8BIT;
> > +			}
> > +			break;
> > +		default:
> > +			return -ENOTSUPP;
> > +		}
> > +	}
> > +
> > +	return regmap_update_bits(pctrl->regmap, group_desc->conf_offset, mask, val);
> > +}
> > +
> > +static const struct pinconf_ops berlin_confops = {
> > +	.is_generic = true,
> > +	.pin_config_group_get = berlin_pinconf_group_get,
> > +	.pin_config_group_set = berlin_pinconf_group_set,
> > +};
> > +
> >  static int berlin_pinctrl_add_function(struct berlin_pinctrl *pctrl,
> >  				       const char *name)
> >  {
> > @@ -286,6 +451,7 @@ static const struct pinctrl_desc berlin_pctrl_desc = {
> >  	.name		= "berlin-pinctrl",
> >  	.pctlops	= &berlin_pinctrl_ops,
> >  	.pmxops		= &berlin_pinmux_ops,
> > +	.confops	= &berlin_confops,
> >  	.owner		= THIS_MODULE,
> >  };
> >  
> > diff --git a/drivers/pinctrl/berlin/berlin.h b/drivers/pinctrl/berlin/berlin.h
> > index 7e7096842eda..6d9af5ea4cb8 100644
> > --- a/drivers/pinctrl/berlin/berlin.h
> > +++ b/drivers/pinctrl/berlin/berlin.h
> > @@ -20,14 +20,32 @@ struct berlin_desc_group {
> >  	u16				offset;
> >  	u8				bit_width;
> >  	u8				lsb;
> > +	u16				conf_offset;
> > +	u8				conf_bits;
> >  	struct berlin_desc_function	*functions;
> >  };
> >  
> >  struct berlin_pinctrl_desc {
> >  	const struct berlin_desc_group	*groups;
> >  	unsigned			ngroups;
> > +	/* Drive current in microamps, indexed by the hardware selector. */
> > +	const u32			*drive_strengths_ua;
> > +	unsigned int			num_drive_strengths;
> 
> If you swap those over you lose two 32bit pads.
> Probably doesn't make much difference but it is good practise.

Good idea, adopted your suggestion in v2.

Thanks very much for the review.
