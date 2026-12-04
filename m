Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394703;
	b=d71Gb9DOIdFtbhyxWWrqZearZ4VdSFF9RuBtWQt4zcnFnVxDkiaE0JDKHZeKVatO9oDP
	 x3St4zfBGXRR19x6yXoW4G9WuOwXDHRN5PVIYyPhbMFkvrxWh3ZR8KBh3kEEyb6RxS7lr
	 pnKCMKP5hE+YwGR2NuCPDvP1IeArOQ/Do6XxxFkt1/LT1VvD6BqQZZCVkxEkifkyl9GUl
	 wgyi2X3cXq71UoWEX3s5aMwCzc9uHoYeAz0M9I2sUmGPw9EiiMi64pAjMR6IMIySQSolM
	 701I4vP9u1GU3/XT5qPprkB1lD+r4RGA5Ny6nMR5SOO9Haz40jD2n8hzo1slcVFrkdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394703;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=S7zYGwVqlTErSqJ1o4pGo743gKF0EU0lQvxaMOXILew=;
	b=eTLl3vmqJs8CR9wTSZmKXgwYBQKdQdJbeHJ61WZjETMPge0JQhKwJOpoCcacBwWUWxIv
	 WNCnesr3K7zwXVheLLx/Ec/UI/Ky7IzPTlWi2joLCUfDhr+5KVO0Umo2P5a19lPPAcXBR
	 B/kZB6O7fNwsIhcspH1s4F6GaTOBKuOWeA11nEHArxb+Nm8GQxaQtUOiAIRFJNz+3eT6h
	 0w94f+qrSJWc27cVCk4/gtYuOiiehlxLyyIQlf6ICh0NxPbzg/6f4MSVHb4VwganVWKND
	 Bx2G9BNdkOmchzg0RzqnxIKjG8b4ipjsVsfohqNaZMzHxks0WYbd0PwMh/X8xmL+19w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrWMTn6k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABC8606A322
	for <linux-gpio@vger.kernel.org>; Fri,  4 Dec 2026 14:31:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrWMTn6k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D24CA1F00934;
	Fri,  4 Dec 2026 14:31:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394702;
	bh=S7zYGwVqlTErSqJ1o4pGo743gKF0EU0lQvxaMOXILew=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nrWMTn6kQBA0wFCK0yz3KZwV9ylTJ4+5Fv+1AB2IkSXYNDiWqUhDn0JZsO3QS3Fid
	 4J0RGP8NOZm2ORv3KqvTrwyEnRVVHlEMS56QluSIY4NS/SeAolRz1q3+2zMScqTh/0
	 VxZ4Hp+rvIRhUOV8l/Y+kC1TyvZMDMyA35GC/44IlARd3Ns2BoLvTpLGJ0MwIkHZps
	 CBWo5nZtF9n1UkpLqz3gvQmRZT4W3HX7asFc9QNcwfWq3ywdoxcE8uJ5cXWWV/AoLI
	 W7N263NdZsuXcFAM4AJqZ6SwvuDeDcuF9H688ZKmM6gPUETY698L6C9xhc5hKK2eva
	 zvrApmYFGo8EQ==
Message-ID: <sashiko-outbox-249978@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: pinctrl: qcom: Add SM7250 TLMM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Petr Vorel" <petr.vorel@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261204141059.90918-2-petr.vorel@gmail.com>
References: <20261204141059.90918-1-petr.vorel@gmail.com>
 <20261204141059.90918-2-petr.vorel@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 14:31:42 +0000
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: pinctrl: qcom: sm7250 example gpio-ranges omits
  ufs_reset
--

commit e4ff98c33404d040d7de985573e451807463d54e
Author: Petr Vorel <petr.vorel@gmail.com>

dt-bindings: pinctrl: qcom: Add SM7250 TLMM

This patch adds the Device Tree binding schema for the Qualcomm SM7250
TLMM pin controller.

> diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,sm7250-tlmm.y=
aml b/Documentation/devicetree/bindings/pinctrl/qcom,sm7250-tlmm.yaml
> new file mode 100644
> index 0000000000000..2d7c3a8e11103
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/pinctrl/qcom,sm7250-tlmm.yaml

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +    tlmm: pinctrl@f100000 {
> +        compatible =3D "qcom,sm7250-tlmm";
> +        reg =3D <0x0f100000 0x300000>,
> +              <0x0f500000 0x300000>,
> +              <0x0f900000 0x300000>;
> +        reg-names =3D "south", "west", "east";
> +        interrupts =3D <GIC_SPI 208 IRQ_TYPE_LEVEL_HIGH>;
> +        gpio-ranges =3D <&tlmm 0 0 146>;

[Severity: Low]
Should gpio-ranges cover 147 pins here instead of 146 to include
ufs_reset?

The pins schema defines 146 regular GPIOs (gpio0 through gpio145) plus
ufs_reset, and sibling Qualcomm TLMM bindings such as
qcom,sm8250-pinctrl.yaml count ufs_reset in gpio-ranges.

Because msm_gpio_init() in drivers/pinctrl/qcom/pinctrl-msm.c uses the
DT gpio-ranges length when present, copying 146 into a DTS omits
ufs_reset from the pinctrl-to-GPIO mapping and causes UFS reset GPIO
requests to fail.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204141059.9091=
8-1-petr.vorel@gmail.com?part=3D1
