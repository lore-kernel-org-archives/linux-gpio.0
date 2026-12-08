Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748315;
	b=cafX2vdTIyqfaZWApxCL7q4RSJmw0JuPbQSe3r/8tZRbFyh1W695qx5JTc9hmSY+/Uzs
	 Uc+7UGfgEfyPt2l4kSH5DCWbApYMl+SG8JuEOWoRCLJaCJ/dDYzCgI4EIDMKUIDI0x0kW
	 76BTWooj9WL+m9ZlFmBx4wpdlHc3vhyhvmLJJGZNIFKX2uWboTPvWO160CzXxIsLRjZAJ
	 KqM9W75Dt8ddlNDvyKMxmBJKmb6IkqPZyJUbxFNlkQWHL3c1EX/rHN7glzaAbUhcrlPyj
	 xcfvV8Oq9caLfVtXLjCUbp1hSvUM9T7h45xXAzm1KW+qpP6JIGQF7fFlEvTewgqNJmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748315;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nS/Gl4Zml9iy57w8PxdT2opt/5SR9thqZhioK09rQqg=;
	b=5pUHKRmujnEntb3inE0FCoKNDVij9RoloELF4nEm+HrzMYq1LH8SGZe63yI7X8+nGELr
	 bcOEEujYNgOGhXhjIEnN1zpMT4qf3Tr2svKyU8NXf6m9m2p26bLxB4emNDD+W/FWclC84
	 2A0VoKhtbrvPKw5zC9S3ioP/NS2o7e+7lSn+PnSza6mAg7jvmkOW8+lkW9OLJe3rw0IcJ
	 9ISawm1yy3B1Jrh8YOyZHXVYMCb8gm1mTvB2w+CWV6iaoxRPLhI+hX1nZ3PRD9P9r6xoG
	 i9qlUJWXFWDWJmkSHdY06t605lJhb3Sx3GGSMg2JBoq1tSQb2QpLWeR7bUBYGphVLhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okIam60J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F812606A32D;
	Tue,  8 Dec 2026 16:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okIam60J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65CC81F0092B;
	Tue,  8 Dec 2026 16:45:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748314;
	bh=nS/Gl4Zml9iy57w8PxdT2opt/5SR9thqZhioK09rQqg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=okIam60J84ct8+qJZqhMOv8U+0k5KB7GeRcrxX8VfBtOVyRO4pzbR+nDa6LOZs0xN
	 0yZyxM9tzM+zg/3roObaV9Mq1LRr7aGnNB4O4MzRBbqSEUnArwL0agm1WVXAXVrZAy
	 kAFDkt1h8ZzkKk+SAxB7OcyFaTTxd0UmT1H1vNAAdB7Eh7l2tda4NqsY1HLu3F477t
	 tiEgaJGP84XtoMS6K6jHpLU36wSG8OoYyvGWtODli2kbhWwNv8qcLC44SRvlzlWcEP
	 KzKEkvJKr5WPkR3C6oRxS/4OBiJjVT8OBMdPaxW3c+T/MtFkSRpsWbfa4Zy9jo9Hcn
	 3W6FVppjONcvg==
Date: Tue, 8 Dec 2026 10:45:12 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
	Imran Shaik <imran.shaik@oss.qualcomm.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Rajendra Nayak <quic_rjendra@quicinc.com>,
	Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org,
	Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
	devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH 1/8] dt-bindings: pinctrl: qcom: x1e80100: Add gp_mn
 function
Message-ID: <179674831242.930753.14680049283210265945.robh@kernel.org>
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
 <20261201-gp_mn_tlmm_x1e80100-v1-1-28ff4074e09c@oss.qualcomm.com>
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
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-1-28ff4074e09c@oss.qualcomm.com>


On Tue, 01 Dec 2026 22:53:21 +0530, Taniya Das wrote:
> Add the gp_mn pin mux function to the list of valid TLMM functions so
> the GP M/N clock output can be described in device tree on the Qualcomm
> X1E80100 SoC.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/pinctrl/qcom,x1e80100-tlmm.yaml | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

