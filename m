Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826407;
	b=WKCJbm+YPvDMud0vAvKgsbrdnKgCc1UgDLAwD0SDiR2CqcIAttTZPp4U82VJDQ5ZMCfB
	 msFyVvj0vlANJNixSMkauwsGYRJWCQbAEGmMtqBz+tYF6loxNLSxh41NM5VilIeXGxpC1
	 dQzmRnJqQXTt3p0iLJzrSSpp77708fqdHB00MeqrfAwEfd8jEBFHVs2a4R0UdHu6i/Qvn
	 4BlhoCdFw7tK5vEzpKB9JyPDzM2PAz6luCeqZpuS4sLdhROXhZuZDHB+/1Ys4c+7NjaCN
	 xJ8COvUgkkeGWqth6yr6OtItmfPtMcbRfPP1mP/Ze3tyrU//uSgQQfV1VkrRIhEUrCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826407;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jfaU73IvNJvl1NYr+w1SEKUQd1CtrlriObrpRP51bx8=;
	b=fMpdbLsvBONqPVKWRncAEh6+I3SY9RUPf6wzuTW9CZKmhWHCviyE/Y06g7iaVUadfh5T
	 RVB1hWvm6ODegJI7BEbzhRf2hXXlUkrluHVS3m9UkgF6GgQKYFjfW7M50/mOIWecxTKA0
	 a12+TaSVatjkT7SEBLJsUawaDVZWikkpu1MBPBn/jLrK8kfBO4HM2rwtmU5WyXLK61SV2
	 q4tlf0fjLLOd/N7xyWoALSPVBcxTFbqU1wDBAKg4zGQ7IK/+2iqkdq7YIvbCnwXCtZlWn
	 VnWPRU+AM+/imULwRZEO9ngbllZqMUVH5n32cDtF+jVsMKQNFZXGr/ybQpG6DYsM0CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5PF4U9H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8FB1F606A31D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 14:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5PF4U9H
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2B4A21F00A12;
	Wed,  9 Dec 2026 14:26:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826407;
	bh=jfaU73IvNJvl1NYr+w1SEKUQd1CtrlriObrpRP51bx8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=C5PF4U9HdEx1Xn6XP2jPWgx/ohKMNhn+xGox7mCGuBu3aG/adpJrvhNrZmvMRZCQ/
	 RVXMBr9WHeFGnGrP/Qrpl0rY+4pTA4EU0KG09COOZl4vBRowyGXtccLeLLRlMb2tWo
	 bjfKWJlPkdX6zt6AP35/u/nQAjwOZNYOvfQgUHlW5BXCYinjUvCbLgtQK+mW9RqfK5
	 6qmJhLWFe4G9fHdemmAWXIaIj6S1PdxPshvsl4CikRMgNnHbBt83wY34jArSVbAchS
	 8/mthk4Vfx+RCJhNrF07Y37h2PmzLHME+zLwVZDIfQJ/KRKEam+597jtT0aWupgm0p
	 cwUjAq3tLoWBw==
Date: Wed, 9 Dec 2026 15:26:43 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Linus Walleij <linusw@kernel.org>, Lee Jones <lee@kernel.org>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Jacky Huang <ychuang3@nuvoton.com>, 
	Shan-Chun Hung <schung@nuvoton.com>
Subject: Re: [PATCH v2 0/4] gpio: Unify the GPIO controller node check
Message-ID: <s6a7nuzcqxrlw7qgfogdk5bit45nhuw2naflrmzutw6gzpit63@k4bf4rdks7id>
References: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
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
In-Reply-To: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>

On Tue, Dec 08, 2026 at 07:35:09PM +0100, Andy Shevchenko wrote:
> There are handful of drivers perform the same check in different variations
> over and over with a potential to make subtle mistakes. Unify the check by
> providing a new helper and convert a few users as an example.
> 

Does this series have any dependencies? Sashiko failed to apply it. It
looks good to me but I'd like the clanker to sign off anyway.

BTW Linus: is it ok for me to take it through the GPIO tree?

Bart
