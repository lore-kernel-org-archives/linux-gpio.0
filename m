Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455119;
	b=xA2/e4VPSTXQHkUnPROkqkpK/r6cZdHifHwhQHHYq2rEb/0WjWc6mcquslE04mj5wrnj
	 cS3c+FPHbI16fU2PSYZRP94ER5bF5Qv3Bf1528Qafhdb4OnO4J1tgDWsrY1+gy6M3H4OF
	 sLFn1sTmuyCABM5jdgYvSA/EbjC3cKJhQwg1FlpKf7IHN2t+6dBqW+noE7uKrf+ReSqs9
	 m5JJYDo+5z5uI7jxz3CnoYfAtv/Jbu34ITs6y7+yAhARgU+wn94pc3TACSdm2Ulq3flIy
	 wd5VHHEHvWDUt7L8F83bhkKAuyRuEJkp0M4ky4vJHgkf1Jy5dqOmfejlY6gE1mFzyRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455119;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=K1OkEHOLSyJqL1lBBmdc8gs0E9OyT7dSmcwnpJpoJsU=;
	b=F975UycIXELi3Qjp6dl/ytnid/GLaYsLNLzLhpkDW3lQ6M0NhCKZPAmd7/bBWeVwJCf6
	 D+8f/S42MEKxr1bfrWguwztaPKd9XLZ23D5czzkfPdMP0caZJ/Dnz5R9LqNYITwlMwBZ2
	 8TT/WJFBbNSESirUJBrDJbQ0aQeDqCUqD+iPalhaJ8zaDGDecPcj4uWHoKKQvlFdni0Yp
	 xGmR++UD2tGzWoQjAsjgkUHNH2dGSquAM1w7bPMUGFk9HrAVL5iaDOjBJELj/Pml5Rkh/
	 abNIVanvPw+ow/M8BnwX2DIC/DSOrO6P9oZ6oLVNS5fJhxr4l3aJgog1EiXoqGHzdQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTCriHjc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0FBE606A681
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 07:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTCriHjc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60E841F00936;
	Sat,  5 Dec 2026 07:18:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796455119;
	bh=K1OkEHOLSyJqL1lBBmdc8gs0E9OyT7dSmcwnpJpoJsU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dTCriHjchRYxrn+Er9c7TvqJYKO9ymzklpq895ZGACO6utOCQmAkOy8tY7Vi8QjO3
	 j7BF1E3HZNkKKuPaHvaEXChnBIiDJ6HUvsedrvEOIRnFbs4v2RN9lb/xDTHXLV5vcj
	 d+6ndu692bQQeHaSqCHDATFNW1/35D46ptoh7JtwPoMIDz+uvidQ86IVFearcd+vdW
	 VCRxBGELwAVYM7oVsI8AnZVFUUVFH+j8X9wYJhIILgziu0vN12rMgdmtninrgJPGVS
	 I10Car8IWmyfiYbndqEiKnahSsXD/ht95U5lDlDbIIingsR+YyWSA4gUkWc9T5LDKB
	 EvUtLxDjhqE9w==
Message-ID: <sashiko-outbox-251218@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/5] gpiolib: shared: match reset-gpio against
 translated entry offset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pufan Jin" <cyan2254650260@gmail.com>
Cc: linux-gpio@vger.kernel.org
In-Reply-To: <20261205064355.137581-4-cyan2254650260@gmail.com>
References: <20261205064355.137581-1-cyan2254650260@gmail.com>
 <20261205064355.137581-4-cyan2254650260@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 07:18:39 +0000
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpiolib: commit message cites removed
  gpio_shared_add_proxy_lookup()
--

commit 2ae929cf5298a7702e57546d8873ebd3b05784d8
Author: Pufan Jin <cyan2254650260@gmail.com>

gpiolib: shared: match reset-gpio against translated entry offset

This commit updates gpio_shared_dev_is_reset_gpio() to check
ref->is_reset_gpio and match the reset-gpio software node's pin offset
against the of_xlate()-translated entry->offset under entry->lock.

> callbacks such as tegra186-gpio, and gpio_shared_add_proxy_lookup()
> hits WARN_ON(1) and returns -ENOENT.

[Severity: Low]
gpio_shared_add_proxy_lookup() was replaced by gpio_shared_get_proxy() in
commit 23cfadf96e14 ("gpio: shared: convert to using software nodes for
GPIO shared proxy lookup").  The caller of gpio_shared_dev_is_reset_gpio()
is now gpio_shared_get_proxy(), which hits WARN_ON(1) and returns
ERR_PTR(-ENOENT) on mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205064355.1375=
81-1-cyan2254650260@gmail.com?part=3D3
