Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645623;
	b=EdF1Z9Lot3pp0kNUK6gmiF1fX1M4GVC6O9mrPQDWu5la3D+RE3DeIc2nHpVZ2zmwtwPq
	 5reu219WbuTf8LlVpUnew2bMbtXwheaFbEIv4y1zDol9dhZXIpyVh2qf7eO9gYPh3p60F
	 xEis0ZGtsqNq6U+I57UU3WCvkwoL/nD1GrV6elIo2Rx0+saNh8/QrBY5K2qs7MPFSt04C
	 OUjrxokPgbKXc+dNGOxnodYLWCQi0XOoFD4V36c/lN1cSdUoRIgBKAVFs5xBqLPqYHTg1
	 0A+HcX/TxMKWN+VeOBrL472MTcTV229Eph7R0DMTaJXx2uzFEM1uYvEjoUJFT3BkuSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645623;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9Qf34Ak6SsSMN7MNIF9604U+Y3CIw80NxlB+3OGl7Bg=;
	b=Bj0rC6ijSdL1Np/dsrpPU6sWw74dulbQaW/EQs0TSru2bDhKAINXQe5IGzUT08G4H2mV
	 4eubvje4gMnBLL9DjGkGT7CxXCBTC9JyH1hZ+XEW/Z18AtjlWrTWK12o7QmLIb0pKwV5x
	 v9USw68bPu2WOtiWoy9bx+0l9ouxivAt/Bnp9R756cTLAyLvFQNDyiNokLWaMuR6xcClP
	 Aan6l3R3GjS1RV+oQrfTr9QJG+rZqhvln4gxBMxUQ7ZkrfLjbxjiwNuvePS0+xT5UM0VH
	 N3wkT+FOKuonXBsEfRFBU3Ctvs3zG4ud+Ngq63q4Jti1rDMojTMiIZ1eJyzdB87wPFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWyXu0Vt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95AAC606A683
	for <linux-gpio@vger.kernel.org>; Wed, 30 Dec 2026 15:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWyXu0Vt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EE351F000D9;
	Wed, 30 Dec 2026 15:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645623;
	bh=9Qf34Ak6SsSMN7MNIF9604U+Y3CIw80NxlB+3OGl7Bg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GWyXu0VtyqS6Ao2YFu5JAb6YE4VHk8mcnM+TorKVUojH3RtmSxJyaA9rDiiYsmTkH
	 LhWeEWJ0ZieGxuGYIR2PgDtpsonal8JDDwasC4y+mjHMGJaVOKIbtwMcluRnKacT0g
	 eWWhyL5fsxl7SmLcQjFf6X2lktp3XWIRbOwoohrLp1EE08VeppCkuVL/Hlw1Li/SZc
	 oOTPS2KStPc2TKsLDzZyxxm7AmmZlH+XbfiiTbMt55Wt3x0XV58Dacm40j0aYEty5F
	 n+JzJxlrnujudulK1klYnb6J/9QR1ns+Lptd7R6y88nAlGxAntgvkeNZE+KUZJWO9H
	 ceQH9Ms6/ylFA==
Message-ID: <sashiko-outbox-293007@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] regulator: bd71815: Fix double put of the LDO4
 enable GPIO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bongjin Jeong" <raum.jeong@ucgroup.io>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261230153818.1779-7-raum.jeong@ucgroup.io>
References: <20261230153818.1779-1-raum.jeong@ucgroup.io>
 <20261230153818.1779-7-raum.jeong@ucgroup.io>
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
Date: Wed, 30 Dec 2026 15:47:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] regulator: bd7181x_probe() adds caller of deprecated
  devm_gpiod_unhinge()
--

commit 53d8ab62b8742ba9e9f7388b29a6d8bba1fac9bc
Author: Bongjin Jeong <raum.jeong@ucgroup.io>

regulator: bd71815: Fix double put of the LDO4 enable GPIO

This commit calls devm_gpiod_unhinge() on the LDO4 enable GPIO before
handing it to devm_regulator_register() so devres does not put the
descriptor a second time after the regulator core unregisters it.

> diff --git a/drivers/regulator/bd71815-regulator.c b/drivers/regulator/bd=
71815-regulator.c
> index 4c2b20d1b2846..9cc501b677d35 100644
> --- a/drivers/regulator/bd71815-regulator.c
> +++ b/drivers/regulator/bd71815-regulator.c
> @@ -592,10 +592,17 @@ static int bd7181x_probe(struct platform_device *pd=
ev)
> =20
>  		desc =3D &bd71815_regulators[i].desc;
> =20
> -		if (i =3D=3D BD71815_LDO4)
> +		if (i =3D=3D BD71815_LDO4) {
> +			/*
> +			 * The regulator core takes over the lifecycle
> +			 * management of the GPIO descriptor, so take it
> +			 * out of devres.
> +			 */
> +			devm_gpiod_unhinge(&pdev->dev, ldo4_en);
>  			config.ena_gpiod =3D ldo4_en;
> -		else
> +		} else {
>  			config.ena_gpiod =3D NULL;
> +		}
> =20
>  		rdev =3D devm_regulator_register(&pdev->dev, desc, &config);
>  		if (IS_ERR(rdev))

[Severity: Low]
Should this avoid adding a new caller of devm_gpiod_unhinge()?  Commit
686e54ea31f3 ("gpio: deprecate devm_gpiod_unhinge()") deprecated it
specifically to keep new users out of the tree.

Since ldo4_en is only acquired to hand over to the regulator core, it
could be requested with a non-devm helper such as gpiod_get_optional()
on pdev->dev.parent in the BD71815_LDO4 branch right before
devm_regulator_register() takes ownership.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230153818.1779=
-1-raum.jeong@ucgroup.io?part=3D6
