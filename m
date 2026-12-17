Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539244;
	b=jKV77ehGR8HHrz0vwiDyUaVjgui710yaNtqRlr+42SY5OYBTVmCgVALBXObjEcFEFy65
	 QT862+h9xfr2PiKfO8cMCWzfcJE28Ja6mwcYzIoT04y7wSZliqnOxhu+cSianz9IiRocs
	 uNlsRg7X8F31l0Iz81780dZRFEFOc5Xphx0NjK24pC5nxtMuWKASl4pyzYgF+hrVtvqth
	 x0ejMIi/d1hfSteeghO0y8BjXhEHdv3+TEKJYYuXqiiKe5S05K4s/lqGP49qDwCpIdWHd
	 YjaI8z8x0cW0Up/mo/gDMOZLK4OPx1vqGx+qCgvIzn9TYh9s5clHKy16uK6IJE2u59w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539244;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3DKhch35LjcfUSWsnBWWY60tyT3ior0C60NwuIeIOtw=;
	b=NUJRdji9JcXnNeQdUvbIl01lsWS/9w5seAWiEek3xKIcmukZHqbdIfLe28dnMZjmp/j1
	 zPCpepOrg+bYziVOUaqQapMLVEDTwE72HC+b9557C7pxdE5FU3P20eanc/UImwAGesSA1
	 s0ZUX8xNmePu96lavhRknxO5KJb/gPNp6kxiPZPQGIkYn6ewintU5ezKNoFpwXgxL2OjI
	 zc3owk9BQWhQo3fMhC3ye69av8hFUdz2Is3hoG/+afsxoVcvg0/jI5oYra02Pw7wOn02X
	 pJld4mqerZI6efLvFsayHWTTF94OshiyFC302/uu0rl/1P5szUe74T74/VEgXzwSXjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RI3TubL2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E86B4606A31D;
	Thu, 17 Dec 2026 20:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RI3TubL2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE1461F000DA;
	Thu, 17 Dec 2026 20:27:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539243;
	bh=3DKhch35LjcfUSWsnBWWY60tyT3ior0C60NwuIeIOtw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RI3TubL2x0Tsinqhf/svq5kcqEc2jjyJCVItKndEr5MJ9LViZtkwTBYnwzY7rrm2W
	 xkUN9i2d7MUUr+BFXnMeKtSzbDOkPONEm87ZM9e/Knc2zG57XEkvboIK7JaKZOkVI8
	 p6MvZ0TeEm7B4FGC9EekcP4JDL0b1tcpQUxwxqAUfUNzcn2Vpkf4DDmVKL/2B2qemf
	 GTkVjnK2v7VtKnEvymPwUptCe3QxK7fkmgbXJUTKOGPSeya345hOwnLsB40MJa5fe1
	 mUxrjqLJ+4zsq5z1qFonhU2MRTDvH0hDQCRo4kI9R45baCp4HrjXqWIU885DoWnBM2
	 oKZE65JAc2tnw==
Date: Thu, 17 Dec 2026 20:27:18 +0000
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
Subject: Re: [PATCH 1/3] dt-bindings: pinctrl: mediatek,mt7981: Fix names of
 wm_aice groups
Message-ID: <20261217-showpiece-shakable-373f085fe053@spud>
References: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
 <20261217-mt7981-wm-aice-v1-1-f98ec6b99943@gmail.com>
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
	protocol="application/pgp-signature"; boundary="kXiFIc42gUd1NjGA"
Content-Disposition: inline
In-Reply-To: <20261217-mt7981-wm-aice-v1-1-f98ec6b99943@gmail.com>

--kXiFIc42gUd1NjGA
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--kXiFIc42gUd1NjGA
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayRFpgAKCRB4tDGHoIJi
0oOaAQCopjE3Z/XnRi1UVpBvv/qMyhBj0UkaorDA/8x0KHHe4QEAkr3aUUzgjeCt
/4iQA83NaRFUR1CsK+1Nfc1ISUFc1wY=
=8Ouo
-----END PGP SIGNATURE-----

--kXiFIc42gUd1NjGA--
