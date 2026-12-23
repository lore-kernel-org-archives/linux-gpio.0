Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993369;
	b=di4/QTiJTfOCqFSaiAMgIAVOanylmfvHjQEexsk6+zBVtLk8GBBmbXU/DvEwq2Ssl5sm
	 JdXLsZecVX+8w7CZ4UccCF4NLFtHryb1FUqF61BgglHo752gON/lzbutOtZxjG812Fexq
	 t1rE0Z5PiP4lXLv2a3w+hqPa/Gr6b3uG40bNLvgHOm+sAwP+dJ7ShMM00GMB6zDvjF3JY
	 YAmQ6EAc1DeGsxfdefWBrQig6BxtB10KhRKw+/CyM8SM9o1TigJuGWLsbqcH7JueNaigx
	 P9VBHGqmfpAtBoPuWONp2y8AoLZcm4r3tBqYcScc3A4LHEJ1brV8RM75AlT7vew7cmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993369;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GXWvn1fe/NFFdw8Afgv97SA7oZzglNyvfAsOoCLSs/c=;
	b=3AyBRlYKiZPKfGwrRaAbpdXmdt+ksgd89EUEznyp9s6vEgQ1Mfj7LV7gB3cdMlMORRtA
	 zQJ5NXPmJY2y/4kwHfFxwAKIL7mpQ5yh2YLB/l/HizaXQqEh2/5ErnXqJIc/ZKQokHkIB
	 HkjO8bUu+f1miG8DtLFxD/aPBYi231Avkm2F0iGFKe53f7lbFsApLhxTg2knZHNltIUjk
	 GQoV3fh+6HU5Vyx+ie0tGZ2pnTqz7iY1NnYn/FZPPCF3lTG40i2viZiidrjXUqaYozxHR
	 W7WPp141QzxB0hx/AJ8QtgsU9yi7SrteWnzCD8I94iSj52ovyWq6TqvPWjcwVDUMd4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvCFGxKo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5FE606A680;
	Wed, 23 Dec 2026 02:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvCFGxKo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 933E81F000D9;
	Wed, 23 Dec 2026 02:36:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797993368;
	bh=GXWvn1fe/NFFdw8Afgv97SA7oZzglNyvfAsOoCLSs/c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WvCFGxKotlt6ywY7AwrSXNvG9UvV1oX9BHcEcfeCZeWuQUg3TTuWRBC/QRS3QjgVF
	 w/5mH32jC0GgkGtMVTpFNiXpUuAFDBwBkhXdE5t5SbiXmChYH7fNS1AhAelfPsOc6Y
	 jkLmVHIluVAZT1Pfr5PkSC2vlKOAjayKeqynmRVDaiGKuDJdWMXxhAx7rLefaBJhlp
	 BkCGGy4Q8lqHyEqfVBWKKilEiJM7Rl1Vs4Gr3J1aR6KWFTnxy9NtDWWMKHAmy9tXwC
	 NBfSQVjCHBoVecBMfDgns/gepE/UbvrOY3ar46TWY5K+vw90x6D/rPlaUwfHiBmLP0
	 OAevqgiHQOIRA==
Message-ID: <sashiko-outbox-285277@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] dt-bindings: gpio: waveshare,dsi-touch-gpio: Add
 Freenove panel MCU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhentao Lin" <173039613@qq.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <tencent_7A8CC8724B4BBD67F5765D0F6E7DA0B75307@qq.com>
References: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
 <tencent_7A8CC8724B4BBD67F5765D0F6E7DA0B75307@qq.com>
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
Date: Wed, 23 Dec 2026 02:36:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: gpio: overly generic compatible freenove,panel-mcu
  omits model
--

commit 294716db333b8e5ff81b9e8e4cc59ffa66414ed1
Author: Zhentao Lin <173039613@qq.com>

dt-bindings: gpio: waveshare,dsi-touch-gpio: Add Freenove panel MCU

This commit documents the freenove,panel-mcu compatible string in the
Waveshare DSI touch GPIO controller binding for the MCU on the Freenove
FNK0118C DSI panel.

> diff --git a/Documentation/devicetree/bindings/gpio/waveshare,dsi-touch-g=
pio.yaml b/Documentation/devicetree/bindings/gpio/waveshare,dsi-touch-gpio.=
yaml
> index 091e1fffcd476..bd57d5f9948fa 100644
> --- a/Documentation/devicetree/bindings/gpio/waveshare,dsi-touch-gpio.yaml
> +++ b/Documentation/devicetree/bindings/gpio/waveshare,dsi-touch-gpio.yaml
> @@ -4,18 +4,21 @@
[ ... ]
>  description:
>    Waveshare DSI TOUCH panel kits contain separate GPIO controller for to=
ggling
> -  power supplies and panel / touchscreen resets.
> +  power supplies and panel / touchscreen resets. The Freenove FNK0118C p=
anel
> +  uses an MCU implementing the same register map.
> =20
>  properties:
>    compatible:
> -    const: waveshare,dsi-touch-gpio
> +    enum:
> +      - freenove,panel-mcu
> +      - waveshare,dsi-touch-gpio

[Severity: Low]
Should the freenove,panel-mcu compatible string include the FNK0118C
model name (for example, freenove,fnk0118c-mcu or freenove,fnk0118c-gpio)?

Documentation/devicetree/bindings/writing-bindings.rst asks for specific,
device-based compatibles rather than generic names for components of a
larger device.  Since a compatible string is permanent DT ABI, using a
generic name risks collisions if Freenove ships other panels with
different MCUs, register layouts, or I2C protocol quirks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_3C94F3588A3=
C2BB563790CEA93BC85631C0A@qq.com?part=3D2
