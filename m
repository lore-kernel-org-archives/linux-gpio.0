Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625739;
	b=M8txQiaiugP/+bOeP9yInH1XdfKB5HO7RIfIZ2MVZIEETcmsz+AAv51SMKqwT+IdNZ9r
	 9VuPEFimzwdCWWDk3P8a11JPrtb/IHNQ0YYdHmPJuSClLk0Dx+c7czCfuE6WRIaa49n75
	 9QpUZZx4lrQZb3J5DEyKMvdG5wXUk0BLAKVdOOa8bGfclZBt2TUL1MlFGTFVPUWVx7E2B
	 1Ra87avhxXXruiyTdeUakKrIrw4HS19zF3m7Lq9GNwy9F/C17mo68Mwdej0zwsnEkhqpX
	 CA8BfU+FrR5ArtP5I+Z3OUCUfggt5+H9N3eKHBQs0FQN+m9aELURFL8pHx0Ctr8TcZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625739;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8ygDJlR8LmKH7Ir4t22m4Jv4SXWPEi4siQpXnsz4Fa8=;
	b=QbxZE3Q6SYmSXiyKMMMyxE9t9iw8ha6FG4OqqKzdrtj9BS4wjA5Ued7nwZ9FJniJTo10
	 +KLngvqcsamtVy1owO5W5h65kLto8H1kWVzDQZ4kHIJHRW1t49cU4Ivfm2DOb5/upRNHO
	 yJHRBvgQ8nW6cI94rtM/olru1up1PefiPK5Jeh0YOLN5H2dst2O7Rc6SCE9O/eXEbycDp
	 dXAne6XQ5fF9TSPXuhsPwoGWxfZONOApLYB2M9UQOk1rCOmEu6Xt4cmHeKFVWnugiTcgm
	 v73uVYyoH1WF6dVpCQLEVGDoUzYgdSEc65mh6adYmFNkUfGOcPAUqW8/ngxD7moaCPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgwoiIEm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ABB5606A698;
	Wed, 30 Dec 2026 10:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgwoiIEm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1C4A1F000DA;
	Wed, 30 Dec 2026 10:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798625739;
	bh=8ygDJlR8LmKH7Ir4t22m4Jv4SXWPEi4siQpXnsz4Fa8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lgwoiIEm+M61RjIvd7kwK6LLXEnYsxHSP60j345wjW/mDKnMk7/7v0BnLknhmABRV
	 9+BIbWfMxOCrOjQe9+4dTpbQvhqn9YlDv6hJpPaJIopCWQ3nFuXqijXvW49DxviJLw
	 GmmYHlI3yei9TsW0p38iT5VWl8sG9Xe/HeNISHtiCXMh3DwhPGjlWsrQiUw9NMx578
	 ZyMaab+beJ1C5cI/e9JOAhIDUmf7eefNSamMm7shJcfmrfoow4L2vJEwLuYNmGQuEN
	 1QwitO9yYJmEy3+W1sLpvnS3PYCm73BIya65xPg/vKf81Yk4PGsNb3zgbmWLkbskV7
	 3HTrLfr7liudQ==
Date: Wed, 30 Dec 2026 11:15:34 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Karthik S <karthik.s@oss.qualcomm.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	linux-gpio@vger.kernel.org, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	Linus Walleij <linusw@kernel.org>, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: pinctrl: qcom: add QCS615 LPASS LPI
 pin controller
Message-ID: <20261230-powerful-logical-cormorant-98efdc@quoll>
References: <20261230064720.2583405-1-karthik.s@oss.qualcomm.com>
 <20261230064720.2583405-2-karthik.s@oss.qualcomm.com>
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
In-Reply-To: <20261230064720.2583405-2-karthik.s@oss.qualcomm.com>


On Wed, 30 Dec 2026 12:17:19 +0530, Karthik S wrote:
> Add bindings for the pin controller in the QCS615 Low Power Audio
> SubSystem (LPASS) Low Power Island (LPI).
> 
> The LPASS LPI TLMM is a dedicated pin controller for audio pins on
> QCS615 which supports 32 GPIOs (gpio0-gpio31) with functions including
> i2s1, dmic1, dmic2 and spkr_i2s_mclk_a.
> 
> Signed-off-by: Karthik S <karthik.s@oss.qualcomm.com>
> ---
>  .../qcom,qcs615-lpass-lpi-pinctrl.yaml        | 114 ++++++++++++++++++
>  1 file changed, 114 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/pinctrl/qcom,qcs615-lpass-lpi-pinctrl.yaml
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




