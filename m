Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281134;
	b=pYMlbYzg2CF17BqGDOVwEdhxdkJTOC1JmvlafmxIA0PNN2xbrm3quthnlwhkLHLiK5xI
	 7F34QRRNmjEd8DNGBhA/8ooHK4d+2isCk/hfIrgnzXjlHSEZSmb/ImYoOMH0G5nGfJCps
	 NKop5KzgsFgSoBidT7u2Ys6ivl2HQbKtXss0tOM+gNJcNU3sJJzFaMkW/qd0uX42IPOhc
	 AxNJBjjxEMa714IhiZ7Bkn19HHbq79ADZgFNBd0QnrsEv7dDuyt+TiGEFpcbT2u3bn+Ec
	 ufCkk78JyZSVoaUq3lVYWG2CMuK0FAnW6TDVJqVuJ/CjIhCxrRmbO8ETCkW1HpuohnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281134;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=5bRCsxFhFPoQaltx44VFQr8cAycJOtVy6rJfLo9dnuA=;
	b=RHJaR6ahtwAVzvBL7DEcKZtaLyhYTe0SrfjCk7bElcNZ2nFTTVJHMaMH+/BlyT71M/1I
	 iYYN414sRYEF4lVlAwoP5dQ8t8i41ToXJTYU86eGwCsrdblXi2ufiavU6NLzYrkQ1o9Sh
	 VkhAK3ItnCX5wc4YHc/4UGQ6U3bhPFwJdChIXmbhOTvhfIFO7KlBZL+tTvNwQP+FhqBV5
	 CgE+JuaUmiwaiPo9xGQS4q7oHfe9mgXz7iS/AIRclbRaCtRBNl1yI9YKRDfPqaDNDiBVL
	 EFtL4yawjPF8nem6Rm67Kw5B3QmWednXz9uuzv5CykaTP6rXANeVOQm3so/k8JUlTEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YX1+duF2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A73606A6A5
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 20:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YX1+duF2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5CAF1F00936;
	Mon, 14 Dec 2026 20:45:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281134;
	bh=5bRCsxFhFPoQaltx44VFQr8cAycJOtVy6rJfLo9dnuA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YX1+duF2Pe5R8gMDDjabHmC5W4hNfUa61RCkHOIZ9VO/KZUlf4LYLrC2UVEMZMCNj
	 A0WSg64mXo7b/Azzr04GM1rAMR/3R8OcU/DOUF5nIW3ONMMyokln0I03EDx/J1FNrR
	 t29klYNliH7vaWtqML4a6ooh2DmtklfZLIxeFHYqzE0uxfpV4TpkJH6LfVtbmQvzCk
	 wbktgRa/ShGtfrrjluNfZxmq/7XuFyV4hHnn+HpSQ23shDiKs3dLrZjkRaqfpPL1Nf
	 Gtcy/aCkx3YBohwp7ilxx0Rgi1bUkhPiBGsjmY/0fHcwsOhTimEOjGh13RQBiBxobf
	 giZ7dN8rTK8Vg==
From: William Breathitt Gray <wbg@kernel.org>
To: Michael Walle <mwalle@kernel.org>
Cc: William Breathitt Gray <wbg@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Petar Stepanovic <pstepanovic@axiado.com>,
	SriNavmani A <srinavmani@axiado.com>,
	Prasad Bolisetty <pbolisetty@axiado.com>,
	Tzu-Hao Wei <twei@axiado.com>,
	Karthikeyan Mitran <kmitran@axiado.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Lee Jones <lee@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Long Zhao <longzhao@ambarella.com>,
	Joseph Telaak <joseph@telaak.dev>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4 13/14] gpio: i8255: create the regmap-irq chip from the gpio-regmap callback
Date: Mon, 14 Dec 2026 15:45:28 -0500
Message-ID: <20261214204529.369050-1-wbg@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214093925.367529-14-mwalle@kernel.org>
References: <20261214093925.367529-14-mwalle@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=392; i=wbg@kernel.org; h=from:subject; bh=2KmBkj7jsTKYkud8wNGjX/AANcYM6sqNGgt1O8Atrl4=; b=owGbwMvMwCW21SPs1D4hZW3G02pJDNkKobFfpso+XdSz6tdxWfu7S5K3KG3Ny5zU/cNqvVv30 psbGXvZO0pZGMS4GGTFFFl6zc/efXBJVePHi/nbYOawMoEMYeDiFICJ3J/CyHBJ1LdFsT7h15sf l9Zyy20705C5Y8vq/ylLeo3S2uf9vmrDyNDffeyxgdSj0mqnDYv3X31aezbjX+udn1FGL3Mmlbt dFuMHAA==
X-Developer-Key: i=wbg@kernel.org; a=openpgp; fpr=8D37CDDDE0D22528F8E89FB6B54856CABE12232B
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 10:39:21AM +0100, Michael Walle wrote:
> Use the new gpio_regmap_add_irq_chip_nolock() helper to create the
> regmap-irq domain. Use the _nolock() variant to keep the current
> behavior.
> 
> Signed-off-by: Michael Walle <mwalle@kernel.org>
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

Acked-by: William Breathitt Gray <wbg@kernel.org>
