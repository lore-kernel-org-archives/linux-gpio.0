Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645597;
	b=OPEBr82anooeacbhea3rNPvxxTqvkQmIYCiPZIvH0WDpkm79+RZyTAky/GiatpNlq8Dv
	 01leIedXUBWo1vpg30DkTgVCVlhhY+e4TPaEmRAWdH+zUbmbgV0IKSoffoVqvZOdrutDm
	 GqQ/3TpU07f4rmxfWPAGdkI6eRHjup+abGCxuMXUJZ0Bkhw23pw3jRLeNrt0bk1wSAD0S
	 ANccK+LNQrCrzU2xvs4HdnM+Ah2cFIe9bxiPi9YawixPddIdsNt2of0ddDp5tKp0SzC1y
	 2oboFmCLbNNRpgIbSSC3aoM0vo1dhPG9k+A26qc/7q+elaWOxDeV6i9InPmGCx/l14w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645597;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2FnFGKpnmW+7rJwVutJRKqZkI8fLW2kJ4ShRUzHECnQ=;
	b=u6eMbZtMQiDzMBiNUP+tkBAvIA6OiekCwpBuJc/8/kq+P4PYwY3HQjlQs5RLgwt9py3B
	 7BH2opMI3vVBeOxoboAmkSFM4pKq9+Sjd3NxlH19o+ME9hC/qxGMC+l0/l9EjcWV+KSJT
	 nEFEXxQFquk7/HwfJ/ad5ba8h/an/R2xjDhuxj52SAmGLrHRdW02oHsMD+rq+lF6UxGK5
	 bxPdRRgSLyrulRuKMpsJYcEVxigedXrNHax4TII+/K0WQKWeJze/6MXzNKgW2gt/BIphR
	 ObGRqG2DjtNPWsgLk6pX9VklB/lbeIJcUijEwf2uGEyeEWrN9k9ZWXcdIHZ6Wf8SWCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i/AenTKk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AC8606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 30 Dec 2026 15:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/AenTKk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 407F91F000E4;
	Wed, 30 Dec 2026 15:46:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645597;
	bh=2FnFGKpnmW+7rJwVutJRKqZkI8fLW2kJ4ShRUzHECnQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i/AenTKkGx9PRP3v5sbol1iwHw/i7/+H4SyiZ2a8r+XSgVg9PRYlLNpEf4+3qFdDp
	 ZpbANSHk+XgTwV39M6Xy5maBztc7cx4cs/qNc8uexzo2SkmbYB/XJ83h9KcGI5jUvA
	 4LSZTGNr3ECr8sowNZyrfxTfn49juoyv4Po/cElEMuCCfm4BUoCntDb7P/m3aqyaar
	 Bswpm16pmhG42SVERW3XN66Fap4uPUvxDEJA2mQJTNcjvNufxPaF72W8E5wOvIYnKy
	 Xsvt5yKmXwqQLugHc4NgMK1R1adDGdNZ4BkJchMIyJbTMTagPcIXQt0CU+bnCLTthP
	 hI9bA/9+Sbxug==
Message-ID: <sashiko-outbox-293005@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] regulator: bd9576: Fix double put of the VOUT1
 enable GPIO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bongjin Jeong" <raum.jeong@ucgroup.io>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261230153818.1779-6-raum.jeong@ucgroup.io>
References: <20261230153818.1779-1-raum.jeong@ucgroup.io>
 <20261230153818.1779-6-raum.jeong@ucgroup.io>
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
Date: Wed, 30 Dec 2026 15:46:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] regulator: bd9576: bd957x_probe() adds caller of deprecated
  devm_gpiod_unhinge()
--

commit 644da36c10166d117649dced6d961f4a08f34eba
Author: Bongjin Jeong <raum.jeong@ucgroup.io>

regulator: bd9576: Fix double put of the VOUT1 enable GPIO

This commit calls devm_gpiod_unhinge() on config.ena_gpiod in bd957x_probe()
before registering the regulators so devres does not put the VOUT1 enable
GPIO a second time after the regulator core takes ownership of it.

> diff --git a/drivers/regulator/bd9576-regulator.c b/drivers/regulator/bd9=
576-regulator.c
> index fcdaaa56e356e..b92987d5ac791 100644
> --- a/drivers/regulator/bd9576-regulator.c
> +++ b/drivers/regulator/bd9576-regulator.c
> @@ -1028,6 +1028,12 @@ static int bd957x_probe(struct platform_device *pd=
ev)
>  	config.regmap =3D regmap;
>  	config.driver_data =3D ic_data;
> =20
> +	/*
> +	 * The regulator core takes over the lifecycle management of the
> +	 * GPIO descriptor, so take it out of devres.
> +	 */
> +	devm_gpiod_unhinge(&pdev->dev, config.ena_gpiod);

[Severity: Low]
Should bd957x_probe() avoid adding a new caller of devm_gpiod_unhinge()?

devm_gpiod_unhinge() was explicitly deprecated in commit 686e54ea31f3
("gpio: deprecate devm_gpiod_unhinge()") so no new users are added to the
tree.  In bd957x_probe(), config.ena_gpiod is unused between the
devm_fwnode_gpiod_get() call and the devm_regulator_register() loop.

Moving the vout_mode GPIO lookup past the early -EINVAL returns and
requesting an unmanaged descriptor directly (for example via
fwnode_gpiod_get() or gpiod_get()) would hand ownership to
devm_regulator_register() without using devm_gpiod_unhinge().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230153818.1779=
-1-raum.jeong@ucgroup.io?part=3D5
