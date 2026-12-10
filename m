Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917723;
	b=c/ACHGND9ZFLwN0L8GxTDnuwCmERVcNNuLbNXkYmOoW8shEbKbp7O7lwr9ktYwYPog7u
	 I0K23mm2ltHqLHLb1l9Io3YZwqYl87SoOyIQxHvkQeteCyN4GrCl6N28UyP5Dt28la/VO
	 ffAEQmC7p/dNVajywQ1tXESHrek83K8wiOyJoLo2Jdq3a23/0M2Mp9A3TDEyAeTY7zOtt
	 dPZYvnZV/gAIMsr8il/Setko7XtCX4CLwhAb80Dk0oDHeJNpr4u7fjOLsiyrddoXPc/Xo
	 96g1hkeuEXQ6Ron1GcMk8yAoXSVxxspXmnM7fiWWVuPJ717RSSERoD4VT85wDHVzNOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917723;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=apy/idSyaK/JJPp8FRioURrf6DWj0KQGjHqNwpOwXmg=;
	b=ZvAGwdDQMWPC5OyWzc295hASJB9fnZJjUbwYffTo+vfYdDhBeiJmZrzCcVl/NT9JooDq
	 arFi+ZbGB3Zghl4E20RUfxJgw6xLf9yOiQGjA1ukvciwhmW3o0jC2d+cIY2YJRz0USBFn
	 cz6yeaEomQvKj4RZNn8cfCksuHeftRZWzdcE56kRIO5Ghfyr9JaOhznXBtDb2Ogw9z4aU
	 tN+EQvIMfvFGvSPrmgzS9uU1bqHH441v9iWXBtmAqqpeImKPfPgwIcLcSjJOmbl4S+BLi
	 hDzduq3OggA1fMvf21bnFyYV2s23t9hiM97jAazPKZ3CmIHjvhoXSOclX92rseDZ+1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVid1fja;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A63606A325;
	Thu, 10 Dec 2026 15:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVid1fja
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 544AB1F0092B;
	Thu, 10 Dec 2026 15:48:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917723;
	bh=apy/idSyaK/JJPp8FRioURrf6DWj0KQGjHqNwpOwXmg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hVid1fja53Z/N9hycicHYnluDCUHv0HhZ6dmTFQM7YWMMl97vTLzgG+1+uXwUvZt+
	 jyzOItGLlcNFdmV+XYbwnYuiLHp2vDVDkXZfAt+q/LFDjPDaJT/odOIPAMWejRRZ5h
	 e1bVvg5syJRNIROQVmjRZSCDUi46Zt52oBMz6nXGdTe67FsUF1ES4V/SQLjml9rjz5
	 GNrUD+ShhJfwt+7UI+hj+SjWG+DIkmOrEwuRO1wzGx6wnSgZg0whsUySBYs297RI8p
	 KPLhiYiBD2IToVXTxmaMB4saL1b/TC4cOHzLQ0/PihfOxwzzulLsWrtczqeq/D33xy
	 1C/gL9Ro3bWPw==
Message-ID: <sashiko-outbox-261508@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/3] pinctrl: sunxi: dt: number the IRQ banks from
 the first one that has IRQs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pablo Mazzini" <pmazzini@gmail.com>
Cc: linux-gpio@vger.kernel.org, linux-sunxi@lists.linux.dev
In-Reply-To: <20261210152926.355111-2-pmazzini@gmail.com>
References: <20261210152926.355111-1-pmazzini@gmail.com>
 <20261210152926.355111-2-pmazzini@gmail.com>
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
Date: Thu, 10 Dec 2026 15:48:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] pinctrl: sunxi: sunxi_pinctrl_init_with_flags() ignores 11-IRQ
  A523 DTB ABI
--

commit ac9e08999eacbcbc44ba067d5d57f9657de5441e
Author: Pablo Mazzini <pmazzini@gmail.com>

pinctrl: sunxi: dt: number the IRQ banks from the first one that has IRQs

This commit starts IRQ bank numbering at -1 in prepare_function_table() so
SoCs without PortA number PB..PK as 0..9, updates a523_irq_bank_map[] and
adds a733_irq_bank_map[] to map them to hardware banks 1..10, and applies
irq_bank_map to the NCAT3 layout.

> diff --git a/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c b/drivers/pinctr=
l/sunxi/pinctrl-sun55i-a523.c
> index 001bd42afa3ef..9ebe0136d736e 100644
> --- a/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
> +++ b/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
> @@ -17,7 +17,11 @@ static const u8 a523_nr_bank_pins[SUNXI_PINCTRL_MAX_BA=
NKS] =3D
>  /*	  PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
>  	{  0, 15, 17, 24, 16,  7, 15, 20, 17, 28, 24 };
> =20
> -static const unsigned int a523_irq_bank_map[] =3D { 0, 1, 2, 3, 4, 5, 6,=
 7, 8, 9 };
> +/*
> + * The A523 does not implement PortA, but has IRQ registers for it, so
> + * the map has to skip them.
> + */
> +static const unsigned int a523_irq_bank_map[] =3D { 1, 2, 3, 4, 5, 6, 7,=
 8, 9, 10 };

[Severity: High]
Does this break A523 systems booted with an 11-interrupt DTB?

Commit 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add missing GPIO
interrupt") put the unimplemented PA interrupt at index 0 in Linux 7.2 and
7.3 DTBs.  Because sunxi_pinctrl_init_with_flags() always fetches DT
interrupts 0..9, pctl->irq[0..9] binds PA..PJ and never registers PK.

When a PB..PJ GPIO interrupt fires (such as PF6 card detect),
sunxi_pinctrl_irq_handler() matches it off by one and clears the next port's
status register via a523_irq_bank_map[bank], leaving the level-triggered
GIC SPI asserted in an interrupt storm.

Commit "arm64: dts: allwinner: a523: drop the PA GPIO interrupt" later drops
index 0 in-tree, but shipped 11-interrupt DTBs stay broken, as do bisection
and separate pinctrl/DTS merges or stable backports.  Detecting 11 DT
interrupts on A523 and skipping index 0 would support both DTB layouts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210152926.3551=
11-1-pmazzini@gmail.com?part=3D1
