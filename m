Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305926;
	b=ezXq9HEeyZPrne8g1i45ZZxDOfXwYXg5caYhOrS9VW1SfoWDRozbQOqyF2b5LyE3+ya1
	 oXRASqzBduFIOauRJZmGCnS0zF0DNhQgA5vdGGDJ0dmj62NQOLcMi3FAp2bSFxte58D0B
	 0th0csc86EzfM0iSadfFw3YEHJ18Z4QZTBjNnAvTOFIc4+qFk5SdqVSJk+CWOGYfoIo2m
	 HNldKub/y4sx6dRSq8SuLOVVQWcIDItyQjvOC8v593OVutnOIiAmZ5VI0qzsdEI6FiyXl
	 7cbUN4Y+B68saDaT2yK4efWJRv4BhSMHErfIxgNh2BcEIwTbJRzqlAjM5rtqe1fGyGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305926;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VqQlE8KOBAFP03LsuEzvtHMc9bWHezWWuUYKOdDA7zo=;
	b=lSPn5BUNMxzS4CLWbQSWyj0SHU6r5X5dBkIASBIdHZRcLlL05aRyqVcwSh11CR0vV5Ex
	 jV2sgbsOqafoCJW1wBxkfnZKIFCSXjuhFGUOJSvVqiWclBXZFoRF0SUqOvQMQpwUiC+I5
	 EIyT8uYMx5FdteUAuu7txIJgMterPFpaaptsFS1T36pptC1ETsavr5z4tfGm3mm9uOyy/
	 xfz0zn5v6CNWc3ITqJbzXC9uDuvUTfQO862BBUnQcVZm7eoylF2VBw5iUSbuR6lzMYk6W
	 61MBr0o5twuMRsKZGMP38mnvvKzCG/wGkYfMlLhTn3wV9nyhO2vz68s+EzKFECc4uqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xpg3v70w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0550D606A31F;
	Sat, 26 Dec 2026 17:25:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xpg3v70w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5AD81F000DA;
	Sat, 26 Dec 2026 17:25:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798305925;
	bh=VqQlE8KOBAFP03LsuEzvtHMc9bWHezWWuUYKOdDA7zo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xpg3v70waDjJ8yk6GHtikilftZbvK6jW/pRwtuBYfSNVa7XNlHbCRFJ3PxURTypLc
	 uN254NoXBSUsv5rCkTKy2rfNO8zByj0cL5tXaBULG8b+NZL+tk+NrBOQUJAcsNRGMy
	 Knwu1FSlrS994lyJ8g34JK66201OKKxjV4fzimF1/DBG7EzdUYRtuPB9P3M4S5PGrp
	 f60oygtyU9oMb0D1xZIQHfwgjKjbed+JSJ8bTBCshNMBm+0Hs+KtRc5ZcNyXamtO1M
	 MjddP7+LSF8aj7Bw0BKaKJe3woU+cteZATbqxSREFraV7wo4EwTwBusx7TT+phrjYr
	 L0+YosfMeO6mQ==
Date: Sat, 26 Dec 2026 17:25:20 +0000
From: Conor Dooley <conor@kernel.org>
To: Mayank Raut <msingh2127@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: amlogic: Add SC2
 peripherals pin controller
Message-ID: <20261226-override-humility-8d2b1778ee70@spud>
References: <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
 <20261222-sc2-pinctrl-v2-1-1c5966113162@gmail.com>
 <20261223-bazooka-mantra-61d57d5ce88e@spud>
 <CAEsGsFnOomk53qAh4h+Y7oBvnjXay-5hBZt3mmcQbpV6t3uVLg@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="vIhFARFF5h6vdhY+"
Content-Disposition: inline
In-Reply-To: <CAEsGsFnOomk53qAh4h+Y7oBvnjXay-5hBZt3mmcQbpV6t3uVLg@mail.gmail.com>

--vIhFARFF5h6vdhY+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 02:58:52PM +0530, Mayank Raut wrote:
> On Wed, Dec 23, 2026 at 11:10:07PM +0000, Conor Dooley wrote:
> > On Tue, Dec 22, 2026 at 09:08:20AM +0000, Mayank Raut via B4 Relay wrot=
e:
> > > +#define GPIO_TEST_N 86
> >
> > Is this an actual pin?
>=20
> Yes.

I would ack on that basis then, but for the request later in the thread
to reuse.

Cheers,
Conor.

--vIhFARFF5h6vdhY+
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCay/4gAAKCRB4tDGHoIJi
0h5PAQDpBWcRFVR1PNaY1zukGSJKvdV0WbYmYGUHigZz3RPjjQD/ROl3wbQtN97p
bqg7NgfoGlPyZsp3yIY4IIsgFfFNAgg=
=uSKI
-----END PGP SIGNATURE-----

--vIhFARFF5h6vdhY+--
