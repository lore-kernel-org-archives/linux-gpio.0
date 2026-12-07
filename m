Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673974;
	b=Mp3o+QD0e62uuyWCYaIZXy8rgoTTDm11CvLiF7VLfFhZnXyMAo/6qRTVv05cbUSqDQU2
	 f38EOKFStXwi6hBi3+vzEJZJcNOh1dRN6zanpznfr3ng5F65H3T022Zr/2yOT2cY9xgtL
	 NpYsThp6At1qGxyLXbjTPAeRhwxMtd3mjbIFM/2vT1ATQg9xxhbabZ9uOSA4i2dKs0bvb
	 ZWMkYC/9394IJnuGLAJO0kJqbg5qNhdtSqJmaUdTikDr98THc3fznsB98O3Mfax6/Z/PD
	 xTDzpXmrqoRi9RBU6p9N4TT+R8/QUl/5XWqb0S6Xtlv6pTy3Brzfr96v5WIoiq+QGSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673974;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2ToZ5v+9i5feXH10ad/6QTsUnUPFE7iPeHJt9TN7RJ4=;
	b=1sdpc/2N+MfXyE5v7h4P6F27kbfznJPE2p1zwpf5qnE8gzRFZNRE4QXM0+XXOG9FzgUv
	 mlwjYIHfy0FF9SyQQOdeyS35ZvFf81u8EmcjGcNYlEUUsPmbP/pr5ouHorFZfuld35Kzk
	 Q7jtalCxAkkcW/lLhlX2KGRvI2N2V2c6esCi8akjshaxo/fFHQG2iW6MQhMau+q2WS3Z9
	 8IyOjPc64fRv2VDK9yMFJ05au6SsyCLNPkjaeJCC6+aJeozpeCPGUTiuJOx/ptjpyD4nh
	 nhkPxGrUqCUMMWAqoOQ9qiwQ1Y70KDWjunDcjsyjSl6dXX6q654G8GS+sq1XvsVxojQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pnnp3luF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49330606A31C;
	Mon,  7 Dec 2026 20:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pnnp3luF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50AE31F0093B;
	Mon,  7 Dec 2026 20:06:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673973;
	bh=2ToZ5v+9i5feXH10ad/6QTsUnUPFE7iPeHJt9TN7RJ4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Pnnp3luF7ka9skMZ7Wum196vOmxLTi9nMlncssRlIVzgj8EyhmITWuAq62zxaHByu
	 T/BR1Exo/Ye5NjFwa5X3i3H2UeZ7Mt94k92eYiCPMKIKxhI1MTA5ZWR/h5IpCR1CKQ
	 GTVGqqO4e6YmUVf3LNJ6Wg6BNktzUzMDFoxP+Tzi47lNU1MbykfilfKY7Oi1Cr4gnJ
	 ZfRadWMg/SYJoZU+71i1D6d6LO2KFrIICm1LUQzwSmbgPgXIB7W2/oZ9No4HXxp966
	 mOrrXsQeYu8epFEC3/NeEuQ9PWbEdvDlGCxlcmfjhEDzwzFmIECnCB0PmkAZd7YrMu
	 8xnAvGzDjrN9A==
Date: Mon, 7 Dec 2026 20:06:09 +0000
From: Conor Dooley <conor@kernel.org>
To: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Srinivas Neeli <srinivas.neeli@amd.com>,
	Michal Simek <michal.simek@amd.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	git@amd.com
Subject: Re: [PATCH 1/3] dt-bindings: gpio: zynq: Add Versal Gen 2 GPIO
 compatible
Message-ID: <20261207-procurer-demeaning-aa0fc2d92b7b@spud>
References: <20261207-gpio-versal2-v1-0-6339011e1fc5@amd.com>
 <20261207-gpio-versal2-v1-1-6339011e1fc5@amd.com>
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
	protocol="application/pgp-signature"; boundary="Dn4E/c9T2gN8h6P8"
Content-Disposition: inline
In-Reply-To: <20261207-gpio-versal2-v1-1-6339011e1fc5@amd.com>

--Dn4E/c9T2gN8h6P8
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--Dn4E/c9T2gN8h6P8
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcRsQAKCRB4tDGHoIJi
0gZMAP44AW+kk4y6JtEyzFsXp12lp/TGzToKlfKggZ5pYCsALgD9EhlukNNakdGB
iMqHr+NING+/9hmuAUR4KY5Xj0Qh3Qk=
=tBvg
-----END PGP SIGNATURE-----

--Dn4E/c9T2gN8h6P8--
