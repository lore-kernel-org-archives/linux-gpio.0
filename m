Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998059;
	b=vJa2LEBfTDkur8W93MIQcBTRdb5hK4jCUHtJ+uSNJJBR2k3CYUSKBhSb6FE0Jim/072t
	 kmMT9Q37EfDvEk5YbFb6Z8XR/c2RlUTR+Dc9PmNqHN4LsKgvmwL6uykSxRDnYOzlFNf2C
	 cegJ4CdGEkR7g2w6MMhB5/omdaI/BkJqPzZcWH1i/huKqANnexwZg32h3bIXb8ymndFkN
	 LH3MM6WGO9OzkpwIdyBJd+g3v3Yle+2ZGX5RCM5RHf244uswlXHvYu55MG8tFxAhYEkCo
	 3sT5d3doNVmxR3SvuKn39Nljnc5ft7dg8Gvj2jr3VYjt1V7WxvOwUIzzP1Sea+6GlhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998059;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:X-Amp-Original-Verdict:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=N2Q9/q/Tioj2jA5RrZY150R5Ozu+psQSNxtTpua2Ov4=;
	b=FLTbG6dxoMxkxatip+ocQl5gUa/ECrtzYL48y7chYix5lv0zDwe5+1HImToOVPi87kEJ
	 niwJk1CwQqUZhgZcwWONE0sxAC1ogk54JBPZr9s+ZjJC5/RP8PoKSXHfod6akYrfh48qa
	 XAaxH7kffHGeShHa32APk5IM4h/hiFMnkzcYFYCqLt3r72XflppFnX0AHS4d63OySpB+M
	 303wycX/L0FRcecCZ8xG9lU1EvF0ZIY3Qiy/syfMzu4yq+P05hUJ8r0HM1qyJ1iA+e9qy
	 piN6/y+egPqi/W6WN6uIIlRLXxI9SsVtylwzMjmmeHffYLKm37qq19TS/hQ1CxHGDqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=aHjcJbGT;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327BD606A31A;
	Fri, 11 Dec 2026 14:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 327BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=aHjcJbGT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796998059; x=1828534059;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=jhs2zitvXYAnCMUkk8KejAWYoEcswr9vaWdaw3NVpTg=;
  b=aHjcJbGTid2waLRqbAiA3Oz1lwuzzJ6AiXE+JmD4HdyufiY5ClWKCtJe
   kIFsD2156YNoWz6G26RbOHdBDWQWMi7IIh+EToMezzL7fzrkERRuhTMlf
   mAVpBCmSfaKuNDGwoOePJQkPcvf7zq3XR6k6FJ4S5TfVBDVYOVGo4/RIg
   LWlUCKdmpa3vyEM6yNkd7X6rmIwGqpN2VAY+PbabwwJdj3gk3K7X0+09q
   7XyL5BAKHE61DYQZbPYm38KyiCERsEvCQFlVn4iNFcO+qD3hiDC3ko4WE
   vd1UnZQPhNBWLEYdjgqU+PwTO0xIyCkwfcPgu5htPXS8X4W8dAk8Jc8UR
   A==;
X-CSE-ConnectionGUID: 85cOiY4bQBqtVn/Ybvv3Qw==
X-CSE-MsgGUID: VMtgXmeLT8KGVnRak+4rDw==
X-IronPort-AV: E=Sophos;i="6.29,93,1794898800"; 
   d="asc'?scan'208";a="66777080"
X-Amp-Result: UNKNOWN
X-Amp-Original-Verdict: FILE UNKNOWN
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:07:38 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 11 Dec 2026 07:07:37 -0700
Received: from wendy (10.10.85.11) by chn-vm-ex01.mchp-main.com (10.10.85.143)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Fri, 11 Dec 2026 07:07:35 -0700
Date: Fri, 11 Dec 2026 14:07:26 +0000
From: Conor Dooley <conor.dooley@microchip.com>
To: Ze Huang <huang.ze@linux.dev>
CC: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Ze Huang <18771902331@163.com>, Conor Dooley <conor@kernel.org>, Paul
 Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
	<aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	<linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>
Subject: Re: [PATCH 1/4] dt-bindings: pinctrl: canaan,k230: Describe the APB
 clock
Message-ID: <20261211-party-puma-0287e137b79d@wendy>
References: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev>
 <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-1-1412e6c93649@linux.dev>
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
	protocol="application/pgp-signature"; boundary="yvdgu+gkVr0NQrcL"
Content-Disposition: inline
In-Reply-To: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-1-1412e6c93649@linux.dev>

--yvdgu+gkVr0NQrcL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 03:05:35AM +0800, Ze Huang wrote:
> Describe the clock used to access the IOMUX registers. Leave it
> optional to allow existing DTBs without a clock specifier.

Sounds required to me, without this the hardware won't work properly?

Can be optional in the driver of course, but here I think it should be
made required and have a fixes tag.

Cheers,
Conor.

>=20
> Signed-off-by: Ze Huang <huang.ze@linux.dev>
> ---
>  Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml | 7 +=
++++++
>  1 file changed, 7 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctr=
l.yaml b/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
> index 0b462eb6dfe1..e7b7cdd3d872 100644
> --- a/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
> +++ b/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
> @@ -21,6 +21,10 @@ properties:
>    reg:
>      maxItems: 1
> =20
> +  clocks:
> +    description: APB clock for the IOMUX registers.
> +    maxItems: 1
> +
>  patternProperties:
>    '-pins$':
>      type: object
> @@ -108,9 +112,12 @@ additionalProperties: false
> =20
>  examples:
>    - |
> +    #include <dt-bindings/clock/canaan,k230-clk.h>
> +
>      pinctrl@91105000 {
>          compatible =3D "canaan,k230-pinctrl";
>          reg =3D <0x91105000 0x100>;
> +        clocks =3D <&sysclk K230_SYSCTL_IOMUX_APB_GATE>;
> =20
>          uart2-pins {
>              uart2-pins-cfg {
>=20
> --=20
> 2.56.1
>=20

--yvdgu+gkVr0NQrcL
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxwDngAKCRB4tDGHoIJi
0lQ9AQCVgmkNIpqzpdyO+05A4qKlt0qJSpEhxcL8C6/L/ZaDYQEAiG67bNtfk/RV
FdrgDzdy/v+C0tsp/UfUd6PfGcjofA0=
=/VON
-----END PGP SIGNATURE-----

--yvdgu+gkVr0NQrcL--
