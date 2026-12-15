Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341871;
	b=PHxbO+fhSIdEvIdRoBK2jvYNnpS9KIZLM+WYLpAD3opsoVZGtWcmXwPzozR1067ckJtK
	 JUqRFwdpyTpzXv5eBiSFtI3pcUlkUALonSZLZpDzS5JooOE0lzD/ceeA/98ZIbsifV9ai
	 8msSI3kV0dGzs840rbLHqm2kajRW7pa1RH13LR1Xn+yTxKeSNfSyTLrqSPnr/QAPz3Rg7
	 XMS3F8VqtF6y7i5QKtFd10g+X9vfbkNmSOqsacv4Srl99qPxRTPOr2fdTExEZcpwrqu01
	 cN6zCfAnTkOluW8OOEHT3/5X5c3crmJSc+6ATgWhBAlsPQlISkKXsNif5fdTkwQjNyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341871;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EKhPQI1dKl3o6E5kn4zkVYE6C0H0RTTC29giDyh5/v0=;
	b=FsHYSBaOWbXml3GPXri2GTUnBh8ccz/rlsYoJggYh4liI4r0ekUn2+oHTvU0xSZLMP2v
	 MHNEqyaEVkiY2twY325Dm9p6/Gsow9XIfQsNU52O3EPXZFNt+G6N8zyE/BDqHDxm5krL9
	 sjI2z7FqnwS7etfAHzZ9WJuHR8dC4fIKwEFv6HoLGk1LErJqAwRTWwwBsOqVvSqYMk1F0
	 YyTSLp54VSIfJp0N7DZq/I9NlzqH4K1hs/XFqXsZLP55O0TN7RlhYpyBqaP+Jk3rnc0wD
	 ZWxLLCLEoBJ2gE9DLvS5/ZmvVY9yQEDf0SjAaNjikSQyJ2+SCk6kIruwpC1+swcDrtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LP1BgzYy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 472F5606A31D
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 13:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LP1BgzYy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA60A1F01564;
	Tue, 15 Dec 2026 13:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341871;
	bh=EKhPQI1dKl3o6E5kn4zkVYE6C0H0RTTC29giDyh5/v0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LP1BgzYysZAaK70fL4taqfvjLwntk1BJmaGhoi3YT0YosdRPDezBB4MuDF8hKM5SQ
	 1HpIBqWaKqChEmB/6z+/GCgkFkha3dROu5yJ0EV7IGIoaFXye0RyUo8AWE0YMU5w8B
	 qaeIf+2lMOpabYzzzWyE+sF9RUixO/KgutA00UIiDDaq9J3Bbfmucphse2N2qs80TT
	 OJJUhS77Xwxw9CTCcdjBXJOHXvD1aibrtrQvy93GoF+s58TnzJam0yyeK2f/W1i6yS
	 KaymjmP2UTcn15YCuNdrucOahcG4oF4m6iP9XaM5bK2KWDHN1Cu0i3B4vSgvraTOSx
	 Z6xjRRjq6EgEA==
Message-ID: <sashiko-outbox-270688@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] pinctrl: berlin: add optional pinconf support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jisheng Zhang" <jszhang@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261215130622.17101-3-jszhang@kernel.org>
References: <20261215130622.17101-1-jszhang@kernel.org>
 <20261215130622.17101-3-jszhang@kernel.org>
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
Date: Tue, 15 Dec 2026 13:37:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pinctrl: berlin: berlin_pinconf_group_get() returns -EINVAL for
  slew rate 0
--

commit dd572a0f77807e1d215322932f82742952b971dc
Author: Jisheng Zhang <jszhang@kernel.org>

pinctrl: berlin: add optional pinconf support

This commit adds optional generic pinconf support to the Berlin pinctrl
driver for bias, input enable, Schmitt trigger, slew rate, and drive
strength, and switches device tree mapping to the generic pinconf helpers.

> diff --git a/drivers/pinctrl/berlin/berlin.c b/drivers/pinctrl/berlin/ber=
lin.c
> index 9337de1973af9..4b4dff59d2377 100644
> --- a/drivers/pinctrl/berlin/berlin.c
> +++ b/drivers/pinctrl/berlin/berlin.c

[ ... ]

> +static int berlin_pinconf_group_get(struct pinctrl_dev *pctrl_dev,
> +				    unsigned int group, unsigned long *configs)
> +{

[ ... ]

> +	case PIN_CONFIG_SLEW_RATE:
> +		enabled =3D val & PINCFG_SL_10BIT;
> +		val =3D enabled ? 1 : 0;
> +		break;
> +	default:
> +		return -ENOTSUPP;
> +	}
> +
> +	if (!enabled)
> +		return -EINVAL;
> +
> +	*configs =3D pinconf_to_config_packed(param, val);
> +	return 0;
> +}

[Severity: Low]
Should PIN_CONFIG_SLEW_RATE set enabled =3D true unconditionally, like
PIN_CONFIG_DRIVE_STRENGTH_UA does?

PIN_CONFIG_SLEW_RATE carries a value and berlin_pinconf_group_set() accepts
both 0 and 1.  Gating enabled on PINCFG_SL_10BIT makes
berlin_pinconf_group_get() return -EINVAL when the slew rate is 0, so
debugfs pinconf-groups omits it instead of reporting 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215130622.1710=
1-1-jszhang@kernel.org?part=3D2
