Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265107;
	b=dLyKkHzrvfUA9mhgha6rAZ6EF5CTL+fxnxeNKOycxZtK8JFOC7yRoDL0HIUXs81bmo7+
	 fD0CwbHY8sXWI/j4uZHjQtWcNBh3pk7vxgvahav5HRMZLOMow6mz2Pr59nL5pg7cDyLjV
	 FrbJzqP10wGhfTBWd8ora0SN3NjA8qlqlnka8Mw64+zMB+WayDDrndnCSvySf2pjni2Ui
	 OYCNucf2bW44J6PejSF1DbC9YMIvZ9XT++N6eQXANxbygt6xX/l80ICKYlkTEdYBLcXG6
	 K+v8+l/YhbS+MGpJqnwEC9pjUiyLgNVeQLhuvN8qUKZlaUsyTf0jnoe4nd7Z/1AZdlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265107;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q7Iglj6lDX1NuvNgO/EL2CwB2FS5MAaf0JhGNldVP3o=;
	b=XtJcftuHStkpYnYpBJDd/2E5Bhb0BMX6bt4gZW3vQIuqhEirlcTBgm1to9cCV0py+E9X
	 VE1aUexevpMwewvzYhCx41Ui6aXPFpztqfL6/xCJAL2EKuFbbhhiIQIPGct2RHe5mFmhi
	 VhMHNmDPTJXN2SafsfZg+ECFUS79c7PkGATE9ZiqVolnX9v6fajasQMVA8U4ydsmFKaGX
	 PzwNaw1DAIC5F027RsYR660qf+K6ARsV5GjZUuloVgHQEZuFr3z8OFyLRtNPZd4DluH1g
	 9gdpckn6cl5VRJD3VanZlVCuAROLHnqWqWpcq/rlu/F4hwqUBug6e/HGbqHVdsnzDIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUZbqzk9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3287606A329;
	Mon, 14 Dec 2026 16:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUZbqzk9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 887011F00936;
	Mon, 14 Dec 2026 16:18:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797265106;
	bh=q7Iglj6lDX1NuvNgO/EL2CwB2FS5MAaf0JhGNldVP3o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DUZbqzk9d3Zij+RMFf+Pa71iqOzGmKut95D2sPQbAhA7lhVtEk1y+JReJi/4H3LyF
	 hUsyRuK7R86KdI+Y+r6lDHIsk0SG+7deMtbM2rfRGCfpi2DqxpgAB1bW8jNZN1JH/Q
	 CucM6DOGYXDMmTvrnDLqrynIfjMx/FIvFw7p4SjvBHK96epmcWGNnmZEne6fsdY+nA
	 M+c3/tZgPKK24TrXzf8ZDuBd3o0sw+5KjMqSLGbXaY5KXf+HZ6n/UTrtFduG7Am32N
	 /7dkKbx+aUxKwBuHpV1NGjSYWJXJ57dlx5UhVIb5RqUK1MoSkFQYe4qPfQPk90gLhv
	 0TjEOK3jWbATQ==
Message-ID: <sashiko-outbox-268983@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: document the Camano Top
 Level Mode Multiplexer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aditya Choudhury" <mail@inferno0230.in>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-camano-pinctrl-v2-1-bbc722e61a6b@inferno0230.in>
References: <20261214-camano-pinctrl-v2-0-bbc722e61a6b@inferno0230.in>
 <20261214-camano-pinctrl-v2-1-bbc722e61a6b@inferno0230.in>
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
Date: Mon, 14 Dec 2026 16:18:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: pinctrl: inconsistent mirror suffix naming in
  qcom,camano-tlmm
--

commit 38d55c5df3b669ea8e6ac1378a68435019ea66fd
Author: Aditya Choudhury <mail@inferno0230.in>

dt-bindings: pinctrl: document the Camano Top Level Mode Multiplexer

This commit adds the Devicetree binding schema for the Qualcomm Camano
TLMM pin controller.

> diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,camano-tlmm.y=
aml b/Documentation/devicetree/bindings/pinctrl/qcom,camano-tlmm.yaml
> new file mode 100644
> index 0000000000000..8c65ed749f09c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/pinctrl/qcom,camano-tlmm.yaml

[ ... ]

> +      function:
> +        description:
> +          Specify the alternative function to be configured for the spec=
ified
> +          pins.
> +        enum: [ gpio, aoss_cti, atest_char, atest_char_start, atest_usb,

[ ... ]

> +                gcc_gp3, gp_mn, gp_pdm_mira, gp_pdm_mirb, grfc, host2wla=
n_sol,

[ ... ]

> +                uim0_data, uim0_present, uim0_reset, uim1_clk_mir_a,
> +                uim1_clk_mir_b, uim1_data_mir_a, uim1_data_mir_b,
> +                uim1_present_mir_a, uim1_present_mir_b, uim1_reset_mir_a,
> +                uim1_reset_mir_b, usb0_hs, usb0_phy_ps, vfr_0, vfr_1,

[Severity: Low]
Should the uim1_*_mir_a and uim1_*_mir_b entries use _mira and _mirb
suffixes instead?

This schema already uses gp_pdm_mira and gp_pdm_mirb without the extra
underscore, and other Qualcomm TLMM bindings such as qcom,milos-tlmm.yaml
name these functions uim1_clk_mira and uim1_clk_mirb.

Since function names become Devicetree ABI once merged, aligning them here
and in commit "pinctrl: qcom: Add Camano pinctrl driver" now avoids locking
in an inconsistent naming convention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-camano-pin=
ctrl-v2-0-bbc722e61a6b@inferno0230.in?part=3D1
