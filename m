Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807311;
	b=3LGbueJAUjFtXdhqxkCOX1o7sgMTLsXA+rUpZbrwnRaMGk0j09rWOr4RAuAXo7BpsfoV
	 etVdyNKwfdUwHPw8F9+XY0jPd3IV1kZWWnZXI3OOYOS3AFOj2OYemsSb2n98SX4hab4Cq
	 tGbDwFYgSNde1iWOXIsG6pkC9zm+uj4ngiYeCo/mXpG9XR3/4VXyyFLLsygs+WOLqvp3q
	 0B/K/1Kz0HUWG9b+JNTBCkbDsiwG0JdzvrT2MxFLsmNUrb4VBaibfZ/sqp8VcTRl+bq9v
	 EfMZYJZowpYdnI5NLu4JBE0BpG8E4SqJQv7+xQfCMVV5IblvOrf9IiEudyMD0EKPn4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807311;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=g3i5E8HGInR+geYipfJFf8n+7aIoTC85ut8kBuHyDyY=;
	b=y/dCmvDoaqK+pcAutPSYU/sGyjX1/QSozJBYcA9fOZD9PCVBvvBTVYUAw7F/2lL70ZLk
	 NBWA6Oayw9F3TFJDG2UCcgb5DWcWpeyb7F9zk+hL1SkLhj1trMUdVQ8jSpsF6AqV9aG8D
	 JvgEuOfJTOuMqdVMtrq1bxsnLBd93x8IOiTsJ0soPuh3xOEAaCLxh2LsMzFmxZ5wy/sB5
	 TEctYAVxMKG1IsIH7uaoJ7fV42UMwy10t7HbCrbMK/kIzW11L+B0j4wuu8WUlWkjw0Zgn
	 NeZ/sx4IwXYmfuOE0mZzGcUC4pNGyNXO7zX217AQ2hPtVDrpZ0LQmNTWYT1ggOQtEJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SovASVwV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A9CEF606A31D;
	Wed,  9 Dec 2026 09:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SovASVwV
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 040951F0092B;
	Wed,  9 Dec 2026 09:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807311;
	bh=g3i5E8HGInR+geYipfJFf8n+7aIoTC85ut8kBuHyDyY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SovASVwVHi+7re3QQVPLTfY1h7Q0xnCG6ws2v5zoQczGkbl+HQzf2dP4V1hLpfxK5
	 MTuwCc5sy4jLCjR73lMLXCf/ZOMf9x7Sso778AZ7F3GqT0KGg3RPvEM7m4/G/LJmRH
	 lsPZTXoRqOxH9Myu7OTgWFIOQW2LdzRUzecWTSG5KEDRb2aYpAnXcNXIZtdtRGWzBf
	 dNzz25TD285PZQb42t2IjXL9c4NFcPDYPrsDlVAXza8uWWJtYtFkhiYw7D2zy/ZtIg
	 nMgyxqQBdX0a74JsSHDVszTu7S3dmh0GhnfDe4RFwDbgcrscuPvVHEqgYgdFQZjWkn
	 9inkNPGQDb5ig==
Date: Wed, 9 Dec 2026 10:08:23 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
	linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3 2/2] pinctrl: qcom: lpass-lpi: attach all the power
 domains
Message-ID: <42bg4ahyukisjrtjxoi2qifuy3ux5hvzcg64v6cb5twzizfswf@pfgkbfoiko6t>
References: <20261208-topic-sm8650-el2-pinctrl-v3-0-e48a2a7ac84a@linaro.org>
 <20261208-topic-sm8650-el2-pinctrl-v3-2-e48a2a7ac84a@linaro.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-topic-sm8650-el2-pinctrl-v3-2-e48a2a7ac84a@linaro.org>

On Tue, Dec 08, 2026 at 03:24:05PM +0100, Neil Armstrong wrote:
> When the LPASS is not handled by the ADSP firmware, the LPASS TLMM
> block lies in the LPASS core and audio power domains, but the
> driver core won't attach a device to multiple power domains.
> 
> Attach all the power domains with devm_pm_domain_attach_list() so
> they get powered on when the TLMM registers are accessed.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---
>  drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
> index 02f678fa75b1..1b1d0f4bddb5 100644
> --- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
> +++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
> @@ -17,6 +17,7 @@
>  #include <linux/pinctrl/pinconf.h>
>  #include <linux/pinctrl/pinmux.h>
>  #include <linux/pm_clock.h>
> +#include <linux/pm_domain.h>
>  #include <linux/pm_runtime.h>
>  
>  #include "../pinctrl-utils.h"
> @@ -37,6 +38,7 @@ struct lpi_pinctrl {
>  	struct mutex lock;
>  	DECLARE_BITMAP(ever_gpio, MAX_NR_GPIO);
>  	const struct lpi_pinctrl_variant_data *data;
> +	struct dev_pm_domain_list *pd_list;

This is never read, do we really need it in this struct?

Bart

>  };
>  
>  static void __iomem *lpi_gpio_reg(struct lpi_pinctrl *state,
> @@ -543,6 +545,13 @@ int lpi_pinctrl_probe(struct platform_device *pdev)
>  					     "Slew resource not provided\n");
>  	}
>  
> +	/* Attach all the power domains when the LPASS is not handled by the ADSP */
> +	if (!dev->pm_domain) {
> +		ret = devm_pm_domain_attach_list(dev, NULL, &pctrl->pd_list);
> +		if (ret < 0)
> +			return dev_err_probe(dev, ret, "failed to attach power domains\n");
> +	}
> +
>  	ret = devm_pm_clk_create(dev);
>  	if (ret)
>  		return ret;
> 
> -- 
> 2.34.1
> 
