Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152565;
	b=yPZMrq/gVQSGqNOsFsmthCiOj4wDk7IpiOiHoGJ9NiK9s3mgS03Q/0N8AWW9dsJpfPQB
	 jL8Ndqr/BnqpMNdlUb09ZCNNEWkoDKT2bU85umNyMDyG4P3M5V/k+p0NK152kn7jDTrgk
	 3ByM1KKi+Tx3y50Wvmf25rFxfYcLUxiTubHNQ3qQQOpk6aFkanZVFJtlivrpeZvOAloAC
	 7qDYktRsgg6c1MJzp9Y0DgsHBIFTY5L5tKRFVYaC9gxE0YFnMQG3r0NEQHr2oryq9jrZ2
	 omIugyCKonrp3q4rnmaMzGNR62tbIn/XASX0Rsz8oVjEPdSc9uiMcYmvgmKLr69IeMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152565;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZqCrLJYlrJ5ngXVHE0DGq0abRYs26fW60xPj5PMtksM=;
	b=ZbGAW5sBI5le9PX8YCgIlIu91clbB7dGK26y+CkCKyLM3ZalB8kaWVMA86vDR41jXcuB
	 w+v/aKELcpEJpn6tMv2Yu0VxcngDofR7PSVsm9u9lgpSZ8+y/N3ZA4B33c1QBLMb4ZmX2
	 eyb4zllQNEkM0naYF92NeHjn93z3/DG9D0La6KgM36KrfOno5eLMrrAFIHt7mUEgNlbaF
	 CQGx+u2dDuQTt+kaVnryDW+firCZgZ9t3JoZYA50Msm7WYzBCEcqnYXrOWrV/TdloiSnR
	 5kxtJK6axLt1GciTh3nCxk9WWox8qZvu/3eU5RTEq1UjtxHsNgU5u24EeZQhHHHz98g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=y0xXjwbq;
	arc=none smtp.remote-ip=109.224.244.121
