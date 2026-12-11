Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994474;
	b=0VeQqvKazA36OEPJC5p/gBso3bFmmPKG4SiCdN3SBEtUOe/XxzBt23ukHyIM3vyc3HLV
	 qOppqePCHqEiGD15+QffY5W54ih6DVawL/J0LqkNw8uTlGh2Kz3h4dpmevv+LCZ4KFIpV
	 HfwV0tEPZUyZSVK2vsfisPqoQOh2JJEFTRwlWypzlW/Ti3wkevzTB17wzUWshC5OKlcNp
	 T1inSx0oO+qhGhvQZ956HH7X1zz3O/xhMZGPn5zmnePpsRz02L7wgVtIx4NKmBYK+Dxem
	 zRhKMEWHvDxpNke15FKd3UqSwh1w9tQXOXDz+eedo43dAXpNZ7vyvVZcZ1W0Ru94HFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994474;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AaHFVHMEPjOlRdDyL6FXlUlEg3+u0r16aDZ7TB6XGsM=;
	b=v0t7RZgYrJ1CSRUfw+lWDg8eMVAWF5jMirJ0SM4F5LtWR/bG9ym9nUxS7iBxy2MYFY2G
	 Fk1WhLwY1QQq+hDyWMOYM798QOwDMJDxfDlLbwPPRUg/DlpW6/tJedCE1I33pdpgPL2/+
	 riBhGJkqV19FKlya5ZIDh49yYhLAzLHvcxQSmkamTMXgd26ShcraQWWiTz0rIBr1R8+Hi
	 blxsa7n/5hyqPpG+GnB8/4nIJL3HiJ/a0rwyfCflxmAxer7qHBTe6dNy1WXUQnpmijvCB
	 ad0fJKB8ABGnQO14oTpwqBCj8Az8kW4Nvfzuat98LXWt9PGqrZ7NLff+IMDEUNBzpGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KrHw77Yg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD543606A32D
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 13:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KrHw77Yg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 227E11F0093B;
	Fri, 11 Dec 2026 13:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994474;
	bh=AaHFVHMEPjOlRdDyL6FXlUlEg3+u0r16aDZ7TB6XGsM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KrHw77YgcpYnHo+K4FKv1LHzZ+NBlgUP8qceQUDEh+BwGYH7gIb6famX92XaVApkC
	 t/GYyH7Ktce1c7DwwIVzXhKe4YxMTBj7pIYBzFq0Uqsef//TfdHqCFp9hDqrcwd/SJ
	 I3pac2mNmAcWPAp26kDHwi4rixAYlqxN02e8S3MrV8tMiuWIyKl7nd+3X41kxQFgRw
	 YKZrA8yF6CgiQlkIzHIP3oFqNkz9LNgrG1neuo7IdCUW9qjTPgsonHYM3jESQexsbt
	 lnOTaQQoSBUGe2YwiB+MOVUrLuHoVH/eqKsr0RIMIkh7NUemmknrQV0dEFs3nwwSu0
	 V2EEWoraTWMUQ==
Message-ID: <sashiko-outbox-263469@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/3] pinctrl: upboard: add device id INTC1055 &
 INTC1057 & INTC105E based UP boards support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gary Wang" <is0124@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-3-fbc3c9808073@gmail.com>
References: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
 <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-3-fbc3c9808073@gmail.com>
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
Date: Fri, 11 Dec 2026 13:07:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pinctrl: upboard: UPX-MTL01 maps to Arrow Lake INTC105E
  instead of INTC1083
--

commit 301450dac964e13d95ace6caa8e9a94b39f94550
Author: Gary Wang <is0124@gmail.com>

pinctrl: upboard: add device id INTC1055 & INTC1057 & INTC105E based UP boa=
rds support

This commit adds pinctrl map tables and DMI entries for five UP boards
based on INTC1055, INTC1057, and INTC105E: UP Squared i12, UP Squared
Pro 7000, UP 7000, UP Xtreme i14, and UP Xtreme ARL.

> diff --git a/drivers/pinctrl/pinctrl-upboard.c b/drivers/pinctrl/pinctrl-=
upboard.c
> index 4df4a9e20e5da..0f8ec9213b09e 100644
> --- a/drivers/pinctrl/pinctrl-upboard.c
> +++ b/drivers/pinctrl/pinctrl-upboard.c
> @@ -928,6 +928,58 @@ static const struct upboard_pinctrl_map upboard_pinc=
trl_map_upxadlp =3D {

[ ... ]

> +static const struct pinctrl_map pinctrl_map_upxarl[] =3D {
> +	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC105E:00", "i2c0_grp",=
 "i2c0"),
> +	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC105E:00", "i2c1_grp",=
 "i2c1"),
> +	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC105E:00", "pwm0_grp",=
 "pwm0"),
> +	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC105E:00", "uart0_grp"=
, "uart0"),
> +	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC105E:00", "spi0_grp",=
 "spi0"),
> +};
> +
> +static const struct upboard_pinctrl_map upboard_pinctrl_map_upxarl =3D {
> +	.maps =3D &pinctrl_map_upxarl[0],
> +	.nmaps =3D ARRAY_SIZE(pinctrl_map_upxarl),
> +};

[ ... ]

> +	{
> +		/* UP Xtreme i14  */
> +		.matches =3D {
> +			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "AAEON"),
> +			DMI_EXACT_MATCH(DMI_BOARD_NAME, "UPX-MTL01"),
> +		},
> +		.driver_data =3D (void *)&upboard_pinctrl_map_upxarl,
> +	},

[Severity: Medium]
Does UPX-MTL01 expose ACPI device INTC1083:00 rather than INTC105E:00?

In drivers/pinctrl/intel/pinctrl-meteorlake.c, Meteor Lake-P uses ACPI
HID INTC1083, whereas INTC105E was added for Arrow Lake-H/U in commit
a366e46da10d ("pinctrl: meteorlake: Add Arrow Lake-H/U ACPI ID").

Because add_setting() resolves ctrl_dev_name by exact device name,
mapping UPX-MTL01 to upboard_pinctrl_map_upxarl will cause
upboard_pinctrl_probe() to return -EPROBE_DEFER indefinitely if the
board firmware uses INTC1083:00.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-upboard-pi=
nctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com?part=3D3
