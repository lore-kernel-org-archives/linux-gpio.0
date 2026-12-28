Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436651;
	b=LHBWcSTR7+4PtZLAlgQ4wcuvC7kLGPeIGLF+sDzfHas5XoCezk8VRX8gu2fnz3F0OGBW
	 UrYMjVmlot7dAjmZe84x+L2R9PXLJf4uDChwMID0VckNSLkNqcFPbK/xqQCQZeFpgi74E
	 PYM3eMY5fDT18V2BiUo3Z26TNFUXiPXu/0M0DiRQnsCO/4/yIERJ7FIofGr7KbpuJI2dm
	 E6RqfR3C+K3N30nPdHH8F0paScAwRsznMTcZ77z621XCo4oe4kWC3TqyvSAGw3ENVoaUC
	 AiqUF01QO+iBSdbwW0HJ9M9drgM20JeFMjPCxSbzD8YcFKR4c9lPTX8/BXTlPtukiog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=an88n/jp3cwlIBc5W09ifbHWe2vL6/vczqb+g9/eT4g=;
	b=eJUcCYHxmgmOKzRTeY01c4L6ofYTRsxQViS/2E3pWFF4FVmwI5Gvcj5yzRs9iExXYQu7
	 uBMoSf1FfvMSFnZ9WoJgz9uz/RXxKPOOTu9Cr0Eij/9Pe1fG1jZSTLtPayL+4413VPnGl
	 7B6S4tqoqhlMyqG+vInCf7V0WLFiJc53gyBZ286ijy8quKvXYTReFnWeLCNg3NoYtYZFh
	 VvkxEj8poJok0YFdfvnc+lzL0vtT63HGwqqUNKg7LXKmmI1BMlyxY7qnx/RfbYyRSWlAF
	 L8mtpQJuyNFo4O54iViZOnlzQ477I5e0WbZkppxbX36mdRG2IzvDVCdhTZPzt0D4f8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FAAO9kvw;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55ECF606A683
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 05:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55ECF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FAAO9kvw
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so32259775e9.1
        for <linux-gpio@vger.kernel.org>; Sun, 27 Dec 2026 21:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798436649; x=1799041449; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=an88n/jp3cwlIBc5W09ifbHWe2vL6/vczqb+g9/eT4g=;
        b=FAAO9kvwSmmRy+HiysMySblkJXI2zT13FEjhtPPphKwfjY0ZGjecDHSkLoDJGFz1jt
         iKVBxPeZj6I9C+LcrzoF4kMLpEQDJSI0Vxm/xfAkDtvbyXEH8sMvO/NXbi+XybMrMoHB
         z3UyIVyHaR4wkfoatzFIuwS2QB5Ff4estwICBSdZlUZh5N+nDkhlcYwmzANJ0EHv3FDU
         51ySuCNEMgOhET3+g6Y9bnTFq6niZ5UXceAS/tLrsDyNTSFJ7oEYIUjfYInEcBz7C5nW
         d6xK103Z/ZIiR/1Kul0KxLOuOOT6bEg8nTBSU2BFCLno4rBi5Tb5zjqBbYPlF8b+mLgV
         11VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436649; x=1799041449;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=an88n/jp3cwlIBc5W09ifbHWe2vL6/vczqb+g9/eT4g=;
        b=Ub71s2O/3mcaDudCVbMxE/qqUTCEDAzckptzlBIdhbpphWpbm8jkSciYSf3dbIW0S6
         +AQQivumm62c83KRfxbzMB89YNHn6fzeDVDEaQMgm4fBSMG7m6oB8UNlulP7OePDe6ML
         b3K4E/cQKGp2UyjrkW5EnelOxuY2c4mGURlFkKW/j3CqwWwIKovH2g6uQPy91rrY2tl7
         OhK3jqwJW5Xzh4755Y0wuOJ/ENr5LkYJOWq+B8bMeWjpwcOAenRYBS5vPsgEGn/aySWY
         51/gCNajpw5UJJbW2mnATvddBPOwr8fs7iDR++CJimGFsQftiZOkZZpbwtnG8+Rfszd9
         V0Zg==
X-Forwarded-Encrypted: i=1; AL+hErH2A4QRawKp0vSBayROsmqlgjWPhfJVFCT+3TFKEPeaMw26iu/crYuuVvBGJ8JggMHtiaUlO+f5dFqj@vger.kernel.org
X-Gm-Message-State: AB4q+uHt6hCgpQNvgcJjkehdPcRM/7VepUa3BBUSIIRlt4Jro21Agl7D
	8kiHWsjavXajfP0MHiVCxdrw9r428bOOQOHNrCrEQLoR2Br1FWBYEgHgy27nN8JIedhKG57PCyn
	n8oEO
