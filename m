Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738525;
	b=LR9rjJn+d5Fo860D0+QNlYHunfhjGg7uXQQ6ajCz06KxRDYP7YZAKw4gboqHabcEWU90
	 FYWhv9Cz8Q2+UumaFWNX9yyFk2uugIBCr/n/ZwbeLwp+nKNlt+2h7QDJpGsfkTwtzJZ9b
	 mhYXVP+/vedAhY4+qXf2ljeaEh7tX2kfbguESxqwTCJhXi02QWfh4OiSGPzhBYd68qGXl
	 WIfvBLyI8Exz2ni1zk2Va+QCf64jEoXu0xj5xLR9oix4kXN/UiaACPpEHeWBsCOB3WLPb
	 Pw3pDJbQUdIPT+xCnGOrL2fzhxZ0vvbOCmBMCKK9NZzP5//1UeRp8+hQ7VKrfOiJzbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738525;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=01mW6J8d2MxoYrvNN3PN+VAkqd5/O9eoo4lEblpmuHc=;
	b=ZQqPU2RKbNIxZl8VqjF0Zc8do3gJ5HJbiQrORZVvVnQvtIkuZDESSCcwZr/sOGLq74xy
	 bqOfJbDT0vijiI0TBCJxuiMkBhBziEOhI7sdLPptlDDrtelz/AAdIFfAAuwpfi3nDNRNG
	 pfsjQZMD3i4gFvcOuHzZkGhgQ5IE6yXN6NzIdl1i8SiinHfbx5Py7Dp0NJHfHXDdF8ZRN
	 fIyuUc7ospKCWcOVcycvsWVz8BwkDHCAHX6m8hSEKa6KmKoLK/G+XRI3h8WpsELKgmuRn
	 0OroVoK907C5q7Q8oxdYmw6pxXYIm7lDCDDdJHEjVZgCV8rLARbSBDImSOkAyvHyBpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jgNFEn/a";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E121C606A31F;
	Thu, 31 Dec 2026 17:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jgNFEn/a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 926BA1F000C4;
	Thu, 31 Dec 2026 17:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798738524;
	bh=01mW6J8d2MxoYrvNN3PN+VAkqd5/O9eoo4lEblpmuHc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jgNFEn/ageHe5v+qyGJ81hpEmbaI+Js6YHVagBfcfiz9OUZ4/cHHhVNIX+g/WP392
	 loiV7F8rNCQsA53tQe7jdt52FegNGsaLYj8tH/fbbij4RXrL5PuqzLhZk8n8934EvG
	 snWUGGvow2L3g+jdKgQY/92m+iWq1h4a5qzxo2mBs5Wxkgp2dkmoTQMoXaPL3L1Zk3
	 5sB19tLFRiI4mu0B1RTpZfDyxs3sBJfra82LNP5VaxHuwSQK2Yg+0pt7WS3RcFI7fB
	 3q8DWsHz6qdJ/M70yhuqBCLa7gt/2k33jxLDMV5j+Br3eOUVTV6jPzczIxTGl/dWvR
	 z9CP1BgtzcSZA==
Date: Thu, 31 Dec 2026 11:35:17 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org, Linus Walleij <linusw@kernel.org>,
	linux-gpio@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: Re: [PATCH 1/2] dt-bindings: pinctrl: qcom: seca: add gp_mn function
Message-ID: <179873851695.523938.5238102101582811948.robh@kernel.org>
References: <20261231-seca_gp_mn-v1-0-f180b71d9bf8@oss.qualcomm.com>
 <20261231-seca_gp_mn-v1-1-f180b71d9bf8@oss.qualcomm.com>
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
In-Reply-To: <20261231-seca_gp_mn-v1-1-f180b71d9bf8@oss.qualcomm.com>


On Thu, 31 Dec 2026 15:39:13 +0530, Pankaj Patil wrote:
> Add the gp_mn pin mux function to the Seca TLMM function enum. This
> exposes the GP M/N divider clock output and is used on gpio35.
> 
> Signed-off-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

