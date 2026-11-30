Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054441;
	b=rC8YbNM2Ta0ddP21yx8FzyWyDqjFpOahiYtkutGmP68oLviRy/JoWPyzTnIJeThKmuay
	 mw7H5KaRQtk1Oc0g7BeN3gOktz7/z6yYT4GJ0f3zrtw2rH6OHo6IKmd2spmaHXmsQ8IRM
	 +DXGH5lIDjC5nX/FopTWFhDO/wN9CJxuZdjrDB0/lkyzcPeh9dy+09kqAi1W1AyTfrMUF
	 ZtyV0YGpCiePhr96x0CI+XNioDH8G8nxzK5J1ZzT7fmPbHcyfSAZAK0OxzfSL9UViIVCs
	 6cJIqZZ0M3n6HEp7XxR2QOw6gVINn047DZ3IWBhd9hb1hmZQvobDt4XA8IUNWfVXdFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054441;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TO34eGIyvIRvlnWb2sdGv4FdIEModqo6bTiYwLPUHSs=;
	b=3bqUez774tka3fKOBtRz5+hjgyVkjPtOcipe9uhD7asandRu+VITfZ5jlmT4Lz7fG7pp
	 G5FMSBwlIJIsRCx7a7PrZOAIeaokf4q+Sc8JrUhKoUom6gzqU3SKNJOMWCTNHpEulx8jF
	 ZwUqLQ0CS9K0azJoYAAq2pi0K+4j9E7qfVzkciMjQyokZgNLRtpfKrWMIGtj9nCH699oo
	 /4Jy8UxtPRQ3UTLV9RRXY++BIec73d5jKR/Ys0uQksH1SegjqctWqQ3f8eKTDHoFKGNtn
	 Q+LTyFgFC+gXvQmI/Qk0HLmn459FkfKDsWCZj16Q5YgtLRET14mLGmNExbQucwHVD4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIvKwRSq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 91EA6606A31C;
	Mon, 30 Nov 2026 16:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIvKwRSq
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8B6F41F000C1;
	Mon, 30 Nov 2026 16:00:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796054441;
	bh=TO34eGIyvIRvlnWb2sdGv4FdIEModqo6bTiYwLPUHSs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NIvKwRSqqT+sjJqkV0SbMTDcT83KDGhjSj1EX+1MJLc/0JNCI5xk6jZYVbMjhog8A
	 wPct5aAtS3unppob8H6SBPwSLBjMUZr0EO/VWTNgctL+Iud6TxUy7m2qu7wmL6Srdu
	 dtcY5udMMF2x4u+zhLzqr736gJjnYN7Hr1aQ7+yEn0jVkcOHQtAhSqlnJ3GaDxOlEw
	 ZnOOVKiF6z7oTv6Iwk03dVZZmLafdsJfmhXhMuBM4vtpGLlD0ss8n5+UuB6I/RodfF
	 ANvvbjG/XKZE/dzHwU7R0t3V+TMQHcqoH55Bg9iL1N73+ukFMEy44FHVl0VvpTFJBW
	 xaTZ3xO3P/n9Q==
Date: Mon, 30 Nov 2026 17:00:37 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
	linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl:
 qcom,sm8650-lpass-lpi-pinctrl: document clocks and power domaines when ADSP
 is not used
Message-ID: <uxdgf2br6ycn5vrwucps7njibmlfgg54kxyogjhiqt64tbk6bo@ufuyh3c77ryl>
References: <20261124-topic-sm8650-el2-pinctrl-v2-0-fd05c8378a08@linaro.org>
 <20261124-topic-sm8650-el2-pinctrl-v2-1-fd05c8378a08@linaro.org>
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
In-Reply-To: <20261124-topic-sm8650-el2-pinctrl-v2-1-fd05c8378a08@linaro.org>

On Tue, Nov 24, 2026 at 06:14:22PM +0100, Neil Armstrong wrote:
> On platforms where the ADSP is not used and the LPASS TLMM
> is entirely handled by the OS, the LPASS TLMM block requires
> a different set of clocks and power-domains to replace the
> clocks exposed by the ADSP firmware interface.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---
>  .../bindings/pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml      | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml
> index 1bf08860a4ba..7ca09c2c2dea 100644
> --- a/Documentation/devicetree/bindings/pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml
> +++ b/Documentation/devicetree/bindings/pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml
> @@ -29,11 +29,21 @@ properties:
>        - description: LPASS LPI TLMM Control and Status registers
>  
>    clocks:
> +    minItems: 1
>      items:
>        - description: LPASS Core voting clock
> -      - description: LPASS Audio voting clock
> +      - description: LPASS Audio voting clock, only for ADSP based platforms
>  
>    clock-names:
> +    minItems: 1
> +    items:
> +      - const: core
> +      - const: audio
> +
> +  power-domains:

Needs minItems too?

> +    maxItems: 2
> +
> +  power-domain-names:
>      items:
>        - const: core
>        - const: audio
> 
> -- 
> 2.34.1
>

I think you need stricter constraints. This applies to sm8750 and glymur
as well, is this expected? Are combinations such as one clock, no power
domains, or two clocks two pds allowed? It looks like they would match.

Bart
