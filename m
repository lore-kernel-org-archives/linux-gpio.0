Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151444;
	b=reiIsWV7/cqf9OEvo3JtSwLd6s/4Po2tqk0Z2PTqm3EY+izZu152Sn0k8LRZ4niH5Son
	 8nJepWx7c6b5Ug0cF2RFdpc0t5/ks5/KqcbRuwM6FmMby+5OU36F6wMCE50UW5TuOqrsB
	 yOSoBAg8q30jM0Bjm0UUhLhQk2ne0RxvTMBVPErN73sjCacyaET284idna4eHa1y9d/gi
	 zrCaX0vwXR9hJeXtcjQzVBMscU7ibHDqXK/TQ1s5oulALjNORrY3Yj1sVytfCKwovN2Bc
	 3Bu74oDxBcr94+X9wiZEHo2mJ8ss/GOFsJ8M54Gy1YmQLdwKra6eJO6rgTtOEplcSHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151444;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8CgJ2DB97HadE4h59IMvELEjPvTRvS2BxzH9JowNTUw=;
	b=U5gj9dYhZkaetW3rLAp3yWJdehC/qmq+VtktMGGXmue6/pICXpawXVtzoiQ+nExj5xzN
	 jyseZheAT/HkCaGcFP8Lvv8zVDsNJcSRcbHRa8sBxHD/UtiVr6dJxSpN+OZ1r8m7nj8mH
	 L23MzjHligAtbbluh+KPJrgwDZqsTaYZojpCSertbWaO+R/cuGQmSW+1uSwbhMDRQ+9+S
	 87lPct6QlleFp363qnwg4as4L1RJhvfQePsHdrlkA3paRF+Qub1ZwJ7tDn1ilFcIzjBOq
	 daquf1SOz3YwMB+k6UIS0ECmOMM1j6axh2Df92VZa73H1VQNSF+Nn3eAhLiSwxyPTbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fl72bWAw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C955D606A31D;
	Sun, 13 Dec 2026 08:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fl72bWAw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 264201F01562;
	Sun, 13 Dec 2026 08:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151444;
	bh=8CgJ2DB97HadE4h59IMvELEjPvTRvS2BxzH9JowNTUw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fl72bWAwMVYlr39oHUrbOLygUpcXT3h/PtmUJIH7jOXar8zmgGd5ptmEPCM7elmeZ
	 KBiQ+ckpgNH8fu4SOf3m+izN+TxZj52XIMcbZdH5uF5eww9JPtFdzrSyRL5KaBsnpR
	 qMvNVDyT6nt2USfJVv3KT4XKcF0iG1LTUrPiHRu4VsSPwuLytEcarWADbZOLmgJ3R4
	 rAYVW3hDH/3kkkbZ4P9juxkVv0YOcgn1MqDbtgRNxJpYV/MoF5E22/AfEhaFmubAi2
	 hE81pWxUtF1sU+zvUugnb8m+6Vr+0ItJz2KJ4yuWf6fLHusYUJihz3FFizxjJlPAko
	 wP7LM+4jIeWUg==
Message-ID: <sashiko-outbox-266454@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: pinctrl: mediatek,mt6895-pinctrl: Add
 MT6983
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-pinctrl-v1-1-1fa6a7131699@yahoo.com>
References: <20261213-aries-pinctrl-v1-0-1fa6a7131699@yahoo.com>
 <20261213-aries-pinctrl-v1-1-1fa6a7131699@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:44:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: pinctrl: mt6895: wrong gpio-line-names maxItems for
  MT6983
--

commit bb5261c24d6ab97c1ce7feadc27f5aceaa82c3b2
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: pinctrl: mediatek,mt6895-pinctrl: Add MT6983

This commit adds the mediatek,mt6983-pinctrl compatible string and pinfunc
header reference to the MT6895 pin controller DT binding schema.

> diff --git a/Documentation/devicetree/bindings/pinctrl/mediatek,mt6895-pi=
nctrl.yaml b/Documentation/devicetree/bindings/pinctrl/mediatek,mt6895-pinc=
trl.yaml
> index e3ecfffc084ec..ba8b5da1f3181 100644
> --- a/Documentation/devicetree/bindings/pinctrl/mediatek,mt6895-pinctrl.y=
aml
> +++ b/Documentation/devicetree/bindings/pinctrl/mediatek,mt6895-pinctrl.y=
aml
> @@ -4,17 +4,19 @@
>  $id: http://devicetree.org/schemas/pinctrl/mediatek,mt6895-pinctrl.yaml#
>  $schema: http://devicetree.org/meta-schemas/core.yaml#
> =20
> -title: MediaTek MT6895 Pin Controller
> +title: MediaTek MT6895 and MT6983 Pin Controller
> =20
>  maintainers:
>    - Alexander Letuchiy <asalde.le1@gmail.com>
> =20
>  description:
> -  The MediaTek MT6895 Pin controller is used to control SoC pins.
> +  The MediaTek MT6895 and MT6983 Pin controllers are used to control SoC=
 pins.
> =20
>  properties:
>    compatible:
> -    const: mediatek,mt6895-pinctrl
> +    enum:
> +      - mediatek,mt6895-pinctrl
> +      - mediatek,mt6983-pinctrl

[Severity: Low]
Should gpio-line-names still allow maxItems: 247 for mediatek,mt6983-pinctr=
l?

That limit matches MT6895 (227 physical GPIOs plus 20 virtual EINT pins),
whereas MT6983 has 245 pins (234 physical GPIOs plus 11 virtual EINT pins)
and commit "pinctrl: mediatek: Add MT6983 pin controller driver" sets
chip->ngpio to 245.

An MT6983 device tree with 246 or 247 gpio-line-names entries would pass
dtbs_check and have the trailing entries silently truncated by
gpiochip_set_names().  Constraining gpio-line-names per compatible in an
allOf block (247 for MT6895 and 245 for MT6983) would match both SoCs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-pinc=
trl-v1-0-1fa6a7131699@yahoo.com?part=3D1
