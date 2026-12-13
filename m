Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151929;
	b=CLY/mNBIHfyQJCEk/iKJdNlVXFLR5Zp9YL8zDg1ZpQqUVfgu9fphnJQA9J4gLqspjCzJ
	 QUVmE8GCwGr4Ny8xgxjnc8uJPsdMPoL0A39MIqpvfocpD/rM7ZmIxhMV/N/OqScqePxfa
	 yVX7jZ5k9mm32RVKWBu5uhwr3GPqR7uu2RVvqrPU2oiRoyl2yBtlMtCHCfnFzbcCag1Nr
	 D7SxbqGBXBXIbX65vp2VT/JRgDtC1wbZktsZa1ff98+9qiYRqUDoTIpx92DhL7Qw5k5lt
	 WU6RNO7MEplL1mto/Y1GwFvMOAcX6bdnEB7sVPOJkXVG5VEiE89OfV1CFOloYoOgefg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151929;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/bxyTPzxJKHu5EzxBm+9bk1Ta7qx7yIWT++2InHWqXw=;
	b=cazcQO+mz5/sCaYqosEhshrcS23Sx/S1hqfElE2m+UR7IpNBvRCaA3G5vKDFG/8lOf41
	 axBqTlqnskIGyB3zPMurm6r5QgYn3vxbW2Z48+Pm8gigFUcWtf8G4Oq92H5IBM/VB9YgN
	 vwjd9JqtWZGBkL9pqSKtv4AKkshMVfQNlrH65MFjt53HQyX1EXwxfQoSgzQTlbHhI0PiB
	 SbfRCkdmzie8N8jLgF3HlZ5oU94BQpRzAiPQtZrYtuCPIHZlub2YlqeiprVwyemLavvUI
	 mHWKMNiQhBJ3MunL4khHMtRDhLzR3VcsPhTDmCNxP6k29L0nYjXZRZZGb2SVpIpExHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4g4raTI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D65606A31D;
	Sun, 13 Dec 2026 08:52:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4g4raTI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3BA21F00936;
	Sun, 13 Dec 2026 08:52:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151929;
	bh=/bxyTPzxJKHu5EzxBm+9bk1Ta7qx7yIWT++2InHWqXw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L4g4raTI+f9lBDQGsEGT3kKL58qtwrK8QZO6HxQTQC/jcDoljxuLm4AXMq/baumvW
	 NpBdCMNyZ+ejCkBGkTZw7UiX0Z+jJLlsa0DhfBCPT2ot4KGPklSz9gJn0mZi0IQ5kX
	 AAflFiHS+jV4Ci1F+TDrV50EmXeQqM22+jxfKG7ItHzOJqFRJb9FWELJ/Emw4KGf0H
	 1PhYKJePWopXoD3Kb/918prGi5PtZ7DqbeQFvd+z2o4Xvp9xEB/eaSxLOq7wTxSYCv
	 mxcqlKEP8u2zc1iAXHvTvkP5OSqYyw80qg42bvD9jxv2q2dMDMtg/6lRoHyrky1ZnJ
	 zDdGek4APz0hg==
Message-ID: <sashiko-outbox-266488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] pinctrl: mediatek: Add MT6983 pin controller driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-pinctrl-v1-3-1fa6a7131699@yahoo.com>
References: <20261213-aries-pinctrl-v1-0-1fa6a7131699@yahoo.com>
 <20261213-aries-pinctrl-v1-3-1fa6a7131699@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:52:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] pinctrl: mediatek: OOB read past mt6983_pull_type for virtual
  EINT pins
- [Low] pinctrl: mediatek: unused PINS_FIELD_BASE macro in
  pinctrl-mt6983.c
--

commit f50eb71291688f5e3d297ccad90924a3214b26c5
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

pinctrl: mediatek: Add MT6983 pin controller driver

This commit adds the pinctrl and GPIO driver for the MediaTek MT6983
(Dimensity 9000) SoC using the Paris pinctrl framework.

> diff --git a/drivers/pinctrl/mediatek/pinctrl-mt6983.c b/drivers/pinctrl/=
mediatek/pinctrl-mt6983.c
> new file mode 100644
> index 0000000000000..a791f11261b78
> --- /dev/null
> +++ b/drivers/pinctrl/mediatek/pinctrl-mt6983.c
> @@ -0,0 +1,1590 @@

[ ... ]

> +#define PINS_FIELD_BASE(s_pin, e_pin, i_base, s_addr, x_addrs, s_bit, x_=
bits) \
> +	PIN_FIELD_CALC(s_pin, e_pin, i_base, s_addr, x_addrs, s_bit, x_bits, \
> +		       32, 1)

[Severity: Low]
Is PINS_FIELD_BASE needed?  It is not referenced anywhere in this file.

[ ... ]

> +static const unsigned int mt6983_pull_type[] =3D {

[ ... ]

> +	MTK_PULL_PU_PD_TYPE, /* 232 */		MTK_PULL_PU_PD_TYPE, /* 233 */
> +};

[ ... ]

> +static const struct mtk_pin_soc mt6983_data =3D {
> +	.reg_cal =3D mt6983_reg_cals,
> +	.pins =3D mtk_pins_mt6983,
> +	.npins =3D ARRAY_SIZE(mtk_pins_mt6983),
> +	.ngrps =3D ARRAY_SIZE(mtk_pins_mt6983),

[ ... ]

> +	.pull_type =3D mt6983_pull_type,
> +	.bias_set_combo =3D mtk_pinconf_bias_set_combo,
> +	.bias_get_combo =3D mtk_pinconf_bias_get_combo,

[Severity: High]
Can mtk_pinconf_bias_get_combo() and mtk_pinconf_bias_set_combo() read
past the end of mt6983_pull_type[]?

mtk_pins_mt6983[] includes 11 virtual EINT pins (234..244 via
MTK_PIN_VEINT), making npins 245, whereas mt6983_pull_type[] only has
234 entries (0..233).

Reading /sys/kernel/debug/pinctrl/<dev>/pinconf-pins iterates through
all 0..npins-1 pins and calls mtk_pinconf_get() ->
mtk_pinconf_bias_get_combo(), which indexes
hw->soc->pull_type[desc->number] without checking against the array
length.  For pins 234..244 this causes a global out-of-bounds read in
.rodata and interprets adjacent static data as pull-type bitmasks.

Padding mt6983_pull_type[] with 11 trailing 0 entries for pins 234..244
(as in pinctrl-mt6895.c) would prevent the out-of-bounds access.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-pinc=
trl-v1-0-1fa6a7131699@yahoo.com?part=3D3
