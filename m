Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539229;
	b=ZjN3ysi7UiiWBCuld8AnTZSakC7QaS8otH5HBUrsf/RoRUE+KQk8vTTwEw1iwphtfiGJ
	 180upDLgJANpQpHnRTsWn323nSrTbr7TrpHuUjORba5VPTQnNyCiWsgIH/qEwMYwI8AGS
	 MxfIxosg6uO9+7erRWxPaIqENZlQNhVk4TfTcYT15/9b9koAsW7IPsfZgGbifD/NKqqAp
	 0erM1kGawbEWT3CvfXQILPu56OBqXe+fr55FflrukIaJRA/1SYcMQF/QFYHs+oPw22pc9
	 3nsxnxzTiwbl+rEslfPq6PXnsLKCx+9C6Bn7KAjnUgVG/z/IqV8yNNc0O7NhqAmT4yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539229;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yDh4olEzM5sOPzIMd108N+LXwjViheOU3oFBJIWJaHU=;
	b=spXdRpcI6mD+zYm9CAH6G5+QuITywHYoErwMkCMhyA71vWYW39be7h7Fel5vdUaWLvHF
	 qvLrNFM24TXyU7kLUh6rSO1zfdU8D0bPD1QtsJuThCk7bMZO/1rz0wdtFc8eUE7xo+YGe
	 BtQ6OKsyD8jamIPaPnFRxhdVv6LmbeVB9hsyeyKNYkkjVGHbeoJA2qqmGINT3b8fZIpzt
	 lLqRnWXwivxX9ydl84lnyb/s/3TRVLzFUi3QyXrD2U1peviqj/vBOANgijljHhaBTj+Ek
	 K3V+vkgmDTSLW4voZ7yGahNepAAjSgFUSH6u8dEeFgfSi8xpKW52fZwDc/zr2KrGbqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Qr/DVbRn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39B7606A31D;
	Thu, 17 Dec 2026 20:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qr/DVbRn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 377611F000D9;
	Thu, 17 Dec 2026 20:27:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539228;
	bh=yDh4olEzM5sOPzIMd108N+LXwjViheOU3oFBJIWJaHU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Qr/DVbRnm5Y8R6T+rmoDIOG6WbiDQj71/kTNRO1U6geheqP+ScwAURZYXWCbHUq7W
	 xPm1pFnkAKvvh4on//i3HfeTcA+1cH2jmrMNZdZvuvdO9H40QqY+eTybSkDLx+zSGB
	 qf8P50P0Q2FK8PBiyEFQ0lvbaTABuC5OPOONB6Cl1qnBEyLsSQJtNXxqfvVkab6cX2
	 BXLUGHEiFfXCpTBbsOFNDyn/oGxFJ0epTUs8BTuQLY98Dp1x2PifO0/5GY9sJnICr0
	 ELrBmnFNpG09uzeJJGgj1jWlmHcvt21bqj0kFeNJACXeGLYH8/pDfvkWJU/MRnGgjQ
	 TInHxq7P39uwg==
Date: Thu, 17 Dec 2026 20:27:04 +0000
From: Conor Dooley <conor@kernel.org>
To: Minase Ray <nemu1.2500.o.o@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Sean Wang <sean.wang@kernel.org>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 3/3] dt-bindings: pinctrl: mediatek,mt7981: Fix pins of
 wa_aice3 group
Message-ID: <20261217-condense-sculpture-69608b8790df@spud>
References: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
 <20261217-mt7981-wm-aice-v1-3-f98ec6b99943@gmail.com>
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
	protocol="application/pgp-signature"; boundary="6Jzaht0PS3gomdBN"
Content-Disposition: inline
In-Reply-To: <20261217-mt7981-wm-aice-v1-3-f98ec6b99943@gmail.com>

--6Jzaht0PS3gomdBN
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--6Jzaht0PS3gomdBN
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayRFmAAKCRB4tDGHoIJi
0g1AAP9wItWy05qOvRmgGjRcbGRPUHJ8fiyCc9GrM5YHHFQPwQEAxy5U4jifh+Cj
2Rl1w527l2pNbFx5tnDzS0aQLrn12g0=
=tZri
-----END PGP SIGNATURE-----

--6Jzaht0PS3gomdBN--
