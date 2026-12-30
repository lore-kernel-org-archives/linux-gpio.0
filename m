Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613827;
	b=ANXsxYhPLOaHmWFGPduakWmsfkgKvwkkJv+tJxMKFROUym8i4PsauHRUy74ph0W54qVB
	 o8hBMgXyDs8tTaP1nZ6A7On3z4QLVrtFY9cgI6x9quvq/YXFnG7mbZQJbm9Vfp/uSvrkf
	 OxRDrMzVX3CkpuV+HP7rMKfYvmKVWXpugXGV4CCpV28eT/qXkGBhTXWDPEDCuQqWtrTqG
	 BITbjjuAbjZt98S9Wcs0c+yGr4zE5qwJTR30uEFM/Qyz309cBpnYq4eWj1+E6gC3K5EVz
	 Q1XYe3f1z9dfeHCe1Zp7FVcuwXmmXphSOQbjGDSrrZOOCKyOTu820+UUFw6quylLVFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613827;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NMqkNNk8/PG3Qds/QXtXjWB05jZoV6lbGko5AKw0YG0=;
	b=PoDigP+ZALeyvAqQOsDa9juIZlSW76aJAoD0iTenOwt2X8dfmvLj7AqWv+pVS70cz9gb
	 jcFQ3iYqwkTzZnxx9aX3PVQsG9H5ysN3D84gaiI/AgkZ7GBo5GOKniavKMarnD1LBU27r
	 BVq1P3Zmou7CKQFRg+Ri3pVGRxX6Hj76kamHfKc3KS7yO1MQ8XlA6FJ1bEBSWgegAS45g
	 ZP1TaCcCSEAjCH244iKW7CU7oQ7i8wf3XuaI/q7/prVYsYNaU46ZFqc5FpAuv6tM5fM78
	 pvDRKebeoMRWKxRI8o9r1QFsNmMKvNKfrXYNU2k9jMgj2XdcccL2T4VfUFr+Cnvt2Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lv/+FCor";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09BB7606A31F;
	Wed, 30 Dec 2026 06:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lv/+FCor
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7735F1F000D9;
	Wed, 30 Dec 2026 06:57:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798613826;
	bh=NMqkNNk8/PG3Qds/QXtXjWB05jZoV6lbGko5AKw0YG0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lv/+FCorY3YFmiG1Yy8o5JWamixk67hTx5yAOpUrhOIk+K0+L0/B+DC+lc5jjdoC7
	 KapSSnU2QiMLgG0sosF1qZvySH81Q6frozY1iSnZXVYGmcfMCCHbG84mtZuVSPSOKx
	 VKuXupHz3kNY+PNTHY5zzSfBP6qaTzw/cYl0xKSG3UIdfDGP4pdM89IL/KPt/i5GYF
	 SXsSm311mHMKMvKQYfTL27LuiPDihYnECKLq3k1WBRjnWAGp+mHNXqqVVowdYGMMK5
	 AYJViBYOEYIVvqFlWoLpVmAY6jjLA7MtaJSpp3qnY+eJR3Ujx5Dvl76JzdpCwm41K5
	 971EG9ADez60w==
Message-ID: <sashiko-outbox-292398@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] pinctrl: qcom: add QCS615 LPASS LPI pin
 controller driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Karthik S" <karthik.s@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230064720.2583405-3-karthik.s@oss.qualcomm.com>
References: <20261230064720.2583405-1-karthik.s@oss.qualcomm.com>
 <20261230064720.2583405-3-karthik.s@oss.qualcomm.com>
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
Date: Wed, 30 Dec 2026 06:57:06 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] pinctrl: qcom: conflicting static lpi_pinctrl_pm_ops breaks
  build and sleep PM
- [Medium] pinctrl: qcom: missing LPI_FUNCTION(gpio) in
  qcs615_functions[]
- [Medium] pinctrl: qcom: 32 unused static gpio*_pins arrays trigger
  build warnings
- [Low] pinctrl: qcom: qcs615 i2s2 mux functions missing from DT binding
  schema
--

commit 0c13a19df652ed8eb045b7a8754c75d778d73062
Author: Karthik S <karthik.s@oss.qualcomm.com>

pinctrl: qcom: add QCS615 LPASS LPI pin controller driver

This commit adds the LPASS LPI pin controller driver for the QCS615 SoC,
supporting 32 GPIO pins with mux functions for I2S1, I2S2, speaker I2S
MCLK, and DMIC interfaces.

