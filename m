Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698695;
	b=m5RrwvnTYQOCEAURf0ZtLb26zHXyS0bqghLTeEMdQ9KoWpJMkTYja5l8UXEPs4oUTyq2
	 BZ+K7JNWzKPr6tuoWzaMEbxlAo8hKXOMir81kQeLSmncpCcNsy6J7DifLqEaIgbJnH2G8
	 ZU4S6igzp2HXhcdjoZnoX+1M4ua70/iADpLyU4qhKgLRmEw3K2XW2nUQuBY3uV2y4XqpQ
	 bcMn/zsc1l914DsXyXaQo+4tyr01H6SM5BZ0Ap5PvtjItNb66E7vDnu3/iqceWUxqrsuN
	 nbWJePKN8ilaXIj9vSxpDgsDoJ41xrDsxmd8GOKyKFfBtWyE2gu6D25H5+2FRgoPEsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698695;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=f0J6Mb0Wzyx991qiHJnI3zihNcwHTTSkEC6M4eKCF64=;
	b=OV06I+QILxn2agI00F9H+gj003Aix9kgzBrzx9+IvAd5PhqnUgmNBhGcXjr0+VeRGPIZ
	 r3Xjws65TZowVsfKBCqvICasCSkn2Vjuy4IzT6Soh1PBt+6GfTUX3sFlrVejw0gNm7Wk7
	 MZcPxOp+LoM3CyTN1u/V4foMTtjjxhr9XFT2hbiUtkpncL9lk1but3rIZTqjD3BNzRdkp
	 Tag2ntLCwJ1+sitTHJc9nXp+nQ8Qi1Dci06Dij3aKKOjOb+7HH+VUrns6pn7xNweyqE1F
	 TD/RnXYz6dLwfp1ZKxG5I931FckhBXtL79tchj5SOrfnzfidWFVnb5vPmAl1ELP71rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sw+ekifn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40533606A334;
	Sat, 19 Dec 2026 16:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sw+ekifn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EDC51F000D9;
	Sat, 19 Dec 2026 16:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797698695;
	bh=f0J6Mb0Wzyx991qiHJnI3zihNcwHTTSkEC6M4eKCF64=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Sw+ekifnsgRbsO5IDxvCgFJgUcdUdUBj8Dp0vntZBO17ADvuPAAQscRshiKpvfOJV
	 qjjdlVYIccK/nnnqMiDEPTBuSmtvGAPAp9n7lJw3GUkohRrm5WE7ne5zkXhDOoDQiD
	 QX1OoEewmSjpJBWIzJ306mqajysEyzE+ZNKEPxej9zfquJx4GA116R5ZzmeXcasDTm
	 TEcHRQEMyQtT7sWW3ZlrRnJAxEX+Nvd7xqtRLvq+wJ9j98dPsExPexJfUweHVx1GJf
	 CfJ9ROsd4oSVolMnZCoVyBL9hvkbMyvC88klwh0VREPCZmPxJU6M2NyDG7Smn04VI6
	 4xAi1+z743Oyg==
Date: Sat, 19 Dec 2026 17:44:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, linux-gpio@vger.kernel.org, Linus Walleij <linusw@kernel.org>, 
	linux-arm-msm@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH v4 1/2] dt-bindings: pinctrl: document the Camano Top
 Level Mode Multiplexer
Message-ID: <20261219-resourceful-kraken-of-examination-793dbb@quoll>
References: <20261218-camano-pinctrl-v4-0-11a73b40a6b7@inferno0230.in>
 <20261218-camano-pinctrl-v4-1-11a73b40a6b7@inferno0230.in>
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
In-Reply-To: <20261218-camano-pinctrl-v4-1-11a73b40a6b7@inferno0230.in>


On Fri, 18 Dec 2026 12:01:14 +0000, Aditya Choudhury wrote:
> Document the Top Level Mode Multiplexer on the Camano Platform.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  .../bindings/pinctrl/qcom,camano-tlmm.yaml         | 131 +++++++++++++++++++++
>  1 file changed, 131 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




