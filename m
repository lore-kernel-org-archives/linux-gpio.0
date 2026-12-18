Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618283;
	b=S3VrWC18YQ7IHO7A0kznAqNLyW/VS0iT0aMI6egLCl7/489H1FPGsT6hkVI6ituxhH6y
	 UfsuTHEdxhgXcV47PlE5FR8j3qOX2aPgoXhh7bQP3h6VYgQWSKFdeNt5faQTzU5ER0E7F
	 CQASrd9O6qyAUqiWYjuHcNDurGiE4wEO6w0QpNScs/kS7udlf2WAtzILw8Xvo8ZDiXu1r
	 TACnKNSRTScicuvgacN5k26D/9B3tHWgkbnlhC0bSt/w1FEz9y/7xVLPMQLoABNW+WPbk
	 jgsJ4yX4Zaet5sxGuEaDIsA7NN2n9jSjJvcEMjsuTVf5Y0UJ12ysGsjy1I3v7XsPM7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618283;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=V2ILTD1/0+Ppgqg/sL1qfWqijk4VRrOFNxQDLnwo6BE=;
	b=v9g7beq8dqQNZsX/fOyn1A6ulHEbN0pMI/3WSXjvjyGmtomUE/56WjBmmHnYSmXKO7Ts
	 40+Tthx/pPZghkQ5s8QNzVMRKhOuqxHno47l6KJ8pRe+BOC3Vlk+rpep+AWdkZ97EyvEf
	 n+1Sw22UfpZxh1o5vD8/tEyU+bOiZTyRAO0ffAhl3ASqEcqf+NlLAZkhHGdhqXA9I69Lm
	 x/9Q/QMfpJir+TLBr6YJ+Bf9wheau0iSJhQWtXoCmceDA/pKRU+xB8RYiv75tT96PtV5W
	 2g5W3vebUgxVxLPXAPv9rwvcQchTASfin6IDiY2BzEUR81zLiNfGa7bsxKzaOMJiH2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEY4XCVv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA8B2606A32E;
	Fri, 18 Dec 2026 18:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEY4XCVv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56A931F000D9;
	Fri, 18 Dec 2026 18:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618283;
	bh=V2ILTD1/0+Ppgqg/sL1qfWqijk4VRrOFNxQDLnwo6BE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NEY4XCVvlifzZqE2D8s9GJAfSB2GQFCQbtcW4CEnP7s6vbx8JEGjkOpEV5kzuB0C9
	 x/uT7nc/e2jN68oLyTiin6umY++SVKhFlWJEFVq8Wl3rT9qinbwxvaq5+x0/+n5NYZ
	 kvTBvkGOp/4o7adUZ2Wb9iW4Q2L4i2hc/CnopExTqoXVA3prLl1MqH/B05ki35SE7j
	 Yeyd19WWwlBWk2HvJSpRwKviGnYL9FSasvbmFA/We9vAwGfratP2A/1oO22clFqC7+
	 ZxEWODtQYO/ty0KZy76bRYEfRs6lJyK0xScDh+7ufpJhUc08vJETKBXcPSPQ9hBt/+
	 P3PCT/dkbExCA==
Date: Fri, 18 Dec 2026 18:24:38 +0000
From: Conor Dooley <conor@kernel.org>
To: Ze Huang <huang.ze@linux.dev>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Hoan Tran <hoan@os.amperecomputing.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Serge Semin <fancer.lancer@gmail.com>, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: gpio: dw-apb: Add Canaan K230
 compatible
Message-ID: <20261218-unlocked-skier-2ff2bc5d2891@spud>
References: <20261217-zehuang-k230-b4-gpio-v2-0-e12d4ad43fe9@linux.dev>
 <20261217-zehuang-k230-b4-gpio-v2-1-e12d4ad43fe9@linux.dev>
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
	protocol="application/pgp-signature"; boundary="trRUXRZRHxCLH7C2"
Content-Disposition: inline
In-Reply-To: <20261217-zehuang-k230-b4-gpio-v2-1-e12d4ad43fe9@linux.dev>

--trRUXRZRHxCLH7C2
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--trRUXRZRHxCLH7C2
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayV6ZgAKCRB4tDGHoIJi
0ivgAP9Xb/sQ8S+T1ScYS+cnCLB7Jzz51AM86KOrT2vfLdEekQEA79cyDWqJ3RZ9
d6CvAP1QubNqbB/4C1l6FD8sQGaUqQk=
=SL6N
-----END PGP SIGNATURE-----

--trRUXRZRHxCLH7C2--
