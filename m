Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260021;
	b=lxlo0wHI3782k0bDv8GnhIGyWfXIjDFahE1UWNfSxobNo+C8ee1poa22Xdiv/52P0b+Q
	 fGTRDiVGYdipoo275ex/DwU4K6EBHboe85Freb+xDfYHA3wkUh5eMcYBQdsULiozpnPy+
	 Vp9GQaFxatVUqVF/Eu9zKz6mtYA6kne7pa/fAQGqxWi13S2/XXjdTRRklFRpO4GiQhjLH
	 vyop+FLW6d8Ivt/WefKVj0kADM3KXWKXiYlOTjiyLTmvtppChqsvWAJygjyKK4zp2Kuzg
	 rcxKg6w3tiSCBFu97MoTleglUyEDKPhc2xQ3Ju2el+kGcYPPNrg7xnRoQ6wW+irl+bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=J8CJT6Kw3ogeqcxfC3YO6gLIcl1K0Pizr/9/fL+kMwI=;
	b=fuh19eVz8YNdUWmjnJ3szPCOtc50fPUyJ7zFJjtKmMi4MI7IlvwuuQoA5hQ98uiQ/0Zf
	 +yVJMv5hqE76LI8QylxjyO/ZTfOGhfRYOuxXXhdqBbFmY/k0rwSk53FBhFWuwBM30nhd4
	 wSGC6Qic9dib0rCwnvrEn+R79sjOkrPoY7PVI271Db5kDk816YNqrsNDPU/jBKsYUDQcq
	 3TZb2eWweJl4aJvNL3KxVe27nlcd1JeIzW3EsUT41ADNdmeVdfe4U6u66rFOky+jRf/sY
	 upF39aKqKIR0E0a0ouCofTpxNT5ZusxOVhlcGjmE9gvhP6WphLf+l702Cp5VNnE5How==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=l+SLLUiy;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E9F606A698
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 14:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38E9F606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=l+SLLUiy
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso5266715e9.1
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 06:53:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797260019; x=1797864819; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J8CJT6Kw3ogeqcxfC3YO6gLIcl1K0Pizr/9/fL+kMwI=;
        b=l+SLLUiy1nCHbOnnb1bl+X4l5NoGWlTrPCLelAsjyHx6hh/o6mZafSdnr6mAhca8Py
         Xlw9N5lP5hvDOoTgPAhRvRi4ndHbcZ/EcukIQeieVDBctxr11KytyqmykGlO/8sJiFqz
         lofZxtn3FfrVwtd2pgR0CU0aajIBodKXuIOYrU1w6EnmKpaIJpCceZ/w8Au5fcKGEJlq
         i8/jFvraYpnj+/JsmPfIo9KnjI51GEtbkZ8hWMr2gGG3DMVpVLKDfgYHhPnwNzwvEqIa
         d7zvUaytWSlrNPZ2PcUfoD85JmhZNKlUPryYbKh4IkA2xTum8LnlVOlcjjO6dX72FkSQ
         vBqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260019; x=1797864819;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J8CJT6Kw3ogeqcxfC3YO6gLIcl1K0Pizr/9/fL+kMwI=;
        b=zJWA1SLWfrmPBaCUoE4TsPYs/sD5fqkmCHo5O92rw6/JnVXhbqJk3UmIgyE5QL1j+7
         mEl889a0bcFrKz446s6pUKXiW6pqO+Wl2G2otZUe5XnKQrV+vb84tVZ/bBooSI+YT0dy
         l5OPFSswxCyPZ0bMhuziUbXiGF7u3+hm5SxdL8iUX5kOZ21yD39D/FJc8LcpDehMppSI
         bQkw4IiLk6Y5Hwo8uXC1I+mAWbJPSzi0wWzJPvut+WwcBgVdjKENppM3MN+etr3NNPUv
         zzvN8kTNYKWeiY+RNqaIkmoCwRAlDiiSePOjF393XuO7cJGE+lzQxdt9EZeoL0WYSw9j
         fYDw==
X-Forwarded-Encrypted: i=1; AL+hErHUzYt8ZMrrQoJfBwIIV4plZUR/UElbJT4DBUJ16xiehgFU/ta5oEJQAcnwhrGxmYK3WeuI1ZO6rsFI@vger.kernel.org
X-Gm-Message-State: APuU4Z/xq8qxFG6iykhEqQrRadBrni8Tl0P6PS4DsHlIdSlnjFCpROq3
	qo2cfHQJR9lTg8rbwXmWAGZHc+K4/eUor/3ITNxcAjAwsGL+bccWtfbqHtmI4BNIh/0=
