Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773285;
	b=b0lpgCDoj8bSjeUlcNdHb2qaUTXO9Ql3CFe7LM21t7HTOzKHGA+FxQKwnNZ8tbveumN1
	 ezKeasAef5BbmsvWlBXpOsaoTUJpFzLCnOgD/KpcFh55e2bd67L42B8Jsc5TONhvlRXHd
	 6mwSJmD3T2r4YvaS8FQrv4mpoQolv0r+hW2xf3uSXpnDsXUDCDimvZUMRtijkgYVmrAtE
	 tOulnSO4HNlcc9vP48iikKwKcZ8hIQciEdLpDHg+atI8TYyMoWcHt07MbchhWoM7PDg1O
	 KNF/vPjnpgsbp/9o5UMCkJ73U1qZlYvBf2IRjNeWVa0a7P9Eb6eKwPSuvX2NPhYyB3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773285;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WJNojvSi+6m0RbhzxiiG6xy6D9NrvcVKNN4vF+TmOfU=;
	b=WsrknrrQDiguy4RuLldWKQRHY8TWdp/rB/6WAR2L/1WyQ2MoivpXA4/TpDtLqUcwg5Y4
	 Q/5fv3E6SeaHbgiTqHI4PCCj4voTwKuydGJ4mNI6BKmpw9m+wg2JKHmKfR7vb7VZVkBJs
	 pAWyUrY8CnVn2I/f7Z8sqgBJ+jNQvmfJcQktnAn/Y66Edrzgov5ohhhGV/Ud2TqCNygWT
	 VvpWO6lpDykiRqUBfdPiBYNLWxZCzD66MOMILWRlR2LJydUU0GxkRxAfKlGK6O9o7I0cD
	 MMMR4FIb+1dP5Le5s0it6lwSKgs/yN3HZJJcy+Zj+GQenH024eCRc9JO1FtQvi1EoZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aGEnZX6o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B0C606A31A;
	Sun, 20 Dec 2026 13:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aGEnZX6o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAE361F000D9;
	Sun, 20 Dec 2026 13:28:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797773285;
	bh=WJNojvSi+6m0RbhzxiiG6xy6D9NrvcVKNN4vF+TmOfU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aGEnZX6oh7nDkRNAyrQ8divVWo2R4mevHkGQ50VeV4mCrmD4kx3TJx+N3YbjUrhis
	 7WNstusj+vZEfBEfYpzLH8CKjHsf4wTLa0knECrfvGQ0IE5b6Agd/cjCDQ79eTmnA8
	 wKXwJ1VGxtart4F8Vc27X3AlCbn7fcvvnTorMwh7SlJ3Fg42ow8oPt/TZ3qf1CO2Da
	 LrK0R1kOMeMmhMfbPPTrQ6VSYGknLhfTxDNoEd3utElSsgD8rBh1oJEJB5Z4lg5u5y
	 HUYwps6IRUZ+IeoQBHrA7jbIjuJY5jWnr8RrXlc21laBIIu7sXyY4NfX1jA08G3zdG
	 VX3e7o728MTDA==
Message-ID: <sashiko-outbox-280370@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] pinctrl: meson: Add Amlogic SC2 pin controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mayank Raut" <msingh2127@gmail.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261220-sc2-pinctrl-v1-2-f736299d0cbe@gmail.com>
References: <20261220-sc2-pinctrl-v1-0-f736299d0cbe@gmail.com>
 <20261220-sc2-pinctrl-v1-2-f736299d0cbe@gmail.com>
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
Date: Sun, 20 Dec 2026 13:28:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pinctrl: meson: wrong bank A drive-strength bit offset in SC2
- [Medium] pinctrl: meson: SPDX and MODULE_LICENSE mismatch in SC2
  driver
--

commit f9a3cc888e91185396cc6c49a93ca6c6beb25dcb
Author: Mayank Raut <msingh2127@gmail.com>

pinctrl: meson: Add Amlogic SC2 pin controller

This commit adds the peripherals pin controller driver for the Amlogic
SC2 (S905X4) SoC using the AXG-style pinmux framework.

Link: https://nest-open-source.googlesource.com/manifest_repos/kernel/+/382=
6944a9160b6e9b8cc883d9696bc516f4cf019/drivers/pinctrl/meson/pinctrl-meson-s=
c2.c

> diff --git a/drivers/pinctrl/meson/pinctrl-meson-sc2.c b/drivers/pinctrl/=
meson/pinctrl-meson-sc2.c
> new file mode 100644
> index 0000000000000..0270cc96f729a
> --- /dev/null
> +++ b/drivers/pinctrl/meson/pinctrl-meson-sc2.c
> @@ -0,0 +1,1364 @@
> +// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
> +/*
> + * Pin controller and GPIO driver for Amlogic SC2 SoC.
> + *
> + * Pin, group, function and bank data derived from the Amlogic vendor ke=
rnel
> + * (Linux 5.4, GPL-2.0).
> + *
> + * Copyright (c) 2019 Amlogic, Inc. All rights reserved.
> + */

[Severity: Medium]
Do the SPDX-License-Identifier and MODULE_LICENSE("Dual BSD/GPL") match
the stated GPL-2.0 provenance?

The header comment and commit message state that the tables come from
Amlogic's Linux 5.4 GPL-2.0 vendor kernel, which cannot be relicensed to
GPL-2.0+, MIT, or BSD without a grant from the copyright holder.

MODULE_LICENSE("Dual BSD/GPL") at the end of the file also contradicts the
MIT option in the SPDX header per Documentation/process/license-rules.rst.

Should these be changed to GPL-2.0-only and MODULE_LICENSE("GPL"), or
aligned consistently if the upstream Amlogic source is dual-licensed?

[ ... ]

> +static const struct meson_bank meson_sc2_periphs_banks[] =3D {

[ ... ]

> +	BANK_DS("A", GPIOA_14,   GPIOA_15,   0, 1,
> +		0x73, 14,  0x74,  14, 0x72, 14, 0x71, 14, 0x70, 14, 0x77, 28),

[Severity: Medium]
Should the drive-strength bit offset for bank A be 14 instead of 28?

meson_calc_reg_and_bit() multiplies desc->bit by the 2-bit drive-strength
stride and carries the overflow into the register offset:

drivers/pinctrl/meson/pinctrl-meson.c:meson_calc_reg_and_bit() {
	...
	*bit =3D (desc->bit + pin - bank->first) * meson_bit_strides[reg_type];
	*reg =3D (desc->reg + (*bit / 32)) * 4;
	*bit &=3D 0x1f;
}

With 28, configuring drive strength on GPIOA_14 or GPIOA_15 computes bit
offsets 56 and 58, so meson_pinconf_set_drive_strength() writes bits
24..27 of register 0x78 instead of bits 28..31 of register 0x77.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-sc2-pinctr=
l-v1-0-f736299d0cbe@gmail.com?part=3D2
