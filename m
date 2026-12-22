Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938840;
	b=lqn1nTIY+Hu1Go6S6HoswHWJ8cnPPl/LYhlpAEcCYtc0sHhNBTy67J+RAdSDLFLYD2+C
	 Ws8qhl0+dsdVFJiqAhiLEdrtzLbIWR24iSV8gVO8IhQ/kgJS4Lyd3rvZiygGx8Amei65a
	 cLQj22bDSi4PUcmSGESCQAZTHp1vW3wzlJNPjXD0mNfqA9y0WmfnrzYZMNYOOBUqq8D6y
	 Eul/A4Mbb2BFQ/YvS7aQmvLYgPcJE8uYFu4DnlBfskYMkDPi0xyGJjvoudMxNX+Efia7v
	 EV+c2+/s0P3eJP9gVPXre+rpdVxWoS+aiBiVssIgsN2DT58gw+6C6qKvQ/BlUlbjsLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938840;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=2lwF6rRgZsYaFVPSZnHXcGx66TkUAfhWNpnyBRbzZ+0=;
	b=AafbFD+Kv+6yOLY7YSB8P7LhIELa4qQefbw6TFAXvJG6lZYZ3oFF76V8JZz3o+L5WLVS
	 h0OFGgJzq9YhZhq58rVzleBmcY0DAZFLLvTygUK1+PlVlzNc0qxGPLAcJbozsmaDqtR5l
	 u5B03ANDd51E6iGgo5/93jpyy1rwLFtbXmMBD69H5Zt/2UHMTsZ9lKiuF3BSasebSSRxF
	 hNfJ+jCM+6Rq1T1Mg6d7tkuPZbhmyQsP8tAWUOpjnZuWJS7UKqKWNJKuyAFQKgjL7Jjd6
	 vHKRhLtRhgzvbSwdh8NA5way0mtXxEDDwW2MGjCnVcqVjbK8+If5XXWjeLiD3TRugDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EhVnMiGy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9515B606A31A;
	Tue, 22 Dec 2026 11:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EhVnMiGy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FD7B1F000D9;
	Tue, 22 Dec 2026 11:27:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938840;
	bh=2lwF6rRgZsYaFVPSZnHXcGx66TkUAfhWNpnyBRbzZ+0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=EhVnMiGy6PefyAz0dVlsY/TvVCe1uxKiINlfbueXx8GWKobFw2AypWJA25+yfbYAr
	 7SSDwqeZsxLqqs3+v3C2UFO914ibbjOO0SsETLv92EJsVuXWiUcSByjODmkdFMYnNL
	 Ni138rMVuPZXZFBcHCiZOLh9oV9gIZZ6nqTxEzt8pw+78dXUp3AztnEdqhrj1jksUQ
	 y8MKkspqJX/5EalzASaKj03KUyV4bJwUANHchHQcvHkgFOcuRgv3gcgu2EMtuh6ZMX
	 x9ciGlMP+Bwl2VUPfhOj0wxJL8IyX6WzqRNAa3e2RWeJGeCwdveeQWPgLQPkjvNohM
	 sRL0zZgJrgNSw==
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
Subject: [PATCH v2 0/2] pinctrl: meson: Add Amlogic SC2 pin controller
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mayank Raut <msingh2127@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
References: <20261220-sc2-pinctrl-v1-0-f736299d0cbe@gmail.com>
 <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
Date: Tue, 22 Dec 2026 12:27:16 +0100
Message-Id: <179793883682.90035.9773990901917716001.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-22 09:08 +0000, Mayank Raut wrote:
> Add the 87-pin SC2 peripheral controller using the AXG pinmux
> driver. The tables are adapted from Amlogic's 5.4 kernel, with
> the bank D interrupt range and group names corrected.
> 
> The SC2 device tree will need the GPIO IDs in patch 1. Please
> make the binding patch available on an immutable branch if needed.
> 
> The GPIO header and the driver tables are adapted from Amlogic's
> dual-licensed Linux 5.4 sources [1][2], keeping their copyright notices.
> 
> Testing: Booted the combined SC2 series on next-20261217 on a Jio
> JMSC200A. Unused clock and power domain shutdown were disabled.
> The board booted from eMMC and SDIO enumerated at SDR104. GPIOA_14
> and GPIOA_15 were unclaimed; I did not measure drive strength.
> 
> [1] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/include/dt-bindings/gpio/meson-sc2-gpio.h
> [2] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/drivers/pinctrl/meson/pinctrl-meson-sc2.c
> 
> Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
> review, builds, hardware tests and drafting the submission.
> 
> ---
> Changes in v2:

Slow down. I drop all your remaining paches without reading.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
