Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576714;
	b=vZMBf+Sts1PlFpK2+uvrn03UNx4Gzcaz1T71LwHVAk66GKQ7alpynXImycp1DX6ZXQoC
	 K9CiNNHPNuZWEorT54zJRbykngkL6DiKxoklCDW86hyhWmCQGznQfK9eZXbbYNlY3XAxY
	 aBs7IWvlzgCFVuh7M+de733CKwPzHQMrmvxuRUzttVWcDAkkvt6IdiqMC/wgrqx1PVuVz
	 UU0ieYbgBOFocZEK151nq311tCHi0M4dKcCvdJqFKpYy0u7E2HbP6QI319bzkkuNw4pSK
	 5gN+egMj5qNnRS4HlM211+sjFUsrU18K7b1cFeh98DCaNxoHe6XZW/XopdQfKin0jPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576714;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MM9sKmLm7M22guZo1y9A/YTossKdkjgZjCfhGgQ0NVs=;
	b=OwdLW2ZWOnmHsfhJO6VYyoLPAH8QFIJAXhxCs3XI8tFgolpHBYaqHd9je2uKyktTk1S3
	 kkBwKLi+hPwu07g74WsAmc6JK/hqtphzwhxr26A6IbNgXVtvW4yrhe+OVHyWZu42qKp/c
	 W/SWZFoXTcTDNg13oC24ZkZvvTPfTSwzXfwrglFKKHPtnr+J7M8jBuFVU2g/MktpN1MJ8
	 ghUq7CoUsUOR1IGOC3VUzSVA/9Q0LN8P5eOzmtM3fLGCrqRnzkl0SJm8Cz8Pw52KHQE4h
	 5XgwbbTKp9GnlyxI8NTrmqx/kBWk/WcCo0vdSAR9UgW06wtlq9ILJkTJXD0SCZEAB0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3+prMYB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C37D4606A335;
	Tue, 29 Dec 2026 20:38:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3+prMYB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F65A1F000D9;
	Tue, 29 Dec 2026 20:38:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798576714;
	bh=MM9sKmLm7M22guZo1y9A/YTossKdkjgZjCfhGgQ0NVs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S3+prMYBomY3y+SAQfbtE9QDv1Jh7hvddtb3wzVx7aGQE4W2vO+ckZPchjpfLzgYA
	 oE9VDSsPoZMTgfiZvMUu4Oqz0YzJEJI5NR6k2Hl2jVQ7EmOtqUrgy+CVe9hCmTE+Dn
	 /uT/ecWZX6VCh5nSSkIoaUkGvIgjbk5HfxuUv9z9ZNmeLufDSDEDnHC2ldpwv6pKgb
	 BwtG1j9ZNbM4ZOPMoUf0JB5XgmrOXaQ88VaT9Hf8g6Jd1Puyfe6mo+FlfWuKnu+6d2
	 OFDeIrl+tJ9O2Zo9byIxDGFxF6HzmI9GLGVMM6CgtMz9rwv4DYwfHfq8w5mnEPuj8Q
	 iG4+WHzLUvNdA==
Message-ID: <sashiko-outbox-292071@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/6] dt-bindings: pinctrl: samsung: Add gs301 and
 gs401 wakeup-eint
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trijal Saha" <trijalsaha2012@gmail.com>
Cc: devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229202627.735341-3-trijalsaha2012@gmail.com>
References: <20261229202627.735341-1-trijalsaha2012@gmail.com>
 <20261229202627.735341-3-trijalsaha2012@gmail.com>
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
Date: Tue, 29 Dec 2026 20:38:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: pinctrl: incompatible exynos850/exynos7 fallbacks
  for gs301
--

commit 42b40f3c38d07b8fe26c71108cbc738c77cb4c0d
Author: Trijal Saha <trijalsaha2012@gmail.com>

dt-bindings: pinctrl: samsung: Add gs301 and gs401 wakeup-eint

This patch adds wakeup-eint compatibles for Google Tensor G3 (gs301) and
Tensor G4 (gs401) to the Samsung pinctrl wake-up interrupt binding.

> diff --git a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wa=
keup-interrupt.yaml b/Documentation/devicetree/bindings/pinctrl/samsung,pin=
ctrl-wakeup-interrupt.yaml
> index d5200b04a1dd9..9b2b52ac717db 100644
> --- a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-in=
terrupt.yaml
> +++ b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-in=
terrupt.yaml
> @@ -48,6 +48,7 @@ properties:
>        - items:
>            - enum:
>                - google,gs101-wakeup-eint
> +              - google,gs301-wakeup-eint
>                - samsung,exynos2200-wakeup-eint
>                - samsung,exynos5515-wakeup-eint
>                - samsung,exynos9610-wakeup-eint
> @@ -56,6 +57,11 @@ properties:
>                - samsung,exynosautov9-wakeup-eint
>            - const: samsung,exynos850-wakeup-eint
>            - const: samsung,exynos7-wakeup-eint
> +      - items:
> +          - const: google,gs401-wakeup-eint
> +          - const: google,gs301-wakeup-eint
> +          - const: samsung,exynos850-wakeup-eint
> +          - const: samsung,exynos7-wakeup-eint

[Severity: Low]
Should google,gs301-wakeup-eint and google,gs401-wakeup-eint declare
samsung,exynos850-wakeup-eint and samsung,exynos7-wakeup-eint as fallbacks?

In drivers/pinctrl/samsung/pinctrl-exynos.c, both fallbacks bind to
exynos7_wkup_irq_chip, which writes a single PMU register at
EXYNOS5433_EINT_WAKEUP_MASK (0x060c) instead of gs301's two registers at
GS101_EINT_WAKEUP_MASK (0x3a80..0x3a84) and overflows its 32-bit wake mask.

Because software cannot operate gs301 or gs401 wakeup interrupts via those
fallbacks, this violates writing-bindings.rst and locks invalid compatible
chains into the DT ABI.

As in e1564d6f9349 ("dt-bindings: pinctrl: samsung: correct ExynosAutov920
wake-up compatibles"), google,gs301-wakeup-eint can be listed standalone in
the top enum, google,gs401-wakeup-eint can fall back only to it, and
google,gs301-wakeup-eint can be added to the allOf rule forbidding interrup=
ts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229202627.7353=
41-1-trijalsaha2012@gmail.com?part=3D2
