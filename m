Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748334;
	b=uFEIyaTY9+l76pmI6ASmVczwK8V3lKVDIwb4d127XeVeWcZt4CpalO3kEK1HpB2e41M2
	 zWd9MqPFrJrWt1NurTnkMJuPSM0Thoy3+XTXiif+BRA0vUrgkqVxkezwz8XjKoDm+8/Vm
	 YgSXeV0ZW7aiHB3yXuL8fCdmqaN/TDugMHxK3NdE7RCLk133SkAgXBAz1MWAyLqXfhyQZ
	 P8shfmfrGzZkrXVWHPbJS+MZS1yGT7WhtT1oKs8T6lZDRfFynIV8JPH09fC2Dk0+ZTMay
	 eLKFeEsWH9axiH+NBaSLveoSDkp2+Az18L6JPAseIoUdHj8KhFx2uMDWuAmoOq7MTrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748334;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=djd6VzjlK9QGF601kNT5YkhcWsr5V+ethl5KqxmyH/g=;
	b=Tp156+dK9uNXoqoYhZczIFd9vS0tPu6hD658OoeOFdO74OVIN+B2CylLqwecsnfV+du4
	 bZxexiRbFEvF4bKSjTxKfo/GoHRhzyE/qqgPtP06IcB83fg7fPl4mbrAlVHjTCLvn/DV6
	 mqVYY5yW4c5QwW/c2ETNKCyNTt/D8D35g/NaQ5iP/t+nEaRPFHTeKd8YEGL9Pi7swbcTe
	 NettRTmyGSZ4is7BbjIFPPEYncJg/vAUj3a9Fl+Ojr+qdAZixZ5m727R0SQ1BcVn5T+nK
	 AnAZdpmpxj1i9/FEpi1OEh9K12fi+/pcnXi+IU2G0W0svtToMPSbX0TLLe6zIuKhR3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsKVEARU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75132606A31D;
	Tue,  8 Dec 2026 16:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsKVEARU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C7421F0092B;
	Tue,  8 Dec 2026 16:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748334;
	bh=djd6VzjlK9QGF601kNT5YkhcWsr5V+ethl5KqxmyH/g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IsKVEARUIzW2hBV/IjO/Ds8a/mKdeSprfWWPXvk5iLbJsxbIY29r5r37wNGzzv9NF
	 Y2Ym4E/g/n8x6focvalyRag78VmuFFLtIGZCMs3vJsPGS775WBS/sjOHqm08Tc65BR
	 NLiaJuJ4pW4druxClVTRxKWYoWje3ZX8DkCZExdOeiTzqCRWKJIK0Si13zlKdOvW5l
	 Ufb60iwkzSCtLo+/kpDNIa/GRBf0w7/4wthYt/41E57MskLGWgkUPC/g38mf6Mfb8c
	 KiMAIFSWZkq/w8nCIfIj+YwXZK5BqX1Hs+g987YY5IyU3Kiex8v81QW+qwtTX9wHEA
	 b5ZBUyfTTgg/Q==
Date: Tue, 8 Dec 2026 10:45:31 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Linus Walleij <linusw@kernel.org>, linux-arm-msm@vger.kernel.org,
	Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
	Rajendra Nayak <quic_rjendra@quicinc.com>,
	Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>, devicetree@vger.kernel.org,
	Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org,
	Imran Shaik <imran.shaik@oss.qualcomm.com>,
	Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 3/8] dt-bindings: pinctrl: qcom: hawi: Add gp_mn function
Message-ID: <179674833157.931382.16164271349167527691.robh@kernel.org>
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
 <20261201-gp_mn_tlmm_x1e80100-v1-3-28ff4074e09c@oss.qualcomm.com>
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
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-3-28ff4074e09c@oss.qualcomm.com>


On Tue, 01 Dec 2026 22:53:23 +0530, Taniya Das wrote:
> Add the gp_mn pin mux function to the list of valid TLMM functions so
> the GP M/N clock output can be described in device tree on the Qualcomm
> Hawi SoC.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/pinctrl/qcom,hawi-tlmm.yaml | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

