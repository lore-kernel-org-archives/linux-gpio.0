Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441053;
	b=kMvXUVh+QDIYkOfJFQfmXxKSP3YX/STbsL/8jZ5vu6OBF7L4sO+6TWWrxCzE89hlfKKW
	 ikS5JZJkbkHtuStYtDxrkF+c38qWrthn9MZRCekSW1IpTUSSxi3WKHaEETpdN3kkx7oVC
	 AxnMHEck6QWRoRFTQ3+dqMw3F/cVYmu3ots4whUNthI/69RQppEkWH76YH+5IAsItaB4C
	 8vWMqWARGgVA0O3Pb9evnm7DyBpgSZmcT9D8jzuQ7qYZbyuUGyPoODPs6a1Wxyd3j0iWl
	 oS3m/7cPjV8d//+mV5VD4yUwA/GogWmsWXh3xm9jLYGm5h0usun/kNmw2w0rN7JzBgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441053;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Go9u9PIaVT9/7VWd79GQBCNkC0terJuI/erWB2Xd5bo=;
	b=nPJEWApAhrwctjE/HARKFWC+aoTXyRPuDEExBo0xQAQD6KTZXHY+eiqYFWd5ooioG4vg
	 CxeQr0l66FVToq/w3ocUnOKw1FAu601GPURkSXh2MDcX5aejhyuhtwvMmwSjApG5K3DmY
	 RStK0RutomBWI8+UE7SmKGEoh/+9LpAC1yXG/l2CzX4zW1LoHQnGUJNZ9cODhQGxTj+2j
	 d2MsIxA+QexF8yTciu3ywRNidUhTBFrb+mP+u0m7BOMXODhtWjfIZTojyrc9tmOYInpDN
	 VgTs9H4oxq3pgeQD2pWfIEyYcfKPrK+FrmE3CSbjm7MhUMJggNERPwsGWXhh2awIaaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1wq0BA4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3FB2606A31D;
	Wed, 16 Dec 2026 17:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1wq0BA4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 695741F01569;
	Wed, 16 Dec 2026 17:10:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797441053;
	bh=Go9u9PIaVT9/7VWd79GQBCNkC0terJuI/erWB2Xd5bo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=o1wq0BA4Wg4Msf8dMFrOpo+tKT3zFijG+TGPm8ZJOYHEjyH5U3N8MJFCWaZ/r5K0f
	 2xM5q9LuYLOPnlFGs0C+3S/MyUGmUdnI54gVUCHhnjfPFCllct9VCbOWNeTyu/1rMS
	 sPAteWkgRXadOu9P1OUxhZGRfKMMW5xyoYBFIofBjrj1Vk/ulo7vcGdeq3We7ZuZq1
	 usyDMwehdqgrfQNHAXJYaSjbDIY8/+zfkiET/jHH3xO107jhL8AdEQT6IwnZ9PJ08H
	 +o6tt0tm4IUZsvrF/Awsnmr3BJQae7ZtVfaiM1HE85N0YUq1TmGsc3i9+E/f1xmuxk
	 EVLbQje8NDmOQ==
Message-ID: <sashiko-outbox-273571@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: pinctrl: canaan,k230: Require the
 APB clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ze Huang" <huang.ze@linux.dev>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-1-c22810a91272@linux.dev>
References: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev>
 <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-1-c22810a91272@linux.dev>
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
Date: Wed, 16 Dec 2026 17:10:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: pinctrl: requiring clocks breaks K230 DT ABI
  compatibility
- [Low] dt-bindings: pinctrl: Fixes tag predates canaan,k230-clk.h
  header
--

commit 3fa2da2e8188f6ae70f3903a698d033849b71c28
Author: Ze Huang <huang.ze@linux.dev>

> dt-bindings: pinctrl: canaan,k230: Require the APB clock
>
> The K230 IOMUX registers cannot be accessed with the APB clock gated.
> Require the clock in the binding so DTs describe the hardware
> dependency.
>
> Fixes: 561f3e9d21a1 ("dt-bindings: pinctrl: Add support for canaan,k230 S=
oC")
> Signed-off-by: Ze Huang <huang.ze@linux.dev>

[Severity: Low]
Should the Fixes tag pointing to 561f3e9d21a1 ("dt-bindings: pinctrl: Add
support for canaan,k230 SoC") be dropped?

The updated example includes dt-bindings/clock/canaan,k230-clk.h and
K230_SYSCTL_IOMUX_APB_GATE, added in 44730eac1778 ("dt-bindings: clock: Add
Canaan K230 clock controller").  Backporting this patch to trees without
that commit will fail make dt_binding_check on the missing header.

> diff --git a/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctr=
l.yaml b/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
> index 0b462eb6dfe16..ffc3a8e148b67 100644
> --- a/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
> +++ b/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml

[ ... ]

> @@ -103,14 +107,18 @@ patternProperties:
>  required:
>    - compatible
>    - reg
> +  - clocks

[Severity: Medium]
Does adding clocks to required break DT ABI compatibility for existing K230
DTBs?

The canaan,k230-pinctrl binding has been published since 561f3e9d21a1
("dt-bindings: pinctrl: Add support for canaan,k230 SoC") without clocks,
and pinctrl@91105000 in arch/riscv/boot/dts/canaan/k230.dtsi omits clocks at
this commit, causing make dtbs_check to fail.

Later in this series, commit "riscv: dts: canaan: Supply the K230 IOMUX APB
clock" updates k230.dtsi and commit "pinctrl: k230: Enable the IOMUX APB
clock" uses devm_clk_get_optional_enabled() for older DTBs, but deployed
DTBs remain invalid against this schema.

Keeping clocks optional under properties would preserve backwards
compatibility and avoid breaking make dtbs_check if binding and DTS patches
merge separately.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-zehuang-k2=
30-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev?part=3D1
