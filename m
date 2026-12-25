Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157520;
	b=B03j4LKPhEQ8i++5eQvXaWGNm+3NzbCaukyIPC02eX4zl8p7JDFTEv8vOGVzjxWiJb7R
	 iO8hpsUvPE+ExvtsZL+EHgQghLdWjz3eHHqGNt17Z8229mb4yNsIiNfpK3HNa2ej40MHg
	 p5ZK1hfRh8tcIOD30HLygVGopC7zR2ot2Nz1S6Og3qZCEXYLUjP1+fMcdOeD1lp/0quag
	 PAgfhMcttOMd+M2gw15OfQgDq9kHpu6R8hM8A+RCWlyYlm6EWNCBVyGxI5MTJbAmEGQlZ
	 ZxQAzb2HJwn2vBhVExANcIyaVf6K7faZjrEqNlLUtqFSaQyM9NhpIUzDGOgRGbvVh6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157520;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ggP5OZE685yysdjwMGSi9yZYSsEP+d5KvUVqLfB3XRY=;
	b=DHlbfj+p26e0i7x+WRfVl/3jM8tV3DYDaLn4Le1fnsYkTwMfiQYw8dNqydPkCkCs9IWZ
	 jKwcvFY4Ec1e8iooXNOMy0KokSr/nh57GxAXZPpeCXc+13mU1gBfL1DrkoLPE9NYSzd4u
	 63x0+3WVxPSWukW/GXMqUpNCAkfbULpH5y+L1JV53+x/5Sbp12fzMwytP1Xn9KXO6U4T9
	 d97Fl7mZ+nHGyy0vXDXJWIcVT+Z0/8tuDV/kErVcFgkalHX10AwO4WEsYfum7t4F8JN8F
	 H1gWR+0oQs5zsZ3VexCsL8B3WXFEx+YwQ86yygGr8OzZpsDwRshmcMypXbN7S12VC7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXoPj6te;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C71F606A31A;
	Fri, 25 Dec 2026 00:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXoPj6te
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EED7F1F000D9;
	Fri, 25 Dec 2026 00:11:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157520;
	bh=ggP5OZE685yysdjwMGSi9yZYSsEP+d5KvUVqLfB3XRY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QXoPj6teQKW56pjWgkaLUVQoqUH9wEC7Tn3G2phmBJnpPJI2N1Vybl/zjQ223F/Cq
	 Zv9dFRdCdJNDc3lduZSm9Pk4dSDWZwnnr1GLPpJUsG7lXCxoIjiQmammCA5YhInwou
	 m1ylSMl1dc5Cm3l5MU0S45ALHLhH1bxQPgGUJc+oqPAlQLOed9z4xQpaBPx+VLawTI
	 NAKohOZEuSh5Ivt5d0K3IFOyZ5wCN32gHZPFQ8WkU2SG3hflgNabbigv+Zc8vgoW1t
	 cq/IcSFLKvB47Vc1jt08k8F/BM0WWhKZLd73IHO60W7NWDefPgVTiRnTZLK0Xf9Fot
	 ZMU9OOKvU5VtQ==
Message-ID: <sashiko-outbox-287767@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 06/10] ASoC: rt5677: Propagate register transfer
 errors in DSP mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261224235131.607267-7-mauriziocasciano7@gmail.com>
References: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
 <20261224235131.607267-7-mauriziocasciano7@gmail.com>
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
Date: Fri, 25 Dec 2026 00:11:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: rt5677: missing Fixes trailer for register error-handling
  fixes
--

commit 960d52c1f62bb9883f72a53a9b8ed4ebcbbae3d6
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

> ASoC: rt5677: Propagate register transfer errors in DSP mode
>
> The GPIO callbacks rely on the volatile GPIO_CTRL2 register to
> read the pin direction and output level. A failed transfer can
> currently look like a successful read, so a consumer can inherit
> an incorrect state or a subsequent write can modify other pins.
>
> Check both DSP data words before assembling the result. Return
> errors from direct access, private register selection and data
> transfers. Also propagate reads on the physical map outside DSP
> mode, as the write path already does.
>
> Sashiko identified the DSP path. OpenAI Codex assisted with the
> implementation, fault tests and commit message.
>
> Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>

[Severity: Low]
This fixes silent swallowing of register transfer errors in DSP mode and
non-DSP physical regmap reads.  Should this include Fixes: tags for the
commits that introduced the unchecked transfers?

  Fixes: af48f1d08a54 ("ASoC: rt5677: Support DSP function for VAD applicat=
ion")
  Fixes: 19ba484d7b15 ("ASoC: rt5677: Use specific r/w function for DSP mod=
e")
  Fixes: 6fe17da00ba7 ("ASoC: rt5677: Fix the issue that the regmap_range "=
rt5677_ranges" cannot be accessed")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224235131.6072=
67-1-mauriziocasciano7@gmail.com?part=3D6
