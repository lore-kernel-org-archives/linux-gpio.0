Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263440;
	b=ETJWJ0RRetOh7oqf+3YqN72CA81UumwjGpeWfI5yuy3SoP0wU3/FUaNCfMyTR4FEpvhP
	 TcFsTlKTnhxCaDY8Mz8oUIelfo329Hqf/CWNccZCKPnizO/XGs6uwFF+22fCctQwTlAnV
	 y+rorAWWxKHVAKSVOoeVK8L9sLQbc1GPU7EPbIsuCbAVU9GE7ifYvXaZUhv/J4QNZ824i
	 h8peuow63mExzyqHEf9DzLenMPZJSGuL6NntvdXgpwSNmSt86rviUyNifH8tiFWjvqOS8
	 MgDHfUxN+I7Q7CXP6ZSw28dmpZNtGaYWYB93w4wxJzEuCscGjbs+97DDPtuP5afZ7Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263440;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wCdUrnwA3tw2HRXE+FIXaOBKdwcPJT3rF+bAKWGUsoo=;
	b=4A7ejG0Qa8m4kIxs1NoWEIBX7sPJgbrXbvM/eFnFI/NG7Pai2UlQ/wTiEqzumvatUDNM
	 rlSSYq1eO1eLmP4qUoG4i+iqKurEQj5PYRHuvQON5aDNwEE405HjHzs6oo7QyOyHgdiYZ
	 egmi79LUAKKLnP3IDoc8TMo8vWh+MV1fg5UKw+zB6/7hQv1w407C67OWCkSl36O8l3qA/
	 i62xSSkkczukCk69ZVZL4LNQoD9on1fyjoTjS7a8zRZcAyTiVePOsXmLyod3rEKS/kTZ+
	 uuq6zB3PAZgdVvdxFvM87GL/8BEFUUd/swMwdKpGiK+d6IfFE031hx3FvSaRTO5zA7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4Zbk2LH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E3A606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 15:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4Zbk2LH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 170391F01565;
	Mon, 14 Dec 2026 15:50:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263440;
	bh=wCdUrnwA3tw2HRXE+FIXaOBKdwcPJT3rF+bAKWGUsoo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z4Zbk2LHQbjeUF3F27xntaeVUd+lgUCdtHhk0EbRnJvwVeNlwMp928L4K0FKljHDp
	 EtZTBd9my0BrPTNj/IG/tUWhoAM4eGaJeWuioGR9sOtulDYWPOMy/kiRTqN7H58L7j
	 +PzeugZvUyt3Cu+y5qRQxBTywpppiPuqFejXyU2jpDB7/eeFRRvPHjb6QKk6Zo2CyI
	 Xp33i7Vfm4OSxUoWUx46EnHxqeZ18dGatGecW+tTvonzc2WwbQNimI++y02mbFTgMA
	 fgy32ue+Y7UXMgV9TtH+ry7cx5m2d7gs810adG70hBc9s8Gd7T1U0Su5TWxgchIqKE
	 2eD3jIxTIHKQw==
Message-ID: <sashiko-outbox-268930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] pinctrl: berlin: add Synaptics SL2610 pin
 controller support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jisheng Zhang" <jszhang@kernel.org>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261214151840.16672-5-jszhang@kernel.org>
References: <20261214151840.16672-1-jszhang@kernel.org>
 <20261214151840.16672-5-jszhang@kernel.org>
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
Date: Mon, 14 Dec 2026 15:50:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pinctrl: berlin: live device fwnode mutation in
  sl2610_pinctrl_probe()
- [Medium] pinctrl: berlin: unchecked platform_get_device_id() in
  sl2610_pinctrl_probe()
--

commit ae429e342dee6745d3067204f8a3a0c44eb43bd4
Author: Jisheng Zhang <jszhang@kernel.org>

pinctrl: berlin: add Synaptics SL2610 pin controller support

This commit adds the Synaptics SL2610 SoC and MCU pin controller driver,
defining their pin groups, mux functions, and pad configuration registers,
and binding to platform devices created by the parent syscon.

> diff --git a/drivers/pinctrl/berlin/pinctrl-sl2610.c b/drivers/pinctrl/be=
rlin/pinctrl-sl2610.c
> new file mode 100644
> index 0000000000000..c88dfa9a91a7f
> --- /dev/null
> +++ b/drivers/pinctrl/berlin/pinctrl-sl2610.c

[ ... ]

> +static int sl2610_pinctrl_probe(struct platform_device *pdev)
> +{
> +	struct device *dev =3D &pdev->dev;
> +	const struct berlin_pinctrl_desc *desc =3D
> +		(void *)platform_get_device_id(pdev)->driver_data;

[Severity: Medium]
Can platform_get_device_id(pdev) return NULL here?

When a platform device is bound via driver_override and drivers_probe,
platform_match() returns early on device_match_driver_override() without
setting pdev->id_entry.  Because suppress_bind_attrs =3D true does not block
this path, dereferencing ->driver_data causes a NULL pointer dereference.

> +	struct regmap *regmap;
> +
> +	regmap =3D syscon_node_to_regmap(dev->parent->of_node);
> +	if (IS_ERR(regmap))
> +		return dev_err_probe(dev, PTR_ERR(regmap), "Failed to get syscon regma=
p\n");
> +
> +	platform_device_set_of_node_from_dev(pdev, dev->parent);
> +
> +	return berlin_pinctrl_probe_regmap(pdev, desc, regmap);
> +}

[Severity: Medium]
Is it safe to call platform_device_set_of_node_from_dev() on a live
platform device during probe()?

device_set_of_node_from_dev() assigns dev->of_node before setting
DEV_FLAG_OF_NODE_REUSED without locking or barriers, creating a data race
with lockless sysfs readers like modalias_show() and uevent_show():

CPU0                                 CPU1
sl2610_pinctrl_probe()               modalias_show()
  device_set_of_node_from_dev()
    dev->of_node =3D of_node_get(...)
                                       of_device_modalias()
                                         dev_of_node_reused() =3D=3D false
                                         <-- emits parent OF modalias
    dev_set_of_node_reused(dev)

This also leaves the live device mutated if berlin_pinctrl_probe_regmap()
later fails.  Passing dev_fwnode(dev->parent) through struct
pinctrl_desc.fwnode, added in commit c35c2daf6a7e ("pinctrl: Add optional
fwnode to struct pinctrl_desc"), would avoid mutating pdev.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214151840.1667=
2-1-jszhang@kernel.org?part=3D4
