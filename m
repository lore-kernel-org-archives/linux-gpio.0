Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.128.194.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897301;
	b=BaHThFSFu+ysWj5vuCk/0iQJqpnU1irsEZXNERURoHQXzBIjjzKZku2u37BVl+ZEbt97
	 v6Kbq2LeKahFBxosdZh+oOk9fU7Rx4o1CcnnQKq/G/xa33YidJtgjuXRdmeLHtc1Rh7j9
	 eSDfWdyIm1GlF9DgBoVLK+Nk4Gy6ZowP+CrLZOdKQtE8fHEdfj12dei5JkhBHTnfWXS3Q
	 tKGtHA1rDhPTo0OPdNU7OQLEbuulnZT39ZpEkIvTM4YsGyTh3MuhwL7PgO64yOTKzHXBP
	 qPaiKlNF2aM06vOZT/AJbpFgkU4G1lIP0iKRBwq57Hl1iwPelhM5xtmTDo4SQ3e13WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897301;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=NR5dhkYBPllht9c0s95DdBy8LwoJ5mgbFdXi3VvIgn8=;
	b=B1gI2c4D/XhvFrg7crXtRJgqNEKdpkeNh85MgZfAywvRZGO9LvLxrhyz18y9IloLVTzv
	 ZVV+PCb+F9uoDZeeu61PZWe7lW/PZFkPmuEXtwGxtwcySdajuTTKVVvTeV6769c0ORhL2
	 WO+Z2Ug5r7Lvqs+r9PzZrKDO8pAFgkDISK0D62vGWi3iyAZF7RoL+jJkU4RSaRVG6xYtj
	 rawpdhs/22dt+pJa9OqLs2Ov8J+2fUlv04kYt0GZoCSSBy0ObaDxuuvXQ3BsUJd4XLZ/A
	 4j/l1Ou4V1n6VybRaWgFA5xpRdFhZjFAUGVjpqwamKgpLkQYH5jLVZg7yq5VPTWSIiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ucgroup.io;
	spf=pass smtp.mailfrom=ucgroup.io;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b="Ss+7h/zU";
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=DPRQkBai;
	arc=none smtp.remote-ip=49.128.194.67
Received: from starwalt.ucgroup.io (starwalt.ucgroup.io [49.128.194.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A662606A31F;
	Sat,  2 Jan 2027 13:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A662606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=Ss+7h/zU;
	dkim=pass (2048-bit key) header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=DPRQkBai
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798897288; bh=NR5dhkYBPllht9c0s95DdBy
	8LwoJ5mgbFdXi3VvIgn8=; b=Ss+7h/zUkldNmuCTHzsdxSm3QJ4/xdkmZW51/DXkV3TT4G3L4c
	BtneUA4NIBP39ZyA3cwTCVSkB0gOLRp7BgBg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798897288; bh=NR5dhkYBPllht9c0s95DdBy
	8LwoJ5mgbFdXi3VvIgn8=; b=DPRQkBaiTM8w8yal6AwsBeJIkK7HdNFmbWi5UyeYFultmD0f5J
	LUlZUPp/q6CAX621PRYIiJ8mUf0flVmqstvdkBLo/WvEm3pDyOoJkcvsb5TJkQTzYiiV2rIqdOm
	1mM2YfBsTMi9Hx+6LabGlwVqnr8NwoP9hbWYBRJKYcrxPt/qazokjaMG6dXe5OHV2mtWkPwEcVb
	fqZQ9OJNCxurDkEzAH2vC3ObEWmyYKuUoJjTs87u9BaLirS2J9CPmN/KD9Ku5fRsHsTBvgHgwjS
	i7kIC79i+St01/oVDOjFUOkq3vBXoO0B4nifccsaMZJqN4a6RCcYDYUMxXPONazpY8w==;
From: Bongjin Jeong <raum.jeong@ucgroup.io>
To: Mark Brown <broonie@kernel.org>
Cc: Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
 Liam Girdwood <lgirdwood@gmail.com>,
 Matti Vaittinen <mazziesaccount@gmail.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, linux-kernel@vger.kernel.org,
 linux-gpio@vger.kernel.org
Subject: Re: [PATCH 0/6] regulator: Fix double put of enable GPIOs, and two
 adp5055 fixes
Date: Sat, 02 Jan 2027 22:41:22 +0900
Message-ID: <179889728280.536713.16927087219302624465@ucgroup.io>
In-Reply-To: <cf215c29-88f7-429f-a451-fe8b9e2e403d@sirena.org.uk>
References: <20261230121954.968-1-raum.jeong@ucgroup.io>
 <cf215c29-88f7-429f-a451-fe8b9e2e403d@sirena.org.uk>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

[Resent as plain text, the lists rejected the HTML version.]

On Wed, Dec 30, 2026 at 11:01:14PM +0000, Mark Brown wrote:
> Only patch 1 appears to be visible here, some sending problem?

Yes, on my side, sorry. The first attempt at v1 stopped after patch 1,
and I sent the complete set again about three hours later. v2, with
seven patches, replaces both.

One note on v2: patches 5 to 7 use __free(gpiod_put), which came with
commit fea70edc18a1 ("gpiolib: add support for scope-based management of
GPIO descriptors") in the current merge window. They do not build on
regulator/for-next as it is today, they need v7.5-rc1. Patches 1 to 4
build without it. For a shared enable GPIO, patches 1, 6 and 7 also need
commit 23cfadf96e14 ("gpio: shared: convert to using software nodes for
GPIO shared proxy lookup") from the same merge window.

If you prefer to take the set before that, I can send a v3 that does not
use __free().

Thanks,
Bongjin
