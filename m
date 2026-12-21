Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848626;
	b=bKPIwkEy7Wh/kKBYB4PqNFHa5QOIxy0WANOit5DYJMrJNieZGjptpBzARMpq8EsmXdsI
	 FE4wCp/suRXxXThrgA9NXFP2Yk3WtSCKVz4Y1d1/NC48xhsRZs+S7GVzlzgO+oujuyc1U
	 sTINnwaFNfdO4gMvZERU4GoSWbCzFf+nkZxyxe+9LuT+b48Gpl95msg5vo17y/59U5qsT
	 gOxCyNwEC8zt5MuE427uPKDtlYancK7SfH3w0YmZed12BgiQmgQD+SoixiWm6Qa0vLBAv
	 JJkPHyTz+6cr0KPpzjXeYKYjQ2WBMOU1ZHnCw3FjTs/gVGzVx3xt7HNPDcIT6vgAiSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848626;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8c3s3X9jF6N7UxSM+q2mZl14ICWr0Sg8Hzsr0YgBP+A=;
	b=hoGDYz8bPHinKX3+UApmI1dY2EZ1+Fvmw33zmT4kqi9bz23dlRz1GYN/zlpeeM93tq1C
	 6Jr+9BCbrFl91UK2m7JPCMa9NLgteSf8N1emfKXOQWyPEhTluSiB99OmhkFSZe3R/Keqt
	 CL2iYova7DWXHGZEBEi86Zj4qd9jLaVPuMPhitnLfRy+TPkjKQMFE4W7payYr3OUkZcIv
	 SYBYbBozu+33cUzKHms2fQnWk5RKEBEfXaFubqdOLrRpfAngqsa19V0K0iEXHYM+SNcMi
	 d8B27farnPd3S34eIXfbOcr8oGCKBW68Z7WZnCIXUj8NHyjUvZ8Mnis0UgG+KPCAmLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ll/ywJQs";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F84606A334;
	Mon, 21 Dec 2026 10:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ll/ywJQs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E3A71F000DB;
	Mon, 21 Dec 2026 10:23:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848625;
	bh=8c3s3X9jF6N7UxSM+q2mZl14ICWr0Sg8Hzsr0YgBP+A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ll/ywJQs78jDJwkF1U6sLSuFT2aDsT/82KchxfV3SjQ5nNi8kWdyhMq7y5sx0alUz
	 amqEJSIRewtT5kBFcfhGdjutxltYv4ehkVhIVrQoUVZ5NArf8EA+43hEiiRYJEFum8
	 TEF8QPdAq8eREzEb2sKZoRassN7TWpCTDjHDgBm5QQgICRZPLFeiQPO0NDsixr6DaR
	 bgV0L0xxMBErLyLLdxo9bRAZOw+d+avz7xNNohKp7YwlNAd1D8z7XsIm/BVSg5TLSN
	 d6rf9itrNnCPnKO9g2hFpXUbXF+GPVm4jYHxidogtgeGJ7Z3VhAEPmZ0t0W10zYwTC
	 XdlTg2WZO3dlw==
Date: Mon, 21 Dec 2026 11:23:43 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: SignKirigami <prcups@krgm.moe>
Cc: Linus Walleij <linusw@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-gpio@vger.kernel.org, 
	Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: Add Qualcomm Netrani TLMM
Message-ID: <20261221-calm-affable-kelpie-e4e7d6@quoll>
References: <20261221-netrani-tlmm-v2-0-c09be3da8a5d@krgm.moe>
 <20261221-netrani-tlmm-v2-1-c09be3da8a5d@krgm.moe>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261221-netrani-tlmm-v2-1-c09be3da8a5d@krgm.moe>


On Mon, 21 Dec 2026 10:31:53 +0800, SignKirigami wrote:
> Describe the Netrani top-level pin controller, including GPIO,
> peripheral mux functions, eGPIO selection and dedicated SD/UFS pins.
> 
> Signed-off-by: SignKirigami <prcups@krgm.moe>
> ---
>  .../bindings/pinctrl/qcom,netrani-tlmm.yaml        | 144 +++++++++++++++++++++
>  1 file changed, 144 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




