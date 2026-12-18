Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587708;
	b=srwHHo6sbBrBtihqO8qKEWOSk8Vp67venK8lplsPMww0PceSN0x4NuRR0BZa4sHql/qB
	 o2u2l2Imgk6BjDtyxdPTweeNpzxT8eWEnqAZl7ETqE7ccbPiAHqRSJhArtjlFgFRGcn39
	 nM9lj/KeBdBrejjfc/ZngRPQQC82Nrc2UjuV7MDn/Kby25Q3Yjh0LuEgv24qGdxHNjLMH
	 rhh7U0lAUUIDfTULn2/yNF8y4ONCAZCw4QE17eDkKbsbs+PVLnMVtQFzJXBAsauOnvCeS
	 gR55WIQiQwiLgrL9Q6jGnv6WbfGT/dy6zlWvVK6Eh2ZDek5ydum7zeLXBeIRbfAr0rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587708;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=W1lXAZqzgtQ5zHrr2FDEMpH7U52Arygdi//0lfdcS9c=;
	b=BOwXdtHuUB63s0RCbaQoOUkOWHXMmJJkux9X15dsjQLg1b3cBQyvc1N4n2iO+mbC3T0W
	 lC5wzbI5k7p1FEsPWJNIu+aBlXLIeGt5rrKvcQvLIcY+1ghBxkCbnyr4cX4b+146kuF94
	 SP1ZOrJUUfBLFEXVlxP8Ym1G/qbUZou4/Qo2LbVjJgxWUgv9AvzatPTyhDbhBl4K312cj
	 0xV2x36UtIJ5WTgMh9x6sLBTsw+Ly0y6rCEW99HQsA2CCecqZLxLH9HwrO/jf5sy+nkuO
	 UB0FUQT+hi4UInG1+vKeEco+lzzO2InANFGPkCGVl33WkYprcleDDYeavdMpKPCeqRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b="LzJd/Do7";
	arc=none smtp.remote-ip=185.70.43.101
