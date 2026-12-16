Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441129;
	b=PY8l0AJ/LxzmHbxzCZuqVS48QXdul+KwiJLgP3I5XYV3Hvq8GByUkxyP18WJ+6FeXRgp
	 r0JBaZbLAvdNyKvL09PYHuv8LgKZ+5zY0I0jmdfonVnXP9ndA6AnpWTaUMTsVRehCF1W9
	 v3PLTB3epnjXfc4OMNDdTgAlXAJ3pdmE3nUKPQ4C7paQ0s+iIwstexbOfD6/ew9gnADRl
	 VLK3fAs6Uf6d+IdnnQHu4ot3Py4gAeRAapYE2MTaZD0IdWPjmH9mGDfsomeqBwvu/+Xog
	 3Uq+4qeWW6trEj5Wob8bbrnV37cgT6zhkodh0aqAPo4rClTFGBJGgK6FdCWuHsWh/4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441129;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0qzve2Rij8PBgy77AcB/SIdXSTVUKHLLHYYfWtTOygw=;
	b=VAokg3pLEuFZraMMS3XKg0jYFHrtDofSU8clvMwmzDt1NjAPeUJQkEbzwNyoVFXUyMVE
	 DLXawdX3JworowwkxX4al7eDoqyaH9nu5MA5FKwErfrXXpLoEPAr/m5iLveYeua+u0lgw
	 qvkqBFy6QXxLoglzc6CSq94TpEspsS/a8dhWoMyd8HzR46vRLp96Qzhp+8c1l8PEXpHQa
	 zoNYe15ughn11+dQHXXQfZoNGfGypRdMUzNaOAb+fAEbTfmENwdPh494bohVLLQ3zwxtI
	 QzPV+s6FlkMGiO6w4vsQPJRbJsnAILCAlSieuNiEM15AlrDiQTK3ewl6LHUGePg9/GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIrmLPil;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DF4606A31D;
	Wed, 16 Dec 2026 17:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIrmLPil
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 076F51F00936;
	Wed, 16 Dec 2026 17:12:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797441129;
	bh=0qzve2Rij8PBgy77AcB/SIdXSTVUKHLLHYYfWtTOygw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YIrmLPilhAmORH6RwM7a6tBNjJAyy1YXX7cLkJ5Op7DhB8npYxtHlFoUEX2s1cQ21
	 BbqzAWvdsIBmwJyZKuhfKtEUfLe6YYpPTQnV3bIUOKd5t/+zy4EJIYk1MvtxsclVcC
	 nPlFMPSHtqMAcxHz6y9WT8dXPd1C9oupHBT/Y/3EVrl9SATWeczMduURIprg8uXSLi
	 CimEYLZRaKzZeuK0BchGIH2fUabOxOy3c7FiEYophw5FweGmqOw4xf+nLzdNBgC3fM
	 1WIyr8AnPnGdV8gIBZajzas24l/h7NVh2sUdwSv2/RWL5/i+vOlO7VrtzrDaTTD1I9
	 bwwH0Fl3/sumA==
Message-ID: <sashiko-outbox-273577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] riscv: dts: canaan: Add GPIO controllers for
 K230
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ze Huang" <huang.ze@linux.dev>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-zehuang-k230-b4-gpio-v2-3-e12d4ad43fe9@linux.dev>
References: <20261217-zehuang-k230-b4-gpio-v2-0-e12d4ad43fe9@linux.dev>
 <20261217-zehuang-k230-b4-gpio-v2-3-e12d4ad43fe9@linux.dev>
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
Date: Wed, 16 Dec 2026 17:12:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] riscv: dts: canaan: omit RST_GPIO_DB reset in K230 gpio0 and
  gpio1
- [Low] riscv: dts: canaan: gpio0 and gpio1 placed out of unit-address
  order
--

commit a3f36fc468895deacb7f114590b68cc89220b5cd
Author: Ze Huang <huang.ze@linux.dev>

riscv: dts: canaan: Add GPIO controllers for K230

This commit adds the gpio0 and gpio1 DesignWare APB GPIO controller nodes
to the Canaan K230 SoC devicetree, mapping their 32 lines each to the
pinctrl controller via gpio-ranges.

> diff --git a/arch/riscv/boot/dts/canaan/k230.dtsi b/arch/riscv/boot/dts/c=
anaan/k230.dtsi
> index 6dcb628a960b0..86929ad3c5286 100644
> --- a/arch/riscv/boot/dts/canaan/k230.dtsi
> +++ b/arch/riscv/boot/dts/canaan/k230.dtsi
> @@ -109,6 +109,118 @@ sysclk: clock-controller@91102000 {
>  			#clock-cells =3D <1>;
>  		};
> =20
> +		gpio0: gpio@9140b000 {
> +			compatible =3D "canaan,k230-gpio", "snps,dw-apb-gpio";
> +			reg =3D <0x0 0x9140b000 0x0 0x1000>;
> +			#address-cells =3D <1>;
> +			#size-cells =3D <0>;
> +			clocks =3D <&sysclk K230_LS_GPIO_APB_GATE>,
> +				 <&sysclk K230_LS_GPIO_DEBOUNCE_RATE>;
> +			clock-names =3D "bus", "db";
> +			resets =3D <&rst RST_GPIO_APB>;

[Severity: Medium]
Should gpio0 and gpio1 also specify RST_GPIO_DB alongside RST_GPIO_APB?

Both nodes wire K230_LS_GPIO_DEBOUNCE_RATE and gpio-dwapb exposes
hardware debounce in dwapb_gpio_set_debounce(), while reset-k230.c
defines RST_GPIO_DB as a separate reset line from RST_GPIO_APB.

Nothing in the kernel deasserts RST_GPIO_DB.  If a bootloader or kexec
leaves it asserted, debounced GPIO inputs and interrupts remain held in
reset even though PIN_CONFIG_INPUT_DEBOUNCE succeeds.

The v1 discussion noted that hardware reset defaults deassert
gpio_db_resetn, though that does not guarantee its state across
bootloader or kexec transitions and leaves the devicetree incomplete.

Supporting both resets requires raising resets maxItems in
Documentation/devicetree/bindings/gpio/snps,dw-apb-gpio.yaml and
switching dwapb_get_reset() in drivers/gpio/gpio-dwapb.c to a shared
reset array.

[ ... ]

> +		gpio1: gpio@9140c000 {
> +			compatible =3D "canaan,k230-gpio", "snps,dw-apb-gpio";
> +			reg =3D <0x0 0x9140c000 0x0 0x1000>;

[ ... ]

>  		uart0: serial@91400000 {
>  			compatible =3D "snps,dw-apb-uart";
>  			reg =3D <0x0 0x91400000 0x0 0x1000>;

[Severity: Low]
Can gpio0 (gpio@9140b000) and gpio1 (gpio@9140c000) be placed after
uart4 (serial@91404000) to keep the soc child nodes sorted in ascending
unit-address order?  Documentation/devicetree/bindings/dts-coding-style.rst
requires bus children to be ordered by unit address.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-zehuang-k2=
30-b4-gpio-v2-0-e12d4ad43fe9@linux.dev?part=3D3
