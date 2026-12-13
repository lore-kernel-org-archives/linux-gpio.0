Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181771;
	b=mjmzgCM3LpU9tlsEgHvYgaPgNyiEreKr1TwIRzQyWUXGUngbtngYniBIjShzR09KnWwa
	 31VbyKoNndSdgxIaGisVD01I295/7w6jxZus4ukCdfX00bqJzOPKfUUSyq/0ysOYiS8yK
	 +T5QrDuS08nE1UwiByL+UMEe+5cidVk5PU4aflY1Gal0Jq2FWdRroJUqyrWpcmFmK7PbR
	 NRx/DtTgKsXpAdYAxNpzUpR6y+opoXCHQBDCwmdcagRFI9f+pqLUvefMwqm3/gQLQ6iLN
	 M6WOR5n+bhcgfknhXcURn6H5HamEsNAesshToNfqd6qaNUaBRuYbbeWrAEwahtcMXNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181771;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MvxlFIoda4PTgKLWVD/RGlxc9QR19ov2LbeO2ycIXh4=;
	b=v9+ZeYfC3W+0uvwvXI0fdRb38isnrTMx2vO7B3mGyiYsUbwSy4SE76bXB3Kw6wtFxbLY
	 6wI+MjH28zSRWwOJizxfWxRHtyvrKgVK9Ds6Hjl8PUuwx+X4NOCsfaJ8XjcXaL0QZOhMJ
	 hyid6jjSQRKwneUkViCyXrlQTDIwtEe4PEQC1/WFs/x2yDPkqnsyJp4V+8HF1koa/NbqP
	 ptaH0tkM0uf0wLyU2iD2+/EZk2u4QeAicboMHrtUh0270cxrU+ugUhZIjh+DPbEHe3OvL
	 MFfGGSBF7BoONbRUkcCecgbUuB0OtbGgLSfx4Rt0jeSS1zEvQAKhV/kpd9Q1OqugjJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nG2JjueL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493AD606A327;
	Sun, 13 Dec 2026 17:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nG2JjueL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E39D51F01566;
	Sun, 13 Dec 2026 17:09:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181771;
	bh=MvxlFIoda4PTgKLWVD/RGlxc9QR19ov2LbeO2ycIXh4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nG2JjueLkmE+E6VxsCFWRQbMoQB4ZrPpxK03H4EWq7GEwIcy4lsk0cKqFcEVLdB3o
	 APGrVH9CQoO2QG0Jx+Leitcg58DAL/EHt06gYMicMlvpadQF0y6cvEOjw1bH7oEDU1
	 ZCF1L6nwBjjh7J/hQOovX8DszC4R3UetT+GJ1gtp63PpRZ5NLb+NPM6nnBcB4swPL5
	 vxdORSMf5elyTBq9PtOQruY3Q+3KeMnb1X6iiL+a067kXDJiNDBAcMYws0cr8Nu649
	 /f1CdA/m70LxUNxpaIiwc5c/SFDUAf5nWRxe+Tb6/Wqxur7qSbxS/LCCDCY3CxjWSW
	 rdOnMzH60tx/g==
Message-ID: <sashiko-outbox-267042@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: pinctrl: mediatek,mt6895-pinctrl:
 Add MT6983
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-pinctrl-v2-1-73445c27e3f6@yahoo.com>
References: <20261213-aries-pinctrl-v2-0-73445c27e3f6@yahoo.com>
 <20261213-aries-pinctrl-v2-1-73445c27e3f6@yahoo.com>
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
Date: Sun, 13 Dec 2026 17:09:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: pinctrl: mt6895: missing minItems breaks MT6983
  gpio-line-names
--

commit bf5d97d61bd048d10d03d144c574b37f62646931
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: pinctrl: mediatek,mt6895-pinctrl: Add MT6983

This commit adds the mediatek,mt6983-pinctrl compatible to the MT6895 pin
controller binding and limits its gpio-line-names property to 245 entries.

> diff --git a/Documentation/devicetree/bindings/pinctrl/mediatek,mt6895-pi=
nctrl.yaml b/Documentation/devicetree/bindings/pinctrl/mediatek,mt6895-pinc=
trl.yaml
> index e3ecfffc084ec..01bbb23ddc741 100644
> --- a/Documentation/devicetree/bindings/pinctrl/mediatek,mt6895-pinctrl.y=
aml
> +++ b/Documentation/devicetree/bindings/pinctrl/mediatek,mt6895-pinctrl.y=
aml

[ ... ]

> @@ -168,6 +171,16 @@ required:
>    - '#gpio-cells'
>    - gpio-ranges
> =20
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          const: mediatek,mt6983-pinctrl
> +    then:
> +      properties:
> +        gpio-line-names:
> +          maxItems: 245

[Severity: Medium]
Does this make gpio-line-names unsatisfiable for mediatek,mt6983-pinctrl?

Top-level properties.gpio-line-names sets maxItems: 247 without a minItems
value, so dtschema infers minItems: 247.  When combined with maxItems: 245
here, any MT6983 devicetree that defines gpio-line-names fails dtbs_check.

Adding an explicit minItems to the top-level gpio-line-names property (such
as minItems: 1, or minItems: 245 with an else branch for MT6895) would
avoid the conflict.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-pinc=
trl-v2-0-73445c27e3f6@yahoo.com?part=3D1
