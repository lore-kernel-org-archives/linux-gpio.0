Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748354;
	b=kI7jFyYU2hf1TVuJnFrUmU9eFTqA03Xdj7+VbMuGv/QJ253v4JpJItADC/Ygwfcb00/i
	 HNLvDh4P0/bTF+UakVxSK3qMBCPMJXJvsoAS6vNSqtK7h3RBfCQ8Z/hu4JIJdYypbZTey
	 XcevPRc/bVaxXn9ze9Ze8R/PIZeBmX319RFYKyk5eCU1Uk+3XknYVRHxFmQ2++IbXBnN4
	 wQnuSBl0h4Gq0oO9Cs4kPYczdN3ci9lFRXqVdcX9I9JSKJTwCR3nDCnp4bUgCOhF2sLJl
	 I8V6zgpVTNJYQeUirJRb1N8zMmiezjc2wljwZIyJVBWHBFOU815lx4n5fKkzJI3PeHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748354;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Mhnq43tGxk8VTwomeKboaayFHbw+V+FAY8RSetbZEZQ=;
	b=RDN5Km9o2TE5CBeyuPfHGAnw5XzQquU2NInho57L1EQLNegdwyCCRuA/aayH1dNazOh3
	 C0E5uziWDaOkxVuD6GjGzIgBmMS6X24N3Tg56M3dsuqT20T/L2tzbwieb0jb5CLNSmz4J
	 PhHslmHoIOUznuC13IBQYXluOJDRLQqUcFwJ5VzkP4TE2443lhn+t6V4iTYU8mZbQkv9P
	 Jkg5gOQyFAPb/h+NrSZmGCe7wnqwKb6Mndhx8PPWFRDfbnMSh2U8pzLHsccOP5k+JA0PO
	 ElGBA+cbVB/Fch8saNHyUSaBd2rrLDmkqQpfZ0cXceD/wrk4uUujZMftpytre4pYhRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBxBS8V1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F56606A31D;
	Tue,  8 Dec 2026 16:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBxBS8V1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F0A51F0092B;
	Tue,  8 Dec 2026 16:45:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748354;
	bh=Mhnq43tGxk8VTwomeKboaayFHbw+V+FAY8RSetbZEZQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BBxBS8V1V5GQqix+wN4/FfBPJZSRcVcVw3N7wPyfM+LHDU9T7G0qtT8NBM7vbIf2q
	 dpZCXPyCUGUc40ChksFVJoo70iDO3xQpSbUjM2gDdymOeG8ruBlWHzYMxCT/mcD+kR
	 tm1523FA5hcY3wlj/9Otdld13ffX52zxlibLP+oIwW1EzWrVwuGrHqeyWWnkM1h7Lv
	 iKx4P+uH292c+aptngqZMmtCaT+k8KVkAMBJ66+iqqyrixy9MCtRE5uQnzxtUJ5DAi
	 RpJggy70MfCisSNZ9zq6k7E9CB1QTyOH2GC6YseKZYPnvoaplZBmrMaDRL6vuJR/iF
	 R6xYlx+AGIY2A==
Date: Tue, 8 Dec 2026 10:45:52 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
	Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
	Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Imran Shaik <imran.shaik@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
	Rajendra Nayak <quic_rjendra@quicinc.com>
Subject: Re: [PATCH 5/8] dt-bindings: pinctrl: qcom: maili: Add gp_mn function
Message-ID: <179674835215.932081.18140964366285831625.robh@kernel.org>
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
 <20261201-gp_mn_tlmm_x1e80100-v1-5-28ff4074e09c@oss.qualcomm.com>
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
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-5-28ff4074e09c@oss.qualcomm.com>


On Tue, 01 Dec 2026 22:53:25 +0530, Taniya Das wrote:
> Add the gp_mn pin mux function to the list of valid TLMM functions so
> the GP M/N clock output can be described in device tree on the Qualcomm
> Maili SoC.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/pinctrl/qcom,maili-tlmm.yaml | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

