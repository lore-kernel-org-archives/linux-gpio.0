Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263498;
	b=QTeE5mM0lQ+TxE1Fay3oPX8qQ302pn5LnioXf+YToKX+tPtf6f/iUVrFcNSxrKXTmqCW
	 p7X53IwzbFZj3tnQXKpcDIa27SkLebGP8LLxgVWI1G0iDXG7D+tJx4Ae7XNTe8Vjxa/xC
	 t1oemiKi3WF//udovdxLTwAegkMrPO0CPzD3YLWislJBM4VsjcADQSrqlaQ2oO055+AJ1
	 xD9iwlX0ECajBuvSvRjvC4pz8Bymlph83JGLqql0XHg7yhFAK/6MrjjzJOKoUpVWL0W61
	 s5bxNwYKqh0pSwF6Zh8Na2YBOJqufhfIPmiYXCZkmJj/Zy+LbQLUg1EARrF6hGvDEEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fqObzg7GZBQyu/qxaXbbcfGS43B+J7CMFHT7BO2g6to=;
	b=LXIFplatnXTyqxp9iH7Cv6vMwSPxhDg6TslHgZBW60WmJ1Cw6qrP/UPjNDR7lWpzdp0G
	 bw1d1QxcJbrBiuevoeOg3nk0+ldmwgOwoAf87+EbsQJb81Sba776y+vKOnx+j4Dm0RkTW
	 kua7El6KebEZ3qqWQ7+DW9jDPsITS8LzRiTvawigobM19Y7oMIFaytGHoYGcJQoQZ5FAj
	 KWj4Oy0Db8hwWaXFgiOfrt/Oc3vMVrNWTNBd6LM7SZT3mDdaSEsKowF62n7BashRr/9zC
	 GDKm+VKcRVdTkhcDZI6sCLrqduRA5bldqJ758X/jpwnGj1rAkqJZCh+y6StmPE7IUdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lpqw1/lg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35079606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 15:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpqw1/lg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06EA91F00936;
	Mon, 14 Dec 2026 15:51:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263498;
	bh=fqObzg7GZBQyu/qxaXbbcfGS43B+J7CMFHT7BO2g6to=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lpqw1/lgSbYiMl+jtsgeKN4U1ypYdhClyLtSU/+9jj6NISZ+bRK8n+T040xDvTpLR
	 9vre0e0DVLXMIU1rIfYrS3cQS5k7PzyZhguQGW/z0zorkndpP4e5Yur3Vz1zCRVybb
	 bUmReQflIwQun9Gky4GNkDgotHEcW0jlxLTznjJGgFRXyy07a81zbZ6O3+1ZmIghQh
	 ckVzNKBWpb6WY7AexBg6EuOba0M+TRyRJXpNXZWotp4Y08JpKlnWDMvVp29MQkiNjU
	 3bYZRXB1F2RdOBxyYmZt/RCi/IG4NDtlJVkEukFkt9XaGDKS5IzqtxMQUfuXMBfNab
	 1AMX0BBBfg9xQ==
Message-ID: <sashiko-outbox-268933@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/4] pinctrl: berlin: add optional pinconf support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jisheng Zhang" <jszhang@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261214151840.16672-3-jszhang@kernel.org>
References: <20261214151840.16672-1-jszhang@kernel.org>
 <20261214151840.16672-3-jszhang@kernel.org>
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
Date: Mon, 14 Dec 2026 15:51:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pinctrl: berlin: berlin_pinconf_group_set() accepts slew-rate
  arg > 1
--

commit 103d804b1483369b0e2b23b12bdd8ffd5b2f8caf
Author: Jisheng Zhang <jszhang@kernel.org>

pinctrl: berlin: add optional pinconf support

This commit adds optional pin configuration support for bias, input enable,
Schmitt trigger, slew rate, and drive strength to the Berlin pinctrl driver,
and switches it to the generic pinconf DT mapping helpers.

> diff --git a/drivers/pinctrl/berlin/berlin.c b/drivers/pinctrl/berlin/ber=
lin.c
> index 9337de1973af9..4d60db1e4d284 100644
> --- a/drivers/pinctrl/berlin/berlin.c
> +++ b/drivers/pinctrl/berlin/berlin.c

[ ... ]

> @@ -177,6 +156,198 @@ static const struct pinmux_ops berlin_pinmux_ops =
=3D {

[ ... ]

> +static int berlin_pinconf_group_set(struct pinctrl_dev *pctrl_dev,
> +				    unsigned int group, unsigned long *configs,
> +				    unsigned int nconfigs)
> +{

[ ... ]

> +		case PIN_CONFIG_SLEW_RATE:
> +			mask |=3D PINCFG_SL_10BIT;
> +			if (arg)
> +				val |=3D PINCFG_SL_10BIT;
> +			break;

[Severity: Low]
Should PIN_CONFIG_SLEW_RATE reject arg > 1 with -EINVAL?

The generic DT slew-rate property is a uint32 parsed via
fwnode_property_read_u32(), while both 8-bit and 10-bit pads only have a
single slew-rate enable bit.  Without a bounds check like the one used
for PIN_CONFIG_BIAS_PULL_DOWN and PIN_CONFIG_BIAS_PULL_UP, an
out-of-range value such as slew-rate =3D <2> is silently programmed as 1
instead of failing with -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214151840.1667=
2-1-jszhang@kernel.org?part=3D2
