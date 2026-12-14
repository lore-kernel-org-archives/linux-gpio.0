Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280846;
	b=3tX3GqlOmy5VZHsRqBuzDyiFm8Ms8MyaG36txVNrFMRuSWgYUpli6U8APSqjZQ9Zhz6T
	 Km8olf/Vrvto2r93KVMJX6anhW0EMDjOliiN58jkETuOVxAhv8GxNL/UJUlLPHh1vluEQ
	 53XG7X7/IDh6H/EUETl7y7qkWjZdbyk3e0vtMDBaPfECL5CCgGTjGzC4NyPTFucmHQ3N4
	 ekljExrE0T4iONzcw62k3hXMMWWISUdl4zFiZnRV9q2RIyPfIIl4GF8BiDub4oGQdUnxg
	 aOexWk5vMxdH/Ez2dU8shYBoSYjVHRGx64WjhwTgynmghWul/36CO66qa+R9g9mG/nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280846;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=1O8TJbRNLC+ffxXjmPVeEGk7GjosuWGcmXbAL1emnto=;
	b=0YKCPfwMb+WKdK90744XDJyCP7SPAhb6b530c+cjhB3hxeYjq8qyI5Rypb0LszqdHpDN
	 lrC2WQUzL6h6bu+n6lblnqDvoPJCEiznmXdS3SGhAl95H2mSoBGmkTkhb7l2sjb0LzVGQ
	 GgVjZWnBeR+BVPg8TSkNSaPi+5/CvtZBeu6g294svHV4RUM1tnNG+fTOjLfwJpp1sGZzf
	 lluiLwd+/B2meIuXE2JbD+tnT9s3eB1OkONTDt/RrtWQIG0hKEekujy9ffxYb94wpQHsa
	 76Z9m2e+P72rf0zGRIrVrwum195jeTKR9puuOxgPXDyn+tSJark7FGjkdgUp3OMO4gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZnc2fZV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D1C606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 20:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZnc2fZV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 749CB1F00936;
	Mon, 14 Dec 2026 20:40:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280846;
	bh=1O8TJbRNLC+ffxXjmPVeEGk7GjosuWGcmXbAL1emnto=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GZnc2fZVV20MEq347Zh0Vrg7nakfDOSWkKptWJIEUCkBik/DyCRjqBuMNT/lSqTNN
	 4fLNH3ndLrqqDd0avpNiDpuDkn7DqJzem5hraxBFSlafJGyvFhlPLxFVL4FeYM6D6J
	 dYuI5XN54UvDHMi0j0M88gGHjqD8/XhhPEAFx3vjU1xOk18VpFYq1GG7dkB+IEq8Oi
	 kw51S7fMR6YN33twrtRyDlpCbLsq/r7Zx3/9HbHf6El0av2WAdrs9gN6z1IbTFTKjr
	 ae/z6lqVoVVNY/47wdX8Pur92b8r4dZjwsFxGQMsxEs9y0pLBaOgC5/ee2dWPruYag
	 ez5+FMXRmD1nA==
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
Subject: Re: [PATCH v4 11/14] gpio: ws16c48: create the regmap-irq chip from the gpio-regmap callback
Date: Mon, 14 Dec 2026 15:40:39 -0500
Message-ID: <20261214204040.368699-1-wbg@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214093925.367529-12-mwalle@kernel.org>
References: <20261214093925.367529-12-mwalle@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=392; i=wbg@kernel.org; h=from:subject; bh=8++sDA2IEqLg6JqLjmutHZyPHtwjkqS7Gvvx5S3LHdY=; b=owGbwMvMwCW21SPs1D4hZW3G02pJDNkKITZTD7dwCwr2z/t/2NR2wavcNWwfbsrn1hcv+v6UP 8BTKUO2o5SFQYyLQVZMkaXX/OzdB5dUNX68mL8NZg4rE8gQBi5OAZhIOSsjQ6NSGod2HJ91ZzXn nN78syLur1fMkLvVYy99MOPoWm+zAoa/onVV/pdmd3KVrZ9YV6Jq2zhJ+daEL+m5k9Yv6rA1mnG YAQA=
X-Developer-Key: i=wbg@kernel.org; a=openpgp; fpr=8D37CDDDE0D22528F8E89FB6B54856CABE12232B
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 10:39:19AM +0100, Michael Walle wrote:
> Use the new gpio_regmap_add_irq_chip_nolock() helper to create the
> regmap-irq domain. Use the _nolock() variant to keep the current
> behavior.
> 
> Signed-off-by: Michael Walle <mwalle@kernel.org>
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

Acked-by: William Breathitt Gray <wbg@kernel.org>
