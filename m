Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263278;
	b=jLi2UwJ5JKKyd4jd0dCopQuW6/dEHYQfsbWJbP/FH/hwrZxNd2a6ZJQnJaT2ztdHWANh
	 XqTvhbZwxo3fwsa0E3h4gizY5TBzl6rzOLucY4RkHz3O6P5IsST02N8NzlR7PJdPktbiJ
	 14OjGpvrp8GDIICzRufpMgpZ7+T1U0Xb/Z88PE/fZzgS+rdc7bRTk6ya3H0FOSVismqb4
	 290NbJEeXNuRCVrWP3e3/gSW7fjTXBn8ZMxJY8jEBFhmk5n4QahhCIJHVPYwIOQWFY2PQ
	 GErMCsGZA8YN+i51CuJIfljnTdiNgYJ5h4N1FNVn6MBi6eeAqw+ETL9HKxhASn+6vZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263278;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=6Rqk3w6K2UatFUOnNLZuqo48BP4F/uZbO365tFVyTAk=;
	b=nes4pAEhtendFLKBplHwfjmRBYfTwtvKbQwJVzdNbZy/y9Z8q+YJ/540kFp0kTUdZPij
	 wS2FIxN6kslhVyZed0+mBg78RUBWvXH0SFoR9kAVg/GURFjuVSx8QutBvmbV/hv2W9aVE
	 QjLx+k1IECl70WMTwY9/OVnbFJ/M3TCmmgrPaRhmHC+lJGhkDu9BdhwrWmPu1QBC6jb9u
	 p9jivpormM5RMd1WDQ+BKAiDGZSG65T8KKBcPMjhrtcU2jhXMp/QRUvzZCDETHez7xgSs
	 w7FeFFC5pfCpPUxGUL2GluJTMq5bv7OVlaZbE7Tbz+4lmvY7j0q1kfx77l6Nlex/Mtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSQCRiba;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44F3606A31D;
	Mon, 14 Dec 2026 15:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSQCRiba
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 680CD1F00936;
	Mon, 14 Dec 2026 15:47:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263278;
	bh=6Rqk3w6K2UatFUOnNLZuqo48BP4F/uZbO365tFVyTAk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TSQCRibamuQNPNsIUtnnIICofxMNvCGwqO+5Jjo64F8QXQE6NXZssEoFB1a0s9MQE
	 eqHJlMtu2JDZ1vIqmo9mzseOel9thiPwVHNyQWcldMJ3e2S5gZIcDE4kYhIh/YuY90
	 WtFOX3SPUrnFI4wj/9dpCPS6lXMvQWnz48ssXRvK4e4E97pn0dXOTh46L8zgDravtO
	 rsiTn6L+sVg/Ax21LoxaE5ia9b1MNfxsZrw4mmVv9tQozI23dC+0o5uaqkqrlOPfiY
	 sbbcubAKPe/l+din2ucDWVoaSzvYaiFGcdHb4yciPhvWQ0/4vvwoP1e8MhJmJDBUag
	 utcZ9vu76ANmg==
Date: Mon, 14 Dec 2026 15:47:53 +0000
From: Mark Brown <broonie@kernel.org>
To: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
Cc: Charles Keepax <ckeepax@opensource.cirrus.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	elena.popa@nxp.com, cosmin.stoica@nxp.com,
	patches@opensource.cirrus.com, linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v2 2/2] ASoC: wm8962: add GPIO interrupt controller
 support
Message-ID: <a1dc2470-bb83-4415-911c-92ce6e0ee79d@sirena.org.uk>
References: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
 <20261210135627.1031-3-laurentiumihalcea111@gmail.com>
 <ayAB3ZP2qu7jsiwW@opensource.cirrus.com>
 <1fe88db1-d9ec-4806-91d9-ddd9ef3b5419@sirena.org.uk>
 <b0a0bb16-e6d7-4916-a958-757ca2bc7d52@gmail.com>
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
	protocol="application/pgp-signature"; boundary="2ggl+7hzKraVyI2j"
Content-Disposition: inline
In-Reply-To: <b0a0bb16-e6d7-4916-a958-757ca2bc7d52@gmail.com>
X-Cookie: You buttered your bread, now lie in it.


--2ggl+7hzKraVyI2j
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 14, 2026 at 05:29:02PM +0200, Laurentiu Mihalcea wrote:

> I think we need the Kconfig though

> the reason why I added it was because we need to guard the GPIO IRQ code
> for the scenario in which GPIOLIB_IRQCHIP is disabled. If we don't then the
> driver won't compile (because struct gpio_chip doesn't define the "irq" field).

> What I've done initially was use GPIOLIB_IRQCHIP for the guard but then I realized
> GPIOLIB_IRQCHIP is not user selectable so the WM8962 IRQ feature would never be
> enabled unless some other driver would select GPIOLIB_IRQCHIP for us.

> Another option was to make SND_SOC_WM8962 select it and drop the guard idea but
> since we didn't do this for the GPIO support I wasn't sure we'd want to go down
> that road

Just select it, practically speaking nobody's going to care.  We don't
select gpiolib since there's stubs for it.

--2ggl+7hzKraVyI2j
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgD6kACgkQJNaLcl1U
h9BWWAgAhLrY5IFs2wX0gcxGOl/BoXTVNWRDTg5XMjGR08morpWFiYvFVGOpeSZU
TTpib5aesT+153ZJapRxyd/RFAKgR7h/JV74vx94Vsh4tGUxps2FZoAvvLxeFf0A
acplPo7g/MZqkULm64faC8/yqn+yQS7LRdKgEVqo45ZJj5RqXYNBFM8Z4anWZGyR
ysH5CxSenJt/1rCMf56Y1VhpR0a+a++qpqxTe2uH2hlSi0ZyfCrS9bXAmD37Xk63
88zcfdVkPyTNu8pXfMitN4eaYyxuyF4OQMZj/9kxb/5pmWlrkAGUtEouZfSF86Dx
W7RogACnU8d3m1fZpAITOCYjiWgKbg==
=Kmcm
-----END PGP SIGNATURE-----

--2ggl+7hzKraVyI2j--