Received: from mail-244121.protonmail.ch (mail-244121.protonmail.ch [109.224.244.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7A2606A329;
	Sun, 13 Dec 2026 09:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D7A2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=y0xXjwbq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797152562; x=1797411762;
	bh=ZqCrLJYlrJ5ngXVHE0DGq0abRYs26fW60xPj5PMtksM=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=y0xXjwbqLBujot9WxHWUDb1we+zHB7h2KvqNdZYaGjtn5BCNwpOKnDwoH04/h3Fm+
	 dBOWg+FTBoy3O8Dq5mS63xHQqEwuFw0nnTeEIxuxkuGJfrejGE359SJ0tUEXdhxwsV
	 cGcGbvREMFI2HeGrT5eGJAD6t8cg1BX2AESdg6vM+V7PIvOMRj8UZOdBMlWZpMvQSb
	 JkbLZ5WZ5V8ERJacNwgx8qoefPB9Kiaj029MVzk83F3XzN3BiqcTDsrtAjorYF2cEJ
	 shc0quo4EehuUB7NogmWQRElEyROI5kog9iQ6gEZY6ROPejJS1J6JNZ+1Ed4VQpotv
	 LHaBSYH9q75aQ==
Date: Sun, 13 Dec 2026 09:02:38 +0000
To: venkat.yadlapati@yahoo.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Alexander Letuchiy <asalde.le1@gmail.com>, Sean Wang <sean.wang@kernel.org>, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 3/3] pinctrl: mediatek: Add MT6983 pin controller driver
Message-ID: <DPr0baoT_dxupIABb9rM33mA4kCWRHUej7-HB30A1cXO9eltkuCwyHPPpED4T3stogsDjVxjudAxpYpq0jciLKjzrm0WSxtwX3StBJ7UfnU=@protonmail.com>
In-Reply-To: <20261213-aries-pinctrl-v1-3-1fa6a7131699@yahoo.com>
References: <20261213-aries-pinctrl-v1-0-1fa6a7131699@yahoo.com> <20261213-aries-pinctrl-v1-3-1fa6a7131699@yahoo.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 7f005ac20407fdc533632a098539d998e6eceef0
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

On Sunday, December 13th, 2026 at 10:34 AM, Venkat Yadlapati via B4 Relay <=
devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>=20
> Add the pin controller driver for the MediaTek MT6983 (Dimensity 9000):
> 234 pins configured through thirteen IO configuration groups, with
> PU/PD and PUPD/R1/R0 bias, RSEL pull resistance selection and advanced
> drive strength, and 245 external interrupts in five EINT blocks.
>=20
> The pin, function and EINT tables are based on the MediaTek downstream
> driver.
>=20
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---

...

> diff --git a/drivers/pinctrl/mediatek/pinctrl-mt6983.c b/drivers/pinctrl/=
mediatek/pinctrl-mt6983.c
> new file mode 100644
> index 000000000000..a791f11261b7
> --- /dev/null
> +++ b/drivers/pinctrl/mediatek/pinctrl-mt6983.c
> @@ -0,0 +1,1590 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (C) 2021 MediaTek Inc.
> + * Copyright (C) 2026 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> + *
> + * Author: Light Hsieh <light.hsieh@mediatek.com>
> + */
> +
> +#include <linux/module.h>
> +#include "pinctrl-mtk-mt6983.h"
> +#include "pinctrl-paris.h"
> +
> +#define PIN_FIELD_BASE(s_pin, e_pin, i_base, s_addr, x_addrs, s_bit, x_b=
its) \
> +=09PIN_FIELD_CALC(s_pin, e_pin, i_base, s_addr, x_addrs, s_bit, x_bits, =
\
> +=09=09       32, 0)
> +
> +#define PINS_FIELD_BASE(s_pin, e_pin, i_base, s_addr, x_addrs, s_bit, x_=
bits) \
> +=09PIN_FIELD_CALC(s_pin, e_pin, i_base, s_addr, x_addrs, s_bit, x_bits, =
\
> +=09=09       32, 1)
> +
> +static const struct mtk_pin_field_calc mt6983_pin_mode_range[] =3D {
> +=09PIN_FIELD_BASE(0, 7, 0, 0x0300, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(8, 15, 0, 0x0310, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(16, 23, 0, 0x0320, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(24, 31, 0, 0x0330, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(32, 39, 0, 0x0340, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(40, 47, 0, 0x0350, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(48, 55, 0, 0x0360, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(56, 63, 0, 0x0370, 0x10, 0, 4),

Why it can't be PIN_FIELD_BASE(0, 233, 0, 0x300, 0x10, 0, 4)?

> +=09PIN_FIELD_BASE(64, 71, 0, 0x0380, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(72, 79, 0, 0x0390, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(80, 87, 0, 0x03a0, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(88, 95, 0, 0x03b0, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(96, 103, 0, 0x03c0, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(104, 111, 0, 0x03d0, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(112, 119, 0, 0x03e0, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(120, 127, 0, 0x03f0, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(128, 135, 0, 0x0400, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(136, 143, 0, 0x0410, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(144, 151, 0, 0x0420, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(152, 159, 0, 0x0430, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(160, 167, 0, 0x0440, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(168, 175, 0, 0x0450, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(176, 183, 0, 0x0460, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(184, 191, 0, 0x0470, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(192, 199, 0, 0x0480, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(200, 207, 0, 0x0490, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(208, 215, 0, 0x04a0, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(216, 223, 0, 0x04b0, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(224, 231, 0, 0x04c0, 0x10, 0, 4),
> +=09PIN_FIELD_BASE(232, 233, 0, 0x04d0, 0x10, 0, 4),
> +};
> +
> +static const struct mtk_pin_field_calc mt6983_pin_dir_range[] =3D {
> +=09PIN_FIELD_BASE(0, 31, 0, 0x0000, 0x10, 0, 1),
> +=09PIN_FIELD_BASE(32, 63, 0, 0x0010, 0x10, 0, 1),
> +=09PIN_FIELD_BASE(64, 95, 0, 0x0020, 0x10, 0, 1),
> +=09PIN_FIELD_BASE(96, 127, 0, 0x0030, 0x10, 0, 1),
> +=09PIN_FIELD_BASE(128, 159, 0, 0x0040, 0x10, 0, 1),
> +=09PIN_FIELD_BASE(160, 191, 0, 0x0050, 0x10, 0, 1),
> +=09PIN_FIELD_BASE(192, 223, 0, 0x0060, 0x10, 0, 1),
> +=09PIN_FIELD_BASE(224, 233, 0, 0x0070, 0x10, 0, 1),
> +};
> +
> +static const struct mtk_pin_field_calc mt6983_pin_di_range[] =3D {
> +=09PIN_FIELD_BASE(0, 31, 0, 0x0200, 0x10, 0, 1),
> +=09PIN_FIELD_BASE(32, 63, 0, 0x0210, 0x10, 0, 1),
> +=09PIN_FIELD_BASE(64, 95, 0, 0x0220, 0x10, 0, 1),
> +=09PIN_FIELD_BASE(96, 127, 0, 0x0230, 0x10, 0, 1),
> +=09PIN_FIELD_BASE(128, 159, 0, 0x0240, 0x10, 0, 1),
> +=09PIN_FIELD_BASE(160, 191, 0, 0x0250, 0x10, 0, 1),
> +=09PIN_FIELD_BASE(192, 223, 0, 0x0260, 0x10, 0, 1),
> +=09PIN_FIELD_BASE(224, 233, 0, 0x0270, 0x10, 0, 1),
> +};

Is this a downstream driver? Please make sure to review downstream
drivers if you're sending them.

...

> +static const unsigned int mt6983_pull_type[] =3D {
> +=09MTK_PULL_PU_PD_TYPE, /* 0 */=09=09MTK_PULL_PU_PD_TYPE, /* 1 */
> +=09MTK_PULL_PU_PD_TYPE, /* 2 */=09=09MTK_PULL_PU_PD_TYPE, /* 3 */
> +=09MTK_PULL_PU_PD_TYPE, /* 4 */=09=09MTK_PULL_PU_PD_TYPE, /* 5 */
> +=09MTK_PULL_PU_PD_TYPE, /* 6 */=09=09MTK_PULL_PU_PD_TYPE, /* 7 */
> +=09MTK_PULL_PU_PD_TYPE, /* 8 */=09=09MTK_PULL_PU_PD_TYPE, /* 9 */
> +=09MTK_PULL_PU_PD_TYPE, /* 10 */=09=09MTK_PULL_PU_PD_TYPE, /* 11 */
> +=09MTK_PULL_PU_PD_TYPE, /* 12 */=09=09MTK_PULL_PU_PD_TYPE, /* 13 */
> +=09MTK_PULL_PU_PD_TYPE, /* 14 */=09=09MTK_PULL_PU_PD_TYPE, /* 15 */
> +=09MTK_PULL_PU_PD_TYPE, /* 16 */=09=09MTK_PULL_PU_PD_TYPE, /* 17 */
> +=09MTK_PULL_PU_PD_TYPE, /* 18 */=09=09MTK_PULL_PU_PD_TYPE, /* 19 */
> +=09MTK_PULL_PU_PD_TYPE, /* 20 */=09=09MTK_PULL_PU_PD_TYPE, /* 21 */
> +=09MTK_PULL_PU_PD_TYPE, /* 22 */=09=09MTK_PULL_PU_PD_TYPE, /* 23 */
> +=09MTK_PULL_PU_PD_TYPE, /* 24 */=09=09MTK_PULL_PU_PD_TYPE, /* 25 */
> +=09MTK_PULL_PU_PD_TYPE, /* 26 */=09=09MTK_PULL_PU_PD_TYPE, /* 27 */
> +=09MTK_PULL_PU_PD_TYPE, /* 28 */=09=09MTK_PULL_PU_PD_TYPE, /* 29 */
> +=09MTK_PULL_PU_PD_TYPE, /* 30 */=09=09MTK_PULL_PU_PD_TYPE, /* 31 */
> +=09MTK_PULL_PU_PD_TYPE, /* 32 */=09=09MTK_PULL_PU_PD_TYPE, /* 33 */
> +=09MTK_PULL_PU_PD_TYPE, /* 34 */=09=09MTK_PULL_PU_PD_TYPE, /* 35 */
> +=09MTK_PULL_PU_PD_TYPE, /* 36 */=09=09MTK_PULL_PU_PD_TYPE, /* 37 */
> +=09MTK_PULL_PUPD_R1R0_TYPE, /* 38 */=09MTK_PULL_PUPD_R1R0_TYPE, /* 39 */
> +=09MTK_PULL_PUPD_R1R0_TYPE, /* 40 */=09MTK_PULL_PUPD_R1R0_TYPE, /* 41 */
> +=09MTK_PULL_PUPD_R1R0_TYPE, /* 42 */=09MTK_PULL_PUPD_R1R0_TYPE, /* 43 */
> +=09MTK_PULL_PU_PD_TYPE, /* 44 */=09=09MTK_PULL_PU_PD_TYPE, /* 45 */
> +=09MTK_PULL_PU_PD_TYPE, /* 46 */=09=09MTK_PULL_PU_PD_TYPE, /* 47 */
> +=09MTK_PULL_PU_PD_TYPE, /* 48 */=09=09MTK_PULL_PU_PD_RSEL_TYPE, /* 49 */
> +=09MTK_PULL_PU_PD_RSEL_TYPE, /* 50 */=09MTK_PULL_PU_PD_TYPE, /* 51 */
> +=09MTK_PULL_PU_PD_TYPE, /* 52 */=09=09MTK_PULL_PU_PD_TYPE, /* 53 */
> +=09MTK_PULL_PU_PD_TYPE, /* 54 */=09=09MTK_PULL_PU_PD_RSEL_TYPE, /* 55 */
> +=09MTK_PULL_PU_PD_RSEL_TYPE, /* 56 */=09MTK_PULL_PU_PD_RSEL_TYPE, /* 57 =
*/
> +=09MTK_PULL_PU_PD_RSEL_TYPE, /* 58 */=09MTK_PULL_PU_PD_RSEL_TYPE, /* 59 =
*/
> +=09MTK_PULL_PU_PD_RSEL_TYPE, /* 60 */=09MTK_PULL_PU_PD_TYPE, /* 61 */
> +=09MTK_PULL_PU_PD_TYPE, /* 62 */=09=09MTK_PULL_PU_PD_TYPE, /* 63 */
> +=09MTK_PULL_PU_PD_TYPE, /* 64 */=09=09MTK_PULL_PU_PD_TYPE, /* 65 */
> +=09MTK_PULL_PU_PD_TYPE, /* 66 */=09=09MTK_PULL_PU_PD_TYPE, /* 67 */
> +=09MTK_PULL_PU_PD_TYPE, /* 68 */=09=09MTK_PULL_PU_PD_TYPE, /* 69 */
> +=09MTK_PULL_PU_PD_TYPE, /* 70 */=09=09MTK_PULL_PU_PD_TYPE, /* 71 */
> +=09MTK_PULL_PU_PD_TYPE, /* 72 */=09=09MTK_PULL_PU_PD_TYPE, /* 73 */
> +=09MTK_PULL_PU_PD_TYPE, /* 74 */=09=09MTK_PULL_PU_PD_TYPE, /* 75 */
> +=09MTK_PULL_PU_PD_TYPE, /* 76 */=09=09MTK_PULL_PU_PD_TYPE, /* 77 */
> +=09MTK_PULL_PU_PD_RSEL_TYPE, /* 78 */=09MTK_PULL_PU_PD_RSEL_TYPE, /* 79 =
*/
> +=09MTK_PULL_PU_PD_RSEL_TYPE, /* 80 */=09MTK_PULL_PU_PD_RSEL_TYPE, /* 81 =
*/
> +=09MTK_PULL_PU_PD_RSEL_TYPE, /* 82 */=09MTK_PULL_PU_PD_RSEL_TYPE, /* 83 =
*/
> +=09MTK_PULL_PU_PD_TYPE, /* 84 */=09=09MTK_PULL_PU_PD_TYPE, /* 85 */
> +=09MTK_PULL_PU_PD_TYPE, /* 86 */=09=09MTK_PULL_PU_PD_TYPE, /* 87 */
> +=09MTK_PULL_PU_PD_TYPE, /* 88 */=09=09MTK_PULL_PUPD_R1R0_TYPE, /* 89 */
> +=09MTK_PULL_PUPD_R1R0_TYPE, /* 90 */=09MTK_PULL_PUPD_R1R0_TYPE, /* 91 */
> +=09MTK_PULL_PUPD_R1R0_TYPE, /* 92 */=09MTK_PULL_PUPD_R1R0_TYPE, /* 93 */
> +=09MTK_PULL_PUPD_R1R0_TYPE, /* 94 */=09MTK_PULL_PUPD_R1R0_TYPE, /* 95 */
> +=09MTK_PULL_PUPD_R1R0_TYPE, /* 96 */=09MTK_PULL_PUPD_R1R0_TYPE, /* 97 */
> +=09MTK_PULL_PUPD_R1R0_TYPE, /* 98 */=09MTK_PULL_PUPD_R1R0_TYPE, /* 99 */
> +=09MTK_PULL_PUPD_R1R0_TYPE, /* 100 */=09MTK_PULL_PU_PD_TYPE, /* 101 */
> +=09MTK_PULL_PU_PD_TYPE, /* 102 */=09=09MTK_PULL_PU_PD_TYPE, /* 103 */
> +=09MTK_PULL_PU_PD_TYPE, /* 104 */=09=09MTK_PULL_PU_PD_TYPE, /* 105 */
> +=09MTK_PULL_PU_PD_TYPE, /* 106 */=09=09MTK_PULL_PU_PD_TYPE, /* 107 */
> +=09MTK_PULL_PU_PD_TYPE, /* 108 */=09=09MTK_PULL_PU_PD_TYPE, /* 109 */
> +=09MTK_PULL_PU_PD_TYPE, /* 110 */=09=09MTK_PULL_PU_PD_TYPE, /* 111 */
> +=09MTK_PULL_PU_PD_TYPE, /* 112 */=09=09MTK_PULL_PU_PD_TYPE, /* 113 */
> +=09MTK_PULL_PU_PD_TYPE, /* 114 */=09=09MTK_PULL_PU_PD_TYPE, /* 115 */
> +=09MTK_PULL_PU_PD_TYPE, /* 116 */=09=09MTK_PULL_PU_PD_TYPE, /* 117 */
> +=09MTK_PULL_PU_PD_TYPE, /* 118 */=09=09MTK_PULL_PU_PD_TYPE, /* 119 */
> +=09MTK_PULL_PU_PD_TYPE, /* 120 */=09=09MTK_PULL_PU_PD_TYPE, /* 121 */
> +=09MTK_PULL_PU_PD_TYPE, /* 122 */=09=09MTK_PULL_PU_PD_TYPE, /* 123 */
> +=09MTK_PULL_PU_PD_TYPE, /* 124 */=09=09MTK_PULL_PU_PD_TYPE, /* 125 */
> +=09MTK_PULL_PU_PD_TYPE, /* 126 */=09=09MTK_PULL_PU_PD_TYPE, /* 127 */
> +=09MTK_PULL_PU_PD_TYPE, /* 128 */=09=09MTK_PULL_PU_PD_TYPE, /* 129 */
> +=09MTK_PULL_PU_PD_TYPE, /* 130 */=09=09MTK_PULL_PU_PD_TYPE, /* 131 */
> +=09MTK_PULL_PU_PD_TYPE, /* 132 */=09=09MTK_PULL_PU_PD_RSEL_TYPE, /* 133 =
*/
> +=09MTK_PULL_PU_PD_RSEL_TYPE, /* 134 */=09MTK_PULL_PU_PD_RSEL_TYPE, /* 13=
5 */
> +=09MTK_PULL_PU_PD_RSEL_TYPE, /* 136 */=09MTK_PULL_PU_PD_RSEL_TYPE, /* 13=
7 */
> +=09MTK_PULL_PU_PD_RSEL_TYPE, /* 138 */=09MTK_PULL_PU_PD_TYPE, /* 139 */
> +=09MTK_PULL_PU_PD_TYPE, /* 140 */=09=09MTK_PULL_PU_PD_TYPE, /* 141 */
> +=09MTK_PULL_PU_PD_TYPE, /* 142 */=09=09MTK_PULL_PU_PD_TYPE, /* 143 */
> +=09MTK_PULL_PU_PD_TYPE, /* 144 */=09=09MTK_PULL_PU_PD_TYPE, /* 145 */
> +=09MTK_PULL_PU_PD_TYPE, /* 146 */=09=09MTK_PULL_PU_PD_TYPE, /* 147 */
> +=09MTK_PULL_PU_PD_TYPE, /* 148 */=09=09MTK_PULL_PU_PD_TYPE, /* 149 */
> +=09MTK_PULL_PU_PD_TYPE, /* 150 */=09=09MTK_PULL_PU_PD_TYPE, /* 151 */
> +=09MTK_PULL_PU_PD_TYPE, /* 152 */=09=09MTK_PULL_PU_PD_TYPE, /* 153 */
> +=09MTK_PULL_PU_PD_TYPE, /* 154 */=09=09MTK_PULL_PU_PD_TYPE, /* 155 */
> +=09MTK_PULL_PUPD_R1R0_TYPE, /* 156 */=09MTK_PULL_PUPD_R1R0_TYPE, /* 157 =
*/
> +=09MTK_PULL_PUPD_R1R0_TYPE, /* 158 */=09MTK_PULL_PUPD_R1R0_TYPE, /* 159 =
*/
> +=09MTK_PULL_PU_PD_TYPE, /* 160 */=09=09MTK_PULL_PU_PD_TYPE, /* 161 */
> +=09MTK_PULL_PU_PD_RSEL_TYPE, /* 162 */=09MTK_PULL_PU_PD_RSEL_TYPE, /* 16=
3 */
> +=09MTK_PULL_PU_PD_TYPE, /* 164 */=09=09MTK_PULL_PU_PD_TYPE, /* 165 */
> +=09MTK_PULL_PU_PD_TYPE, /* 166 */=09=09MTK_PULL_PU_PD_TYPE, /* 167 */
> +=09MTK_PULL_PU_PD_TYPE, /* 168 */=09=09MTK_PULL_PU_PD_TYPE, /* 169 */
> +=09MTK_PULL_PU_PD_TYPE, /* 170 */=09=09MTK_PULL_PU_PD_TYPE, /* 171 */
> +=09MTK_PULL_PU_PD_TYPE, /* 172 */=09=09MTK_PULL_PU_PD_RSEL_TYPE, /* 173 =
*/
> +=09MTK_PULL_PU_PD_RSEL_TYPE, /* 174 */=09MTK_PULL_PU_PD_RSEL_TYPE, /* 17=
5 */
> +=09MTK_PULL_PU_PD_RSEL_TYPE, /* 176 */=09MTK_PULL_PU_PD_RSEL_TYPE, /* 17=
7 */
> +=09MTK_PULL_PU_PD_RSEL_TYPE, /* 178 */=09MTK_PULL_PU_PD_RSEL_TYPE, /* 17=
9 */
> +=09MTK_PULL_PU_PD_RSEL_TYPE, /* 180 */=09MTK_PULL_PU_PD_RSEL_TYPE, /* 18=
1 */
> +=09MTK_PULL_PU_PD_RSEL_TYPE, /* 182 */=09MTK_PULL_PU_PD_RSEL_TYPE, /* 18=
3 */
> +=09MTK_PULL_PU_PD_RSEL_TYPE, /* 184 */=09MTK_PULL_PU_PD_RSEL_TYPE, /* 18=
5 */
> +=09MTK_PULL_PU_PD_RSEL_TYPE, /* 186 */=09MTK_PULL_PU_PD_TYPE, /* 187 */
> +=09MTK_PULL_PU_PD_TYPE, /* 188 */=09=09MTK_PULL_PU_PD_TYPE, /* 189 */
> +=09MTK_PULL_PU_PD_TYPE, /* 190 */=09=09MTK_PULL_PU_PD_TYPE, /* 191 */
> +=09MTK_PULL_PU_PD_TYPE, /* 192 */=09=09MTK_PULL_PU_PD_TYPE, /* 193 */
> +=09MTK_PULL_PU_PD_TYPE, /* 194 */=09=09MTK_PULL_PU_PD_TYPE, /* 195 */
> +=09MTK_PULL_PU_PD_TYPE, /* 196 */=09=09MTK_PULL_PU_PD_TYPE, /* 197 */
> +=09MTK_PULL_PU_PD_TYPE, /* 198 */=09=09MTK_PULL_PU_PD_TYPE, /* 199 */
> +=09MTK_PULL_PU_PD_TYPE, /* 200 */=09=09MTK_PULL_PU_PD_TYPE, /* 201 */
> +=09MTK_PULL_PUPD_R1R0_TYPE, /* 202 */=09MTK_PULL_PUPD_R1R0_TYPE, /* 203 =
*/
> +=09MTK_PULL_PUPD_R1R0_TYPE, /* 204 */=09MTK_PULL_PUPD_R1R0_TYPE, /* 205 =
*/
> +=09MTK_PULL_PUPD_R1R0_TYPE, /* 206 */=09MTK_PULL_PUPD_R1R0_TYPE, /* 207 =
*/
> +=09MTK_PULL_PU_PD_TYPE, /* 208 */=09=09MTK_PULL_PU_PD_TYPE, /* 209 */
> +=09MTK_PULL_PU_PD_TYPE, /* 210 */=09=09MTK_PULL_PUPD_R1R0_TYPE, /* 211 *=
/
> +=09MTK_PULL_PUPD_R1R0_TYPE, /* 212 */=09MTK_PULL_PUPD_R1R0_TYPE, /* 213 =
*/
> +=09MTK_PULL_PUPD_R1R0_TYPE, /* 214 */=09MTK_PULL_PUPD_R1R0_TYPE, /* 215 =
*/
> +=09MTK_PULL_PUPD_R1R0_TYPE, /* 216 */=09MTK_PULL_PUPD_R1R0_TYPE, /* 217 =
*/
> +=09MTK_PULL_PUPD_R1R0_TYPE, /* 218 */=09MTK_PULL_PUPD_R1R0_TYPE, /* 219 =
*/
> +=09MTK_PULL_PUPD_R1R0_TYPE, /* 220 */=09MTK_PULL_PUPD_R1R0_TYPE, /* 221 =
*/
> +=09MTK_PULL_PU_PD_TYPE, /* 222 */=09=09MTK_PULL_PU_PD_TYPE, /* 223 */
> +=09MTK_PULL_PU_PD_TYPE, /* 224 */=09=09MTK_PULL_PU_PD_TYPE, /* 225 */
> +=09MTK_PULL_PU_PD_TYPE, /* 226 */=09=09MTK_PULL_PU_PD_TYPE, /* 227 */
> +=09MTK_PULL_PU_PD_TYPE, /* 228 */=09=09MTK_PULL_PU_PD_TYPE, /* 229 */
> +=09MTK_PULL_PU_PD_TYPE, /* 230 */=09=09MTK_PULL_PU_PD_TYPE, /* 231 */
> +=09MTK_PULL_PU_PD_TYPE, /* 232 */=09=09MTK_PULL_PU_PD_TYPE, /* 233 */
> +};

Take a look at mt6797 pinctrl (with recently merged changes). It has
more readable table.

Best regards,
Roman
