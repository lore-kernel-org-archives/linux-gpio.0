Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280659;
	b=IrkX2foi71VJFyN+SPDtD8Q2hzP77TwOuD0ymbmACOGZz9rOIXKW6L4XNkHMmPGt2UkU
	 8GOPv9I+s0E7Svro4TeXfl8AzQylkZ4QzMb5301HsvoXgo6Ucz+Z3QL25Ru0j4duB+pW+
	 fZnmig7j2jFnhhrLunhcM8i+aoNwgG3e15V8AlGaEIQkckyUufIK7VavL/N69UG1Utgdm
	 HYgJQ+ipjgG2Q9VyQtC/WkFqJUDaRiXGX85OUxEH9cKoRXSsW3CJ8fs+FNjyoTIP9Yp+k
	 S4EsqLZ4thwVQBqFVPf3EROydu1g3gZYwKlUpUkXsO7oo7MHd+2OP1KJk7qZAkC1IPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280659;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=FFGg7EVbBGBzVmsmgnerbEiHUu6XZ0p3HUoYtNUhMKI=;
	b=SJuxsUviJsbSipHGpECtTSNiNdAgM9huo/b8vbwW5Uic21kaKoAgwDjiIZIOQDQLS5PN
	 WOj1+qv+fZ0a8+pBCIvdRq6X6QzWdBb4/0KsK6LLtoCsfL73Zy+K345XqoIXGFqIBdzgq
	 J2PcVZr6O1DPPOkUkzw/XrfHwzeWuWKfEsxeAqoE28wHWtMHKbmgA5leYhAxzUgvrajdR
	 ADEj3NYE8XQpP6WU/WsX06OHWG6epnZw4jPrk8LGi4F5qETKsIw73ToRFcWRrfDUqtXue
	 1nsrkcvYrQdD9PJxaRQ5tmmqTOdKA8s24IM25T4jmXlxD/DPemB1TKi/JFt9oYnX5vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3vyZgLD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CEE4606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 20:37:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3vyZgLD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 745521F00936;
	Mon, 14 Dec 2026 20:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280659;
	bh=FFGg7EVbBGBzVmsmgnerbEiHUu6XZ0p3HUoYtNUhMKI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A3vyZgLDBlMvQBT8AS5ZecS6l/ZtzDkiGlBLfC1xGVYJTkcPOjT0LbOn1KmbITeJC
	 IgTcoYVg6jJNPMFTg4mD2h5LT2U6oToprapdlnFiUgkRpsxCbggfTAf4oBbMFFe/ns
	 UlC2ELZrOXc22DpckNd88oideiGIDqcrZJjrP8NSkNvaOQVMrW6DN990OI0KNeobWa
	 yb7z7tltrY44v5deTp32sj5X8ztDbk+a41Q/b8KlIZWWaWVD8K6+zyw8P1g1GJoAdY
	 YqBnFbMxPkamQ+L+7umxq++CSkHDG5EYOxKP5TsY3lJ4FZYINVNulLUCJD/bIAkfYd
	 doRp47E7MQ4Bw==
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
Subject: Re: [PATCH v4 09/14] gpio: idio-16: create the regmap-irq chip from the gpio-regmap callback
Date: Mon, 14 Dec 2026 15:37:32 -0500
Message-ID: <20261214203733.368441-1-wbg@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214093925.367529-10-mwalle@kernel.org>
References: <20261214093925.367529-10-mwalle@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=392; i=wbg@kernel.org; h=from:subject; bh=ygvjKaOa0CCEWVjp2kc556yd9nqNIZ9QxAhC9l8Ief8=; b=owGbwMvMwCW21SPs1D4hZW3G02pJDNkKwQ1H58ZUm8fLezU1lb0QtvKLCeb6mrNId/dzlx3P5 iVL+3B0lLIwiHExyIopsvSan7374JKqxo8X87fBzGFlAhnCwMUpABOJtWT4px2dszp2wXyNCZIb uHXszezfFHiU3RQq6vt1rvvhXu6Kv4wMdydJ+tQv6t65yLtlqR0z64ljzV9Wzk1Xa/xakTAtscG OFQA=
X-Developer-Key: i=wbg@kernel.org; a=openpgp; fpr=8D37CDDDE0D22528F8E89FB6B54856CABE12232B
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 10:39:17AM +0100, Michael Walle wrote:
> Use the new gpio_regmap_add_irq_chip_nolock() helper to create the
> regmap-irq domain. Use the _nolock() variant to keep the current
> behavior.
> 
> Signed-off-by: Michael Walle <mwalle@kernel.org>
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

Acked-by: William Breathitt Gray <wbg@kernel.org>
