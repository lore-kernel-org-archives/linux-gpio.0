Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221258;
	b=qSwoOI11GDJ/JixHv7Csecw5Yko5Sphl0r8h204BjKHtzG6QEwUC0OqdoiJJCHcOa+EH
	 dMFmR5GTQLwJV2V3FS8RWCJGR7ub3vfn0puXVcpT2zqtWjWrJf7HED5y5drN4qWU0qULi
	 DbPxA/+9H2l0YA64gciW20uec6lrCcxaOZj/IQfvhrM0ZcvyfZRBc1n2Dq957lQ3Lvb9w
	 llFehJLE98r3AeOgMo33AO1wYjoMVF4HVSzrqvAbZGrv85hUp7lkizMRUHMj7PCtGdnHM
	 jFVIobKvOSpCys0ddZCBAowRB4KjwHEQ6UDHNpdGGkXeVsTGP5Dob536bV4vE59Jq4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221258;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aXRbfuVsQBi1nol+6ITkajO1kKasVFwsOyve6A1tAUI=;
	b=kLW9feMW2/G1d/wqgLKpJpT64RfkyBOK4Yiglte4dB4TTAYM7akD0lSyREQcEfKeJNRx
	 EhkOrtnLyETmTbo21QRHhqmLTDWroohDz5zZWWTGHofybMBvfuoR36MYwrxf0pLTYRuMA
	 z8KwjwecRlQDiK0m5b7Qupyzne+B9F0URhA5lsyvwQjrLL0/YS8HUnnN5n/4Tn/dbl0sD
	 RAse5i+ifM03NkwN03EDOUUz7wN0KJ+28oSO+tEkROMriqYIcfUVt5IilHiB3HgYqw7iH
	 FjlK/J5epCXcugcAqnV3aAXbUCuFf2niHWl5nvBLlOA33rH2NY/oBpA++F1EaZXJ9ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYO+rqXT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 126C8606A326;
	Fri, 25 Dec 2026 17:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYO+rqXT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BAB31F000DA;
	Fri, 25 Dec 2026 17:54:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798221257;
	bh=aXRbfuVsQBi1nol+6ITkajO1kKasVFwsOyve6A1tAUI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AYO+rqXTiPoAS5BSQtzeoKovdk0dmMWrL72ttqsutzMqHV8ktk4J+ITcl+jKoNfcT
	 qh6iYrCbjuFLCKsI1sOmgq4USitUwOPm1VsUsxJRZ98nppjs64s+vXeWiwGmqMEkNN
	 vHGpJ+XGgbeTnu8pMYGh8LTYt1Y8D0X8srqiDatsGemsJQxFwGgOKekrP/NcOsWOeR
	 +kx9sDWlgM/qOfBizehR30Rhfb+NkLFZq5wJfIbRtBJqHjches/0UQAH89a0sTsjJZ
	 GGIT+TJSmM/47YMerPfJWWYGN/YELIBqxHSpvnNeF6K3YzYzz/p8LIGztnz2WjAXA3
	 PLzdgkB3lnJBw==
Date: Fri, 25 Dec 2026 18:54:14 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Joachim Eastwood <joachim.eastwood@gmail.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Viktor Oreshkin <imselfish@stek29.rocks>, 
	linux-arm-kernel@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, linux-gpio@vger.kernel.org, Alexey Charkov <alchark@gmail.com>, 
	Linus Walleij <linusw@kernel.org>, devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v5 1/3] dt-bindings: pinctrl: rockchip: Add
 input-schmitt-disable property
Message-ID: <20261225-rich-earthworm-of-vigor-04eef2@quoll>
References: <20261212-dw-hdmi-qp-bridge_attach-v5-0-7cd2428bc15c@gmail.com>
 <20261212-dw-hdmi-qp-bridge_attach-v5-1-7cd2428bc15c@gmail.com>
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
In-Reply-To: <20261212-dw-hdmi-qp-bridge_attach-v5-1-7cd2428bc15c@gmail.com>


On Sat, 12 Dec 2026 15:24:58 +0100, Joachim Eastwood wrote:
> Property is already supported by the Rockchip pinctrl driver.
> 
> Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> ---
>  Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




