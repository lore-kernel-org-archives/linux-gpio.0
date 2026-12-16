Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441082;
	b=RvA2IDETfeM4QvD3U0RJ+GWRnPFXF+DT+Hsut4w7Gx9mziTK5l8SgdNrjCUqcXXDkWjZ
	 +VU//6Aa//nAvyFTI5vph62h8B2ArYPxp0yoz9Z/P0uo5w/ruAANHLLOJJDrWr3SJQDs6
	 9C1mBdwY41SIimOhjJSFZucwbyRwbmA52BPCRL5RxkWd84fSZgAiIwbyz9Lczn5VHmuTc
	 1IUthXjWIhB5VDnj7og3YhcbzHd5gRTgtBHfIoubCdWUreax59ygDJGew6DLsJossEDdk
	 feQn5YsG11tarobb13eejSU6VYozd6FUaqe4ArFgZJ2/SoRXj7rH94sxVXN5P+zx4Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441082;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KuN9pZGqmoQbQpaM6XgFRrzbp57AFfbnRsOcUfNRF6E=;
	b=LnMt8CexbnTRCcJYxnDtKcSHo/XB8n2ZU39mkusFlMDhcc/Wc/n2nJPAgdfVj0PPDHP4
	 CcZhlwKohd8njs3qhiX7/k3SRy2MmQUAJUi6GI/lkRrSTYq9wq13VPiySJVz3NUFplR9E
	 y/L3MuH3ycYeu2fFOeBTu4WXF7wfrxRhBb8BSXzl3NV2u44g5ckGEieofX/0BXMD45cIF
	 /W1uFnbRl7upVfdA64x8ZjfPdUG7zF7HqQUzoomyYe4w2te422e4cLZw5eF86QyHprgK9
	 NUmGu4yeAGoXOhRUuOMm+/pV9KgICZN8OnPt4PYtNqPDR23nsTJzN9Jv6PNcf+4ym3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZGWnAO1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1893F606A320;
	Wed, 16 Dec 2026 17:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZGWnAO1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B43131F01562;
	Wed, 16 Dec 2026 17:11:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797441081;
	bh=KuN9pZGqmoQbQpaM6XgFRrzbp57AFfbnRsOcUfNRF6E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hZGWnAO1BOt32rMn/BchA3loy0iIcR2OAUtPDNwtewSmkIR6km6sYvlx7gT2Xrk4d
	 ANENlZcv50TpGbEMJgvzhameeYmnHzPWpweGb4L52NwxHO3Xr53lSvd03QB6xLNp0K
	 qlA256QTrXlpB3Rd+DPUaobYH89sMWF4cMk+HoYWQZ7vxghZKQAulBQPnZmkk1sFVk
	 V4gnIBNKbM4QTPcPmW5iZW3PuEpS4VFQTvN31SZ02HZDpoJUGs0VenEkTI/bqYLYzx
	 ybB/sMIykxTlhiFjEqtOQCE3WoirPXIh0uNkfr8xkIlKJNVy5B0R3LSV68rk5s/E/H
	 LShzK4gpvJEHg==
Message-ID: <sashiko-outbox-273573@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] riscv: dts: canaan: Enable gpio for CanMV-K230
 board
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ze Huang" <huang.ze@linux.dev>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-zehuang-k230-b4-gpio-v2-4-e12d4ad43fe9@linux.dev>
References: <20261217-zehuang-k230-b4-gpio-v2-0-e12d4ad43fe9@linux.dev>
 <20261217-zehuang-k230-b4-gpio-v2-4-e12d4ad43fe9@linux.dev>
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
Date: Wed, 16 Dec 2026 17:11:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] riscv: dts: canaan: GPIO debounce reset RST_GPIO_DB omitted
  and unmanaged
- [Medium] riscv: dts: canaan: uart0 omits uart0_pins, allowing gpio1
  console remux
--

commit 064dee991a5ca1c31ab52b437d955cf9bea7a011
Author: Ze Huang <huang.ze@linux.dev>

riscv: dts: canaan: Enable gpio for CanMV-K230 board

This commit enables the gpio0 and gpio1 controllers in the CanMV-K230
board device tree.

> diff --git a/arch/riscv/boot/dts/canaan/k230-canmv.dts b/arch/riscv/boot/=
dts/canaan/k230-canmv.dts
> index 2ba555f6de131..8b9c30ca2846b 100644
> --- a/arch/riscv/boot/dts/canaan/k230-canmv.dts
> +++ b/arch/riscv/boot/dts/canaan/k230-canmv.dts
> @@ -29,6 +29,14 @@ timerx_pulse_in: clock-50000000 {
>  	};
>  };
> =20
> +&gpio0 {
> +	status =3D "okay";
> +};
> +
> +&gpio1 {
> +	status =3D "okay";
> +};

[Severity: Medium]
Can hardware input debounce on gpio0 and gpio1 fail silently because
RST_GPIO_DB is never deasserted?

drivers/reset/reset-k230.c defines a separate active-low debounce reset
(RST_GPIO_DB) alongside RST_GPIO_APB, and k230.dtsi supplies the "db"
clock so gpio-dwapb exposes debounce via dwapb_gpio_set_debounce().

However, k230.dtsi only specifies RST_GPIO_APB and dwapb_get_reset() only
acquires a single unnamed shared reset.  If cold reset or firmware leaves
RST_GPIO_DB asserted, hardware debounce will not work.

> +
>  &uart0 {
>  	status =3D "okay";
>  };

[Severity: Medium]
Does enabling gpio1 allow requesting gpio1 offsets 6 or 7 to remux IO38
or IO39 away from the active UART0 console?

uart0_pins (IO38 and IO39) is defined under &pinctrl in k230-canmv.dts,
but &uart0 omits pinctrl-names and pinctrl-0.  With gpio1 enabled,
gpio-ranges in k230.dtsi maps IO38 and IO39 to gpio1 lines 6 and 7.

Because uart0 never claimed those pins, pin_request() sees mux_usecount
as 0 and does not enforce k230_pmxops.strict.  Requesting either line
runs k230_gpio_request_enable() and switches the pin to GPIO mode,
breaking the serial console.

Adding pinctrl-names =3D "default" and pinctrl-0 =3D <&uart0_pins> to &uart0
would let strict pinmux reject conflicting GPIO requests.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-zehuang-k2=
30-b4-gpio-v2-0-e12d4ad43fe9@linux.dev?part=3D4
