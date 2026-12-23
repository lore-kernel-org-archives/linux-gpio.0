Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022874;
	b=q6UxzFf14nywZKtso5Mpljci5SKI+OsCNq+uTccnnrBbLemXCsbIc1+PplSeWCPyvOyN
	 ldu07/siwI5CPG18tZeabTS/v4RHg4gUJ38I/zfR3r+LxGsx44eAe569LsdTDiNLXVEp/
	 Wu7AbVVMZCAEC4cX7U51fPEt9y54W48+POYWze7oBF7fWsLgG/SU9Io9astzZoB8D6NKk
	 Zdj3jH4yAc9qQegDl5Cw258dP4LBrNiK+o/KjlBuNPdfF0JJzgPq6Fo6NJZzs/U/elYkr
	 tT6XBgbILC3xUYnYutnynRrrJtZqeluemmWEb2nliZl3+cg/loGloWzIVFdXBiFbUaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022874;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JiwijQX2s/1QHJZOvxPB5IxOcdwFfZi43Z2ai1sKFD4=;
	b=Ah+7BBnuiLbgea70K46D9st0lsgyZlnORXC3tlfRsU4YLHRolcR6b1xxpb0IzFBhVbFv
	 Iz/hroD9tAIBAZF9ntf85Gr2UOYLJIpm3bQILlX/khIB015/oD5/6necvk4cTymW4tPst
	 +2vqdI4vUuFAgmN5hXJi3/Uj6oGQA7d4kEBtDZhYDZ2ArgiIW+9dpRZ3QUH6lGZJw/Jw1
	 cGxUOxgAjlwvJgp1E+Ss8g95LYSeEO2hIQO51k3U9ug1v5uEFdXPe76GkCCQIXHkGy0pr
	 FsT5FahZLAm7LdBy6gvTz/LCXuulnUGqKDtLD9Z3MGI6vWwH5At9j+3oSjZeg0udOoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5eVPUhR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC408606A31A;
	Wed, 23 Dec 2026 10:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5eVPUhR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09AB11F000DB;
	Wed, 23 Dec 2026 10:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022874;
	bh=JiwijQX2s/1QHJZOvxPB5IxOcdwFfZi43Z2ai1sKFD4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H5eVPUhRv2j8eUDpYObM7L2ZNU5AVu/wg4Byp+5Jg1GwQkavkhpjZB3nQPTiEwF8Q
	 14zPDugPmMcnMES0aop/3Oe9cI0dF1DupVyvy47rwlV4anJmwsT/zapMYgBc+2KE90
	 eYRZAOHej3yZ+6KoCAnAoOeDuT6v0CHS2E1kNGN3dZritPnAIUjFLCimp1xQTdKJFZ
	 PvzphBMbrQdnLXXwPqP3qsOQVWDaJ9QCvZVlW12gJI1p0Qm81q5xQH48fh2DW181QJ
	 49Iv5qVvFs17qQcLPu2iGbeZwZeqtE5v6KOlZhBgHYs6LpN/qHjwj8vWDvi4U0zMi1
	 fWuY+eumlZ0fQ==
Message-ID: <sashiko-outbox-285931@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/3] arm64: dts: imx8x-colibri: configure ENET0 pad
 compensation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Francesco Dolcini" <francesco@dolcini.it>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261223104142.130916-3-francesco@dolcini.it>
References: <20261223104142.130916-1-francesco@dolcini.it>
 <20261223104142.130916-3-francesco@dolcini.it>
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
Date: Wed, 23 Dec 2026 10:47:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: imx8x-colibri: missing Fixes: trailer on ENET0 pad
  fix
--

commit bf367e7147d553efc52f2f6790a6d32e9258f0a4
Author: Francesco Dolcini <francesco.dolcini@toradex.com>

> arm64: dts: imx8x-colibri: configure ENET0 pad compensation
>
> Configure the ENETB0 and ENETB1 compensation control pads for 3.3V
> operation.
>
> On Colibri iMX8X the ENET0 RGMII pads used by fec1 are tri-voltage I/O
> supplied with 3.3V (VDD_ENET0_1P8_2P5_3P3 and
> VDD_ENET0_VSELECT_1P8_2P5_3P3). For 3.3V operation the i.MX 8QuadXPlus
> datasheet (IMX8QXPIEC Rev. 1, Table 30, note 1) requires PSW_OVR =3D 0 and
> COMP =3D 0b000 in the associated compensation control register. ENETB0
> and ENETB1 reset to 0x14b0, with PSW_OVR =3D 1 selecting 2.5V operation,
> and with that value the link comes up but no traffic passes.
>
> Ethernet works today only because U-Boot configures both registers
> before Linux starts.
>
> Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>

[Severity: Low]
This looks like a bug fix for the missing ENET0 pad compensation
configuration on Colibri iMX8X.  Should this include:

  Fixes: ba5a5615d54f ("arm64: dts: freescale: add initial support for coli=
bri imx8x")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223104142.1309=
16-1-francesco@dolcini.it?part=3D2
