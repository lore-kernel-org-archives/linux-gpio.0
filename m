Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261064;
	b=jW9zw0AzwdWSILdCboob6e9+3coKE219vWhhHULUqks2WGhTF+mqosJxlW1o7sPG4L5I
	 aFOF78u+9z7kfVTtPKqckxW9bpk9JLllwH+1HAUm75Ja6pztk7nTQnRgPKvdKQi8m8SgS
	 tsSs+v+rOEMBz28Ub88o3qULMeJkKeSiyzZiN+NIjZUlsKdqJhae30AvXyWYkYiGt6Nek
	 x+r1jOvax2BinidU6Xd+3HaPxA28FOv3NMKmb+YqcAtHn21NVqtrJDEgt2NZ9Qi7WBCF3
	 vMAC57x6klkc/ZYpYzUdBYMf3xHfoBxbyXfqr4P/BbrwoMG2Hf76umIGgYmKXDvHCmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261064;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=5807pDalHSi+8WrJ+CyP5UtCud1pZcK5EPmVWDzsOLE=;
	b=jAa0BSqYXO5t12Xib/Qw0eADOlF5Vv86EKFCq9H8p6E2d6erKir64NN5yz6HmRIwnaCa
	 i6+wfhCETUMU0k8tj92lVDyvkQw9KF4OCiMf0sTVy4pMc7sTcyxKIikOtRIafKGImvH7z
	 TN0PKgglBjg/MOtOVOm22AXtYYxKk4PW1u+C/62Tsb8tAJTJ4zS/LeO+X67inYtYWvoYx
	 crk5bYXyeKT7G+NYbzYkYDnvTgj4WPBONd233rRMjidU104H2j5SEFWsMgP9Dnnj7UYL+
	 85+5neihPxdYQzIOtDjMzs8ad3xWeE5MOvZU0syaddEqPh+7Y/McAVcdE7kRBCM0Shg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5URheHv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC19606A338;
	Mon, 14 Dec 2026 15:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5URheHv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D4F91F00936;
	Mon, 14 Dec 2026 15:11:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261063;
	bh=5807pDalHSi+8WrJ+CyP5UtCud1pZcK5EPmVWDzsOLE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h5URheHvwugt+vmXtANZmjvdoztmHb2CbEshBRe4q9Ia0fFaEG51bI6/huHYXevBB
	 a3/3esiN99zZjvHCAp3gWUHTKWJ7SPyIoYxDp7ohRx1nWZFxqfx7BDDcZrWQ9vLi1v
	 cK51inwwL899R1nkkGuqEFDVTLVyo5GBTdYExHCCXQiCHNxEZnrS9KhFktYu9Dfvgs
	 7hrGj2z8umbC1Y4YMkTjB5koyeoFLxvCBmx0+b0Fc5+2BZ3h1CxXxJCu6WV0r/bjWj
	 O9qJM+ZmhdJy/Ewu8AHVXIZ5OzMRbRgvqVqzPkgapRxGPcsD3ChaSVq+xQpoTrZ9Lk
	 qwg3DgcW99Jxw==
Date: Mon, 14 Dec 2026 15:10:59 +0000
From: Mark Brown <broonie@kernel.org>
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	elena.popa@nxp.com, cosmin.stoica@nxp.com,
	patches@opensource.cirrus.com, linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v2 2/2] ASoC: wm8962: add GPIO interrupt controller
 support
Message-ID: <1fe88db1-d9ec-4806-91d9-ddd9ef3b5419@sirena.org.uk>
References: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
 <20261210135627.1031-3-laurentiumihalcea111@gmail.com>
 <ayAB3ZP2qu7jsiwW@opensource.cirrus.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="7+1AuK6y6Gwz0+3r"
Content-Disposition: inline
In-Reply-To: <ayAB3ZP2qu7jsiwW@opensource.cirrus.com>
X-Cookie: You buttered your bread, now lie in it.


--7+1AuK6y6Gwz0+3r
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 14, 2026 at 02:49:01PM +0000, Charles Keepax wrote:
> On Thu, Dec 10, 2026 at 03:56:27PM +0200, Laurentiu Mihalcea wrote:
> > From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>

> > +config SND_SOC_WM8962_IRQ
> > +	bool "GPIO interrupt support for WM8962"
> > +	depends on SND_SOC_WM8962 && GPIOLIB
> > +	select GPIOLIB_IRQCHIP
> > +	help
> > +	  Say yes to enable GPIO interrupt support for the WM8962 codec.

> Apologies appreciate this is probably mostly my fault but I think
> it's probably ok to not have an extra Kconfig here. I think the
> other changes mean this is now basically a no-op if no one
> requests an IRQ. And probably better to build a couple extra bits
> in than have to worry about maintaining the driver with and
> without the IRQ support.

Yes, that's probably sensible - I've already applied this based on your
previous review, if someone could send a change to drop this that'd be
good.  Not the end of the world if it stays.

--7+1AuK6y6Gwz0+3r
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgBwIACgkQJNaLcl1U
h9ArtAf/Xe4mmaadW6Ba23uJXRsdx3OVvuHOg+2eUEqxjbLt0LLpIrsnmzGe8pU3
wTuMhxvNcBM8V4o/Z88f8+RjWQKAuwQpk6UCeWTybmiNQ/0tlrURJybLO2LsrZqH
/h1bqh8t6jrIva3sXVQwSowe6mYUKCAp6f4qrCFEEGpFy+5S0APqfOp8oG+udIS8
ZR5PzJF74F5IkHNakr8G0++AY59J+ztvzQBGNYBaDZkIUqwINwzwD0Q8iIZiEIHq
b+VT2UhRuInjcYuftafg1+Crgja+3mLfrfnN+fdzy0ST5Ac2PaRXc6MmgEmxaipj
xCdQ6tzxddlY0xrM17V9eukSFAhQKw==
=r02s
-----END PGP SIGNATURE-----

--7+1AuK6y6Gwz0+3r--
