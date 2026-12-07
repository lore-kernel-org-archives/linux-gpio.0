Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670080;
	b=YPMu1+QqWsTIdVD7yilrUWSzR/vO/o0Q5svqymajSK7PaNF+u3hfPECvdCg28uxH1P5T
	 GANHAZMEhVjjb079TMM4ie1+UJGj7eBPQg9fcSnmeG1iiKBHw9OQ9W0HnVKwRTukvxNKU
	 wTPQ4Mwl0+Mi+QsNyYyMuLZzKjY/2NrEleGJIMqEi5MRaClzfZeWxXQiN8OzaATVAJMz7
	 jh8Aof7QTfigBbk/38rOpFVzx+1e9LaTtmacvgIb6wxbt8hH2VKL1WwV1UTI38HdFWLL+
	 f4qLjk2uNK2sVJD+kPkGyu+m3yeFhtEgt4D/WhfhdSYMspIp8Gq5LH6syjID20fSvHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670080;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Fb3ZT5speJ3gH2RkV02c3GTlbUdM4oTgpbWYdqd975Q=;
	b=rLYVIwWyKeaSz/LotLxPTfahiF8SzXK8uvRnkm2I1lCCz1bgbH0qniun1TQ1qnLqtwm/
	 fkdG6dv//jWlVRxkk1bg+h0giSiZOxTCIKE0uHcfkhqXX5SBI0BDMX499i+n7BYuytOC9
	 t56O94iYdPoWGOtWgYtlOAuu+tLJNgbTGnfsmNFZgibbduKtE4l2568ZO5SAQQ2ZqZf8c
	 k48APwXR/tF5d9z3/P2Cinv2C+vcrhSKEjPhRrSU1+t6CUMOtHy2OeiWs82zmXXxefhqr
	 Fm+WyDVk/XC3eo3Q6JkgHgkHeU/IKasU8fvZCXto9UqxgdsguhRjtgilR6Sf6GdFvoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byfO1ZY8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D92D606A338;
	Mon,  7 Dec 2026 19:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byfO1ZY8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 049111F00A04;
	Mon,  7 Dec 2026 19:01:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670080;
	bh=Fb3ZT5speJ3gH2RkV02c3GTlbUdM4oTgpbWYdqd975Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=byfO1ZY8v4rdw5tbmwAuIcbNlPhJhuChz4IL+Uu8JEzIqreIOIrMviz4f1WiX8TDV
	 +V9ouo0QrteTwgbBIL5U7hWf7OIk5R9b0CElOQdbY+lglKWsdgT3Y0rcSfIdA2aQQ6
	 ccfrHe6uFOdcBuHx78zeWEcqMkHJpZRZGoHcF+4fWDRmcRN6zdBRHn2yIwzo2U+PC0
	 SOv5ZQ3iapk9+GzMaMHMZHywV3jEDUXnfu3xCn53cclTeqrhmCIlLOpYd1NPNNvwlM
	 VkhiDM7pVoBkHaYFJpbUnKxXyOK/QYfUqdv6wh6X7TVIGzSQjGwQzvv+J8OtvhBgvW
	 rg6jlvongUK8g==
Date: Mon, 7 Dec 2026 13:01:18 -0600
From: Rob Herring <robh@kernel.org>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/5] dt-bindings: gpio: Split fcs,fxl6408 from
 trivial-gpio and add diodes,pi4ioe5v6408
Message-ID: <20261207190118.GA2455568-robh@kernel.org>
References: <20261126180315.98034-1-gianfranco.mariotti94@gmail.com>
 <20261126180315.98034-3-gianfranco.mariotti94@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126180315.98034-3-gianfranco.mariotti94@gmail.com>

