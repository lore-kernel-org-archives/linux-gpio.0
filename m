Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067413;
	b=dREH+Z1DFszU+dsGl9eTGjI69g5KyLu5HYvsGOyRyYhXReQUvY3eFOKjCLVr582bDpmN
	 URhejPw6NCuN3ak1ECGb2PPNWWltz46CtfhdvGSwIMiN69/4B8e5cVTri1DoCGG+Pzsxa
	 NnzfslqOn4RoR8RGoIHxXdoHHF3dKZfL14t0QwWU0YZ7VcQzDPUD/WmZoZ5tWVQGigDgH
	 qHnp80Uh6sN6F7NK9yyw/w6JW7VmPJjhxOMtw7Q5z/EIfV2+sDmtQjh6Ik8+fy5zEisBE
	 dU8t8kA8TdDOBFLrMtWebB496/7wYu/n/jbE3OYUjGNXp4Z1YIW4jJBi+55EXOri/hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067413;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=P7qx4Lzo6cmXMltSdfOr7Mo6zViLwDLzFlgcFqn43NQ=;
	b=alHdAr++hk4597ZDz/xR3Ahh5ij0R/cqpDb+ZliWWf0RTuWXM0xx0j4F6uaLwO988ZTQ
	 2XoMRi+BD4UXIj/Mzg5n4CXrU8ksEnMnC4XObOiduTexAeuwmJPzSw+/Aq+GgKB3+hD8Y
	 7YK66Ry755riaS4A3DGgIn4MO/iMxyinar3Z7x9RhSymwC+UI1JaFG3dLaFHcB4qF2XP0
	 fLdLuxc/ssNtIe/QOMBqJ1ETmveRJkPyprJUrRT1HfMHzwA6xBj01Os6r3tkrssIvDGaE
	 xPfFEp2ILwVU1jUp9V7KKt4c+8AFDvafeUoIBqfOkqOC4Eah+qkENSRk/eRoDgMhEMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XF6yrJWU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4080606A31A;
	Wed, 23 Dec 2026 23:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XF6yrJWU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5B4A1F000D9;
	Wed, 23 Dec 2026 23:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067412;
	bh=P7qx4Lzo6cmXMltSdfOr7Mo6zViLwDLzFlgcFqn43NQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XF6yrJWUCtrfoOVYMlSBooJZsHWI20gRm6t6sY6AuI32+DgWGKlEQzjuooqWe/2jm
	 Zgg6DFH1GVGmoeXgKKVkHJcHRPnf56RFpqdRv2bNXQlKx77csKg7VsEE2ci70sjgxt
	 9FXYD/f9b5/eJDduk3fEXBfRd/JHqprzY9iS/sa54D4tb4+YNevRckm/R4B9p1mHfP
	 fdSq0TgUjJaAGEMesP78+PnShFZEj7uMnuHVMoymaXJzP4+jnZj2NDoLYIBL/kzWmW
	 s1/wc6+sDR52uDyo4E1xci7aXApFkBEb/DwCOk8htHHouPgcD98icXCaxmrmkg34hO
	 7OZzdWSJr6VHQ==
Date: Wed, 23 Dec 2026 23:10:07 +0000
From: Conor Dooley <conor@kernel.org>
To: msingh2127@gmail.com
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
Message-ID: <20261223-bazooka-mantra-61d57d5ce88e@spud>
References: <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
 <20261222-sc2-pinctrl-v2-1-1c5966113162@gmail.com>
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
	protocol="application/pgp-signature"; boundary="CofbrvmRY4FXmN85"
Content-Disposition: inline
In-Reply-To: <20261222-sc2-pinctrl-v2-1-1c5966113162@gmail.com>

--CofbrvmRY4FXmN85
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 22, 2026 at 09:08:20AM +0000, Mayank Raut via B4 Relay wrote:

> +#define	GPIO_TEST_N	86

Is this an actual pin?

--CofbrvmRY4FXmN85
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayxUzwAKCRB4tDGHoIJi
0hHjAP4vF7vz7gONsfb3/pK2WRXzOKDjf/W9it6h+wSTAe9BygD/bOSweVpoQy5l
sPC4W3rGpWf+ua3V4PkJaEk15HgnXQ8=
=SLF6
-----END PGP SIGNATURE-----

--CofbrvmRY4FXmN85--
