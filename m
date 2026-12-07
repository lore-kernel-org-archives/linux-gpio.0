Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679922;
	b=YrTl/TNoRNczwKIK2MQbqDNri6FqhdhputRmmeW6CgYMV8qnKDaCix11KME40Ho8+T2i
	 MpfL4pj5dH5f6J1NGJdmoc8uQh9/mH0kBNkVNVZUxyBW2RnleDpZmRi2qnvxRL6TpsWQd
	 MjHFHZQJ/MLjMFirUi+l+tkCDmgfZ6K5ke4HhD1FizhVZ+EFnPVatJwc+agePP2BOrX/I
	 fgDSQ6TyERS56rxaFJzdddkRq7dTg6XSXQsQ73Le50VQu0vv8nqI7qPPTjaTNh8ZGPJX9
	 41hp35uTL2+Qtt22LoQyIwNJTSm4vwVyPEx95a63jxXdpl7HOww4/rH3foPSI4A2GQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679922;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=JwbC83+MXNbiyno1m0ttNYNqLkWb+x4SN+1XvbfmPuY=;
	b=H0h5QZDaqScNrStrJVNiggwvu/mHuNn+GIZDcCQT9BOF/UnLprdM9KmR3TggdR7YzQOt
	 TKQFc0Caykr9zgKYxbXvggiV14lqHHHE8LjC3FgZzFIPX5aGFw6ewBtZxWjn7UQsmJRPN
	 QTNONBA9aBT7wbWquJL7N5X7eLeCQEKnqkOyaaT2b7PYycYccxuJjRqmfzLyhHqea4Tid
	 Zc/jEecELiXpe0egCpeOMj0TVVCPTBiaCdZqvZcNIiloTWQURszSaGnHtsS419Or2FeXZ
	 BcLSCL1Gfr/1PNoli88gYgA8twdkMYYeTObQgEYsXEk2a4BtgGpYTZgIblvl9GNHCgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=PmK7nHrr;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C39606A335;
	Mon,  7 Dec 2026 21:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8C39606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=PmK7nHrr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=JwbC83+MXNbiyno1m0ttNYNqLkWb+x4SN+1XvbfmPuY=; b=PmK7nHrrJRuHrT/WpRuKm2C3Fs
	xmXspk0Le30LTfc779mU4N0pqUY7XsTtdd6P2zDNXiXul+SbzJGzMXtVnDBokf/9cx+dkCdPCOak3
	6Ms49mW/HU/sU7KMY/qdCTWP5lmFTpRoXBRG2yJ60yh9hxGNC18Mx/561q1abNoS5EbJivy5Gpy24
	lE4xBmWFcjKJoFxaxfOr0LDzdo3x/hxevdEdv1dMzYqQKTzBWoqSVkkwNqcBbHz893EUB9iPPzzov
	7sicU+SG864OL21fvcmiuJ2liz9yqDXwKlOZza6VFM4ii6HOMrawj/taO7sxTPlv/ECJhompMiwwk
	ICm4brjg==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Support Opensource <support.opensource@diasemi.com>,
 Linus Walleij <linusw@kernel.org>,
 Charles Keepax <ckeepax@opensource.cirrus.com>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Laxman Dewangan <ldewangan@nvidia.com>,
 Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>,
 Joseph Chen <chenjh@rock-chips.com>, Herve Codina <herve.codina@bootlin.com>,
 Christophe Leroy <chleroy@kernel.org>,
 David Rhodes <david.rhodes@cirrus.com>,
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
 Nikita Shubin <nikita.shubin@maquefel.me>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Haotian Zhang <vulab@iscas.ac.cn>,
 linux-gpio@vger.kernel.org, linux-sound@vger.kernel.org,
 patches@opensource.cirrus.com, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH 08/12] pinctrl: rk805: Fix firmware node reference count underflow
Date: Mon, 07 Dec 2026 22:44:55 +0100
Message-ID: <3gDvuS1pRI-kce-8C15b5Q@sntech.de>
In-Reply-To: <20261204-pinctrl-fwnode-fix-v1-8-8589cbd35fb2@gmail.com>
References:
 <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
 <20261204-pinctrl-fwnode-fix-v1-8-8589cbd35fb2@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Samstag, 5. Dezember 2026, 07:38:36 Mitteleurop=C3=A4ische Normalzeit sc=
hrieb Dmitry Torokhov:
> rk805_pinctrl_probe() attaches the parent MFD device's firmware node to
> the child platform device using device_set_node() without taking a
> reference. On teardown, platform_device_release() calls
> device_remove_software_node() and fwnode_handle_put(), underflowing the
> parent's reference count and prematurely tearing down a parent software
> node.
>=20
> Drop device_set_node() and pass the parent device's firmware node
> directly via pinctrl_desc.fwnode and gpio_chip.fwnode instead of
> mutating the registered platform device during probe.
>=20
> Fixes: ea479996c79b ("pinctrl: Add pinctrl driver for the RK805 PMIC")
> Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent devi=
ce")
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>

Acked-by: Heiko Stuebner <heiko@sntech.de>

> ---
>  drivers/pinctrl/pinctrl-rk805.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/pinctrl/pinctrl-rk805.c b/drivers/pinctrl/pinctrl-rk=
805.c
> index ff446e29ab0b..b704781c9a32 100644
> --- a/drivers/pinctrl/pinctrl-rk805.c
> +++ b/drivers/pinctrl/pinctrl-rk805.c
> @@ -605,8 +605,6 @@ static int rk805_pinctrl_probe(struct platform_device=
 *pdev)
>  	struct rk805_pctrl_info *pci;
>  	int ret;
> =20
> -	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
> -
>  	pci =3D devm_kzalloc_obj(&pdev->dev, *pci);
>  	if (!pci)
>  		return -ENOMEM;
> @@ -615,8 +613,10 @@ static int rk805_pinctrl_probe(struct platform_devic=
e *pdev)
>  	pci->rk808 =3D dev_get_drvdata(pdev->dev.parent);
> =20
>  	pci->pinctrl_desc =3D rk805_pinctrl_desc;
> +	pci->pinctrl_desc.fwnode =3D dev_fwnode(pdev->dev.parent);
>  	pci->gpio_chip =3D rk805_gpio_chip;
>  	pci->gpio_chip.parent =3D &pdev->dev;
> +	pci->gpio_chip.fwnode =3D dev_fwnode(pdev->dev.parent);
> =20
>  	platform_set_drvdata(pdev, pci);
> =20
>=20
>=20