Received: from mail-43101.protonmail.ch (mail-43101.protonmail.ch [185.70.43.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA996606A333
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 09:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA996606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=LzJd/Do7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797587704; x=1797846904;
	bh=W1lXAZqzgtQ5zHrr2FDEMpH7U52Arygdi//0lfdcS9c=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=LzJd/Do7wEjZqI8IYVL7YsUqzZFd+GXij3IXa2TCAN0qeAsTmG/2LLUkiTMeVPo5r
	 Mi/UYw5xA1vfvlrsMdeaJQ/83ItK5yMReL9xfbpdsR7sL/LCq8viqkjLPbhGYck4gq
	 Ot8P4JnoFdc/NBogC24fQMMYLYUUSXhChWrxVh0b+rQ2eqo+oYKcUVCuSMbkK8o6ud
	 V7EDiAnMN3rpM8h7dBS2KPfOWrxlDlxVbe9wkG//Nlnx51qmwp6YJ3D8dxDfwiv1me
	 GCXXY5cQDwKNZOoM0xr3UeRdYtVe06VUDNgT5wYn/ko1+qSQbrESQPafAhzyXF+xY5
	 5ZPCWsmSQuWow==
Date: Fri, 18 Dec 2026 09:54:59 +0000
To: jimmie.lin@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@kernel.org>, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 2/3] pinctrl: mediatek: add MT6835 pinctrl driver
Message-ID: <-lpBAJCRI0_N6ClqJIl1uvgWQYsIas-dB4HAyVzIq5-Agaj5WI3KHGW7R2VP9DxCfTXzVueEFMnQNM2HgxuNc4QUfim98Up0R8JNCfUxaS8=@protonmail.com>
In-Reply-To: <20261217-mt6835-pinctrl-v1-2-d20dbbb65f03@gmail.com>
References: <20261217-mt6835-pinctrl-v1-0-d20dbbb65f03@gmail.com> <20261217-mt6835-pinctrl-v1-2-d20dbbb65f03@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 6a9dab163d6d02c0181e45aaec6d5bfaf3fe48a9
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

On Thursday, December 17th, 2026 at 7:23 AM, Haipeng Lin via B4 Relay <devn=
ull+jimmie.lin.gmail.com@kernel.org> wrote:

> From: Haipeng Lin <jimmie.lin@gmail.com>
>=20
> Add a paris-based pin controller driver with EINT support for the
> MediaTek MT6835 SoC.
>=20
> A LLM-generated script was used to convert from MediaTek's downstream
> MT6835 driver and devicetree in Motorola's kernel-mtk tree [1]. The
> license and MediaTek attribution are retained from the source.
>
> These sources provided the register field tables, pin descriptors, and
> EINT mappings. Then the following changes were made for upstreaming:
> - Assign mainline drive groups from each pin's DRV field width:
>   3-bit fields use DRV_GRP4 (2-16 mA), 2-bit fields on GPIO79-84 use
>   DRV_GRP2 (2-8 mA), and GPIO159 (no DRV field) uses DRV_FIXED.
> - Omit PINCTRL_PIN_REG_SR. The vendor table aliases SR to the DIR
>   range, which would toggle pin direction on slew-rate requests, and
>   no dedicated slew-rate register table is present.
> - Omit the vendor-only enhanced-drive (EH) table.
> - Keep RSEL support on I2C pins GPIO127-146 using raw
>   MTK_PULL_SET_RSEL_* values (no SI-unit ohm mapping is published).

A large part of this should go under --- or to the cover letter. This is
not v2 over vendor driver. You can say something like:

'This driver is based on MediaTek's downstream [1], but uses proper
drive strength groups, removes broken SR table, *other things*'.

> EINTs 193-212 have no physical pins and carry internal block interrupts
> (such as EINT 209 for SPMI PMIC requests). Following MT6878, they are
> represented as pins with a single unnamed function so the common code
> treats them as virtual GPIOs and skips pin configuration.
>=20
> [1] https://github.com/MotorolaMobilityLLC/kernel-mtk/tree/MMI-W1WEOS36.4=
8-22-3-3-4-9/drivers/pinctrl/mediatek
>=20
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---
>  drivers/pinctrl/mediatek/Kconfig              |   12 +
>  drivers/pinctrl/mediatek/Makefile             |    1 +
>  drivers/pinctrl/mediatek/pinctrl-mt6835.c     |  943 +++++++++++
>  drivers/pinctrl/mediatek/pinctrl-mtk-mt6835.h | 2135 +++++++++++++++++++=
++++++
>  4 files changed, 3091 insertions(+)
>=20
> diff --git a/drivers/pinctrl/mediatek/Kconfig b/drivers/pinctrl/mediatek/=
Kconfig
> index 912d782fb6a5..71affa550c64 100644
> --- a/drivers/pinctrl/mediatek/Kconfig
> +++ b/drivers/pinctrl/mediatek/Kconfig
> @@ -173,6 +173,18 @@ config PINCTRL_MT6797
>  =09default ARM64 && ARCH_MEDIATEK
>  =09select PINCTRL_MTK_PARIS
>=20
> +config PINCTRL_MT6835
> +=09tristate "MediaTek MT6835 pin control"
> +=09depends on OF
> +=09depends on ARM64 || COMPILE_TEST
> +=09default ARM64 && ARCH_MEDIATEK
> +=09select PINCTRL_MTK_PARIS
> +=09help
> +=09  Say yes here to support the pin controller and GPIO driver on
> +=09  the MediaTek MT6835 SoC, including pin multiplexing, pin
> +=09  configuration, and EINT interrupt support. If built as a module,
> +=09  it will be called pinctrl-mt6835.
> +
>  config PINCTRL_MT6858
>  =09tristate "MediaTek MT6858 pin control"
>  =09depends on OF
> diff --git a/drivers/pinctrl/mediatek/Makefile b/drivers/pinctrl/mediatek=
/Makefile
> index 9982866359af..f25b27035ed3 100644
> --- a/drivers/pinctrl/mediatek/Makefile
> +++ b/drivers/pinctrl/mediatek/Makefile
> @@ -23,6 +23,7 @@ obj-$(CONFIG_PINCTRL_MT6765)=09=09+=3D pinctrl-mt6765.o
>  obj-$(CONFIG_PINCTRL_MT6779)=09=09+=3D pinctrl-mt6779.o
>  obj-$(CONFIG_PINCTRL_MT6795)=09=09+=3D pinctrl-mt6795.o
>  obj-$(CONFIG_PINCTRL_MT6797)=09=09+=3D pinctrl-mt6797.o
> +obj-$(CONFIG_PINCTRL_MT6835)=09=09+=3D pinctrl-mt6835.o
>  obj-$(CONFIG_PINCTRL_MT6858)=09=09+=3D pinctrl-mt6858.o
>  obj-$(CONFIG_PINCTRL_MT6878)=09=09+=3D pinctrl-mt6878.o
>  obj-$(CONFIG_PINCTRL_MT6893)=09=09+=3D pinctrl-mt6893.o
> diff --git a/drivers/pinctrl/mediatek/pinctrl-mt6835.c b/drivers/pinctrl/=
mediatek/pinctrl-mt6835.c
> new file mode 100644
> index 000000000000..c40c05abd928
> --- /dev/null
> +++ b/drivers/pinctrl/mediatek/pinctrl-mt6835.c
> @@ -0,0 +1,943 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (C) 2022 MediaTek Inc.
> + * Author: Will Shiu <Will.Shiu@mediatek.com>
> + * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
> + *
> + * MediaTek MT6835 pin controller.
> + *
> + * Register layout from MediaTek's MT6835 vendor driver.

No need to reference downstream drivers.

> The pin
> + * configuration registers are spread over these bases (reg-names order)=
:
> + *   base      0x10005000
> + *   lm        0x11b10000
> + *   rb        0x11c40000
> + *   bl        0x11d10000
> + *   bm        0x11d30000
> + *   br        0x11d40000
> + *   lt        0x11e30000
> + *   rm        0x11eb0000
> + *   rt        0x11ec0000
> + * The i_base argument of PIN_FIELD_BASE() indexes this list.
> + */
> +

...

> +static struct platform_driver mt6835_pinctrl_driver =3D {
> +=09.driver =3D {
> +=09=09.name =3D "mt6835-pinctrl",
> +=09=09.of_match_table =3D mt6835_pinctrl_of_match,
> +=09=09.pm =3D pm_sleep_ptr(&mtk_paris_pinctrl_pm_ops),
> +=09},
> +=09.probe =3D mtk_paris_pinctrl_probe,
> +};
> +
> +static int __init mt6835_pinctrl_init(void)
> +{
> +=09return platform_driver_register(&mt6835_pinctrl_driver);
> +}
> +arch_initcall(mt6835_pinctrl_init);

Perhaps use module_platform_driver like mt8163?

I didn't check the pin or register tables since I can't verify them,
but from a quick look the rest seems fine.

Best regards,
Roman
