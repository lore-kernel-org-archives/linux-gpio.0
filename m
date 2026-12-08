Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758147;
	b=C5rsEj4Cy/wn/LBYkObRisjbF3qw+oCXG5i5YxCQZhVRzZDs/BPC0GW53U8P8+8gYQ2A
	 Z1i8CXJYXOde1txzO/XL3aRLEv/RNVoqhaKXfx6c0vcfymzc9RYYT4sjbAI9H1Seaw1rC
	 8ocdhJXwndMQmmO8Ro5tOiTioSlC1/1pD21trFuwDib0/KpfO4ESb8iDLnKBR5akCimXZ
	 G+WVfWA1+PuOJDL3PGcsJweiEOojUvoNg1kAYGdPNPoxa9fK3o2jpSD6RGxvSoZ2Yk3ki
	 Ce6Y89uoIpkUVcxWQV5cwwp1kUWSkGtgNgbf/BQVMwVujiv9/Ww9iAIZkf03N+CVMmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758147;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q9BxX/vJCeGSr7aNf4ymqU949QmJrLO2Aixfvp9UVX0=;
	b=DSsNG+OC+jkls41f/X5BjF4aZ1DSubYstIwBax6pYvI2B38Obi3rAqMgiaEkPTUndCSe
	 3JbGVxGub/lMPN/vAwncJcxSnNbiciafGuzjcPaEZzGyzH7E/DUrMjvVvUYkngQD1rUs5
	 BzGlf7cp5VjXnohlTDKvT9y0kVtX3DVBecWTHpKwCOPqM7sBEsY8WRlTvcHyuMKtYxMS/
	 kcDpDUpH2pe5ZY/uMkAyE24o4icyF+FuLY8zgkf0Ahdxc043iNtTNd/C3FzSGrLTLxBuZ
	 wQ45NjXY0YOjaB8F+BSOJXpghVteltuJIwBbkflM7hUq9vMEQm1YHIEKdLxraqfECEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8Zq60fM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A8C606A31D;
	Tue,  8 Dec 2026 19:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8Zq60fM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB0941F0092B;
	Tue,  8 Dec 2026 19:29:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758147;
	bh=Q9BxX/vJCeGSr7aNf4ymqU949QmJrLO2Aixfvp9UVX0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F8Zq60fMS4mo4ebyyrv7p155b9TA7hqmyuMTqIX22rkblF+18o+o2XCgB3cFjGmUN
	 8OMcgOXz+zFpp9y6FalwVHZwlLgYId4KsGTM6Q9hjmdVp96Ulq96o/hO2/WHbf5QoW
	 SneF4pp54eSH0/1ATYzx8mmoJalu3UXgAlMqkw6kMw7TZFq8IaXx9JuvmDfYuyKJaN
	 BjVde3DOOIn+SzZV8qQ5K9Qei1FJan1sH1RCEFPN9KSFAYEiJLH67+4haU0MIEcJHn
	 ijA53Vh3ycPXp4bGyrLgrPv17dE5IfjE/L9obHPZNIYujPlG4/bMqI8twcwQuLj1VD
	 PA8vWkM/pl+kA==
Message-ID: <sashiko-outbox-257329@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] riscv: dts: canaan: add GPIO controllers for K230
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ze Huang" <huang.ze@linux.dev>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-zehuang-k230-b4-gpio-v1-2-f9689c56d2f2@linux.dev>
References: <20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev>
 <20261209-zehuang-k230-b4-gpio-v1-2-f9689c56d2f2@linux.dev>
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
Date: Tue, 08 Dec 2026 19:29:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] riscv: dts: canaan: gpio db clock uses upstream gate instead
  of leaf rate
- [Medium] riscv: dts: canaan: gpio0 and gpio1 omit debounce reset
  RST_GPIO_DB
--

commit cfaa5265e08bbc9d20fe1dc44e675d9394442e30
Author: Ze Huang <huang.ze@linux.dev>

riscv: dts: canaan: add GPIO controllers for K230

This commit adds the gpio0 and gpio1 Synopsys DesignWare APB GPIO controller
nodes to k230.dtsi, each with 32 lines, interrupt mappings, and gpio-ranges
referencing pinctrl.

> diff --git a/arch/riscv/boot/dts/canaan/k230.dtsi b/arch/riscv/boot/dts/c=
anaan/k230.dtsi
> index 6dcb628a960b0..d797f3a90921b 100644
> --- a/arch/riscv/boot/dts/canaan/k230.dtsi
> +++ b/arch/riscv/boot/dts/canaan/k230.dtsi
> @@ -109,6 +109,116 @@ sysclk: clock-controller@91102000 {
>  			#clock-cells =3D <1>;
>  		};
> =20
> +		gpio0: gpio@9140b000 {
> +			compatible =3D "snps,dw-apb-gpio";
> +			reg =3D <0x0 0x9140b000 0x0 0x1000>;
> +			#address-cells =3D <1>;
> +			#size-cells =3D <0>;
> +			clocks =3D <&sysclk K230_LS_GPIO_APB_GATE>,
> +				 <&sysclk K230_LS_GPIO_DEBOUNCE_GATE>;
> +			clock-names =3D "bus", "db";

[Severity: Medium]
Should the db clock on gpio0 (and gpio1 below) reference
K230_LS_GPIO_DEBOUNCE_RATE instead of K230_LS_GPIO_DEBOUNCE_GATE?

In drivers/clk/clk-k230.c, ls_gpio_debounce_gate is the upstream gate feedi=
ng
the ls_gpio_debounce_rate divider.  Binding to the gate causes clk_get_rate=
()
to report the undivided 24 MHz osc24m clock and prevents clk_set_rate() or
assigned-clock-rates from configuring the debounce divider.

Using K230_LS_GPIO_DEBOUNCE_RATE still enables its parent gate through the
clock framework while matching how the sibling UART nodes reference their
leaf _RATE clocks.

> +			resets =3D <&rst RST_GPIO_APB>;

[Severity: Medium]
Should gpio0 (and gpio1 below) also describe the RST_GPIO_DB reset line?

drivers/reset/reset-k230.c defines a separate RST_GPIO_DB reset for the GPIO
debounce domain alongside RST_GPIO_APB, and nothing else in the tree
deasserts it.  If firmware or reset defaults leave RST_GPIO_DB asserted,
hardware debounce configured through dwapb_gpio_set_debounce() will not wor=
k.

Note that wiring both resets will also require relaxing resets maxItems in
Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml and switching
dwapb_get_reset() in drivers/gpio/gpio-dwapb.c to a shared reset array.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-zehuang-k2=
30-b4-gpio-v1-0-f9689c56d2f2@linux.dev?part=3D2