On Thu, Nov 26, 2026 at 07:03:12PM +0100, Gianfranco Mariotti wrote:
> The Fairchild FXL6408 and its pin- and register-compatible second source
> Diodes Incorporated PI4IOE5V6408 provide an active-low hardware reset
> input, dual power rails (I2C bus and GPIO port bank), and an open-drain
> interrupt output.
> 
> Move fcs,fxl6408 out of trivial-gpio.yaml back into a dedicated schema
> to document reset-gpios, power supplies, and interrupt controller
> properties, and add the diodes,pi4ioe5v6408 compatible with fallback to
> fcs,fxl6408.
> 
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
> ---
>  .../devicetree/bindings/gpio/fcs,fxl6408.yaml | 97 +++++++++++++++++++
>  .../bindings/gpio/trivial-gpio.yaml           |  1 -
>  2 files changed, 97 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/devicetree/bindings/gpio/fcs,fxl6408.yaml
> 
> diff --git a/Documentation/devicetree/bindings/gpio/fcs,fxl6408.yaml b/Documentation/devicetree/bindings/gpio/fcs,fxl6408.yaml
> new file mode 100644
> index 0000000000000..5977aa026ec14
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/gpio/fcs,fxl6408.yaml
> @@ -0,0 +1,97 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/gpio/fcs,fxl6408.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Fairchild FXL6408 I2C GPIO Expander
> +
> +maintainers:
> +  - Emanuele Ghidoli <emanuele.ghidoli@toradex.com>
> +
> +properties:
> +  compatible:
> +    oneOf:
> +      - items:
> +          - const: diodes,pi4ioe5v6408
> +          - const: fcs,fxl6408
> +      - const: fcs,fxl6408
> +
> +  reg:
> +    maxItems: 1
> +
> +  "#gpio-cells":
> +    const: 2
> +
> +  gpio-controller: true
> +
> +  gpio-line-names:
> +    minItems: 1
> +    maxItems: 8
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  interrupt-controller: true
> +
> +  "#interrupt-cells":
> +    const: 2
> +
> +  reset-gpios:
> +    maxItems: 1
> +    description: Active-low GPIO connected to the RESET pin.
> +
> +  vcc-supply:
> +    description: I2C-bus interface power supply (VCC / VDD(I2C_bus)).
> +
> +  vddio-supply:
> +    description: GPIO port power supply (VDDIO / VDD(P)).
> +
> +  wakeup-source: true
> +
> +dependencies:
> +  interrupt-controller: [ interrupts ]
> +  "#interrupt-cells": [ interrupt-controller ]

The core schema enforces this. Drop.

> +  wakeup-source: [ interrupts ]
> +
> +patternProperties:
> +  "^(hog-[0-9]+|.+-hog(-[0-9]+)?)$":

Please pick 1 of the 2 naming conventions. The 1st one would be my 
preference.

> +    type: object
> +    required:
> +      - gpio-hog
> +
> +required:
> +  - compatible
> +  - reg
> +  - gpio-controller
> +  - "#gpio-cells"
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/gpio/gpio.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    i2c {
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        gpio@43 {
> +            compatible = "diodes,pi4ioe5v6408", "fcs,fxl6408";
> +            reg = <0x43>;
> +            gpio-controller;
> +            #gpio-cells = <2>;
> +            interrupt-parent = <&gpio1>;
> +            interrupts = <5 IRQ_TYPE_LEVEL_LOW>;
> +            interrupt-controller;
> +            #interrupt-cells = <2>;
> +            reset-gpios = <&gpio1 6 GPIO_ACTIVE_LOW>;
> +            vcc-supply = <&reg_1v8>;
> +            vddio-supply = <&reg_3v3>;
> +            gpio-line-names = "Wi-Fi_W_DISABLE", "Wi-Fi_WKUP_WLAN",
> +                              "PWR_EN_+V3.3_WiFi_N", "PCIe_REF_CLK_EN",
> +                              "USB_RESET_N", "USB_BYPASS_N", "Wi-Fi_PDn",
> +                              "Wi-Fi_WKUP_BT";
> +        };
> +    };
> diff --git a/Documentation/devicetree/bindings/gpio/trivial-gpio.yaml b/Documentation/devicetree/bindings/gpio/trivial-gpio.yaml
> index fe9b14a72d698..aca42dd1ad20a 100644
> --- a/Documentation/devicetree/bindings/gpio/trivial-gpio.yaml
> +++ b/Documentation/devicetree/bindings/gpio/trivial-gpio.yaml
> @@ -21,7 +21,6 @@ properties:
>            - cirrus,ep7209-gpio
>            - cznic,moxtet-gpio
>            - dlg,slg7xl45106
> -          - fcs,fxl6408
>            - fsl,ls1046aqds-fpga-gpio-stat-pres2
>            - fsl,lx2160ardb-fpga-gpio-sfp
>            - gateworks,pld-gpio
> -- 
> 2.25.1
> 