X-Gm-Gg: AZFdTZfzzb4MOeqUmtK/5Sz+8bXxDFFIj9SgM1Ukqoe6wcNIcApsHRE3ZNgYAvfCDu1
	ZAN2Pa+Dzcvlt8s1ewtlZeS1Fw5fqmlqK+h8P5kDfwzZPk7oNrTL3AhodQtvlVmrVu9lMp7/iC1
	G2GebhvKnGOCHvRy/KXp4ro6U756apAu4M+s1quZmeN38k1rQ1Ow8kT4DfUDi8u+wIqhrwGvnpc
	SWR1kQY5AzLmoXax0LcLHqRINzNxtj9AwjxIxgiocFPYuAx8L/65YHt6sxNr69tNyQsSCmWjsi5
	BfdkN5xzp+MgP+Or2RYm7sQQCt2vb69BKbfGYa4g9y4rmq/Nf3JdprDiFONyCcJ43LOpE+X4oSU
	5fCHgGxfPHyaQXMfJ0yBxRrg8cbh8GSXQP6DKsQIO8WNbkcoOdvMgjpHL+TeoPKFvNzxr8ehlPi
	lTETJ0NfkHxQ43P5azPrAWV3DcyDIMi+zERLX8u+7XuhWJgL0bTSLfGWlNsUQoiuPVHf/uWQcZq
	mQnqwJVcjyTUqKbnc1aAT5KlgiMxzObm9asl22uuXMjo3oCyurHKUS6EnjLMzmxqkBxc7GbZkGb
	GX5onPHfXbtlOsBXfsahbOYw87/j4ofyjkI4wUJdIcEbu0dHBHhpi/ySWMgvpBTlEaPBNZuUe26
	D2w==
X-Received: by 2002:a05:600c:37cd:b0:4bd:d20f:7996 with SMTP id 5b1f17b1804b1-4bdd20f7c6cmr283015535e9.7.1798436648824;
        Sun, 27 Dec 2026 21:44:08 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm729276645e9.13.2026.12.27.21.44.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:44:06 -0800 (PST)
Date: Mon, 28 Dec 2026 06:44:03 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Johannes Schneider <johannes.schneider@leica-geosystems.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] i2c: add NXP SC18IM704 UART to I2C bus bridge driver
Message-ID: <azH2NgXUourRcTli@monoceros>
References: <20261222234237.4193143-1-johannes.schneider@leica-geosystems.com>
 <20261222234237.4193143-3-johannes.schneider@leica-geosystems.com>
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
	protocol="application/pgp-signature"; boundary="pqlaam6aovoztyod"
Content-Disposition: inline
In-Reply-To: <20261222234237.4193143-3-johannes.schneider@leica-geosystems.com>


--pqlaam6aovoztyod
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/3] i2c: add NXP SC18IM704 UART to I2C bus bridge driver
MIME-Version: 1.0

Hello Johannes,

On Tue, Dec 22, 2026 at 11:42:36PM +0000, Johannes Schneider wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/serdev.h>

Please rely on <linux/serdev.h> to provide of_device_id and drop
inclusion of <linux/mod_devicetable.h>.

The latter pulls in several unneeded *_device_id and thus increases the
build dependencies and I work on removing it so appreciate if no new
users are added.

Best regards
Uwe

--pqlaam6aovoztyod
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsx9x8ACgkQj4D7WH0S
/k7xOgf/ekBHidrC/ELupf3uLJCnQI85wctKuLOUQiDO1ukjU7q1CtPGt2tCU1aO
z1is6kRuOwkgBSZgkS9yn4lJV3xr5Y81gDh9qruVG0LEYqB93TcjV6rLcj4vwbpv
I5THZvd+Uujwk1WjI/oQWRdAzoZG1yzA0hbjwSNykLU5G9cZKs8BTwieOxepueEt
VBrtvHqq+LTrvosJ6bL4S6Y6aivHGS2drFWs69DcxFtK7BLm/8wyVY7Ek836+J32
om1c9QXVl2g/n+rw7pkXbUW7fbFuHue8ug46DdCMJGhHc86nTuq9wxoaROcAmzW+
+Y7cw5JQ8bgjow1Jcrk0F8jWobswRQ==
=IZ7L
-----END PGP SIGNATURE-----

--pqlaam6aovoztyod--
