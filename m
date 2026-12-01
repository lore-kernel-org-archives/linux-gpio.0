Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103355;
	b=Yr5PzXP5CRERnlnHXk2cuPGCUFm5iydgBa2NniAM+qG7goFCoqKLSBxKgV3Dw2GQ9GBl
	 k60zKncEa4k0iSilki+45KUx1hQ5POALsK4AseBoSLroM2cdziz2k25KLw+ItWzz/Z1Kc
	 EQZqJ7E2hOzUVP/DmAmqx2IaSDzkjcuDizkhJuScpA/FrgoGd8AN9T1/xIOPqGP7AWleF
	 dgk0OZ0rF1ckyHzcHwIwaybN3IERh50rsIVI/bAG3DNhmMR206PqnE3n3a+RzsUYImIpy
	 xnZGVvYylag2OQZEfLZ5olMnyjscSQr3lyJeU78A6KyXVdXbUAFeKkNRKNnSSXwlHzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103355;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6azs8HZxnSdSjzFsLlyeWBS1F7ni66TZ78g2lCtksUM=;
	b=lcCynPYuySDs76frOWVDgKEdcF/+2Np7SIIE0C2zP5h6qp5X+R8mTnGI78yurfid3n7W
	 xA2lq81fLOFVq080JR+w2MxBrD/dKSFSBDDf/yozNQGJsWl6uMZZz402QD6R3GhlBlAvc
	 OngNKnYA665rA7ELB7M4qLJSfLC90OMFUOCXwgvvZg/wbL5Jev+bYs98Zg4b8xqI8X/dc
	 cf8iqhXnFJkKu2nFDD51LOhDcpHEAAGmiiFhOTlLLQtWKNoWz7ppclu6XXX+IyQlsqN8y
	 zISIzyRIYl8izZrRwd/KeBHC59UgScxeLLPhfPUq9M4TZmqazjsrr8Rkfp5uHPBOxYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8nfkke1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C120C606A31A;
	Tue,  1 Dec 2026 05:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8nfkke1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93C371F000C1;
	Tue,  1 Dec 2026 05:35:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796103355;
	bh=6azs8HZxnSdSjzFsLlyeWBS1F7ni66TZ78g2lCtksUM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F8nfkke1dn9oOhU+SXBHWMUpFvNi3Nv+ViJ2Do6Nr4ZpIfoAWA7gO2dVJaohDEDJ2
	 gV+o8OSi9BMpNMlx073Goq1KrQ1hhpSLGrwGw74IDlB8owWePPa6sKnuBNUPMgsCVj
	 O/8JfEZA9ZusGjNNn868VhG0TY33/mXcZwAu1rm8n6SoqmRUeJBe26hYjfLwxGqyts
	 +V3jTuMoEY18KMrIDK6mnFnlNvTYcNpsPcwc2QXNizlRu0rpge8N6K9sOYKTzVRrPw
	 xJthsqiHPsO+iMcpMbtWWTcQ5fhUdpTxq8pTTZ5lFcFQqE8/SxVmeYi+HY4C8wtRxR
	 /erBJ6oAjKzoA==
Date: Tue, 1 Dec 2026 06:35:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: SignKirigami <prcups@krgm.moe>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/2] Add Qualcomm Netrani TLMM support
Message-ID: <20261201-mighty-inventive-crab-d13a23@quoll>
References: <20261127-netrani-tlmm-v5-v5-0-f60f7b45c3dd@krgm.moe>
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
In-Reply-To: <20261127-netrani-tlmm-v5-v5-0-f60f7b45c3dd@krgm.moe>

On Fri, Nov 27, 2026 at 08:51:55PM +0800, SignKirigami wrote:
> Add the devicetree binding and pinctrl driver for the Qualcomm Netrani
> (SM7435) TLMM controller. The controller provides 142 GPIOs, pin
> configuration, eGPIO, dedicated SDC/UFS pins and a PDC wakeup mapping.
> 
> Changes in v5:
> - Move GP_MN on GPIO18 from selector 2 to selector 4.
> - Add GP_PDM_MIRA on GPIO14 (selector 4) and GPIO15/17 (selector 3).
> - Add GP_PDM_MIRB on GPIO59/60 (selector 2) and GPIO61 (selector 1).
> - Add RFFE0_CLK/DATA through RFFE4_CLK/DATA on GPIO76-85 at selector 1.
> - Add GRFC0-GRFC9 on GPIO76-85 at selector 2, plus GRFC12 on GPIO86,
>   GRFC0_MIRA on GPIO87 and GRFC10/11 on GPIO90/91 at selector 1.
> - Rebase onto the latest brgl/pinctrl-qcom/for-next branch.
> 
> Link to v4:
> https://lore.kernel.org/all/20261127-netrani-tlmm-v4-20261127-v4-0-a77415255784@krgm.moe/
> 

Please keep complete changelog here.

> Signed-off-by: SignKirigami <prcups@krgm.moe>
> ---
> SignKirigami (2):
>       dt-bindings: pinctrl: Add Qualcomm Netrani TLMM
>       pinctrl: qcom: Add Netrani TLMM support
> 
>  .../bindings/pinctrl/qcom,netrani-tlmm.yaml        |  144 ++
>  drivers/pinctrl/qcom/Kconfig.msm                   |   10 +
>  drivers/pinctrl/qcom/Makefile                      |    1 +
>  drivers/pinctrl/qcom/pinctrl-netrani.c             | 1489 ++++++++++++++++++++
>  4 files changed, 1644 insertions(+)
> ---
> base-commit: 55d571be69fa9b1ecf8b417fdf768c4eb8b28d23
> change-id: 20261127-netrani-tlmm-v5-b798d86c3837

Heh? What happened here? How are we suppose to track this changeset if
it is changing EVERY time?

b4 diff '20261127-netrani-tlmm-v5-v5-0-f60f7b45c3dd@krgm.moe'
Looking up 20261127-netrani-tlmm-v5-v5-0-f60f7b45c3dd@krgm.moe
Checking for older revisions
Grabbing search results from lore.kernel.org
---
Analyzing 4 messages in the thread
Could not find lower series to compare against.

Best regards,
Krzysztof

