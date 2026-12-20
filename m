Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797739051;
	b=nuncfTZi/B7krNvbIe/hlOAu5Rof6TjmIrL2i7OtkfF5IZszMcpto+JzJyX10xK4NeFa
	 A2X6u2hPjNZYzGyQRD6jLDsasWXDcHWy3jtccwlK55Iag7L1py07h+Yl1oTnrFhBTGO/z
	 ckiECVal+bFUypub+btVEAbSCrPcXC6Bc0DJ4vhoy5o54Fy6cMznxXJB36LBKLN8+v5Mk
	 tt7X7I3hP2B3dOvm1v17dZnfOP7DQvt/qh0XPzA/oBwGdAk2PEfutphGjL9RXrUtNkYzq
	 NNYxVhlUNM8zfHULmeWhwEn/9+dbSOjhN30qt2Qc6yWRzx9ovGhz2Va+KtWjF/YZWkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797739051;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RaYtESjjby9oE+EzYRBkgxqvPKVYBCo1PWY/OOPkapM=;
	b=OvsTVTMU6N9fvhh6jBD1f8/Nl5d078VNbV4UWEqHFba189DY1GonSgxSDEX3XQCJA0TF
	 jyn8vy4ZwAKN9t8doAojUuj/LzcMUiLjLadiWGqNwxFTzng6mR+Fuc4A+IhTuZJtt4TvU
	 jhwbhBcmrgRf3wz3jmc4tB6AwBv6mjmRb75NeiKpw7qxzMHoZ7UCt8opqUH5mVq3GKxQi
	 qUUa7lewA/Pyl1/kiMFy1KxLsguXFy2qQ91Nwp+cbTAuEPmuSHsaTsbLH9gdVfOnqoZV3
	 FudZ8NioO0Md1/JOkGCIZ3ZT9+JS/kugor+NHmEdxULL8we7sX6P21S2iuSq13U/c2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQjvB+je;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE68606A31A
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 03:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQjvB+je
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A62A1F000D9;
	Sun, 20 Dec 2026 03:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797739051;
	bh=RaYtESjjby9oE+EzYRBkgxqvPKVYBCo1PWY/OOPkapM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gQjvB+jewamz9sCJj+ozKTIAnVEBWklHjLeBrhqleGrnH+uYjZVbBRoVrycTN9ax7
	 XnmDFarqOTSuGPOu58xzMH7BJTglo7iZWJ5joyIEpgtYdIE5ohdlDNq76Q8ymN+hy0
	 K59Nxs4sqGMmPyKgG9qNjgJVXNgRAQs4VKQFoa0yJvc4LNe9Jgegy/fdNohsn4pjEj
	 /vup6+IsRPJ/4wzA68V5jwIOnPRHPaH961kPv/MEiEm+KjXONYZWFK8m3Z2bq+I2F+
	 LW/cEG8h1MsRM7rTJa+I4GHgDOqharuB7/cbAiCmoeVIlkdxf1YM/OCf/YGiWmzIEQ
	 8boPQO/agD2Kg==
Message-ID: <sashiko-outbox-280095@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] gpio: rockchip: Add RK3572 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cunhao Lu" <1579567540@qq.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261220-add-board-ok3572-c-gpio-2-v2-2-7a10394f32d8@qq.com>
References: <20261220-add-board-ok3572-c-gpio-2-v2-0-7a10394f32d8@qq.com>
 <20261220-add-board-ok3572-c-gpio-2-v2-2-7a10394f32d8@qq.com>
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
Date: Sun, 20 Dec 2026 03:57:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] gpio: rockchip: RK3572 bank missing support for parent
  interrupts 1-3
- [High] pinctrl: rockchip: missing rockchip,rk3572-gpio-bank in
  rockchip_bank_match
--

commit 42371c70e9ae71ac09312b6c3b0a1ed6a5ba8525
Author: Cunhao Lu <1579567540@qq.com>

gpio: rockchip: Add RK3572 support

This commit adds RK3572 GPIO V2.7 support to gpio-rockchip by adjusting
the debounce divider calculation for GPIO_TYPE_V2_7 and adding the
rockchip,rk3572-gpio-bank compatible string.

> diff --git a/drivers/gpio/gpio-rockchip.c b/drivers/gpio/gpio-rockchip.c
> index 25e46f5af8bb5..16aeb3828a456 100644
> --- a/drivers/gpio/gpio-rockchip.c
> +++ b/drivers/gpio/gpio-rockchip.c

[ ... ]

> @@ -812,6 +821,7 @@ static void rockchip_gpio_remove(struct platform_devi=
ce *pdev)
> =20
>  static const struct of_device_id rockchip_gpio_match[] =3D {
>  	{ .compatible =3D "rockchip,gpio-bank" },
> +	{ .compatible =3D "rockchip,rk3572-gpio-bank" },
>  	{ .compatible =3D "rockchip,rk3188-gpio-bank0" },
>  	{ }
>  };

[Severity: High]
Does binding to rockchip,rk3572-gpio-bank leave parent interrupts 1 through=
 3
unhandled?

The rockchip,gpio-bank.yaml binding defines four parent interrupts (GPIO
groups 0 to 3) for rockchip,rk3572-gpio-bank.  rockchip_get_bank_data() only
fetches index 0 into bank->irq, and rockchip_interrupts_register() only
hooks up rockchip_irq_demux() on that single IRQ.

As a result, GPIO interrupts routed to groups 1 through 3 on RK3572 are
never serviced.  rockchip_gpio_remove() will also need to tear down all
configured parent interrupts.

[Severity: High]
Should rockchip,rk3572-gpio-bank also be added to rockchip_bank_match[] in
drivers/pinctrl/pinctrl-rockchip.c?

RK3572 GPIO bank nodes are children of the pinctrl node and use
rockchip,rk3572-gpio-bank without a rockchip,gpio-bank fallback.  Without an
entry in rockchip_bank_match[], rockchip_pinctrl_parse_dt() treats each GPIO
bank as a pinmux function instead of skipping it.

If any bank has a gpio-hog child, rockchip_pinctrl_parse_groups() fails with
-EINVAL for missing rockchip,pins and aborts rockchip_pinctrl_probe() before
of_platform_populate() can probe the GPIO banks.

Unmatched banks are also skipped during per-bank rockchip,grf IOC regmap
lookup in rockchip_pinctrl_probe().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-add-board-=
ok3572-c-gpio-2-v2-0-7a10394f32d8@qq.com?part=3D2
