Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698695;
	b=oGXdOvdQ7tsFU5YqeeX78k3OXRILcFKttqo+SDAaF822vxA5OJTNQK8QvkvkXenOwq+Z
	 m5MgNHJarOu1rl+Rfqp7wbB7iAL22KobsaMnfWMQjR/KTy6jGRaZrElilmZhZ81a4cucd
	 Wy7ZDgn1HuZEUINTRKPImF7yuG2okC/HvEM+4zUs2KLQR57LOSWJKNo9+4ehVSxe2VdEe
	 3uDtDWYgcbbAxc8VmAL3dfc6ek56LhKuDMCAn5ao4Orvkyr/BjGrIcAIrZmu9p0tsdJnq
	 fD8FEDIrMaFKMvlMAe8rkXjtIuWigUuyy6nQzl4Z1v2QhOJ7Xtyu5PtodRF1gOgLddw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698695;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=trr15YQ7c9R225qQtsMgF5D9pcCIBxsLYeDBBaByDFo=;
	b=Pni8fV7UGsdSjph9HvlOZRb1Z/fYTb7nveGoVIfRxL49uYv2MIUQrubIreoQTaxSbvq8
	 /3W4A4CBkk4v6I3fB0IR94LzL3I1EL70TUZQ6nr+4uWukBE3Vb5rfysXfyeXK+E1w/a+Q
	 ONFp+N6QBuLeZXB4ypj7olYqbrFgrTJGpbmpVOJGlpthLwskIgg0CxwIwO/uYwtuVadpY
	 qUEPdM/7Wf4G7q3au5fanDoP4VV/1Kmqw7FGdwQ5zSub6/1DXQ/QYXIIBpsvpu1zVtyJp
	 BdAnmL6vg++pEYmx5EZb4WNRwcfF4I9/pyZpXNQuH8kthNCfr35e+U3mFUCT4ISC//Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N/WhUvId";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCC8606A332;
	Sat, 19 Dec 2026 16:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N/WhUvId
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 308441F000DA;
	Sat, 19 Dec 2026 16:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797698695;
	bh=trr15YQ7c9R225qQtsMgF5D9pcCIBxsLYeDBBaByDFo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N/WhUvIdQHWqEs5cGvgUoE18YYzA87YGM0sQQjUpLQR20Cwuq2l3Zyx2GxmpsGVAv
	 YIEgBM4R3FIj/rT2FymU/lIO1GVKOr2q+vsuPdZto8T4UGLEJTxfn13AdbYQpafKn2
	 mrvNEIx2kUvS4hAiLfBvX8Bs2hSJJX0UEgaQj+RqRv1YEg27P2GCLwAKPG8vN55uJb
	 wWa4HdYVg7DUDVcLs+1sQNm8WoF/gckrlHGXXX45Lg5Tnx6zb9Huns3mCd5YgE1Csg
	 CtafuepvTvh0Ynn+m5aywTcKrFYMVtG3LRalJKAmYqB7pc36RfdafGs+ba0sIffinJ
	 uCNAHGs2BkD1g==
Date: Sat, 19 Dec 2026 17:44:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-arm-msm@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH v4 2/2] pinctrl: qcom: Add Camano pinctrl driver
Message-ID: <20261219-invaluable-ringtail-of-tornado-fdce3f@quoll>
References: <20261218-camano-pinctrl-v4-0-11a73b40a6b7@inferno0230.in>
 <20261218-camano-pinctrl-v4-2-11a73b40a6b7@inferno0230.in>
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
In-Reply-To: <20261218-camano-pinctrl-v4-2-11a73b40a6b7@inferno0230.in>


On Fri, 18 Dec 2026 12:01:15 +0000, Aditya Choudhury wrote:
> Add pinctrl driver for TLMM block found in the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  drivers/pinctrl/qcom/Kconfig.msm      |    9 +
>  drivers/pinctrl/qcom/Makefile         |    1 +
>  drivers/pinctrl/qcom/pinctrl-camano.c | 1496 +++++++++++++++++++++++++++++++++
>  3 files changed, 1506 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




