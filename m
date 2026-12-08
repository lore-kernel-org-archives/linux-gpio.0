Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758074;
	b=ITtn4PeVjqLlbptnXYshnVMccit0LZ3nrT+heubzc6tJVr3TVzhxewQDaay1uO89/vWR
	 T/wiGjdyIwktImxs1FqUydNnct57vqA2aocvuR8Mb+ARm/IINKCZp0dmMMCwYVS8lmpUm
	 2pKK456SYtpORiW4c8MeJKoxbNAGS8MH3+B9Qtop7p0W+7TggFNfCNijjp80oHC7Q3Wor
	 AgbQsIEe1Cdy0Lig4lKPpLNmPCFNT055sfMnwoglYYW+W0140kvMiBVzgml4Mb9qEXYpq
	 vNBuzTehzv7qPhE02FPcMq7gowczuEslSAD9v8MVL3/RFRkKLO4f1ncQ6x5/jM4o0Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758074;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bd31kMYgASV0jkHD0Q8PojSOuQKgndS+8VwIa4XNXM0=;
	b=jXmu1m7TcHBMYy2nyMV0z/X0nX9LkG8ddb1OgqXKLIwj31sInNAyMh8xpXlHu8ibqeld
	 pPeJDKpKzl8lgD7ji1MBke+0v9H2BtRtKQ3kkASc6Y4AhQfLbc6gykr23IZnr/EGqDqlC
	 1RTCnCNrqC5CkLNDLb87YMEJL7EhlGg7pwhW40Mgu9LcoCveSpg+/pd9ABCRTBiqyHQFJ
	 mFbVeWbHSj/4vApGtK59acsLgN7bvmmdCxUIWq5E1GoG9GPXRZsLGRIJYcYym7Z324eAn
	 tpmqbnk/AOXaXy9b+ldLE+YtaMzePQfDmhm5IxeWKjnxZ8v8H3dNkjf3f+Guu+DIS+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdVe5MJQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5769C606A32D;
	Tue,  8 Dec 2026 19:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdVe5MJQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8C531F00936;
	Tue,  8 Dec 2026 19:27:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758073;
	bh=bd31kMYgASV0jkHD0Q8PojSOuQKgndS+8VwIa4XNXM0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EdVe5MJQFOYYPwm7O2c4HpBkI2qpMi5m6J+nX80dsmJP+cQ+OJUk/VwZvoQygD0Wa
	 VKei2ysbChjL2g1S+QaAYY0G+0jUcZXaRHLAkNFBJIVBCo02cKtkERS3cjJHCQ7Ovs
	 aR6hiEtliOju0/bYC6f4GkX6LuF4xOiLnsUOd7dD1+6jo1Jl5QpuG9NrFX10ewFgxk
	 5+KC3Zgt0YF1eFo8Y/5gIPx7l78xBwuALY33rxF7iA+Svw+PyPpjdy6WPwrvqJ7s5z
	 l5HQSaVXU3ksHvFydsw+1mONbLu39gUt4PaEt4dme68oqX8U3KqNtddvQdNZjHwg+f
	 TjE0TpBGnzBUw==
Message-ID: <sashiko-outbox-257327@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] pinctrl: k230: Select GPIO mode when a line is
 requested
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ze Huang" <huang.ze@linux.dev>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-zehuang-k230-b4-gpio-v1-1-f9689c56d2f2@linux.dev>
References: <20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev>
 <20261209-zehuang-k230-b4-gpio-v1-1-f9689c56d2f2@linux.dev>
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
Date: Tue, 08 Dec 2026 19:27:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] pinctrl: k230: strict pinmux lacks function_is_gpio for DT GPIO
  states
- [Low] pinctrl: k230: k230_gpio_request_enable() leaves stale pin
  drv_data
--

commit f4c70db0cee31c5271277bdb5fd892f251b76654
Author: Ze Huang <huang.ze@linux.dev>

pinctrl: k230: Select GPIO mode when a line is requested

This commit implements gpio_request_enable() for the K230 pin controller
to select GPIO mux 0 and enable input/output buffers when gpiolib
requests a line, and returns -ENOTSUPP for PIN_CONFIG_PERSIST_STATE.

> diff --git a/drivers/pinctrl/pinctrl-k230.c b/drivers/pinctrl/pinctrl-k23=
0.c
> index 668bb3c4dfbdb..7fcbd9ca2fc82 100644
> --- a/drivers/pinctrl/pinctrl-k230.c
> +++ b/drivers/pinctrl/pinctrl-k230.c

[ ... ]

> @@ -458,11 +460,24 @@ static int k230_set_mux(struct pinctrl_dev *pctldev=
, unsigned int selector,
>  	return 0;
>  }
> =20
> +static int k230_gpio_request_enable(struct pinctrl_dev *pctldev,
> +				   struct pinctrl_gpio_range *range,
> +				   unsigned int pin)
> +{
> +	struct k230_pinctrl *info =3D pinctrl_dev_get_drvdata(pctldev);
> +
> +	/* Mux 0 selects GPIO on the IOMUX */
> +	return regmap_update_bits(info->regmap_base, pin * 4,
> +				  K230_PC_SEL | K230_PC_IE | K230_PC_OE,
> +				  K230_PC_IE | K230_PC_OE);
> +}

[Severity: Low]
Should k230_gpio_request_enable() clear k230_pins[pin].drv_data on
success?  k230_set_mux() stores the active peripheral group in drv_data,
so if a pin is later remuxed to GPIO here, k230_pinctrl_pin_dbg_show()
continues to report the stale peripheral group name in debugfs.

>  static const struct pinmux_ops k230_pmxops =3D {
>  	.get_functions_count	=3D k230_get_functions_count,
>  	.get_function_name	=3D k230_get_fname,
>  	.get_function_groups	=3D k230_get_groups,
>  	.set_mux		=3D k230_set_mux,
> +	.gpio_request_enable	=3D k230_gpio_request_enable,
>  	.strict			=3D true,
>  };

[Severity: High]
Does k230_pmxops also need a .function_is_gpio callback when .strict is
true?

Because k230_pinctrl_parse_groups() requires a pinmux property on every
DT subnode, GPIO pins that need pad configuration such as power-source or
drive-strength must bind a mux-0 pinctrl state (for example key_pins in
k230-canmv.dts).

When that DT state is active, pin_request() checks ops->function_is_gpio
on strict controllers.  With it NULL, pinctrl_gpio_request() fails with
-EINVAL before k230_gpio_request_enable() runs, and
pinmux_can_be_used_for_gpio() reports the pin as unavailable.

Implementing .function_is_gpio to return true when all pins in the
function's groups select mux 0 would allow GPIO requests on GPIO-muxed DT
states while keeping strict exclusion for peripheral functions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-zehuang-k2=
30-b4-gpio-v1-0-f9689c56d2f2@linux.dev?part=3D1
