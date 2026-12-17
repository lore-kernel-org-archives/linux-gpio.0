Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538966;
	b=Xndx0+6CxsZBeB+IpY7WtsEy1V24zCRYtBLA0OQXm3R03nGpYslNnseQHsZscQWvdZVy
	 QW3ClXjd1D+MYw4DLB02k5wyMFfcCz3uowQXXdwMCZC7gB+k6jbKpZbutXHfk1iUdnZFg
	 H/x0Rffy6GCnKED+PqCJOSkzsu1plYMWjbiZUzA5zzFwZ7Yp95o1HEH2N9FNu4YCz+mfh
	 QKy5tSKsNrbB5svHJDaEdcx8EvGgFSCJymPN/WD17kuUKHZBMmAIZ+Dm6IAMwl5vR8zaX
	 4zU3s0hDTnF+8SZI2v2k7LDKzlXM3+q8iUWDW5iGGIXhkzXAWUhO4eOolr3ofOFKsug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538966;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wCLQKy7n5UubIEyWD1Q0b4vaCdo3+ViQSgrd88Hz3Ho=;
	b=yExN935sWWCS+YtzuOzkQMuGMNF+wABi6f1IpB56q/hc+lTeJS+l0ZmP2v9NydlTZADT
	 RmKiwDN1Db2coiWnZwJyVh5Oina3b+geRu6vQjEmE5HLC5lmdFk49BJ92qxsDH4XZJHEI
	 d9iTcvrcr03FE6wEf0A15tCM4xV6VmKmXHOKDov8wdoD+8hco83/rEHP5eeYqsTwxYete
	 HhLIiwctVH1l0q242bBuFTEGBBQTQzecuVDl5Wj36D81nUzL+IQbtBHzStr7Mq3HQR+Mo
	 KkLsH4nYNjVgK6qFWlZbIHq4vAgosFPvQRSmHDTyf27Id+RxWbN8nimY8QXB8WLJZ4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6yek8V1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D074606A31D;
	Thu, 17 Dec 2026 20:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6yek8V1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BD6A1F000D9;
	Thu, 17 Dec 2026 20:22:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538966;
	bh=wCLQKy7n5UubIEyWD1Q0b4vaCdo3+ViQSgrd88Hz3Ho=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G6yek8V1wq+tFxz0sAm06EsY2NRUvM9SgeDFLZV5AGrfkc7WV2kAQdmB49n6E1Q17
	 rI1rlIroaiCqg1+LxuFzM2S7FlyENthsduXRUQjFqzR3zq4YPRBrE5jEosz8k+Id25
	 oXfHjowyjmgHNNY9AB9UrHxwzeHC4eriCDH22qarVgMzBn3+YhaX0DA0R6dXKkLTAa
	 Bak3CFH//Ek52ntIHIu1SI01WeoZVtzTFOlnH5ptOQCmzo20/kYm+MXq6pkbuZh1HV
	 H/NpiWS0rxTiP/3FbgvqP/9Z0Eu6NKoTuNwp7jiUL8vKpgxNKXusjfCxLtEi0aGbmv
	 UcaHlmoaCaPuA==
Date: Thu, 17 Dec 2026 20:22:41 +0000
From: Conor Dooley <conor@kernel.org>
To: jimmie.lin@gmail.com
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sean Wang <sean.wang@kernel.org>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 1/3] dt-bindings: pinctrl: add MediaTek MT6835 pin
 controller
Message-ID: <20261217-hardener-dividers-f9c7bbbc6af7@spud>
References: <20261217-mt6835-pinctrl-v1-0-d20dbbb65f03@gmail.com>
 <20261217-mt6835-pinctrl-v1-1-d20dbbb65f03@gmail.com>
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
	protocol="application/pgp-signature"; boundary="5JiFyNWAwJzbzw2n"
Content-Disposition: inline
In-Reply-To: <20261217-mt6835-pinctrl-v1-1-d20dbbb65f03@gmail.com>

--5JiFyNWAwJzbzw2n
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 12:20:20AM -0500, Haipeng Lin via B4 Relay wrote:
> +
> +    pio: pinctrl@10005000 {

nit: drop the label.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

> +        compatible =3D "mediatek,mt6835-pinctrl";
> +        reg =3D <0x10005000 0x1000>,
> +              <0x11b10000 0x1000>,
> +              <0x11c40000 0x1000>,
> +              <0x11d10000 0x1000>,
> +              <0x11d30000 0x1000>,
> +              <0x11d40000 0x1000>,
> +              <0x11e30000 0x1000>,
> +              <0x11eb0000 0x1000>,
> +              <0x11ec0000 0x1000>,
> +              <0x11e60000 0x1000>,
> +              <0x11ee0000 0x1000>,
> +              <0x11de0000 0x1000>,
> +              <0x1c01e000 0x1000>;
> +        reg-names =3D "base", "lm", "rb", "bl", "bm", "br", "lt", "rm", =
"rt",
> +                    "eint-w", "eint-e", "eint-s", "eint-c";
> +        gpio-controller;
> +        #gpio-cells =3D <2>;
> +        gpio-ranges =3D <&pio 0 0 213>;
> +        interrupt-controller;
> +        interrupts =3D <GIC_SPI 239 IRQ_TYPE_LEVEL_HIGH 0>;
> +        #interrupt-cells =3D <2>;
> +
> +        i2c1-pins {
> +            pins-bus {
> +                pinmux =3D <PINMUX_GPIO129__FUNC_SCL1>,
> +                         <PINMUX_GPIO130__FUNC_SDA1>;
> +                bias-pull-up;
> +            };
> +        };
> +    };
>=20
> --=20
> 2.56.1
>=20
>=20

--5JiFyNWAwJzbzw2n
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayREkQAKCRB4tDGHoIJi
0gpkAP9gtWlI/RUqkXHsgdh4ndmTm1NBEx/DYkoHGj2cuG1nvwEAmamDBxZhtQhr
kq5/1O3hlWEMK7cbVBZqpTzMbJMF1g4=
=+DCL
-----END PGP SIGNATURE-----

--5JiFyNWAwJzbzw2n--
