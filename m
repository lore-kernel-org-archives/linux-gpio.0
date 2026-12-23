Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022930;
	b=lu4OO4Ml+Lj2l2lfKwaGTsZ9NIZ0nwRIZAKKWVR4s3hq4w2AsjscFeU2THy8PjQTA2nF
	 68EffBhAwPG9Qe5rFkA6P+jX+VEtfQxWvVPMQQ4+ZI+gTMGCAnVoPT9ZelEFFT2g3+EsB
	 0hWNwTJHnGOIwUKSYTKNOWPp9FAAgIgzG61Nc3JChhGZl9LQwsPnPlYcP8ovB3KasNHrO
	 T7Ilb3PXqgRGH9ckyh3rZJZYZLgV8VJbMs8qm7trEzcsqhrQdouBjIMOEbxaJVemHYcXm
	 k8KSoCzTo8PZbOjRK9Xvm5LapFGCHw5V3jxYYGlUUy/Uw1R/ib/L4NZ8lyuRC4VoC9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022930;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EK/6xqCkTyzd0XjKBAXymEKW9xeS8xi677dXWO3xbl8=;
	b=MLDWZEAec3OuNadbz04vJVtFCPwGe7IE1vKMOZQPy3pyYxXi92VdOwQp/WFZ8Z/hB4nY
	 HOsq/ay3VtG7jmRiceYSGYhfCt6W4IC6msmPk2QpDUYhzhy67LpzL5fDY62OL0swVfmbe
	 D08SmjdlnDSn4Ig/VKvQBdCD18S+Dj8mH/brsroGKdIGMIMV3fw0tZERB4ucwCiBE3ZMx
	 bmZ3pN9AGC4IqaZC/lDg6iPO4JFwSojRREao0zDCqDmDOkY8p5iZM+o4K5pyW/QMPahPx
	 1t2pHxPW2FK9VmCDkSDXpOoy4fvUY4IGvtkP4PkMQhG4KyaLePh8IQwsvarhdGUnChQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cjGIzdBi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9FE606A31A;
	Wed, 23 Dec 2026 10:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cjGIzdBi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D69F81F000D9;
	Wed, 23 Dec 2026 10:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022930;
	bh=EK/6xqCkTyzd0XjKBAXymEKW9xeS8xi677dXWO3xbl8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cjGIzdBiFybAQazvOm00QVs6dSnVimeug36zGKlKpcVC0umV2vxvxBNDmcpGiTjwz
	 wary1QTMsTXi6J6wFxQjUmVoJOkKz2j06+lQMu4v3K7y3+9AXsz6WfVYPWbhNiRSwl
	 qim76IkYvXsXiJkm9Bf4ERlujWKcsiVusCfYgnycAWlslW2LTEEy5zq4TABGVnNdpu
	 9A/xhtYfOMJ/Y1PL4RkNdxj7gbTiUXUF1jmvYhxHPq+pAtqpJ+vdZLvwsTrKk/Q3q2
	 bT+7KxKQ6capzu2w6RxZQHRzcVvpyGdyxzDtRT+XTNsv5Fc/Zn1knonIDtptD/DjzS
	 D6DaeTSqADwrQ==
Message-ID: <sashiko-outbox-285932@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 3/3] arm64: dts: imx8x-colibri: configure LCDIF pad
 compensation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Francesco Dolcini" <francesco@dolcini.it>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261223104142.130916-4-francesco@dolcini.it>
References: <20261223104142.130916-1-francesco@dolcini.it>
 <20261223104142.130916-4-francesco@dolcini.it>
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
Date: Wed, 23 Dec 2026 10:48:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: missing Fixes trailer for pinctrl_lcdif GPIORHB pad
  fix
--

commit 9de0d71b5e4f9792b8cdcdf91c474abc9089632a
Author: Francesco Dolcini <francesco.dolcini@toradex.com>

> arm64: dts: imx8x-colibri: configure LCDIF pad compensation
>
> Configure the GPIORHB compensation control pad for 3.3V operation
> together with the parallel RGB LCD pins.
>
> On Colibri iMX8X the ESAI0 and SPDIF0 pads used for the LCD data lines
> are tri-voltage I/O supplied with 3.3V (VDD_ESAI_SPDIF_1P8_2P5_3P3). For
> 3.3V operation the i.MX 8QuadXPlus datasheet (IMX8QXPIEC Rev. 1,
> Table 30, note 1) requires PSW_OVR =3D 0 and COMP =3D 0b000 in the
> associated compensation control register, GPIORHB, which resets to
> 0x14b0, with PSW_OVR =3D 1 selecting 2.5V operation.
>
> GPIORHB is set correctly today only because U-Boot configures it before
> Linux starts. The setting takes effect when the LCD pinctrl group is
> used.
>
> Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>

[Severity: Low]
This fixes the missing 3.3V GPIORHB pad compensation configuration for
pinctrl_lcdif.  Should this include:

  Fixes: ba5a5615d54f ("arm64: dts: freescale: add initial support for coli=
bri imx8x")

Backporting this fix also depends on commit "dt-bindings: pinctrl:
imx8qxp: add ENET and GPIORHB COMP_CTL pad macros" earlier in this
series.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223104142.1309=
16-1-francesco@dolcini.it?part=3D3
