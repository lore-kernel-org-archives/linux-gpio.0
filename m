Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534200;
	b=xqtjIe+keNyig94YFsFWr/2MVDyMsBNvkit7oCfp4K17KqEQl9vkbkJlO9CewiZLICH4
	 82Ws8wEoDLAmOrKrZkOQG3+It91SzF149kBPubXV06pbPXvzyRqHHVt6x8ATrxjpol+Xn
	 1rpnVWS/fu+l2LETo4yCDwqGijIz2AUxP9edjhJ5cFUX7ekPBxI83Y4dQczxikZ9bvtDU
	 kpUgNZH+g0WLAzp0wiqVuc8ySw+aNGANIpahpg6y3GNbvmlrMLu07kswjgP8VNcpwuBPA
	 vGGzrsiQTCG5pn90JR1c0T83wn3G57+DnOwcswtn3tYdgR0IdzevaRfzLSZqEOedQwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534200;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vRHaCJKVL1/QV955PykOX5GzodqOoFoH7CYhUgLgKZs=;
	b=GDKQz1lil2/JaFMRyigplGWI8JzFLXaKku5wGqn3StxdgZA65djxAQr3Hrlr/AleIRWU
	 cv9OzekDamez3Cp4mf7Mgebojk/tHUKjJj2976VI/H1ZudMwx5SjVUpg+ECTSz7nv80xA
	 /FNhNgpxoQHG/T9on7pG7xsDfZNCyRLzvo7zvjHgKW8//JXQegRAlsvrLavgzIf95VkrN
	 r2Vy/2gxrVYbDlYTPe1gItkqf/qXAh61ryZOII1NDRqrOU58RsyUu+JUTr87G4VS7mPE5
	 NZaFDVXIzLdZ3UsD+w9Ol6iDfc8hrgwLBI+YPeia74zjK8YQBgVfqPsf0Dhdn4RCYIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e3CnPlbf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE386606A330;
	Tue, 29 Dec 2026 08:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e3CnPlbf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95F111F000DA;
	Tue, 29 Dec 2026 08:49:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798534198;
	bh=vRHaCJKVL1/QV955PykOX5GzodqOoFoH7CYhUgLgKZs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e3CnPlbf4Ac8bWVdlyxeaWDSG6ygIrHk++KT4c+g0I7jZfYliJVbwPTrH4/YN7tox
	 DTkYl3LA8madlglB3tKRsaXWAdtU3b66HZsQQ3OaGGlVA2YnlN5YY3AsnC5ElAQ//3
	 brNmIQ72PL59jlAu39ncZgxb4Dc03gFHrY6nJ+UYHBSbSevVUZY1TgonYVJd6Y+0+T
	 0wWbmEJqS9tI/pp8KBC0VKhC+cEwoElhW63Ew0TiNDZiLVM4wL9QutCs/a97OUcaFZ
	 VQdi1jwDmxnMn9pVwEbZ+//Pqmcnu1m0JZM9ntn1sA1DV66E0yyjuYAT3I2Ws9pKCK
	 Lua/O3W1LK2VQ==
Date: Tue, 29 Dec 2026 09:49:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Linus Walleij <linusw@kernel.org>, linux-arm-msm@vger.kernel.org, 
	linux-gpio@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Dmitry Baryshkov <lumag@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Stephen Boyd <swboyd@chromium.org>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	Bartosz Golaszewski <brgl@kernel.org>, "Ivan T. Ivanov" <iivanov@mm-sol.com>
Subject: Re: [PATCH 8/9] dt-bindings: pinctrl: qcom,pmic-mpp: Add
 drive-strength
Message-ID: <20261229-legendary-cat-of-biology-cc5e7e@quoll>
References: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
 <20261228-spmi-mpp-fixes-v1-8-6892b3a73c69@linaro.org>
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
In-Reply-To: <20261228-spmi-mpp-fixes-v1-8-6892b3a73c69@linaro.org>


On Mon, 28 Dec 2026 11:19:45 +0100, Stephan Gerhold wrote:
> Both the SPMI and SSBI MPP drivers use "drive-strength" to set the current
> limit of the "sink" function, but the binding rejects the property.
> 
> Add it with supported hardware values: 5 mA to 40 mA in steps of 5 mA.
> 
> Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
> ---
>  Documentation/devicetree/bindings/pinctrl/qcom,pmic-mpp.yaml | 3 +++
>  1 file changed, 3 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




