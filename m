Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633700;
	b=sQxDK/1tSjtLMI/OAvE9i0h7ncZwD5KXjn/yov1/us8ot7F9e6YcnKxErKIpTLlG3M8H
	 qHXQU7rto+6WVeXIZZZL2LdmEHMf1p31XXJxsjofMYyfLZoTT7hrJfgP1u4mCu388P4Uh
	 Ybt1jDA0kNIgNnuv9llQefsfibneXfYQlouqahQakktlLTR17jrM0lorAPoM/YH/IHR87
	 5Nv4A8pwKbjonFyo7wZ3QeZlysHJhfD4bfLKO564Hg9lKQTvBHnW5ZIQUSSVpM8xUhnWE
	 dtUbSuFieiYquq3liYLTMjAvPcwE8ErDx/TbMrNxXtzeQ0YgMtn93aIigRTdU0lSzoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633700;
	h=Received:DKIM-Signature:Mime-Version:Content-Type:Date:Message-Id:
	 Subject:Cc:From:To:X-Mailer:References:In-Reply-To;
	bh=XdEFzg9J7NyMyBwCK342gyHeg7oHs9rbheNLjnlEw9w=;
	b=PStoN/Ie8PBpWML8rE0n5Dd5/0hDAfQWkIz4dR0IyPaQzeMM2T9TRHLiH0Ed37DGTxr9
	 MYb4HvfviBes4m0hvvL+qH/x9l+17Ny/umJSMY9HQFd/37SUuuLIT7x7RM1VUMo1dd27A
	 5GbVVPTCEVeWv5ZHswYhHJkSd0nmx1Aftt8KduGSIaTHjDCChMGViGY0+bFaKQV5I4akN
	 XgFqmJ21yySDEpRIl2Hva6gCVc3hAzALq9Tv7ewAGC3OP2xq/m7cmHslkdFMy7jKAHCmd
	 ttSFXyFn4mystpOX5D6UxCMwi6Im0ppnQ5hWe77LrGf/TSWkpHWkhL/IH+LLPK4/ngg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNobs5XB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 41B7B606A332
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 08:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNobs5XB
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 62E851F00A12;
	Mon,  7 Dec 2026 08:54:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796633699;
	bh=XdEFzg9J7NyMyBwCK342gyHeg7oHs9rbheNLjnlEw9w=;
	h=Date:Subject:Cc:From:To:References:In-Reply-To;
	b=HNobs5XBw97tE4/4aPF80kix8bQkCrg3pe9tR+Pb9I9/s9WAR0SrPJK106fZCV0Nh
	 8VBZURpCOCdhtKD1GzJmxlpWxQC7jNRlGp/7kWbVJ7wPzX7V3WZiQNl5CAWBwXyPxC
	 xC57wmrTcg7CsvKu2SvON83htvweDXSCM8/1xIvYGgZJercYMyjCWgd19tWL9SPCDJ
	 WiPE7ryCiiPIIxL5OuOysqKM/bTFEqOBa7TmhhwFxpFSQ3115stXCaELMe6llB32NK
	 7/D752MahrZV8qVEWyO3yd+XUa6Tjpam91+ILBKZYi/EY91MEPRFrTO9kTGPZhomq7
	 7JmaRxvjF/hqQ==
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=159a4cdf12264ee09dc6ae8772e4f36da78cb56c17e44911c58500340bf0;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Mon, 07 Dec 2026 09:54:55 +0100
Message-Id: <DNEDHPNYPS70.3SK6JNILO0ZRU@kernel.org>
Subject: Re: [RFT PATCH v2 00/14] gpio: regmap: IRQ domain cleanups
Cc: "Linus Walleij" <linusw@kernel.org>, "Bartosz Golaszewski"
 <brgl@kernel.org>, "Petar Stepanovic" <pstepanovic@axiado.com>, "SriNavmani
 A" <srinavmani@axiado.com>, "Prasad Bolisetty" <pbolisetty@axiado.com>,
 "Tzu-Hao Wei" <twei@axiado.com>, "Karthikeyan Mitran" <kmitran@axiado.com>,
 "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>, "Lee Jones"
 <lee@kernel.org>, "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>,
 "Long Zhao" <longzhao@ambarella.com>, "Joseph Telaak" <joseph@telaak.dev>,
 <linux-gpio@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "William Breathitt Gray" <wbg@kernel.org>
X-Mailer: aerc 0.20.0
References: <20261127145232.814492-1-mwalle@kernel.org>
 <20261203173032.636221-1-wbg@kernel.org>
In-Reply-To: <20261203173032.636221-1-wbg@kernel.org>

--159a4cdf12264ee09dc6ae8772e4f36da78cb56c17e44911c58500340bf0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Thu Dec 3, 2026 at 6:30 PM CET, William Breathitt Gray wrote:
> On Fri, Nov 27, 2026 at 03:52:17PM +0100, Michael Walle wrote:
>> There is one change in behavior: sl28cpld, ws16c48 and 104-idi-48
>> now lock their interrupt lines and cannot switch to output while
>> they are locked. The remaining ones already used the locking or now
>> use the _nolock() variant and retain their current behavior.
>
> When are the interrupt lines unlocked? The 104-idi-48 features only
> input lines so it won't need to configure GPIO output. However, I want
> to make sure we don't regress on ws16c48 which should be capable of
> switching between the two modes as users desire.

request_irq() will lock it and free_irq() will unlock it. Do you
actually use it as an output while it is used as an output?

-michael

--159a4cdf12264ee09dc6ae8772e4f36da78cb56c17e44911c58500340bf0
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCaxZ0YBIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/gGjAGAkU7rnObgThaebZOcGp/uqB4sFEu5QHfJ
HzmWvoNDkt7pxJL5oJB/sXFhGJS1WSFMAX9YZ7BRX02GkjzHlJcb0g3Qj/dNt0jn
SCmhc9ci8BQ24ODwnXHSLPOaCoMPWgAELmY=
=mN2/
-----END PGP SIGNATURE-----

--159a4cdf12264ee09dc6ae8772e4f36da78cb56c17e44911c58500340bf0--
