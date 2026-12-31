Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733300;
	b=OWuXpN9bwknSuzAq8E8UltdfWnc4c9FOsFRJYQ+fRNJ2GKnplPm/tYgMB/VWm6wFsP14
	 l/M7HyxR1ShyEnsAjn3YumRpsXiaKbbGJnCFmB/ZCVATeGvwzCSNd66NmqhKnvHUTe+4r
	 fBQbnrII2mIYlNDYY9lpXmMBN7WfaycaFgcXGFm+FWlP9VF3kzZ+fph9KmiHDkPtFGhDa
	 acBr+K4AO4KqdWQ69caUQRMsK8Umh8Ieck6ACNgwMC3Nei259JdNOGRV3FUAhhclsSDe2
	 qPq0+D0olxuMz0LIEkr7dv/I/oc2qYMry6Y96mFaHS3DwOTCpJ9ulTkjq80v34qfc7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733300;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GzLM24YAv88zvW9+9IM8fathb2wb5lVIlJaQ0u0XGGE=;
	b=k4J0VOtwG5uG+0Nd1BATHWnrlxFFRG5HdMKV8QMYd7ovzBmDCfLb2PTwyCcP4/ev4wcN
	 GbiJO7GP/tQOeJvIkARU2AMCh0jBur6CilQBp35IPCmu9kYxHNeKANXaPsF4vGw5NDk3U
	 2tq26hcsel435ClUzAxUCLbKrHWAG4uqey9jV785eqwEhgJROnZBI3Dm7kreqSZ2Ny9ps
	 Gqwu7D0B5uoY0njhhD/LPtOQswEOCnInh3Vvn5Dy5MEhKCU9goBLE0yR9SPnLcDgKxvg0
	 eggQgkk045wOanL2m7CVSAzK/XdLr36m/BsN51cYuUk0QtumE55kUh9Sj18iTlBzRxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GpJokjH4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04932606A31F;
	Thu, 31 Dec 2026 16:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GpJokjH4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A387F1F000C4;
	Thu, 31 Dec 2026 16:08:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798733299;
	bh=GzLM24YAv88zvW9+9IM8fathb2wb5lVIlJaQ0u0XGGE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GpJokjH4BqK+34sRdNbXX/Q5ld6Cv0uXG0t9M2b1vmjpITTRwWn/XCa4L2euTXHtt
	 GCTVG9Fre4cphIyeu8vrmt7VVG5CdelqQZs/E6uwCaeUyy8wJZ8sZsI0Cgd2x7j/9X
	 FezfDMXuDn7VRzOnWojkebboMmYHnWtwzmHTazO823Hioysf454ThfAzvs/H7D16hw
	 j8PJfZ9SqNPJc7UWjUgeWjd/hDuSkpCgOI0JbEqZ345s0903Y+HFZ6SlN1XtzZMABU
	 BHdrK55WsKUit4DfbXXI7GMC00HAPBbm7PZm0P/3ZbYGCbg8A4gLe/N5uJNaEpyqDP
	 OrLlHr+7lADCw==
Message-ID: <sashiko-outbox-294088@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] MIPS: octeon: enable the temperature sensor on
 NIC225E
Reply-To: sashiko-reviews@lists.linux.dev
To: "Florian Lohoff" <f@zz.de>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231155618.2201289-4-f@zz.de>
References: <20261231155618.2201289-1-f@zz.de>
 <20261231155618.2201289-4-f@zz.de>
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
Date: Thu, 31 Dec 2026 16:08:19 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mips: octeon: unconditional GPIO 9 switch breaks host SMBus
  access
- [Low] mips: octeon: unconditional DT IRQ stripping in
  octeon_nic225e_init()
- [Low] mips: octeon: raw GPIO 9 CSR write bypasses gpio-octeon and
  gpiolib
--

commit 98aae5f6c4c206f7a2daac92b6a4dfdceb94469a
Author: Florian Lohoff <f@zz.de>

MIPS: octeon: enable the temperature sensor on NIC225E

This commit adds an arch_initcall for cavium,nic225e boards that drives GPI=
O 9
high to switch the SA56004 temperature sensor to the local TWSI bus and str=
ips
the sensor's interrupt properties from the device tree.

> diff --git a/arch/mips/cavium-octeon/setup.c b/arch/mips/cavium-octeon/se=
tup.c
> index d6f571e9143c8..425e459169d52 100644
> --- a/arch/mips/cavium-octeon/setup.c
> +++ b/arch/mips/cavium-octeon/setup.c
> @@ -1216,6 +1216,38 @@ void __init device_tree_init(void)
>  	init_octeon_system_type();
>  }
> =20
> +/* GPIO 9 switches the sensor between host SMBus (0) and local TWSI (1) =
*/
> +#define NIC225E_TEMP_SWITCH_GPIO 9
> +#define NIC225E_TEMP_SWITCH_CFG CVMX_ADD_IO_SEG(0x0001070000000948ull)

[Severity: Low]
Should GPIO 9 be claimed through gpiolib instead of hardcoding its raw
CSR address here?

With commit "gpio: octeon: add CN73xx, CN78xx and CNF75xx support",
gpio-octeon owns this register block and exposes all 32 lines, leaving
line 9 unclaimed.  Userspace via /dev/gpiochip* or another driver can
clear GPIO 9 without -EBUSY and disconnect the sensor while lm90 is bound.

> +
> +static int __init octeon_nic225e_init(void)
> +{
> +	static const char * const props[] =3D { "interrupts", "interrupt-parent=
" };
> +	union cvmx_gpio_bit_cfgx cfg =3D { .s.tx_oe =3D 1 };
> +	struct device_node *np;
> +	int i;
> +
> +	if (!of_machine_is_compatible("cavium,nic225e"))
> +		return 0;
> +
> +	cvmx_write_csr(CVMX_GPIO_TX_SET, 1ull << NIC225E_TEMP_SWITCH_GPIO);
> +	cvmx_write_csr(NIC225E_TEMP_SWITCH_CFG, cfg.u64);

[Severity: Medium]
Can switching GPIO 9 unconditionally at boot break host-side thermal
monitoring and VPD access on existing cavium,nic225e deployments?

U-Boot leaves GPIO 9 low so the PCIe host and chassis BMC can read the
SA56004 sensor and VPD EEPROM over SMBus.  Taking exclusive ownership of
the mux in arch_initcall() cuts off host and BMC access on every boot,
even when CONFIG_SENSORS_LM90 or CONFIG_I2C_OCTEON is disabled.

Should this be gated behind an opt-in mechanism such as a boot parameter?

> +
> +	/* No GPIO irqchip on CN73xx, so the sensor would defer forever */
> +	np =3D of_find_compatible_node(NULL, NULL, "nxp,sa56004");
> +	if (!np)
> +		return 0;
> +	for (i =3D 0; i < ARRAY_SIZE(props); i++) {
> +		struct property *prop =3D of_find_property(np, props[i], NULL);
> +
> +		if (prop)
> +			of_remove_property(np, prop);
> +	}

[Severity: Low]
Will unconditionally removing interrupts and interrupt-parent from the
first nxp,sa56004 node silently mask valid sensor interrupts in the
future?

If cavium,octeon-7890-gpio irqchip support is later added in
octeon-irq.c, or if a firmware DT routes the sensor to a supported
interrupt controller, this quirk will still strip the properties.  It
also misses interrupts-extended and any additional matching nodes.

Checking whether interrupt-parent is cavium,octeon-7890-gpio (or whether
irq_find_host() returns NULL) before removing the properties would avoid
breaking future irqchip support.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231155618.2201=
289-1-f@zz.de?part=3D3
