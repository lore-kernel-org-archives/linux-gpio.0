Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757629;
	b=Yhza2oT9pdXrGjyz5wCTVCeiXj60FJoIYPz62QpZAThSb5pgiBcqiR79Dvk0Ks7AGS1y
	 FutpfH3CGBjF3aw/AwpUj4QKNjcXNwewsq/MLkLXQcsmDu0ksOiMbcVNs5kdG5cmQTVuD
	 WK8kx2zTKcHCI1U42fIeuj544hAhm9zC2IT2kujGBaLlnAfahj+j+koHdZ/KkgFtCMttY
	 Us3j/nekeviTIfGJrXpU+BArE1vQn7nxfH13zfcqm7gQ2mJSG6zJQF1HkMKVE7w/Fh7KP
	 mRy/WwYEe/2e7z0eS+WHaWwD8IK1PKNP52+LWDJZqlfU8uecoHVwwLX+Y5jvfB52nTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757629;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=v2xnBq2VNMzuS6iK2/cRv7ojVfQ+mUIh6v0JArnDkfM=;
	b=ZH0fd7ms6ZodVop3uuh2WwbaRkNLcuuWJDmjYBxJto8SMyu9L+jtQlorDeTKKSOfZ97j
	 9D982BSGVv37Bh0xmhj30fDvPF7eT55o/LkX/jv6bfKzuULf91uRAfr+K0xUawAzFJuW0
	 6m5h6kVPgCyFn76eHqw+mmijA9T6VZX36eGTx/JO+bh8pO9GbuvP6Yb9peyMA0kmaifaG
	 VbZ2nhfmqMrJ1q5c3hL7vdfto9M77D4RcP8Do5oc5222pBZ0dlfHCpvj83Wcft6o+Jnai
	 P3cegWICQAIgNFGVWUK2twP7EO25FjUtgDJzcm58rF0IwIqtmHOG3KCa0Bi7LcKdyWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iW23aUaS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7805F606A31D;
	Tue,  8 Dec 2026 19:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iW23aUaS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AEC71F0092B;
	Tue,  8 Dec 2026 19:20:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757629;
	bh=v2xnBq2VNMzuS6iK2/cRv7ojVfQ+mUIh6v0JArnDkfM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iW23aUaSAGZRRUA+rAMetyqyul5hLfcM7eG4ywSjYp4KKCVkz5WWwpLiKKjQMZlhC
	 IyLqMxPjgvHKKtnw8vsuaa7+ryznX0DU9oCZBwCBt9x+Ki8KAo+N1mgFAoHz41VUo3
	 7ZlcgQddJy85+geUdNQWgZiuxZ1AHL14Ts3vsxhVyym19I/CUOoFFEiz5jooacXhfp
	 d1m7YocX1XJIGvqzpor/oqms6p/F9zvtkwChgdtOwKGbW9UqA1Pt/t+eFmn1kZigtZ
	 zSzxJDmob5GIADAnb8oEQmIujUZX9OyJsQ9ZUCLvgSqHsekbw7ZWO1CcGaO1nAtJbL
	 PR1He0aMzIdBg==
Date: Tue, 8 Dec 2026 19:20:25 +0000
From: Conor Dooley <conor@kernel.org>
To: Alexander Stein <alexander.stein@ew.tq-group.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Krzysztof Kozlowski <krzk@kernel.org>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: gpio: pca95xx: add NXP PCAL9538
Message-ID: <20261208-difficult-graveness-800c2018d619@spud>
References: <20261208092158.1474516-1-alexander.stein@ew.tq-group.com>
 <20261208092158.1474516-2-alexander.stein@ew.tq-group.com>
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
	protocol="application/pgp-signature"; boundary="T/Wfslw4zWbF5Cin"
Content-Disposition: inline
In-Reply-To: <20261208092158.1474516-2-alexander.stein@ew.tq-group.com>

--T/Wfslw4zWbF5Cin
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 10:21:54AM +0100, Alexander Stein wrote:
> From: Markus Niebel <Markus.Niebel@ew.tq-group.com>
>=20
> The NXP PCAL9538 is a 8-bit I2C I/O expander similar to the
> PCAL9554B/C types.  Document the "nxp,pcal9538" compatible string.

Why can this not use a fallback to an existing device? Ditto for the
other comatible you're adding in this series.

Thanks,
Conor.

>=20
> Signed-off-by: Markus Niebel <Markus.Niebel@ew.tq-group.com>
> Signed-off-by: Alexander Stein <alexander.stein@ew.tq-group.com>
> ---
>  Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml b/D=
ocumentation/devicetree/bindings/gpio/gpio-pca95xx.yaml
> index d671aaf83bb7b..ea8aec989a8b5 100644
> --- a/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml
> +++ b/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml
> @@ -66,6 +66,7 @@ properties:
>                - nxp,pcal6524
>                - nxp,pcal6534
>                - nxp,pcal9535
> +              - nxp,pcal9538
>                - nxp,pcal9554b
>                - nxp,pcal9555a
>                - onnn,cat9554
> --=20
> 2.55.0
>=20

--T/Wfslw4zWbF5Cin
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhYeQAKCRB4tDGHoIJi
0oWAAQClj5YVAGUGqfW6QIcE4gLZNPCxo7rKJ8PO9t7wKIqskwEAlpmPnlPyjzMK
+3R76tUekazhY9PuA4/Ysn2H8559qgE=
=hqEx
-----END PGP SIGNATURE-----

--T/Wfslw4zWbF5Cin--
