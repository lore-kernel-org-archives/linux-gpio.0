Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998282;
	b=44WAUaAokBhQr6PE0XwPId4IpR93zCx++Bq5UYk/0ei4cz+RO5A3h+4cOmKkXiApLrf7
	 OZtezVhNpJ+y+tgtJsd8NXMOh503oAzKnrIVuZw92Q53iZs6KDxkDWGkzZApMBgF2XNhG
	 fBy0Oan9jtLhBynxXKE5ruFnV6Ofsqg33lng1dZcF907AUes08oVTJeFY+wTdAEKk0jqa
	 Zq23A9GgN59aro1SIvCJOZegoWmGBTySeXDFZ0DSsTVYfH0u+1i8WHyfYlqkzEJmQGnJR
	 yaEiLEP5ZVswKxFVJAY3Wzmex3+DkL03AQGXeDRKbiDATQBUsFIMCsf4pZrvNmXNksA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998282;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:X-Amp-Original-Verdict:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RLfxPxFIAp3/QjZnZ1P0BNthXcEYW2QaRH9cT2Dgt0w=;
	b=ILDu+cOhOOCzAD1F5mBR6TTXwLHEnDPS5WpsGwRFTQ76lQYutd7cpugaR+gHCB31GI3o
	 WCkaKglquOgBRYtGz9CX+j09IKcEQVZOcIJC8tvLBjyxzqnQYNd/oXRdaBO8mO3jky2Ns
	 X9HkBrrxm/xGhZsQPI7hiNedJZJTlq3VvFKcDNDO52SNdQ8O45eQK7WL4CJGK2RhHEtCk
	 PSF5eBwCgw+OoFx6EGKq5rDV00u3PkLaGNZuY7fnV6q584lWmsEdpegl/QLGQM6y8taa+
	 W1utHkKH6ZpGlIdmOlp7QAiRj9JqX9Jw+DzWvCUoSrhkAsi4nqRicDZPlqqybmymvcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b="fdsreNe/";
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B71606A31A;
	Fri, 11 Dec 2026 14:11:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98B71606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=fdsreNe/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796998282; x=1828534282;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=zvLTQJBnNRh1p8AmN1tEkxN1XC9sT0Yu/or3UXXmRUY=;
  b=fdsreNe/1NR/0UVETwXTSrqm3e5v8upzo/FIb+2SYV1Eutia8Fp2CH0s
   ip9p2BXUYt5sMWeTqefAxD3gx0JtJ+QfQyVEWQlpHQg3PnaEhgRgkqhRp
   zjCD4Nef5HaWGBfwuyHgYl0Zsu4+qQhYZgIG3S08x+EhmwAdFAv+Jf97a
   tjw/LJj/1+bZbVjEhd8ZEYv+sZBEDPefAQVKAisHVm6fPvxzzeu6eGEYx
   CpyHhRCTKvavlhphbphAqbBkXzlD+7up/96DcLNi7l8xLh6LrfVwrrlq+
   +bR7KvA16QCyE8p7IHujA6MrLzjrR5cw0y9TZqK5n2A9eRq+wQ7RmzeYq
   Q==;
X-CSE-ConnectionGUID: pHbWNHxFTBiBpdlhQw+Hrw==
X-CSE-MsgGUID: IxBlEu4DRx2P5fBCORwHLQ==
X-IronPort-AV: E=Sophos;i="6.29,93,1794898800"; 
   d="asc'?scan'208";a="67986125"
X-Amp-Result: UNKNOWN
X-Amp-Original-Verdict: FILE UNKNOWN
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 11 Dec 2026 07:11:21 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Fri, 11 Dec 2026 07:11:20 -0700
Received: from wendy (10.10.85.11) by chn-vm-ex04.mchp-main.com (10.10.85.152)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Fri, 11 Dec 2026 07:11:17 -0700
Date: Fri, 11 Dec 2026 14:11:08 +0000
From: Conor Dooley <conor.dooley@microchip.com>
To: Ze Huang <huang.ze@linux.dev>
CC: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
	Conor Dooley <conor@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, Palmer
 Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre
 Ghiti <alex@ghiti.fr>, <linux-gpio@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
	<devicetree@vger.kernel.org>
Subject: Re: [PATCH 2/3] riscv: dts: canaan: add GPIO controllers for K230
Message-ID: <20261211-justice-afford-360cb953ca81@wendy>
References: <20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev>
 <20261209-zehuang-k230-b4-gpio-v1-2-f9689c56d2f2@linux.dev>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="2Ym+wZa1Bs2CIY5a"
Content-Disposition: inline
In-Reply-To: <20261209-zehuang-k230-b4-gpio-v1-2-f9689c56d2f2@linux.dev>

--2Ym+wZa1Bs2CIY5a
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 03:07:39AM +0800, Ze Huang wrote:
> The K230 SoC contains two Synopsys DesignWare APB GPIO controllers,
> GPIO0 at 0x9140b000 and GPIO1 at 0x9140c000, with 32 lines each.
>=20
> Map the lines to the pinctrl pins with gpio-ranges, so that requesting a
> GPIO switches the pad to its GPIO function through the pinctrl driver.
>=20
> Signed-off-by: Ze Huang <huang.ze@linux.dev>
> ---
>  arch/riscv/boot/dts/canaan/k230.dtsi | 110 +++++++++++++++++++++++++++++=
++++++
>  1 file changed, 110 insertions(+)
>=20
> diff --git a/arch/riscv/boot/dts/canaan/k230.dtsi b/arch/riscv/boot/dts/c=
anaan/k230.dtsi
> index 6dcb628a960b..d797f3a90921 100644
> --- a/arch/riscv/boot/dts/canaan/k230.dtsi
> +++ b/arch/riscv/boot/dts/canaan/k230.dtsi
> @@ -109,6 +109,116 @@ sysclk: clock-controller@91102000 {
>  			#clock-cells =3D <1>;
>  		};
> =20
> +		gpio0: gpio@9140b000 {
> +			compatible =3D "snps,dw-apb-gpio";

Please add a soc-specific compatible for this integration.

Thanks,
Conor.

--2Ym+wZa1Bs2CIY5a
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxwEfAAKCRB4tDGHoIJi
0gIqAPsGqjD5WvzAIaeyXLQT//4O6vRP2viqNZR8syFuWoJUmAEAqdoAhvnWZRKv
OUYkVBCxg4NNjOMrV4NfxEsJwdCVUwE=
=Xn8a
-----END PGP SIGNATURE-----

--2Ym+wZa1Bs2CIY5a--
