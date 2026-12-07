Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655371;
	b=YTgpl/OQVL/DA2sFHsRK6gURdI4F9vUKcP8hBIAqldR9T0iRShUZSA2YRXSFYSjMsPDk
	 pYQA9W0PW5xhHJGbMr//IL53MEohZzuudSdA84BhoYDHaHZjm9dvHNUGWroJ2BhCu4Po8
	 5hkwWCoLyWIfFyRX1RFakeunOmLN82+6hdLL4hD5nXo2H27ndsxaUJ1oR5r41H3GP/vPm
	 bZnG0+5FEZEpye4yimI6bwwWTZABn8Nb4MUo1e+v0XPGKgOrhTWQ0qUIdntVUqlryzEJg
	 o0Nhsv6ywz8LGe4XYa+N1bAQ5QTYzH6bDDa7bapzRJMvsgmEoBpoxrzdEp2yWKQ9xNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655371;
	h=Received:DKIM-Signature:Mime-Version:Content-Type:Date:Message-Id:
	 From:To:Subject:Cc:X-Mailer:References:In-Reply-To;
	bh=JI6Vrvg/XyvnO2YZna9/3pZoekK77I/lJTuwUNfrTDg=;
	b=Tu86q9qMYf5TcRb6mxRxx4fk1myfM7AtsKFRyJkjDtoG2ZWHEgunHZ2/to5faf/0WuYz
	 P2DV13IssGC78f/7ElWnvUL/DqxYQsE+8c7/ky4V5DtXuZeHElaXSt8LQXVufLrO5o9Ub
	 Ov0XW89W7QnPGxVIshZ6C+sI6ZImoQA/aq0Wd+0MokMn6HgiwNV95q46oSxMPzxzE0t5I
	 APy0snkiujILMwT5pVN+/uYQCMO7QZWBs4eDj0uObgu5v/AteZi5AIfvIIRU1c0+msaOx
	 WPkd9edsGSAcfccr4zN3WlYamlmCfvHqGrE4S6YxAHU6TNX5G3K2Yzo5RcNHubQ69Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKKU7n4u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 26E3E606A31D
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 14:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKKU7n4u
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6A1661F00936;
	Mon,  7 Dec 2026 14:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655371;
	bh=JI6Vrvg/XyvnO2YZna9/3pZoekK77I/lJTuwUNfrTDg=;
	h=Date:From:To:Subject:Cc:References:In-Reply-To;
	b=iKKU7n4uYr90i5LEATBiffeFSt8cnmbN/+w+vqlSSkmAiJzHrEbw86DLxgSoKXBAw
	 j/S59nkyXTAT4Hs6B5GQeiV69yRnwIpe8lfxosE2yD2rTYb5YREvgQN0EsDN7NZl5j
	 L7y/SqX7damGby1S3koTqwm2KUy5a5RcGKt/jem2sD52H0LaBX7siz/10hth8RxFNJ
	 5/gXMOVhVo7EQo/jaGYqzLZ2C3Pcy2CwnNXdhEad1SRBq6i7B+rwRsBewSIv3PXKGO
	 sY1x2rNQNM4GhvJpvqB5YJVgjVsJ2/zqA09mhIhUXVcTKPtBSlIMPZXCwd0gyP6Apm
	 wmX2NkK0HD8Iw==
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
 boundary=c7405e92c91239aefe962e5a2f582b309e7ff2b9d9e0e426aad52bb7ddbc;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Mon, 07 Dec 2026 15:56:06 +0100
Message-Id: <DNEL696AEVHT.2RW8EMCXCTX21@kernel.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Michael Walle" <mwalle@kernel.org>, "William Breathitt Gray"
 <wbg@kernel.org>
Subject: Re: [RFT PATCH v2 00/14] gpio: regmap: IRQ domain cleanups
Cc: "Linus Walleij" <linusw@kernel.org>, "Bartosz Golaszewski"
 <brgl@kernel.org>, "Petar Stepanovic" <pstepanovic@axiado.com>, "SriNavmani
 A" <srinavmani@axiado.com>, "Prasad Bolisetty" <pbolisetty@axiado.com>,
 "Tzu-Hao Wei" <twei@axiado.com>, "Karthikeyan Mitran" <kmitran@axiado.com>,
 "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>, "Lee Jones"
 <lee@kernel.org>, "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>,
 "Long Zhao" <longzhao@ambarella.com>, "Joseph Telaak" <joseph@telaak.dev>,
 <linux-gpio@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
X-Mailer: aerc 0.20.0
References: <20261127145232.814492-1-mwalle@kernel.org>
 <20261203173032.636221-1-wbg@kernel.org>
 <DNEDHPNYPS70.3SK6JNILO0ZRU@kernel.org>
In-Reply-To: <DNEDHPNYPS70.3SK6JNILO0ZRU@kernel.org>

--c7405e92c91239aefe962e5a2f582b309e7ff2b9d9e0e426aad52bb7ddbc
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Dec 7, 2026 at 9:54 AM CET, Michael Walle wrote:
> On Thu Dec 3, 2026 at 6:30 PM CET, William Breathitt Gray wrote:
>> On Fri, Nov 27, 2026 at 03:52:17PM +0100, Michael Walle wrote:
>>> There is one change in behavior: sl28cpld, ws16c48 and 104-idi-48
>>> now lock their interrupt lines and cannot switch to output while
>>> they are locked. The remaining ones already used the locking or now
>>> use the _nolock() variant and retain their current behavior.
>>
>> When are the interrupt lines unlocked? The 104-idi-48 features only
>> input lines so it won't need to configure GPIO output. However, I want
>> to make sure we don't regress on ws16c48 which should be capable of
>> switching between the two modes as users desire.
>
> request_irq() will lock it and free_irq() will unlock it. Do you
> actually use it as an output while it is used as an output?

".. as an interrupt" of course.

-michael

--c7405e92c91239aefe962e5a2f582b309e7ff2b9d9e0e426aad52bb7ddbc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCaxbJBxIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/j9pAF/TJzVymK7reihCEJ7riJemW/CiDPQ8kSF
9kb95wHVFDeqge7y7cGjV1bSeDbaH8QGAYCKDjJ7xYe9AKYVAIQXkO+Abvj7bGqk
S96rDG9kL4DJGkXDLzrLbPrfXWrvS0LhvHo=
=JuWA
-----END PGP SIGNATURE-----

--c7405e92c91239aefe962e5a2f582b309e7ff2b9d9e0e426aad52bb7ddbc--
