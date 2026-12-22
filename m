Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935715;
	b=CdK1LlV3H6SRreLSQEum0Wu7llevxHqymKagz903W/o1QwSga4MrUD4SJb5xdzyzbKkW
	 6/RX2hISZrv+Ed1GKvsdtKPiK4l3jI1Dv43ztbBh3zZVj0AOEwwpXF8EMKGdZqMy5kzav
	 t6SRQBx6FGDJB9zxjbZrli8kZ86kWyPqBJhhLuOcpgCOFUV2sxAs7O9vPt6zFLmgY8D5G
	 eneCRpGAWpqTS49CjHJhXRAY0HH9dg96m5xkWNpnZh3ZY+K37DnKZgjXVCJvD9DENOVHN
	 v3HryjxD75X1+bSyj234K9y3OrMmKBs5d6F7N+fyZ5jTRNhDp5NlleUuVrJhcAy+6jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935715;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9rNu6ZzH4zs3/fC2OW3IcfELJYbZWf5rzoEFVrK/Y8w=;
	b=DvLRR3znLydagn+yBjfpaHx6NWjw0sVkObBH32n6i9teoDd51EBFN5SnjM7TgKmV6SY6
	 /urtIYM1//F9xayQwU1NbfDvhm/5/KiQK8q2c1snvDBf03d+EqBhjrXwZPlAWh3AdxK/z
	 IiHXlMDpr0NOPpeLzD+VvweTAUt3Tyyk4JX/ZakPiFmyRCPEJMH+rgOMjHXnYKimcNfVb
	 CPEGwm9k18VWZgys06/+VXQHuAEJWP6BCN1LzuvnN3om7f91XbhRdquhKX7EU8c5QELPl
	 rcfsHu8O2GKl297Uefhh2kum2Q0R4a7NURn3dnqIS59b5QuYqRzNZUEpXOceH4ecryg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VqQf2QDa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B5E6606A33D;
	Tue, 22 Dec 2026 10:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VqQf2QDa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01AE11F000D9;
	Tue, 22 Dec 2026 10:35:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797935715;
	bh=9rNu6ZzH4zs3/fC2OW3IcfELJYbZWf5rzoEFVrK/Y8w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VqQf2QDafLW9RLvjPi47IPRn1hpB004U/7iy1+DGAimPo3Z/Xi9k973T6iZvtEXZq
	 wEsEYUN6bX0ykhtd7sHz+joTrU+GEHGBuj17eMjmHW89n113U03nm2DV5A6/r8iOTF
	 1BWSEFnEP830l4ImzfTfmG2jwK1llxgW3MLfDGQIQZpNqvYbU5QsgN5DbvXkULa0qW
	 LrI8if4lpaTvw5Hd2RMixPPOJ1ONrQtoOqVMI5BKqfYnxdurJQNiTSKb9mouIt0nVJ
	 +pv4OznXwN4D6+4Sba+zeT2L0i/rghe5YcaV5r/+YkhbEnf9i6T2Lz+6a56AznMv0s
	 KbAWTG0tOLH5A==
Message-ID: <sashiko-outbox-284148@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: gpio: Add support for ATCGPIO100
 GPIO controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "CL Wang" <cl634@andestech.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222103020.557215-2-cl634@andestech.com>
References: <20261222103020.557215-1-cl634@andestech.com>
 <20261222103020.557215-2-cl634@andestech.com>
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
Date: Tue, 22 Dec 2026 10:35:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: gpio: interrupts listed before clocks in property
  ordering
--

commit 1fa9011b2f5fb89a872e1f7c7537f803c5923402
Author: CL Wang <cl634@andestech.com>

dt-bindings: gpio: Add support for ATCGPIO100 GPIO controller

This commit adds a devicetree binding schema for the Andes ATCGPIO100
GPIO controller found on AE350 platforms.

> diff --git a/Documentation/devicetree/bindings/gpio/andestech,ae350-gpio.=
yaml b/Documentation/devicetree/bindings/gpio/andestech,ae350-gpio.yaml
> new file mode 100644
> index 0000000000000..f604c7765d1eb
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/gpio/andestech,ae350-gpio.yaml
> @@ -0,0 +1,80 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: andestech,ae350-gpio
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1

[ ... ]

> +  clocks:
> +    items:
> +      - description: APB bus clock
> +      - description: External clock for debounce
> +
> +  clock-names:
> +    items:
> +      - const: pclk
> +      - const: extclk

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - interrupt-controller
> +  - "#interrupt-cells"
> +  - gpio-controller
> +  - "#gpio-cells"
> +  - clocks
> +  - clock-names

[ ... ]

> +    gpio@f0700000 {
> +        compatible =3D "andestech,ae350-gpio";
> +        reg =3D <0xf0700000 0x100>;
> +        interrupts =3D <7 IRQ_TYPE_LEVEL_HIGH>;
> +        interrupt-parent =3D <&plic>;
> +        interrupt-controller;
> +        #interrupt-cells =3D <2>;
> +        gpio-controller;
> +        #gpio-cells =3D <2>;
> +        clocks =3D <&pclk>, <&extclk>;
> +        clock-names =3D "pclk", "extclk";
> +    };

[Severity: Low]
Should clocks and clock-names be ordered after reg and before interrupts
in properties, required, and the example node?  Devicetree bindings
follow the canonical property order of compatible, reg, clocks,
clock-names, interrupts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222103020.5572=
15-1-cl634@andestech.com?part=3D1
