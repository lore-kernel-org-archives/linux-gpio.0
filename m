Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795936899;
	b=0E5pkyTv2Uu4mSCEiYI5cFTtb7VJnUy4fbbDlJMxxMxmn+vcsB94l4etOe12HbrMjwGP
	 AzfOB2mKoCZHKELdO77dM+nHrBKBJZJi9XnyiE6SltP+iLzlv2Jzk1FOzbJBF13WGlIpO
	 051rHhuMiJAbDB+1JS88mjk+T//VNCABmNHw0PZi/TXZ6ocmZbDJoWsNxKoLPposUkGE/
	 do5FM08m7Jk37el3qK/cGfcKvxpe3wZfpin6pVIl4mgAD6pXptJaXKGdfTVlqQ17AkqVF
	 nrT7SsJj2iOVLPjFy5DLQSc6awejwS6SMBHrkvBgkwsaQ9NZw5POBl6+o/eCALH5Ttw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795936899;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=5OHhMW/z4WDVAhsuSSr6ilOkR0jLtOOkAKPO/LD2ma8=;
	b=MHoWJO10qVbK9R/SzAMrRAaHFQWKKURo0niSsLPDyiGtk3dVYkXkxOtZQQrj/Q2Z2azS
	 qouXoqM3uXcqgkV6EkDyJKu6WcpkXZOvO/oODFa8rXsa5M8XaBxk9YY0bFG83eFMXc0h9
	 NvCJgYEW5Z6YOuoZw4Om4FR4EtWhz2lawhrL8WkiKSgiTk9lBjBTqJsqJcVOqIEF5gr33
	 9GB6TZn8m863g94xqAHOWNpzW/yi3Pys1dVefCvIDV/Falbcl/10Gs6Eer8gZlFOW9AZj
	 ib2Oflc6DdHsFIfuDQ3sLG4y4QvV1i9YF4KEq3usrwRljfPCyXQ/W1QxIHfUtzQe76w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxwnaYne;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41BDF606A31C;
	Sun, 29 Nov 2026 07:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxwnaYne
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 710A11F00896;
	Sun, 29 Nov 2026 07:21:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795936898;
	bh=5OHhMW/z4WDVAhsuSSr6ilOkR0jLtOOkAKPO/LD2ma8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hxwnaYnerHpm9lsDIG5wEYQRrL2Y/7PSTlWyz1pAExIsp2/MJ1JX3TDoggrJihD29
	 Dtsfds51MEFBZscZUxxHMkrr0eCjFfMu0a+G6vSf9xttuxX3B+HkjqkjmK6VAnAna7
	 YA1o5Np12oPa4uAo43Zn/lEe8P086Khtskk1r7Ongc0IWmpTeElP4hIcr3YOZtnIjq
	 jVbrRwSeftUCfREJZH281/DRd0B6s6aTGDLG83JtatywaTXH7fuh16DHxzMm0Qnleg
	 4WZ/ceIY2ffx3wrknTrUUsbivr9YbBAjN9FeT9it/F+fMfFTvbWliXuv915IaCzVnq
	 3OM/R87QbksKg==
Message-ID: <sashiko-outbox-239358@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: pinctrl: rockchip: document
 io-1v8-domains
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abduwaris Nurmemet" <daabu@qq.com>
Cc: devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <tencent_9AD984A6BE60BE89025645C689A413032507@qq.com>
References: <20261129071403.4890-1-daabu@qq.com>
 <tencent_9AD984A6BE60BE89025645C689A413032507@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 07:21:38 +0000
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
- [Medium] dt-bindings: pinctrl: rockchip: duplicate io-1v8-domains
  binding for RK3308
--

commit 5e5c56b78be8b62a4f14b20538db4c1baafe14fe
Author: Abduwaris Nurmemet <daabu@qq.com>

dt-bindings: pinctrl: rockchip: document io-1v8-domains

This commit documents an io-1v8-domains bitmask property in the Rockchip
pinctrl binding to select 1.8V I/O domains on RK3308.

> diff --git a/Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.y=
aml b/Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.yaml
> index 81747bb530569..0aaea2c690c7c 100644
> --- a/Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.yaml
> +++ b/Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.yaml
> @@ -76,6 +76,15 @@ properties:
> =20
>    ranges: true
> =20
> +  io-1v8-domains:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    description: |
> +      Bitmask of I/O domains supplied with 1.8V instead of 3.3V.  Each s=
et
> +      bit selects the corresponding I/O domain (bit 0 is domain 0).  If
> +      omitted, all domains are assumed to run at 3.3V.  Currently only
> +      implemented for the RK3308, where the mask is programmed into
> +      GRF_SOC_CON0 before the SDIO controller probes.

[Severity: Medium]
Does io-1v8-domains duplicate the existing
rockchip,rk3308-io-voltage-domain binding in
Documentation/devicetree/bindings/power/rockchip-io-domain.yaml?

RK3308 I/O domains (vccio0-supply through vccio5-supply) and GRF_SOC_CON0
(offset 0x300) are already modeled in arch/arm64/boot/dts/rockchip/rk3308.d=
tsi
and managed by drivers/soc/rockchip/io-domain.c (soc_data_rk3308 and
rk3308_iodomain_init()), which queries the supplying regulators, registers
voltage-change notifiers, and sets RK3308_SOC_CON0_VCCIO3.  Adding a raw
register bitmask property on the pinctrl node creates conflicting ownership
of GRF_SOC_CON0 between pinctrl-rockchip and rockchip-iodomain and encodes a
driver probe-ordering workaround into the binding.

In addition, the property lacks a rockchip, vendor prefix and is exposed at
the top level across all Rockchip pinctrl compatibles rather than being
restricted to rockchip,rk3308-pinctrl.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_9AD984A6BE6=
0BE89025645C689A413032507@qq.com?part=3D1