> diff --git a/drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c b/drivers/pi=
nctrl/qcom/pinctrl-qcs615-lpass-lpi.c
> new file mode 100644
> index 0000000000000..47366507e3177
> --- /dev/null
> +++ b/drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c
> @@ -0,0 +1,194 @@

[ ... ]

> +static int gpio8_pins[] =3D { 8 };
> +static int gpio9_pins[] =3D { 9 };
> +static int gpio10_pins[] =3D { 10 };
> +static int gpio11_pins[] =3D { 11 };

[ ... ]

> +static int gpio31_pins[] =3D { 31 };

[Severity: Medium]
As reported by Konrad Dybcio on v1 [1], can these 32 unused gpio*_pins[]
arrays be removed?

None of them are referenced anywhere because lpi_build_pin_desc_groups()
in pinctrl-lpass-lpi.c builds single-pin groups directly from
qcs615_lpi_pins[], so they trigger 32 -Wunused-variable warnings and
break CONFIG_WERROR builds.

[ ... ]

> +	LPI_PINGROUP(23, LPI_NO_SLEW, _, _, i2s2_clk, _),
> +	LPI_PINGROUP(24, LPI_NO_SLEW, i2s2_ws, _, _, _),
> +	LPI_PINGROUP(25, LPI_NO_SLEW, i2s2_data, _, _, _),
> +	LPI_PINGROUP(26, LPI_NO_SLEW, dmic1_clk, i2s2_data, _, _),
> +	LPI_PINGROUP(27, LPI_NO_SLEW, dmic1_data, i2s2_data, _, _),
> +	LPI_PINGROUP(28, LPI_NO_SLEW, dmic2_clk, i2s2_data, _, _),

[Severity: Low]
Should i2s2_clk, i2s2_ws, and i2s2_data also be documented in
Documentation/devicetree/bindings/pinctrl/qcom,qcs615-lpass-lpi-pinctrl.yam=
l?

The binding schema currently omits all three i2s2_* functions from its
allowed function enum, so any Device Tree node configuring I2S2 on
gpio23-gpio28 will fail dtbs_check.

[ ... ]

> +static const struct lpi_function qcs615_functions[] =3D {
> +	LPI_FUNCTION(i2s1_clk),
> +	LPI_FUNCTION(i2s1_ws),
> +	LPI_FUNCTION(i2s1_data),
> +	LPI_FUNCTION(spkr_i2s_mclk_a),
> +	LPI_FUNCTION(i2s2_clk),
> +	LPI_FUNCTION(i2s2_ws),
> +	LPI_FUNCTION(i2s2_data),
> +	LPI_FUNCTION(dmic1_clk),
> +	LPI_FUNCTION(dmic1_data),
> +	LPI_FUNCTION(dmic2_clk),
> +	LPI_FUNCTION(dmic2_data),
> +};

[Severity: Medium]
Is LPI_FUNCTION(gpio) missing from qcs615_functions[]?

LPI_MUX_gpio is defined in enum lpass_lpi_functions and listed in the DT
binding, but qcs615_functions[] omits it along with gpio_groups[].

Because lpi_gpio_pinmux_ops has no .gpio_request_enable callback, any DT
state selecting function =3D "gpio" fails pinmux_func_name_to_selector()
with -EINVAL and leaves GPIO_FUNC muxing in lpi_gpio_set_mux()
unreachable.

[ ... ]

> +static const struct dev_pm_ops lpi_pinctrl_pm_ops =3D {
> +	RUNTIME_PM_OPS(pm_clk_suspend, pm_clk_resume, NULL)
> +};

[Severity: High]
Does this static lpi_pinctrl_pm_ops definition break the build?

pinctrl-lpass-lpi.h already declares extern const struct dev_pm_ops
lpi_pinctrl_pm_ops, so redefining it as static fails compilation whenever
CONFIG_PINCTRL_QCS615_LPASS_LPI is enabled.

The local definition also drops SYSTEM_SLEEP_PM_OPS from the shared
lpi_pinctrl_pm_ops in pinctrl-lpass-lpi.c, leaving LPASS clock votes held
across system suspend.  Removing it (along with the unused pm_clock.h and
pm_runtime.h includes) reuses the shared PM ops like sibling drivers.

[1] https://lore.kernel.org/r/83509feb-8776-4f61-9bc8-aca27d7c234b@oss.qual=
comm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230064720.2583=
405-1-karthik.s@oss.qualcomm.com?part=3D2
