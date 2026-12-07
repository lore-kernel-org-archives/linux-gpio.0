Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655461;
	b=Zp3zKBHRMP1MqaWFR9khzk2BtThMMfb1o2AxTGqmgz2BnwHTIc9CuKX2AgP3xzC/MzeZ
	 iWDcmlSSP/WkOt6AqA2vAR4QnrVLlYSitTdqpF+aGMWZyM7rSl1GjAh2VcIhU9nXY1fQs
	 0TcOyejUdsCu8nIXYNXN0LhYN5knFup62tkyVhldDEYTfs3QmGgGZJkNQIoXm3GGiNFlm
	 iwWom2WdPvLcftDk9Vq8BEJSp2Pr3rox1iewLldDkwMW1wY8DYejjlI/WENr1t0Qrn2ux
	 nzbs3t1MsP3E64pSqR9OFHx5kY62d7QvnpVgjM39bZvG7gi1NCvg3a8gm3W6xd/r6kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655461;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ld1v0f94SGQjUUxW2YzRej/OgE/6JgjQrxFT6erXz6s=;
	b=qmcaRQeyC/vFA5u1OKfTb9FTQEXaGVjV9HhuEFh4qGIeOXc3ldsrNFY6nEbNRUid5JMN
	 7ltDVQkG0oP2l/8d8a+YXungG1rdBmRMxvkfVxihdtXGgcpK8wmgzzQ0/7T/uX6BeX2bG
	 alTgqE663K+aRqBLnU2S5I2fCxMoyDGiiOGpgahd3Z1pVHYW1fmh3OJ4fl0DCTbNF++o1
	 0/Mlne83/QzaBeU+NN1sMr/tKL+97Yna+TKPC4su9t61ZbCvqTVvUlxw0nSlGjhomgKVi
	 c7GIExEajT1RBRJ6t9n2shViw5LP0qCIveFnBxu7Qc3bIt14zw2UWP3XIntwhnb0fvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+7gO8eM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F19606A690;
	Mon,  7 Dec 2026 14:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+7gO8eM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB76D1F00A15;
	Mon,  7 Dec 2026 14:57:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655461;
	bh=ld1v0f94SGQjUUxW2YzRej/OgE/6JgjQrxFT6erXz6s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T+7gO8eMhmQOc6+MUr43zvF85P3GVuur2ppN53LPJsf6I3IDpAw1Py4KicYfaXzR4
	 d9NtbkRrvAeCGj24QaN5/pBIcB5WoI41IvaSkynR4qbTj3+36jocThKHmW4ckTgV6k
	 KVHXhmWLh6G3X6tpKXdTXpZZ8YnxfNza6yUlpR0IU2065/Huq/QWu9w2C9oM5sI+yZ
	 i8042OwP4tLjnUWEmLWtiOoCCw6HE/rI6Yzvhw1OnUz34LMvle5pE/KLTVRsZU0GeZ
	 LAaEk8TbZHP5l1lpIVbSShiMBZxBuELq3ufSLUirgpJ2I69uUFBhFIVZcinVLrVCwb
	 l3vTqOOMvYEVw==
Date: Mon, 7 Dec 2026 08:57:39 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>, linux-kernel@vger.kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org,
	Linqi.zhang@airoha.com, upstream@airoha.com, Weifeng.xu@airoha.com,
	Conor Dooley <conor+dt@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>, lei.dong@airoha.com,
	devicetree@vger.kernel.org, zhengping.zhang@airoha.com,
	Rajeev.kumar@airoha.com, Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH] dt-bindings: pinctrl: airoha: limit the conf pins to the
 largest pin group
Message-ID: <179665545861.4059333.10840026354012781294.robh@kernel.org>
References: <20261124100746.3887616-1-john@phrozen.org>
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
In-Reply-To: <20261124100746.3887616-1-john@phrozen.org>


On Tue, 24 Nov 2026 11:07:46 +0100, John Crispin wrote:
> A conf node holds the pins of one peripheral. The bindings allow as
> many pins as the SoC has, so a node can name pins that do not belong
> to its peripheral.
> 
> Use the size of the largest pin group of each SoC as the limit: the 17
> pins of pnand on the AN7563, AN7583 and EN7581, and the 8 pins of
> pcm_spi on the EN7523.
> 
> Suggested-by: Conor Dooley <conor.dooley@microchip.com>
> Signed-off-by: John Crispin <john@phrozen.org>
> ---
> Follow up to the review of the AN7589 binding [1], as offered in [2].
> The numbers are counted from the pin group tables of the drivers.
> 
> [1] https://lore.kernel.org/r/20261116-resolved-riot-c6a310bb2d8c@spud
> [2] https://lore.kernel.org/r/e20f708f-ebfe-4dc0-a64c-1590fdf608f3@phrozen.org
> 
>  .../devicetree/bindings/pinctrl/airoha,an7563-pinctrl.yaml      | 2 +-
>  .../devicetree/bindings/pinctrl/airoha,an7583-pinctrl.yaml      | 2 +-
>  .../devicetree/bindings/pinctrl/airoha,en7523-pinctrl.yaml      | 2 +-
>  .../devicetree/bindings/pinctrl/airoha,en7581-pinctrl.yaml      | 2 +-
>  4 files changed, 4 insertions(+), 4 deletions(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

