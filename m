Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664833;
	b=IJl4v7ezDaCwCMlj0Yb3cb/MAaZHyvWpXtgtTMIq29+cuafXZ+EzA+hbxoURt++XsBst
	 wsmoL1agqW7Fft7vZ1yIUakdYIe54eT5GEJmJs8SlUMUxbfZUsARZ6Kmp3VYf0FlQSRvU
	 n6dr1Bt8QAi6DGMM8ewopY2Y/lHz80eszJ9BqwAmcmKmyQ7S6rOh9dSARze7lmxEzSfH9
	 FUFgglvlyBCDmUZm2psSchXGn7WV2tvfYA5X3OIh1ACWcoM7hFGmFmA+xkJONe+9Eiu5v
	 jvVYYrPdC3M1R48/CTBq0tctdHf6c4+dvUyT7Z2yXiW8lByf0fz53xqaVUSVwQAf5Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664833;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=r+R1k19Gy0gOiBwIqKwW7scnLf6U1TAp9TGH02GEx/E=;
	b=H2MxukcMOIDeRExwnytVP0SY+naZcqnz93Eho+le/N2Wsqk7P4eHwThsudY7gaRXOpHT
	 N6SsRBM2Vc7Q742DEqFaXR3Wg+3pXMkRz3Ay+r/VoeI8Y8+qyg5tko/ppsOKYDja5Pejv
	 yBtIEqRlZ7s0abnqQvsmQIUR/wgLSjcAFTA0hiUzytFg2Vf6lBMtaCB7xaKYnOAI4ieM+
	 aX9ObqKqjh2DkF5nzsp7/nLf65NFFUTb3UiZ58x49xiO4GoAJTxpbJv5fj8KmxOuep917
	 RzH02aD+JlA3EIcIjY+Ab3sLN1v9PzI2rMBi1054XDCgTiHEOL/8+ezmOD52hFoEzkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="INJlF/fd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FD0606A335;
	Mon,  7 Dec 2026 17:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INJlF/fd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A872B1F00936;
	Mon,  7 Dec 2026 17:33:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664832;
	bh=r+R1k19Gy0gOiBwIqKwW7scnLf6U1TAp9TGH02GEx/E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=INJlF/fdybRwRkC/OeQ5oF1w+FxZBCZX4ITOxFa/50KzTG5MW+dte3d3cqcGmkAdZ
	 +q181PMoBMN9IQhS4z8M1f6z8ZhlIwXHazP0uplMlNieV2qzECt2esudr+0Idj06UC
	 tGpXyRcyJ/GqlaHqYuiIUHknoYI6vKVVWJvM8p2jvbR91mWOWeurdJ3H74DOYU8MXA
	 gceoBvLsFyl92BUQJ7/l820zCkhZzZzqqC1V8eyhVmHnInPsVyqgMpZNzhfthV0s+n
	 x3pLOJ1byIs42Qk1pKeTVxGEWZufuPDvACoy9ayvcGnL/aTa1fhW5ooWrvrwKqFsag
	 FuqhG2aYnRk9A==
Date: Mon, 7 Dec 2026 11:33:50 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Stanislav Zaikin <zstaseg@gmail.com>,
	Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Sean Parker <sean.parker@viasat.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Iskren Chernev <me@iskren.info>, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 10/11] dt-bindings: pinctrl: qcom,sm8550-tlmm: add the
 egpio function
Message-ID: <179666483040.1391016.16081039882192570291.robh@kernel.org>
References: <20261126-qcom-pinctrl-egpio-v2-0-521fb057d3bd@oss.qualcomm.com>
 <20261126-qcom-pinctrl-egpio-v2-10-521fb057d3bd@oss.qualcomm.com>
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
In-Reply-To: <20261126-qcom-pinctrl-egpio-v2-10-521fb057d3bd@oss.qualcomm.com>


On Thu, 26 Nov 2026 11:21:14 +0100, Bartosz Golaszewski wrote:
> GPIO 120 and GPIOs 165-209 on sm8550 can be handed over to the LPASS or
> SSC island using the egpio function. Add it to the binding.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/pinctrl/qcom,sm8550-tlmm.yaml | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

