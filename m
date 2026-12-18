Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588105;
	b=XAyhhFYdXc6iRymi8l+8V5a8IoqkUUK6CD3ZrlqvF5vpbxeQ0IVUknkYKdlyR7dHJXWt
	 vXqwmjAyf5EDebg+/OzxQwja5QIzAe3lEgNxBp/lVjmE7UjGrA8OxQEf/3DFRGw2KfCil
	 ikmsQ1pzLkr7ocj+Wgy0c3ohBkZR8gqcdrUTzDZSXl1XDGEWs1bcCsUNgmnvsnWQTP1UL
	 WtFbggWZxKxZL8fhD8jiy549VsRCevCfbVs1NgUNuKLULSAn2PYwyVr8vFZtaPy7k61M4
	 p5MuIyhHmiYVZAo988remJJTB3OW1owjSygXIqJVQtmsC0iLXuR+Em6G64ZXr3TmApQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588105;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=AlB5aIzh9Doxfscei+q+OImG1ElmP86SUXolwUVFuBU=;
	b=4sajQ5LtlgOWctKqwg1Oanu5jPtLERs40FgBL3YAqIKxX8CTtGInOd5fnVGvIyGa5KdD
	 w9R8z7O/rGQVBh/FEUYW6rgTPGM+1R/zGW66v3rwIUNXTGWdAFL2z0LasEr/NNR9W66OJ
	 ofBdS1XrhH+qCTHpftJC6CKL+SiWkns5RsN2nCesHeQICcjpaccU0Toqyfz6J1SNeqFT6
	 INcUI5NSldZ5FDSxzy7F0SAGbYg9xbkT8yTsimFMp+BSKDIWgbp/JvT1b5cpg3DoV+HAN
	 fy+s7kvNy446D062BPkjfKbfwiEqXAzAHss/mPU/Mg/3F59K4GGtA7IdtXo65A3sncA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b="qYEgNSQ/";
	arc=none smtp.remote-ip=109.224.244.17
Received: from mail-24417.protonmail.ch (mail-24417.protonmail.ch [109.224.244.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0736606A32E;
	Fri, 18 Dec 2026 10:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0736606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=qYEgNSQ/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797588102; x=1797847302;
	bh=AlB5aIzh9Doxfscei+q+OImG1ElmP86SUXolwUVFuBU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=qYEgNSQ/Jjz7Jd1G/5e9PGrzx7TfPIl8bilDGNk3SdYI4HMHdDGC4wvt2LNm5nTpm
	 pC2CVkatWsjv2DcXl4UyvKMfTttgM68lC7hj4vHC5HcOKMg5IVVJGozcXhuqw/UN9G
	 nqIEG/Y6ncPop8JyS1Ixk7xS6EoYuOzab4EGx6cmxL8Rcio+vq3Qp95kodILzBJCO+
	 Vc6i41Fu+Hdm5Orh0cAPYJOxnHAzZRp0x4py7Rc9Ms8CQoL3N8wTZMOIBZSdbsB+22
	 gHNciOF76d3Z4CCoitcGb6bIaounZHg5bxIakrdxdzKo4M2790b7k+adzFdPy8TvTS
	 XDjXd6eUAVAKg==
Date: Fri, 18 Dec 2026 10:01:39 +0000
To: venkat.yadlapati@yahoo.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Alexander Letuchiy <asalde.le1@gmail.com>, Sean Wang <sean.wang@kernel.org>, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] pinctrl: mediatek: Add MT6983 pin controller driver
Message-ID: <eW9bTjNiEGpn7ZOa0rVBfGUX5iS6jIlbFSBHKP5N4RFmW7l5og39QARRxYPqdY-N5LI5BaVb-mIlvdLly9HEoBuPot0jXod63XA8SmXqyGY=@protonmail.com>
In-Reply-To: <20261213-aries-pinctrl-v2-3-73445c27e3f6@yahoo.com>
References: <20261213-aries-pinctrl-v2-0-73445c27e3f6@yahoo.com> <20261213-aries-pinctrl-v2-3-73445c27e3f6@yahoo.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 74d1eb9f3c3a6c159f6d054748bb646226d68443
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Sunday, December 13th, 2026 at 6:51 PM, Venkat Yadlapati via B4 Relay <d=
evnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>=20
> Add the pin controller driver for the MediaTek MT6983 (Dimensity 9000):
> 234 pins configured through thirteen IO configuration groups, with
> PU/PD and PUPD/R1/R0 bias, RSEL pull resistance selection and advanced
> drive strength, and 245 external interrupts in five EINT blocks.
>=20
> The pin, function and EINT tables are based on the MediaTek downstream
> driver, with the register tables merged into ranges.

If you're referring to vendor downstream driver, please use a Link tag.

> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---

Few comments below, I didn't check the pin or register tables since
I can't verify them, but from a quick look the rest seems fine.

...

> +static struct platform_driver mt6983_pinctrl_driver =3D {
> +=09.driver =3D {
> +=09=09.name =3D "mt6983-pinctrl",
> +=09=09.of_match_table =3D mt6983_pinctrl_of_match,
> +=09=09.pm =3D pm_sleep_ptr(&mtk_paris_pinctrl_pm_ops),
> +=09},
> +=09.probe =3D mtk_paris_pinctrl_probe,
> +};
> +
> +static int __init mt6983_pinctrl_init(void)
> +{
> +=09return platform_driver_register(&mt6983_pinctrl_driver);
> +}
> +arch_initcall(mt6983_pinctrl_init);

Perhaps use module_platform_driver like mt8163?

> +MODULE_DESCRIPTION("MediaTek MT6983 Pinctrl Driver");
> +MODULE_LICENSE("GPL");
> diff --git a/drivers/pinctrl/mediatek/pinctrl-mtk-mt6983.h b/drivers/pinc=
trl/mediatek/pinctrl-mtk-mt6983.h
> new file mode 100644
> index 000000000000..9eb625f08976
> --- /dev/null
> +++ b/drivers/pinctrl/mediatek/pinctrl-mtk-mt6983.h
> @@ -0,0 +1,2921 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +/*
> + * Copyright (C) 2021 MediaTek Inc.
> + * Copyright (C) 2026 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> + *
> + * Author: Light Hsieh <light.hsieh@mediatek.com>
> + */
> +
> +#ifndef __PINCTRL_MTK_MT6983_H
> +#define __PINCTRL_MTK_MT6983_H
> +
> +#include "pinctrl-paris.h"
> +
> +#define EINT_INVALID_BASE 0xff
> +
> +#define MTK_PIN_VEINT(_number)=09=09=09\
> +=09MTK_PIN(=09=09=09=09\
> +=09=09_number, "veint" #_number,=09\
> +=09=09MTK_EINT_FUNCTION(0, _number),=09\
> +=09=09DRV_GRP4,=09=09=09\

DRV_FIXED, it's not a real GPIO.

> +=09=09MTK_FUNCTION(0, NULL)=09=09\
> +=09)

Best regards,
Roman
