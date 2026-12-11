Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014464;
	b=yhuckbTFlfLa2KVd9GHBMVnWfo5RcLP4Tpch1pIO7Ck9GUByyoNsQKYbWIOp1r3Ipioh
	 mzuY6fxaSGJkW2ouNe2fYk8CcNJ361ts7mNNf/Pf7bCFErpyYh4m602uIhUMEtfI848BC
	 CJ+RydW/OwgYA7q2p2Q4qI7QoB8qCQPTcPQGyXvKCc3Eak/5sV/3ltANpy7HJ3DSC6Gw8
	 5Z5xIvf9+X4Ld3gA0M4xbv0X2evZFicmlUUXrOKfYykXf4M2gGbSvmaiiOoNFMSX+zU4Y
	 w3d/+v1nPJP8tXZ/gr8UeeY7pkQgRbi659jcEk5Ghfkk9MeIZGsvqI5HWqPa42SCv7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014464;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iKrJumU35K3FC21hof0X8bGiTTl5iI1w7oW/Hv/b3lY=;
	b=OPwUd2ZB6RwycsZNzsRw0mUw7kCvRstqqZeM9j9tzBYrQpBXsgWsxCFDD5IRJ/lgKWrA
	 JEaCAJpGr8UAQMD1G3b/7tnCg8PXI/BVntHg2RnABEtOa8ebAG0rRV1jdYffippSdFj5q
	 iNbUz3JN9uc7VGtFP9NQnrdxj9ohlHdMW+2xN+IC9AYI2pCsgYs7/aSxqRyvDqm839/Lw
	 /jr9jk4TH9VQH61MfJGsQYYCZ+7/FVJV8uJ3h4a71D4WAbrTsH2Kj1qcrP6xGCDBfgcnz
	 i7wwAXmM89vKsMSRfyTjOQYrGaSisQPIIG7hgFiytApNgqoXJmUq68pPb0wZvLKHCvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FtHy+Ek1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C51606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 18:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FtHy+Ek1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28F541F01562;
	Fri, 11 Dec 2026 18:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014464;
	bh=iKrJumU35K3FC21hof0X8bGiTTl5iI1w7oW/Hv/b3lY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FtHy+Ek1jYLYzBk/lh5MbmyRW0tAlipi2HiEyw34JP2da1+/MErGMstkioTuvJxDX
	 YRO5d/uKNaGtNOPUx/9ctuKV9AlpMqbEjaC+qX62MuNGNvGBaGBPHwnHozaeNVSrUk
	 cfaETw512P2gNKLUfIrE/YfJdaampd9ErEGrC1sFi3nIxIGNOiIBKLn/pVip1AiXMR
	 pUsLiwAkjqA6WxZl4fRDABXreZeG2mnQFZXsbiNxIf2/P7IUgoPtQhTdeBOk6tWKnK
	 uCgIiNW0HbDAjM7iHauyJmA0tQ5o9uouwUaKsoZO7MB1/7JkuI3E4sbO0C8rKwhp4z
	 gQbxssBCm0Wzw==
From: William Breathitt Gray <wbg@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: William Breathitt Gray <wbg@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Michael Walle <michael@walle.cc>,
	William Breathitt Gray <william.gray@linaro.org>,
	linux-gpio@vger.kernel.org
Subject: Re: [PATCH] gpio: pcie-idio-24: mark FET outputs and isolated inputs as fixed-direction
Date: Fri, 11 Dec 2026 13:40:56 -0500
Message-ID: <20261211184057.305588-1-wbg@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211-gpio-pcie-idio-24-fet-outputs-v1-1-c40a31513644@oss.qualcomm.com>
References: <20261211-gpio-pcie-idio-24-fet-outputs-v1-1-c40a31513644@oss.qualcomm.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Dec 11, 2026 at 10:49:06AM +0100, Bartosz Golaszewski wrote:
> Since the conversion to gpio-regmap, getting or setting the direction of
> any of the FET output or isolated input lines (0-47) goes through the
> control register translation which only supports the TTL/CMOS lines and
> returns -ENOTSUPP for all others. This breaks requesting these lines with
> an explicit direction.
> 
> Declare these lines as having a fixed direction.
> 
> Fixes: 1a200a396617 ("gpio: pcie-idio-24: Migrate to the regmap API")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Acked-by: William Breathitt Gray <wbg@kernel.org>
