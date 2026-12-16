Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440892;
	b=DkfHyM8tpKx+cJElNTUuxS+yv/g2UA69MxMbtazvm1tH8uB/YsEI2WHT2kRh9zopWzFZ
	 R7lsIqyRdcx+W78EvNgNJ5nLIvUqlX878CMBEKz6/yPOk42itk33sZWC7vSsERREjlSHv
	 9bTeToeteaQoQEGE18h8EoYxmwvBE6DC2C8PtVWPyaG1G8qM6e0drWCZ9JQhCsd+sQl/Q
	 +6WhHcfIZtcRcGrwtWU+owPU7erfzIG99bExZnTxuOq6zYhCT6FqIux0C8UqJqGrl8i3T
	 GrjJrf9WuIsClfyG4H0ypZ4qMVRBw3IAZPVxsukj2a+fCmafpJt1MztByfVQ/O/jQmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440892;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=spRckRdFmE2LzZ344hWNsygbUt4kYduZQda0vxVsRwI=;
	b=yQZbypAKokGF2/VSvA1b8wh4bCe/Sja7hy3o5t9MUimSlNRxI8jQonnVqQbq1J5oTcFh
	 u5PjvXYjP1YZifX7HTUMiQUEXaA1kjn4KBm+3AVvcsGnTvzP3Wz+ogcL6Y9RKpTLi0HEj
	 YHLepW0/F6cilJkXZJ8p6NPcqQPDgKi5lRm5tSx1xGqEoMkUXHbWxmY0PcDJHNnw/1L79
	 IJufT88WeHgXw4wFxBhlix+BYEEqG0DioNZogJv5IMhnNGTMg5hLMoUoIWTFBiUGt0PVA
	 FRmu5a/zsvoKfbt6wiWvGmhCa5c3U9JZQPHo/wen+Oyzn6tfw3GJXLFQJIo8ESTiQ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhTX8s6w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D6F606A32E;
	Wed, 16 Dec 2026 17:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhTX8s6w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C1301F01569;
	Wed, 16 Dec 2026 17:08:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440892;
	bh=spRckRdFmE2LzZ344hWNsygbUt4kYduZQda0vxVsRwI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NhTX8s6wTk6TjYJyBc3N7NVMGwa4755AtWptrJXukssVDbH3Eg3S4+NaYLOE/vRyK
	 kgfenKo+uC+aHPeajZqNUfP0YGEp5KvSNNEbgdAZRmVE/kWUOTxo30UossbWRRQWej
	 as2GNBLk5XX46OSfG46hpZ1m27eLOcI8U4HAF6aAJqh71rd6YX60J+yVF2GB4FzGjp
	 giHflsWi96pH/riLpDlVhe3ePp8SdXCpyL55OH4+aaFabHmn5pqpnxvlwTWaacdWlm
	 K+Q29Z9UG1/crQqGFDKO0nqmi+m0ON2KgUMuvRO24ouchL2ap+oMe/QRdV8QtzPmwc
	 qQDGkyxpPdQyg==
Message-ID: <sashiko-outbox-273565@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: gpio: dw-apb: Add Canaan K230
 compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ze Huang" <huang.ze@linux.dev>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-zehuang-k230-b4-gpio-v2-1-e12d4ad43fe9@linux.dev>
References: <20261217-zehuang-k230-b4-gpio-v2-0-e12d4ad43fe9@linux.dev>
 <20261217-zehuang-k230-b4-gpio-v2-1-e12d4ad43fe9@linux.dev>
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
Date: Wed, 16 Dec 2026 17:08:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: gpio: canaan,k230-gpio cannot describe both K230
  GPIO resets
--

commit ce4c808c91c2fdd5eb5d7f4567a9825f602765c6
Author: Ze Huang <huang.ze@linux.dev>

dt-bindings: gpio: dw-apb: Add Canaan K230 compatible

This patch adds the canaan,k230-gpio compatible string to the Synopsys
DesignWare APB GPIO binding with snps,dw-apb-gpio as a fallback.

> diff --git a/Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml=
 b/Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml
> index 55069533f6d91..a93d1b9ae1a62 100644
> --- a/Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml
> +++ b/Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml
> @@ -20,7 +20,12 @@ properties:
>      pattern: "^gpio@[0-9a-f]+$"
>
>    compatible:
> -    const: snps,dw-apb-gpio
> +    oneOf:
> +      - const: snps,dw-apb-gpio
> +      - items:
> +          - enum:
> +              - canaan,k230-gpio
> +          - const: snps,dw-apb-gpio
>
>    "#address-cells":
>      const: 1

[Severity: Medium]
Should this binding allow both Canaan K230 GPIO reset lines for
canaan,k230-gpio?

include/dt-bindings/reset/canaan,k230-rst.h and drivers/reset/reset-k230.c
define two independent GPIO resets, RST_GPIO_APB and RST_GPIO_DB, matching
the bus and db clock domains.

Because resets is capped at maxItems: 1 with additionalProperties: false, a
K230 DT node describing both resets fails dtbs_check.  Omitting RST_GPIO_DB
instead leaves the debounce domain unmanaged if firmware does not
pre-deassert it.

Separately, dwapb_get_reset() in drivers/gpio/gpio-dwapb.c calls
devm_reset_control_get_optional_shared(), so the fallback driver only
deasserts the first reset unless updated to use
devm_reset_control_array_get_optional_shared().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-zehuang-k2=
30-b4-gpio-v2-0-e12d4ad43fe9@linux.dev?part=3D1