X-Gm-Gg: AZFdTZej5OLm4JQxayJY+1mtfNXhllQ8pV9V5T3HsR3YEa1jPpvksAufPoYYLt0WyhB
	VPVPHO8VA1YqCUE3ZUyXxQaK6NEePMDbx11W4vJ/49CPoe13XU0t7OpNxhw5ThEiTxvnsPVSRJl
	ryi4vZ9UieToZyh6Hq+LcUrGndpfY9DJy/3LGc8lLGBWWY47vGbhwinuF89aOj4aZ2UM/mXwVVZ
	cZMZg7wu93iy4NpYKwc1X5fe+dd96ZDJ/5Y9ZPgY0f0dPfeZmcUWVrLiezc/J8fhl5QTuRvFuzy
	l3ktX0szil0KY4GRvQHb7yuEKtvvZXQqiDHFEZv70GrBFG3XlprjVzZAAN8XnOiAHiEoI2gXHg5
	/CWcYtQ5rMAZpKMlOJcXUjqhI9661YEo2XEB3dyL4txSiueR5VaQH3ufCNkpXmFBtQpUuBGDehk
	8ukI8dmGYroQQsyIzRw9Lmu3MepO4OOP+ep91s8NTDcOH94UjRTFuMehAzRGTFrOo1xTJAFeYW7
	F3PAWD0ulT3Ycm0sWawR+rmgmwEq1kuo04UbWSG2NaVbIkXnLuqneAo+13qnwYwZ0n0diihxI9b
	juxZjgSv0jzF9Go4CYAQFf1rdashASVkg+Aq0tz7OcwSUSthWgrUmjxF
X-Received: by 2002:a05:600c:3e0f:b0:4bc:1564:93f6 with SMTP id 5b1f17b1804b1-4bc34d69851mr127258605e9.35.1797260018583;
        Mon, 14 Dec 2026 06:53:38 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm3902185e9.11.2026.12.14.06.53.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:37 -0800 (PST)
Date: Mon, 14 Dec 2026 15:53:34 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	linux-kernel@vger.kernel.org, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodms.org>, 
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, Christian Marangi <ansuelsmth@gmail.com>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Benjamin Larsson <benjamin.larsson@genexis.eu>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, stable@vger.kernel.org, mfd@lists.linux.dev, 
	linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller
 provider
Message-ID: <ayACBAA_RyujMvu7@monoceros>
References: <20261210074442.386124-1-shanshanzhang711@gmail.com>
 <20261211051729.542007-1-shanshanzhang711@gmail.com>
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
	protocol="application/pgp-signature"; boundary="y7rlf3l6ifef2cit"
Content-Disposition: inline
In-Reply-To: <20261211051729.542007-1-shanshanzhang711@gmail.com>


--y7rlf3l6ifef2cit
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller
 provider
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 01:17:29PM +0800, ShanShanZhang wrote:
> The EN7581 GPIO system controller is described as a generic syscon.
> The pinctrl and PWM children fetch their shared regmap from the parent
> DT node. Child probe order therefore determines which driver creates
> the regmap.
>=20
> The pinctrl driver calls device_node_to_regmap() on its parent node.
> The IRQ core holds the raw interrupt descriptor lock and then calls
> the GPIO irq_chip callbacks. Those callbacks use regmap update, clear
> and write helpers, so the access path is:
>=20
>   raw desc->lock
>     -> airoha_irq_unmask()/airoha_irq_mask()/airoha_irq_ack()
>       -> regmap helpers
>         -> generic syscon regmap lock
>=20
> The pinctrl GPIO IRQ callbacks run in atomic context, but the generic
> syscon regmap uses a sleeping lock under PREEMPT_RT. Creating the raw
> regmap only in the pinctrl probe is not robust: any child can create
> the generic regmap first, in which case
> of_syscon_register_regmap() fails with -EEXIST.
>=20
> Add a dedicated SoC provider driver and register a raw-spinlock regmap
> before the pinctrl and PWM platform drivers probe. Force its probe to
> be synchronous and select it from the EN7581 pinctrl so disabling the
> provider cannot silently restore the broken generic map. Restrict the
> driver to ARM64 Airoha platforms to avoid enabling it for unrelated
> 32-bit Airoha SoCs.
>=20
> Keep the generic syscon DT ABI by accepting any reg window of at least
> one 32-bit register and deriving max_register from its actual size
> instead of requiring exactly 0xc0 bytes.
>=20
> Cc: stable@vger.kernel.org
> Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
> Suggested-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Did I earn that Suggested-by: because I requested to not include
<linux/mod_devicetable.h> for v1? If so, that feels wrong. If it's
something different, I suggest to add a Link: footer to prove the claim
(and to remind me what I actually did suggest :-)

Best regards
Uwe

--y7rlf3l6ifef2cit
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsgAusACgkQj4D7WH0S
/k6Txgf/VwuPpjvElIvx+iSes0piPfWzJaHBUOwdCVQy/NI3FgeVaQAQYHzRQOWx
mZ4bAtOoewEM+KcP0+VlSWWc2y17iZ8SGZpSGKi8DDw+kswvZHKNFFd3mFaExuyz
vhzkdWTZC3AakNsaotWGM/AW0EBTcJg2J7UsScWqcKkwZZQCLvecGfDZvORPfqds
21vorIlKLVP03lZj5PAmhtd1BeFXYf3wEkoVxycnVQjn2vfGF/aYSC/ef1GkLPlo
2ddSxKftd/PDekogoQZwQWHJB2blM2k95FYtiiDsBfmNxj46ZDEnvhjhvshgxHEh
v20B+DcKuxREYjbHdoCzdXd9shIV4Q==
=8rP2
-----END PGP SIGNATURE-----

--y7rlf3l6ifef2cit--
