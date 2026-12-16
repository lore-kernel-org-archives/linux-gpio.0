Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414110;
	b=sHUiFcKYJFekUeY3C8KLuKTBKEtBFTArGAWN0DyGm719J1rl82RZ05/RgYgYXZE0306y
	 rGaV3rSgJNJgC8cXjbkNYj0l1DXLFpZQ/0pi7W9f7PbUMv1/iJNyGH5WOkHR8QAFITuLv
	 RoL3iuIbFmQWO0gHm5onmzXdPOgMEPuKdAY3j6fxo3BhEOjcLZTwyhvoOpEunW01NKfYV
	 KODbQ6h+CDs0EBRIZj6BVi8ot6HfJ1KLOsTw+124jPfTXtUcWhrPqT0V1DVB34+9onNfF
	 vOdhMCvXEYTCfQYNR8N1WF91CoKC5uQNV5J3istV8Cij475Xt3bsy+rL4rwW//Hr2Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414110;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l+wu1DIJJWQNr2cRmZWxyToRx0WhuLDcGum3bMp01K0=;
	b=13F2XSQ4q4WgLjFAAM/XlcYaqMyGbr6WpoK8EKGa4/8v9vo/UiaKAaFIWVK8jxHzFX6J
	 omsr4LOFQtw5pws6qhmYd9ya4fKirI7EjPYjTg3fGDmLm2GI0yHxSmA9mUuKTnEB5Drzs
	 jkyMTphD+tpgoFjZTYLGHMBrPoOu/3mZAEbuY6JVa4UG2W/PSJv+z0xZCbtbaHuVkBY6d
	 sTdbdawkvSAafSFY3EZKT6gWklE86Yn88e+6Mz0ZYPbEW8OQtLeZIokd4y2q5iN6Q8klg
	 pZI29nbl1Yln9rkIVqS+2m/BL+2Q5IZ1JwWlsskwoUl3Bmv7RU3v/6XJWYTPf66Qj2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=agqib7Po;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E8B1606A31F;
	Wed, 16 Dec 2026 09:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=agqib7Po
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B83671F00936;
	Wed, 16 Dec 2026 09:41:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797414110;
	bh=l+wu1DIJJWQNr2cRmZWxyToRx0WhuLDcGum3bMp01K0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=agqib7PoDwFnwt3rD8OIdoFA2oJz31NPrpaie32uNG4FJUSQzuxZW4JG5LvUiBXGF
	 OnlmkQnvn3AIgh9EnsK7GrVepx2jmDirVrrDC90dLL02Epqz/mUxHe74iXW5OjXS+X
	 2TNI8vsBkoVrg+Ojg7lzHgjjjufT8MHGhCQ7ipMf6CThvB3n6DTo0EhRw0gjlPfaSj
	 cMMNWI2DT7CB5b5b9rpVFGjldKNMNbUwC3t055w1SKeA6C+fo4q9Nppt5zpW2BlWsE
	 llGeQhEEoYM8dx6e0LS1iIwjRgO0RRSXayWlCegYaf/n9lStMqq5kIO48UINfIq7i+
	 haDw+uiAU7kug==
Message-ID: <sashiko-outbox-272659@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: Add SigmaStar SSD20xD pin
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216093224.1123412-2-angelo.compagnucci@gmail.com>
References: <20261216093224.1123412-1-angelo.compagnucci@gmail.com>
 <20261216093224.1123412-2-angelo.compagnucci@gmail.com>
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
Date: Wed, 16 Dec 2026 09:41:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: pinctrl: wildcard family compatible
  sstar,ssd20xd-pinctrl
--

commit d9e3cc3105d73ba04c19f38ac9fb05ded9eeb267
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

dt-bindings: pinctrl: Add SigmaStar SSD20xD pin controller

This commit adds a Devicetree binding schema for the SigmaStar SSD201
and SSD202D pin controller and registers it in MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinc=
trl.yaml b/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.=
yaml
> new file mode 100644
> index 0000000000000..a59ba5bebb3f1
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml

[ ... ]

> +properties:
> +  compatible:
> +    const: sstar,ssd20xd-pinctrl

[Severity: Low]
Should this compatible use a concrete SoC name instead of the wildcard
family string sstar,ssd20xd-pinctrl?

Documentation/devicetree/bindings/writing-bindings.rst prohibits
wildcards and device-family names in compatible strings and requires
SoC-specific compatibles.  Once merged, a compatible is permanent ABI,
and a wildcard becomes ambiguous if another variant bonds different pads.

Sharing one dtsi between SSD201 and SSD202D does not require a wildcard:
mstar-infinity2m-ssd20xd.dtsi already uses sstar,ssd201-smpctrl for both
SoCs.  Naming the compatible and schema file after one concrete SoC,
such as sstar,ssd201-pinctrl or sstar,ssd202d-pinctrl, avoids it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216093224.1123=
412-1-angelo.compagnucci@gmail.com?part=3D1
