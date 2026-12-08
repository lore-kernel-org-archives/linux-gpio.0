Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748374;
	b=tkIlR6mEiygfhWpu/mOiloUvAhI2cIxsnscBK0KOGgephDfAyteUBI0hxkbsfJJV3BxI
	 mqvIF1EvUVO5OW33zGDUWPte6Vhf7TDBT7du9af7pCJPTp8yDlYdIcYcBpNBs3myi7Idd
	 b3gbzV1rAhdCoToNNX/By+GWpTcCoAGuh/yij7bskKT1Eud5zhAbzFnvw08JalKEoT6D8
	 1uF9VHrBryFfYV0dSiJCJqbbgQubgGNJo2cFot4JK6+Izd6YtJWW/nMMIZlQI/u1OxERb
	 aRHvAxhiKNoDudK65h+B7XDyf39iSLffkm+M0Ol7jwWnWCPxuGeAntU6hgX9m/dEvag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748374;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PZjp8grF09cZYSHy/NHaHD2E/Qllb05/ZHs5GBJEzWc=;
	b=ZdhGJst9KgrHrVgz0wDjMUMbsXrwO13CGE+6a5JFEvUX33NBqc9z9+psyTx6hK8lrLny
	 S4yzgCSNZJxDK2u8Gp775OvMP2pF21MeLqmrW4tSR58OS6JzxYEiOYOV4y0YA+RgEAuvp
	 7OlWpYsC0uf22y27hXQ+v8+Yd3y19GwCO5nnND9Hc00EOKOWx4bOlUtE2Q3AC14o2GP5Z
	 1XnD4Y1T0HKLj08h1p6QsxmNQkUGH3yYQUoXqh9pI4K4RT7Bi1FXdDLf18XLwRwbyIaR9
	 fiavf0mFNhMJ1ZO3ysiyto5wFnvm1+AKEuAYPaouk/oBokjEc3wb43/MmCTfnjU9ngg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XT55d6QN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DAAA606A680;
	Tue,  8 Dec 2026 16:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XT55d6QN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80D411F00A04;
	Tue,  8 Dec 2026 16:46:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748373;
	bh=PZjp8grF09cZYSHy/NHaHD2E/Qllb05/ZHs5GBJEzWc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XT55d6QNWg0ZLx6LZC01e8wQQQS/D4/x5F6ADYflHSVro4A/3NkHnM12CWE8Qg+1+
	 oY1fXXOL6X35OCP6T+QCiWT433j+Kt+3b8cLXeh1/wYtcA+Nk10/vepbWiYDv0fM/f
	 MT9xqfCnyIj+LL22em2AnqISzFbvE9quTqQupIhFesAaTrfqDUgZJbDTPkPmnvjBJ3
	 +DNKEGwIbtKscqSMfxN/YlvFWoOKAiQGqu151BaqpdmZhupBsFzMUAcK4E3VjzVgrF
	 qw9UvoUki7wiDFyRftOD7sXz/q0b6V704Gb/3jfVVpnAUqf4m+i0gMnUrtUbncpvVf
	 JkndoO8KnjVXQ==
Date: Tue, 8 Dec 2026 10:46:11 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Imran Shaik <imran.shaik@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org,
	Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
	Rajendra Nayak <quic_rjendra@quicinc.com>,
	Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
	Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>, devicetree@vger.kernel.org,
	Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 7/8] dt-bindings: pinctrl: qcom: eliza: Add gp_mn function
Message-ID: <179674837154.932709.4453971151637892655.robh@kernel.org>
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
 <20261201-gp_mn_tlmm_x1e80100-v1-7-28ff4074e09c@oss.qualcomm.com>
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
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-7-28ff4074e09c@oss.qualcomm.com>


On Tue, 01 Dec 2026 22:53:27 +0530, Taniya Das wrote:
> Add the gp_mn pin mux function to the list of valid TLMM functions so
> the GP M/N clock output can be described in device tree on the Qualcomm
> Eliza SoC.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/pinctrl/qcom,eliza-tlmm.yaml | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

