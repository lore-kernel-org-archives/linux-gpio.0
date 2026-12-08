Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721133;
	b=rGL2A32EzFmOwRv52sEOO43lGEZUjtj9Tc5INxEcfPY3bQ+JMSqqI2rfFh2XKXSpQraD
	 kO2OxYd6uaNva2taEJhduY06qKbbBD2aqcnPXNk3BALg3kk9Sfrx6la0byTgxEPmN+ty9
	 lm8+rb8tX6T72d27hn4UWyiCYyLGlf3jFHrcoKJ2HsiNLOIH1ayVG4oPOIi7nMJ+G0UG8
	 vWH4V7iUzO6PFyCid9tpIo86VCtvpV03TIP6NcFkrvbU7ASGrQAMswFDTYo+yOCqHFPAX
	 OyGxA327HTP4ZbrenfLT4ubW1xbd5XtNXf0EkLnejIQgdMisHo2JqsUhocLzULxIgtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721133;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DuAM7FKDd0HOiyfavGe8otLSeOYea1Vyg3fBVLSUFYw=;
	b=CuZuzILN30qPMwLrqxuPi+MRbVaJRLdrMlZH5h+0XYliCLJOCEjuBAijHbBW06mvbirl
	 t9xoPzwL50qR4K4XaAuAx5NQOT251uoyVc+2fcJesLSS1tvhDvmdylZCgHgTexMZ2P/2g
	 kf/Tn/QHH04StWv6AKuADD+LNrJvp4SvNP3IZAZJ4kf9wuzSf7ahGosfMExTaBzqlipWN
	 U9Qs9+ZofgmxCJOK0MyMB+JK6YGdVU9O3NDVS5l5Rtug6Bxx0Aab+nuh38cOTP5klsKYU
	 MLUaSAvOJn1BQ2QaUN26LgQ6sEPctuw6XxDE0ls59P5tDJ4q3/DOuMMtchpjjeRNx0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwSt63Y6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13AAA606A31D;
	Tue,  8 Dec 2026 09:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwSt63Y6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61D921F0092B;
	Tue,  8 Dec 2026 09:12:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796721132;
	bh=DuAM7FKDd0HOiyfavGe8otLSeOYea1Vyg3fBVLSUFYw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iwSt63Y62NOoMfnfbHGtm7JOlLJyG7swMzgB/ZgQE3NOZfKozLhxqTGpYQjtqfrlD
	 oBTORMNj+ZXtURT50dD1LPwNTJTyuxdsoD9MolI+6eWiXLM3ltSyJkNlgHPBCYZ5Zh
	 E7GH0m6FangUoO0E+HY5lWNdUwRwnTHplG4cbh8dljAf+DVDHbBsCwiu6RIxR3Om/e
	 VgkMGci5U8dTn+JNtlTtoDecLH+jExfe/rgkdWRX8iiPER2LRnjE4jEi+yMwmvPtBc
	 U3wRJt1Tyqbt0smvSXl7AIPyt3/Y9hS2YVRVpTPbxfyLmrYHmTA05aMvBdhXzm52v4
	 d/pxyQtKdXskg==
Message-ID: <sashiko-outbox-256055@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] gpio: gpio-pca953x: support NXP PCAL9538
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Stein" <alexander.stein@ew.tq-group.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208090345.1441317-2-alexander.stein@ew.tq-group.com>
References: <20261208090345.1441317-1-alexander.stein@ew.tq-group.com>
 <20261208090345.1441317-2-alexander.stein@ew.tq-group.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 09:12:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpio: pca953x: missing DT binding documentation for nxp,pcal9538
--

commit a1a93d7e39c9bbc406d8523bee4e838822e96b87
Author: Markus Niebel <Markus.Niebel@ew.tq-group.com>

gpio: gpio-pca953x: support NXP PCAL9538

This commit adds the NXP PCAL9538 8-line GPIO expander with latched
interrupt support to the pca953x_id and pca953x_dt_ids tables in
drivers/gpio/gpio-pca953x.c.

> diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
> index afec5ec236968..55dcad9b1483a 100644
> --- a/drivers/gpio/gpio-pca953x.c
> +++ b/drivers/gpio/gpio-pca953x.c

[ ... ]

> @@ -1482,6 +1483,7 @@ static const struct of_device_id pca953x_dt_ids[] =
=3D {
>  	{ .compatible =3D "nxp,pcal6524", .data =3D OF_953X(24, PCA_LATCH_INT),=
 },
>  	{ .compatible =3D "nxp,pcal6534", .data =3D OF_653X(34, PCA_LATCH_INT),=
 },
>  	{ .compatible =3D "nxp,pcal9535", .data =3D OF_953X(16, PCA_LATCH_INT),=
 },
> +	{ .compatible =3D "nxp,pcal9538", .data =3D OF_953X(8, PCA_LATCH_INT), =
},
>  	{ .compatible =3D "nxp,pcal9554b", .data =3D OF_953X( 8, PCA_LATCH_INT)=
, },
>  	{ .compatible =3D "nxp,pcal9555a", .data =3D OF_953X(16, PCA_LATCH_INT)=
, },

[Severity: Low]
Is the new "nxp,pcal9538" compatible string documented in the devicetree
bindings?

Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml omits
"nxp,pcal9538", which causes dt_compatible_check and dtbs_check failures.
Per Documentation/devicetree/bindings/submitting-patches.rst, a separate
binding patch documenting "nxp,pcal9538" should precede this driver change.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208090345.1441=
317-1-alexander.stein@ew.tq-group.com?part=3D1
