Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391859;
	b=DFy2ofBj7KRM57+3f9+iAaII8ARTiaam/3ORlqFUn17ANch465+1Wc1dTrJ8874VNKGp
	 BD5oRY/0jHQAGM/G/dimnt1le7kEOlz1HSIwwObP1Vj/NO2NgZTzHJk+4UO1CKjR4pQsm
	 +El1x7RYg8eT6iYS8QS0gbXtMCzuYz4nL3CI5ijOzaI123Bnkb/Y8Z7hhkT5/4al81DAY
	 hQEmII7i/Xl9Pw/PXqEJkbPWpNGphMphlqD5cWdtHqUT3TmQ6aW9ES2DWWCMxhhm8Zth9
	 ZVAWmCmcblvb2b62MrZMTfcKks4fgpoNymbsuoCM9cXlIZz3aNs2HXSIlR0CUh+oVgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391859;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=c/b2zO+9/EiAT7bMgpR1GfpIbIKjelNn8VJHJM7q/Hs=;
	b=tjP00shKZ4LeuHOgwD3kodrjnuTbpMGu7n7iThTp8XJ2+krGJH7KsPxvHOA12mMvmvYe
	 AOcsT4gXCcPorzMPmwBectxXJbAs0EOO8zf19F8KN/6kwvlOv0uNS03cmhXRHC1W6LWMX
	 CiwPqWsUB2B0k8ZfGzRNNOWfgvn2lhSlaUGH1LtA08EzuoBt30myMJZr2BXvC2sakxi8a
	 /ztkz0s320UHOxBBUC+9hyRhkBUVWyAGrd3VFDXsjXSQjyyLrOyqD1fHiQZA9VgqY+4vG
	 VLZZr+yHscV5HRRGz+GddvhjuTFYCEWlEY+PnLiO4x1GO27WQAC7vg1MwIXXHWQLmyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONjBC35Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E76EE606A332;
	Fri,  4 Dec 2026 13:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONjBC35Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77C8F1F00A11;
	Fri,  4 Dec 2026 13:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796391858;
	bh=c/b2zO+9/EiAT7bMgpR1GfpIbIKjelNn8VJHJM7q/Hs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ONjBC35QFFhE6wkqti8aSwdXjvm+E94UM3EqVMXMJPvQlcLHMUsw/j9prGT7juz3z
	 bLzywAi2TBnhAlqUV9Otx0T3jDkv/jbSKjDhJuaCG+B3uEmpctv8GgHgRVLpl6khYz
	 pJykHl2h18y3goOUkb3s36Cd5q30GvamLSbnuPK/h0YiCeVr97vpElvFLpW5/mloKX
	 cME1GRTlWHJgXZJ8DMYYCOUbQ4qpF2b+Fy3cJB/hNNd1pojQTc41X882l8gJNCvFmT
	 nGEp4aDXNDdwYKz9he2zTNAKJyAqgBLpxGfEm77IPjieNWBpGv68YEwQAs7y+gXRk0
	 cClT9Q67pFXLQ==
Date: Fri, 4 Dec 2026 07:44:16 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Suraj Sonawane <surajsonawane0215@gmail.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org, Linus Walleij <linusw@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>, linux-gpio@vger.kernel.org,
	Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH v3 1/2] dt-bindings: pinctrl: qcom,sc7280-lpass-lpi: add
 ext_mclk1_c
Message-ID: <179639185619.2762665.2085279752172581694.robh@kernel.org>
References: <20261122173449.21009-1-surajsonawane0215@gmail.com>
 <20261122173449.21009-2-surajsonawane0215@gmail.com>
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
In-Reply-To: <20261122173449.21009-2-surajsonawane0215@gmail.com>


On Sun, 22 Nov 2026 23:04:49 +0530, Suraj Sonawane wrote:
> LPASS LPI gpio5 can mux EXT_MCLK1_C. Allow function = "ext_mclk1_c"
> in the SC7280 LPASS LPI pinctrl binding so DT can select that mux
> once the driver exposes it.
> 
> Signed-off-by: Suraj Sonawane <surajsonawane0215@gmail.com>
> ---
>  .../bindings/pinctrl/qcom,sc7280-lpass-lpi-pinctrl.yaml         | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

