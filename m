Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304695;
	b=kUtg2deVRs/WWo/VYou8hHutCiXq5NmPq3Z11bUvqmvDbo2NAV/Zn9tFuQomhz5xCeYo
	 vNxPA4ZsbgH3sTryi4EwBeKcKZhY/zstvQghJ+q6vSFs3BSkgshbHxiN3jYZyrDLKSuHZ
	 g4xDQ3doEc08lRysx2pvwA+gKiQHXztMt4ER3kLhM3A067SbdWKzLg4OCekpsWnueMe6I
	 s8ckTVno6N07L5kdOyQWAIjm0STNEnzmWyIJlyRPmkdx24oSi0MPUBlW/53tydw4smJat
	 lidRIGh72y8ob9mV3KKZLd+7pihEjzjhMqrK/jd41Dk89eWNmDyI8oITZmuHKCt9qSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304695;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=txcsPLl0ZdHldW7Sw+DqJqC8H4o6+DhGKeefI/S40zE=;
	b=1P83k9AFoKsgkkngRW+/DudsytGfBy15Ab4P1f7G1CwylTLQrXwCukCoAndoNo/OGm2/
	 m37x3KMEDL86/VXdaMedQkmvOnt+HP9lYuGbq+tQPh9vWWSIfo5wnv6eLmPu61d/9uVtA
	 CfwJ3jA0TmsKSMRjrEW2nv5GyuUicVVS1ZKLgsqFCjVNCUoC9D5faGbEj4qSVovKkmfeY
	 9Lsccoxi50jNlYpBhwoDgqVjSSTaAe9lLypw2vaNI2W8VgAfEKqyGXqkCGSA7pPOfrzLI
	 JqTHOcMbfCsB5/G8ECVA2Ve4U0EHGUWIeLycSklXvlId9Ai6QJ548e/xFFY6xWxt4tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hBtwvMbb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035B9606A31A;
	Sat, 26 Dec 2026 17:04:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hBtwvMbb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D42E1F000D9;
	Sat, 26 Dec 2026 17:04:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798304694;
	bh=txcsPLl0ZdHldW7Sw+DqJqC8H4o6+DhGKeefI/S40zE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hBtwvMbbYexc41d0B+60I9kBXR5zUiGB+a2k5k28gJquAQCgFeiFyX/9oBBctj66l
	 LjJLXGX9qG/XiblX6zd9F6gYEnvJhifEZYuImS59RvuXn6N/0CfaWypuD/hhvfipji
	 uPGQSYmsfg76rwqQTfI2W9NC7Ynk2bH/Kjfyqpu9N/tIpvD0q3C2CSOK2FBpkjx81n
	 YrSNoCaInANtQvrUk0vyifh/XTacRHy9HGwDbUy6oy93P/mcrcpS4giaqYR5mloakP
	 wgbkbkvuz97fd9I2YnPDFlxQMl3xm/9EK+kVaQIt69jwFeC/jn1mfZkUv8AzBnkF4z
	 Dj4lOk3D+KrBQ==
Message-ID: <sashiko-outbox-289107@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] dt-bindings: pinctrl: samsung: Add zuma and zumapro
 pinctrl compatibles
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trijal Saha" <trijalsaha2012@gmail.com>
Cc: devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226165841.95848-2-trijalsaha2012@gmail.com>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
 <20261226165841.95848-2-trijalsaha2012@gmail.com>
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
Date: Sat, 26 Dec 2026 17:04:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: pinctrl: samsung: inverted fallback order for zuma
  and zumapro
--

commit 4d700fe730aee4c86ceab5a41e3c836d5a962dc1
Author: Trijal Saha <trijalsaha2012@gmail.com>

dt-bindings: pinctrl: samsung: Add zuma and zumapro pinctrl compatibles

This commit adds the google,zumapro-pinctrl and google,zuma-pinctrl
compatibles to the Samsung pinctrl DT binding schema, with
google,zumapro-pinctrl as a fallback for google,zuma-pinctrl and with
clocks required for google,zumapro-pinctrl.

> diff --git a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.ya=
ml b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
> index 7e49ca7b560a9..b2c2587d5971b 100644
> --- a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
> +++ b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
> @@ -34,35 +34,40 @@ properties:
>      pattern: "^pinctrl(@.*)?"
> =20
>    compatible:

[ ... ]

> +          - google,gs101-pinctrl
> +          - google,zumapro-pinctrl
> +          - samsung,s3c64xx-pinctrl

[ ... ]

> +          - tesla,fsd-pinctrl
> +      - items:
> +          - const: google,zuma-pinctrl
> +          - const: google,zumapro-pinctrl

[Severity: Low]
Should the fallback direction between google,zuma-pinctrl and
google,zumapro-pinctrl be reversed?

zuma (Google Tensor G3) is the older SoC and zumapro (Google Tensor G4)
is its successor, and neither compatible exists upstream yet.  Per
Documentation/devicetree/bindings/writing-bindings.rst, fallback
compatibles should refer to prior implementations rather than newer ones.

Having the older SoC fall back to the newer one locks in an inverted DT
ABI: if zumapro-specific features or quirks are later added to the driver,
they cannot safely match google,zumapro-pinctrl without explicitly
excluding google,zuma-pinctrl.

Making google,zuma-pinctrl the standalone compatible (and matching it in
the allOf clocks rule) with google,zumapro-pinctrl falling back to
google,zuma-pinctrl would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226165841.9584=
8-1-trijalsaha2012@gmail.com?part=3D1
