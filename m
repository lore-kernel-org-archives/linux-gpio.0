Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704835;
	b=wjXGVOCRF6s+BcQZtkoiN7VO2I7lF7ev3iL846GITTPbjKzZI1A8jE1sXjnpjDkKk+zv
	 rR44I7+9P3ZimFH4LE6ypwN3EuelkpcvAbIb5GPvwYPs7TF6LJca4zebRaTbisFKOVrFM
	 Ktivp75xUvJpMwblpLpb+mTr5+ZaEDJU0w3E4p35pfmvtkFsk0OGxIj9NFCK2UYhXFCZq
	 YtVJU0+PXf0yaeI5I1qQIZtSLqGjUtw3zF4G2TXX0E+6mwn5XTDssnFOOo109FQDvYm9v
	 yEg50DmuFY/IIH7kCVkrHTnMxr2vFGUQ0j/BHMlEZlfZVxmbQ9mZMJeTHmaINU8UQKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704835;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jBnn+08J8Umv4oeJ2Y9zGH2h61PMp+89HKiUhcyaqGE=;
	b=JFEIZo7I0tQ8+0ejtCfQZU1DVkGSgggwUm3t1icdP7C46LCzA7P65Pszgq1sCnU6QMB3
	 O/bdVuWEA2Z2OyMoqGsf5RjaoPd8cnXWDyQDdXlStGjyvxV0PjEjBubXkS8mKZbvnkhU6
	 LnPgsQI74tbddbYkZJVg0DaM62lhgNfuSvcIedJAniNv0qHQE3OEMMhTz3lhnFz7Jf6YF
	 ax0nfaWshQSLMNX45DHCOenyosvTVweQSoNVczcZid90Wrc4R2ttt23XvJqdykgtOvhO3
	 4o0h0xjLsYwT2YHDVoBCqS3hdpJIfMdvZTIUvICG2ZJT/dqMn0DoKQRNk96zRi3BlOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4Z8Rjwb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC8F606A683;
	Thu, 31 Dec 2026 08:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4Z8Rjwb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7985E1F000DB;
	Thu, 31 Dec 2026 08:13:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798704834;
	bh=jBnn+08J8Umv4oeJ2Y9zGH2h61PMp+89HKiUhcyaqGE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F4Z8RjwbwhFJNF/eBJfFDU0x4ig2pzIgrurVgnmQZZMaCsmddPtqEJjMBfF53e5cH
	 y9PDeZyqGV+8IE46QRL3pGdkdCzFQlj7PAMNSRVYm6DnYB8J1grQScsiAWIz2Jny88
	 HYq3gXQmCxNDlqk5yid/ZZOtqVaK140iOH2eWxKAdMTV/cuHoUrQJGxvCM8L3yf05Q
	 PX9d1A0fc09Gp7rnRm9gwPzl0Dbtu9oSMSHlo1OHgMA/weLc5L233FHce7L88yQ7lt
	 hVoa1ud2SFVvwYzenfsQvgMG0mAcHYHhXFJL5Gd4ExDtiE9MZihodQOjainGvmLFSh
	 dzlcnTECAxkTQ==
Message-ID: <sashiko-outbox-293704@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] pinctrl: qcom: lpass-lpi: Don't mix up pin
 numbers and group indices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261231080520.2256719-3-shengchao.guo@oss.qualcomm.com>
References: <20261231080520.2256719-1-shengchao.guo@oss.qualcomm.com>
 <20261231080520.2256719-3-shengchao.guo@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 08:13:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] pinctrl: qcom: lpi_gpio_set_mux() indexes data->groups[] with
  pin selector
--

commit de05432c18df99cdc3825ba3f34666e1bbe90980
Author: Shawn Guo <shengchao.guo@oss.qualcomm.com>

pinctrl: qcom: lpass-lpi: Don't mix up pin numbers and group indices

This commit adds an lpi_pin_group() lookup helper for lpi_config_set() and
switches LPI_GPIO_VALUE_REG accesses in lpi_gpio_set_mux() from the group
selector to g->pin.

> diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/q=
com/pinctrl-lpass-lpi.c
> index e68c37913616e..f4237cc357a57 100644
> --- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
> +++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c

[ ... ]

> @@ -178,16 +198,16 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pct=
ldev, unsigned int function,
>  	 */
>  	if (i =3D=3D GPIO_FUNC && (val & LPI_GPIO_OE_MASK) &&
>  	    !test_and_set_bit(group, pctrl->ever_gpio)) {
> -		lpi_gpio_read_reg(pctrl, group, LPI_GPIO_VALUE_REG, &io_val);
> +		lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_VALUE_REG, &io_val);
> =20
>  		if (io_val & LPI_GPIO_VALUE_IN_MASK) {
>  			if (!(io_val & LPI_GPIO_VALUE_OUT_MASK))
> -				lpi_gpio_write_reg(pctrl, group,
> +				lpi_gpio_write_reg(pctrl, pin,
>  						   LPI_GPIO_VALUE_REG,
>  						   io_val | LPI_GPIO_VALUE_OUT_MASK);
>  		} else {
>  			if (io_val & LPI_GPIO_VALUE_OUT_MASK)
> -				lpi_gpio_write_reg(pctrl, group,
> +				lpi_gpio_write_reg(pctrl, pin,
>  						   LPI_GPIO_VALUE_REG,
>  						   io_val & ~LPI_GPIO_VALUE_OUT_MASK);
>  		}

[Severity: High]
Doesn't lpi_gpio_set_mux() still read past pctrl->data->groups[] when muxing
SM4250 gpio26?

lpi_build_pin_desc_groups() registers one generic group per pin in
data->pins[], so the group selector passed to lpi_gpio_set_mux() is already
the pin number rather than an index into data->groups[].

Because lpi_gpio_set_mux() still does g =3D &pctrl->data->groups[group],
muxing SM4250 gpio26 (27 pins, 26 entries in sm4250_groups[] with gpio24
omitted) reads past sm4250_groups[] and dereferences a garbage g->funcs
pointer, while gpio24 and gpio25 select the wrong group entry.

test_and_set_bit() above also stays indexed by group instead of pin, and the
commit message describes group in lpi_gpio_set_mux() as a data->groups[]
index (and mentions muxing SM4250 gpio25/gpio26 to GPIO via set_mux even
though sm4250_functions[] has no gpio function).

Should lpi_gpio_set_mux() look up g with lpi_pin_group(pctrl, group), return
-EINVAL if it is NULL, and use pin consistently including in
test_and_set_bit()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231080520.2256=
719-1-shengchao.guo@oss.qualcomm.com?part=3D2
