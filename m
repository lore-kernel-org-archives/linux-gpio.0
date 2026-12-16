Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416941;
	b=YCC0UlCcdAz6NpZ6v7d+ixjSPnU466Er6j8YBdsL6LMV5QHNcKuW7eJ5SV1PCWC8L4ha
	 A9bFfrTqTukfVVaPxV0wbSuRLvvR4LlvT57HVM4E2ik21yWSJlFGVccPYayxtAhxZLmnx
	 aLPnxJLbA8fsKELWuYcWBjKDdU8Jf/SWT2NzsXpd5W1YyH433p96PkuritnOIPxV/+xGF
	 TLTM3RXe7AxwMLuVpC/RjlIys7gEw4GrwuOgVuTnfBc0RoXCenuuvzf/1mc1LX+43I02b
	 fOfn5HH4T7J9g1uT6y3aUeXXjELPMPz0fCtxlE7G42MvJZSOhwHRZtMp+Q4b89B1yJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416941;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=QV7Dj1RsJn7qW2412Ho96o3a1UgPgGvavfBSwbwxT9U=;
	b=fot1i3ISmEG+v7/kLq9SSZJo3GrHg80UdvaARmVe9QiWyYlyoH2WicinUHTq5viOMNfx
	 SCcGt9TpO6SheB1NiU+zH0+pilrewweIA3j73v6N5fc2elhHAJG9r+HUDL0ljQCWuA7Ii
	 1wEhTv+zAhs7OSjbhGlHVXoBe8hLXBMnPr3cId/RPCO/RDBsydVxkz0EpvcxCoGNGsqAR
	 OVk8kv/Mt8vfVxhXKWgsftF7BjHs6ueed1ry09K/57PPiyERd8go3wYWT3+w5rVGOn5W8
	 KYU+wQEXrkcibuTWp/m/uiFkzpBg53HzwqaTtuJdlDpLFBKY96ZX7914nWc9skUEOCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSS0d55s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 486B9606A321;
	Wed, 16 Dec 2026 10:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSS0d55s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 343E11F01562;
	Wed, 16 Dec 2026 10:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416940;
	bh=QV7Dj1RsJn7qW2412Ho96o3a1UgPgGvavfBSwbwxT9U=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=BSS0d55sJhgl53qE3dUvn6WaRKKVfO4Dlz8oLFAMPy3cHqfqdSW5q1AZur73sXpGc
	 NQzGChd/2CFQRFfTArGIYeXCOCopal8soKC10j0yacmNeT67clOas5wLvnXsWrKFQE
	 4O1uUgYzE30YY2EDOPKOuXoAaifLaLGZ2l0tCO0W7OjEsKRyjV2rBPd+B3iU89Ph5h
	 vA0EH8zQF0bDQeCf3yB/gAtcBVZ6CfJBYCe8N/CZ6XEqXrjIGswsTRHPS5uoQ2oFa8
	 uoe6z54naFXfDJtFCQPdYIsq8yLr7kAImeZctI8TksL7szUWTQdIDxGLV83vSWTX/N
	 SO6xB1b0NMRFA==
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: document the Camano Top
 Level Mode Multiplexer
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bartosz Golaszewski <brgl@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261214-camano-pinctrl-v2-1-bbc722e61a6b@inferno0230.in>
References: <20261214-camano-pinctrl-v2-0-bbc722e61a6b@inferno0230.in>
 <20261214-camano-pinctrl-v2-1-bbc722e61a6b@inferno0230.in>
Date: Wed, 16 Dec 2026 11:28:57 +0100
Message-Id: <179741693738.18224.8446064707963552177.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-14 16:08 +0000, Aditya Choudhury wrote:
> Document the Top Level Mode Multiplexer on the Camano Platform.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  .../bindings/pinctrl/qcom,camano-tlmm.yaml         | 131 +++++++++++++++++++++
>  1 file changed, 131 insertions(+)
> 

Valid Sashiko review.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
