Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010438;
	b=ISeYcq0wz3BMzvSxtID+fVrHu5bPauVWFcJTGcI0zmohL6acxPznsnd3eyibTJpylPYd
	 kkQ/+YSBXcfdcNy9AaGsROX/ZAID9LjIBKFxvpHF9NdMtSstxsTqbLTICyT7oDrCHg70S
	 OjNEVKBTmkHpg5Kvdk3ANXdUP80jlw3ngRE6VqV0p20ExP/qKPIHOl2EXgQhmLVyauNxF
	 GPiiXSNLfiGC6JcTfKpDXfICWWBRuBhgxx8JLfK5VLH2eny0yiFkiQu+/NSwsKDW5c9Js
	 XmTGQGmSSX+JKsiz8fWUdxVwjwuVSZxrJNbIhZ+gfk0X5UX9NTQBXgaQS4SODnWV9hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010438;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YzVy39bnpw8KOJZK7RYhuzikLYccYux2nPByoJm3Wko=;
	b=qr6bXTDNssOEaCRPNTOojxRLG6gB0tJAT8Px5dPSsabVVWbun0ff0QqOSBtSgbfmgLH8
	 Lj0jj4CeWETH1ywMN7iYl/4y47O+2d7w6xnk+mADCkmYWR0r67BbwHwGu23D5IkYDy14s
	 ZqTBPZqhovBK9udP9xhD7qqlddtnWTNSSvlLvbjO6NKbZCthSLFSQSDwI3tRG/3xZSWBm
	 /VqnBLAXcXtYhUBoy5idDvKDOhbO5gba57kx7oFe1phbCPi06IsUpt6XHDVNEjLP38R+s
	 +gq6RHB7rE13LNdF/AdrAuQTGlpnOF3shOio+3Kr5iYKlKNNoNsIfCKP+bR0LOxFXOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oaxfDRnm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F81606A31A;
	Fri, 11 Dec 2026 17:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oaxfDRnm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39DD81F01562;
	Fri, 11 Dec 2026 17:33:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010438;
	bh=YzVy39bnpw8KOJZK7RYhuzikLYccYux2nPByoJm3Wko=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oaxfDRnm7T2CnniCgfC1nn1k3pIv2dZLvBuruYMjLnbWSXE9u0P894rXGbM1wCaKk
	 IqrOYPkLrEKBD6Cvijz0LT7Q/pOGtyG0DNOnXEFcbAX1U3gb9p2vW/iutKkHcRHKIe
	 wojCrFXLyzqixwW8N3iKFjB8fzCjFli7WZh2Fg8FSCijaz/q8VtKy1kaxKQAs/Oa8+
	 lHlm+h6uKqpYC/X/rQy35/Y33XG8H3S3o1RosMmO+UvDz+HjMhbslf8+1eLQQnZnXn
	 8kzEHRLXxlVZ6eX+/3xsSF2a9aiYRqLt9XsucZFBVnf9SzVwkCpjLfmbaZ6Qemo71C
	 iqkG+xNyweRxw==
Message-ID: <sashiko-outbox-264144@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: pinctrl: Add SigmaStar SSD20xD pin
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211171601.2032235-2-angelo.compagnucci@gmail.com>
References: <20261211171601.2032235-1-angelo.compagnucci@gmail.com>
 <20261211171601.2032235-2-angelo.compagnucci@gmail.com>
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
Date: Fri, 11 Dec 2026 17:33:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: pinctrl: sstar,ssd20xd-pinctrl omits mode-0/gpio
  selection
- [Low] dt-bindings: pinctrl: wildcard compatible sstar,ssd20xd-pinctrl
--

commit ef63b0401bb509fbae57ec56ee6941f7514792ed
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

dt-bindings: pinctrl: Add SigmaStar SSD20xD pin controller

This commit adds a Devicetree binding schema for the CHIPTOP pin
controller in the SigmaStar SSD201 and SSD202D SoCs.

> diff --git a/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinc=
trl.yaml b/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.=
yaml
> new file mode 100644
> index 0000000000000..a59ba5bebb3f1
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
> @@ -0,0 +1,88 @@

[ ... ]

> +description: |
> +  The CHIPTOP block of the SigmaStar SSD201 and SSD202D SoCs routes each
> +  peripheral to one of a few sets of pads. Every peripheral has a mode
> +  field: 0 leaves its pads to the GPIO controller, any other value selec=
ts
> +  one set of pads.
> +
> +  A function is a peripheral. A group is one mode of that peripheral and
> +  is named <function>_mode<n>, where n is the value of its mode field.
> +
> +properties:
> +  compatible:
> +    const: sstar,ssd20xd-pinctrl

[Severity: Low]
Should this use a concrete SoC compatible instead of the wildcard
sstar,ssd20xd-pinctrl?

Documentation/devicetree/bindings/writing-bindings.rst advises against
wildcards or device-family names in compatible strings and prefers
SoC-specific compatibles.

Because this binding enumerates package-bonded mux modes, a wildcard
becomes permanent ABI and is ambiguous if another variant ships with
different bonded pads.  Using a concrete compatible such as
sstar,ssd201-pinctrl or sstar,ssd202d-pinctrl avoids that ambiguity.

[ ... ]

> +patternProperties:
> +  '-pins$':
> +    type: object
> +    $ref: pinmux-node.yaml#
> +    additionalProperties: false
> +
> +    properties:
> +      function:
> +        enum: [ fuart, uart0, uart1, uart2, pwm0, pwm1, pwm2, pwm3, sdio=
, i2c0,
> +                i2c1, pm_spicz2, spi0, bt1120, ttl, tx_mipi, eth0, eth1,=
 ej,
> +                dmic, i2s ]
> +
> +      groups:
> +        maxItems: 1
> +        items:
> +          enum: [ fuart_mode1, fuart_mode2, fuart_mode3, fuart_mode4,

[ ... ]

> +    required:
> +      - function
> +      - groups

[Severity: Medium]
Can a board DT select mode 0 or GPIO mode for a peripheral under this
binding?

The description notes that mode 0 leaves a peripheral's pads to the GPIO
controller, yet every -pins node requires both function and groups,
function has no gpio entry, and groups only lists non-zero modes.

In commit "pinctrl: Add MStar/SigmaStar pin controller driver",
msc313_pmx_ops also omits gpio_request_enable and free, so gpio-ranges
does not clear CHIPTOP mode fields to 0 either.

As a result, board DTs cannot define a gpio or recovery state for I2C
bus recovery in i2c_gpio_init_pinctrl_recovery(), nor unmux a
bootloader-enabled peripheral back to GPIO.  Adding a gpio function or
mode-0 groups would let board DTs represent those states.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211171601.2032=
235-1-angelo.compagnucci@gmail.com?part=3D1
