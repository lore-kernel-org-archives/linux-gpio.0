Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625736;
	b=kxivCN8s7EuKqYnBHxaLSyPom6yAtU7vOn4EkwFHqRZlT6TGLCZktWwQ7sUxD0N7Trx1
	 yWTw1GS4QNlmhbo4zHjeztgO7orH5UjvIlfjMxEOQ+3UvAs7AM4MSQ4/VSgC42IIAqSAA
	 4liU34erxIDZukyuLwqx5aG+0mSyYrXQUT+yV7p78YQ4ktMrWJmn7uN5bzn0aD0vXNq11
	 ejdQnNXcuEynYGHFBXkJVGcGpn5rDHCcIFdJQTc2MjlRgpwjqWGJyesbFtjKVL/Q/oI7G
	 WKw66LvGPIsAfUOiyc44oUPoLUjO2vIqq/W64PSKlICDQroSycl/pld2zcnoSwEqiog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625736;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pXe0bfsS1YvNRstEfFhSZwlCOl0Bv4n/h/h9tiqSV8M=;
	b=ISxdH5FtNvIvl4nluwGHrS+2SBdfq77obilSVDNKupxfz+TmGVUMpKnufDX3SyNE0pPK
	 HtmrvQQZ6Bl9h6FqNaPjFvUb3vuUHhAMQRoLvgsDJnQjkO4PcNIgIjAhxeSqVYZVw8g9s
	 O0zyhwIE003OIFueyJDDs7haRoEI24Az7q4nR+kxYJUW2eN1y2OBP6sJiMx03+Lw2HpEJ
	 9T/Gii+uPwLPP10m7ir5QYdD8Qwq10KVPY3exsu4bMNkM3nWrpSizFcWdPoxGQ+BXNc5j
	 aXh73djdqckH7j/AiZuKzcvxUNBmYeVgw/nnz2qoBqVDqZQbEWOTDW2sLF2Tfd6eIhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UervuOF6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C97606A31F;
	Wed, 30 Dec 2026 10:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UervuOF6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 322F91F000D9;
	Wed, 30 Dec 2026 10:15:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798625736;
	bh=pXe0bfsS1YvNRstEfFhSZwlCOl0Bv4n/h/h9tiqSV8M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UervuOF6cDFy0BdU38cF0idNFM663ijnhQR9j1U7va65Qq1X8ZOoEjrAuezat0WfO
	 4h2XqxrEFSFHJA9IivK5jg1i4YGCmBOXU2Y4ikyhP3oeOBTgwf4RllJfteqWM85Dmt
	 meSkM9hBdU/6clzNvaFG0rHtRWpYG1xmNg9jsXS0bigHQ5owwkL4VxW35Db2CGl3XA
	 qvxuWNQIum11q8tPEih4CkyvCAe72+10M9pjyLw59OmRl/ui3tVjmns7eTxwD1uX+c
	 3E8R/RjF0f9HDfcHzI8QVFdhl4BEiHEnp2JCbcL3v83h1DlrOjwJbweqxuxqiR2htQ
	 BIAU3627964ng==
Date: Wed, 30 Dec 2026 11:15:31 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Karthik S <karthik.s@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] pinctrl: qcom: add QCS615 LPASS LPI pin
 controller driver
Message-ID: <20261230-resolute-garnet-donkey-346dea@quoll>
References: <20261230064720.2583405-1-karthik.s@oss.qualcomm.com>
 <20261230064720.2583405-3-karthik.s@oss.qualcomm.com>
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
In-Reply-To: <20261230064720.2583405-3-karthik.s@oss.qualcomm.com>

On Wed, Dec 30, 2026 at 12:17:20PM +0530, Karthik S wrote:
> Add pinctrl driver for the LPASS LPI TLMM on the QCS615 SoC, supporting
> 32 GPIO pins with mux functions for I2S1, I2S2, speaker I2S MCLK, and
> DMIC interfaces.
> 
> Signed-off-by: Karthik S <karthik.s@oss.qualcomm.com>
> ---

Please address Sashiko feedback.

Best regards,
Krzysztof

