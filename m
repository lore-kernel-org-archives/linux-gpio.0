Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707179;
	b=O9OJ+pPum7Ov7S6Qy1D8CPULTBp5VVILgSL2ClhUDjC65HuXq6pTqHkv8Cl1WqkM1g/1
	 rqaKzl1dumSduWFwMwPux2NeIA925zPWvzm/A3XOkMzJ8fPirNQYfrFkVsYr5ucXZ2KBn
	 7ZUUmbS0BpG19AefsbrmmtkSmp5IFW2vZyQqzcw0BfiRrZrBFN7x/PcWg1DdIS71shTiR
	 Cp2E1+5bKtL3lbM1iq/MHVDmAeJ74bhFGGdABu0JCyJyJowH0jq2VT/YiYiOcYqmk1vNw
	 VWjd/UG4UjeJ5X3xkQsBlGBN4+DbvG85l55trqDchdmEh6btGZRvYrMkICSQD+cO7xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707179;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t3ytgIB7I2jp5cFo1w4HVidKYxR2zZZYdQB8kUiC6kA=;
	b=NFgsBhe1S/BljsXnPk4n6kLJ0GmQqhBaj68+5aX6LbdJcTjv5L514K2GsRNih0aPYh+P
	 oijUvZ/npV3fTYuCrwj9OsTEhN0+VTPNBFvsIJYCN1Lbd13KsqJzuU6OOkG8ILmTrqmQ4
	 q3Rnclfuc71gOSnwlGnhE3yf7xu3ZdshX9NPynu7xAxzkM4poThTpgsGKCnFu18s4ZiTG
	 7/B2iCJGa4g2u5j3GMJ3YBLgISMPbvfq0lUH0a2d2XDbo4ZIEyfGzdXJ07wteuohXWLcn
	 75Wrqtwbzs0fYtLFddvQ21YfcO4WFMsQqRFTaAYvTKaRhE/lbwv1jbmhO5wTpMmtrcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVURpwyU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63494606A31F;
	Thu, 31 Dec 2026 08:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVURpwyU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B80201F000DA;
	Thu, 31 Dec 2026 08:52:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798707178;
	bh=t3ytgIB7I2jp5cFo1w4HVidKYxR2zZZYdQB8kUiC6kA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aVURpwyUrkxfyghE1fhsDjDFzNW2Yy2gr6V7Rd6hFU7SE4EB+yUkbOrujjDEkKc6f
	 5cQ9+koJQZt5YQ/KrBZ/JpV3aqQaNQyWUQNdq9wiiCUxjRrcYmh61aoTrXmCYL6R3X
	 Qcej6WgUzDc0ggP5nIpakBUZYgo1lp2n9nbC0PqZyvmMnF1C8bGbTEqlptbF/lNOlc
	 fWlkVznLeXVe+H2FqluJ8oCnM+0WLteNbuedF6NdrilQBc45weLpz5sWCG6+NapdpI
	 G7wpi4dttq0Y/mQtgiO3/jHHbKn/fAyJIxbPDmYkFPJBevube/6Tz0Mu4uf/mVXjrX
	 lBh3oE1H10iyQ==
Message-ID: <sashiko-outbox-293759@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: pinctrl: ambarella: add CV75 SDIO
 IOMUX registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Long Zhao" <longzhao@ambarella.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-b4-cv75-mmc-pinctrl-v1-1-0584847679f4@ambarella.com>
References: <20261231-b4-cv75-mmc-pinctrl-v1-0-0584847679f4@ambarella.com>
 <20261231-b4-cv75-mmc-pinctrl-v1-1-0584847679f4@ambarella.com>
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
Date: Thu, 31 Dec 2026 08:52:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: pinctrl: ambarella: reg-names uses unordered enum
- [Low] dt-bindings: pinctrl: ambarella: reg lacks positional items
  descriptions
--

commit b5fa73730b64e157c2870f3f52e76981f1191cf7
Author: Long Zhao <longzhao@ambarella.com>

dt-bindings: pinctrl: ambarella: add CV75 SDIO IOMUX registers

This commit extends the Ambarella CV75 pinctrl binding to allow an
optional second register window for the SDIO IOMUX block and adds a
reg-names property.

> diff --git a/Documentation/devicetree/bindings/pinctrl/ambarella,cv75-pin=
ctrl.yaml b/Documentation/devicetree/bindings/pinctrl/ambarella,cv75-pinctr=
l.yaml
> index ee464a0f80d9e..6e8706cde1001 100644
> --- a/Documentation/devicetree/bindings/pinctrl/ambarella,cv75-pinctrl.ya=
ml
> +++ b/Documentation/devicetree/bindings/pinctrl/ambarella,cv75-pinctrl.ya=
ml
> @@ -23,8 +23,18 @@ properties:
>      const: ambarella,cv75-pinctrl
> =20
>    reg:
> -    maxItems: 1
> -    description: IOMUX registers
> +    minItems: 1
> +    maxItems: 2
> +    description: |
> +      IOMUX registers, optionally followed by the SDIO IOMUX registers.

[Severity: Low]
Should reg use a positional items list with per-entry descriptions
instead of maxItems: 2 and a free-form description?  Listing the IOMUX
and SDIO IOMUX entries under items with minItems: 1 avoids restating
optionality in prose and lets dtschema derive maxItems implicitly.

> +
> +  reg-names:
> +    minItems: 1
> +    maxItems: 2
> +    items:
> +      enum:
> +        - iomux
> +        - sdio-iomux

[Severity: Low]
Does using items with an enum allow misordered or duplicate reg-names?
An object-form items schema checks each element independently, so
dt_binding_check will accept "sdio-iomux" at index 0 even though
amb_pinctrl_probe() maps the main IOMUX window at index 0.

Using a positional items list (- const: iomux, then - const: sdio-iomux)
with minItems: 1 would enforce order and uniqueness and imply
maxItems: 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-b4-cv75-mm=
c-pinctrl-v1-0-0584847679f4@ambarella.com?part=3D1
