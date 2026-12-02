Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233704;
	b=YuYAqGfjY6TuUnicKjwvOJMM2cG0A32tnCOac2t9WsXsxgHTfGtoycgMTOl/IbFXWBcp
	 4N5QSLxd96nvrvRejw2a2ZupoBXjwwbMms3jzUE7q8LNIw71v18r7WiZAGoxnSCL6cJ9u
	 fBmvK/59tNOvo5FQpwLNMMMAPH/X0W+t++BzeatgLW9poWvarZY7/4nWQGvxfWrQV02JQ
	 Xk7w9Polv7mCr2zXg4u4W08bzAQ5MpBdQzsDJqJr2gXBkfbhC77zEKeXV6RP906H03jO5
	 FOcbuMSu4pYmP6YKcly24cBAb2jak2J5ko58NAoebHBARMj3Oycme4WcNTCM9IJtLqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233704;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Qdc1wS3MalzsknHyhmTzCnySUbliNvSzUjQEbIEwwqY=;
	b=qbgSlF8TPK6Yx4FjkNUBNlzD37nZDONXql47zxgDOXNkWpQRqcinf5TRR96zMJDCd4r7
	 L+rfQrAoyORxCRMojNdKyAR6iI/zInxJ185IliMbB5RaA2OtQ+Gna+sdcnL3Lg6aej8EQ
	 y6KXejaRDwORcj3QNR11CflOLDUcE+u8DTtqMHKLHE/+01X4diG0QRmm+YSCKIbiew96W
	 o2/JOEN6OUYkLXjm7/vspiSCeYkNmzwRjw6py77TnEaWTTJ6MJ48pKJ1HIi7TvY+LjcIR
	 zrFgpzbbfV7/mvVnik99k2o679urzPO2UzWULxaxtY5GKTM3hhaBjCq4TUXQcmHuGqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=XLJFsZxK;
	arc=none smtp.remote-ip=79.135.106.31
Received: from mail-10631.protonmail.ch (mail-10631.protonmail.ch [79.135.106.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42BB1606A322
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 17:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42BB1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=XLJFsZxK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796233700; x=1796492900;
	bh=Qdc1wS3MalzsknHyhmTzCnySUbliNvSzUjQEbIEwwqY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=XLJFsZxK3raSw0W+YlB69nsxZLGww4jtI2TnCxjp8iXNSs1xn85BDE5pmRrRaZN37
	 zHRyd/FkwdGRKXTvb/7S65wh6zruJnfuMUaSkQDYoGnnxi572MIacS843rswg6QVlh
	 q4jjUdVl+1SHbdsKIX6t5TKDlAnw/q6DZbq1hktiRmm4juU8vj015SAkXuI/Tp0glu
	 YYR8jYo42HYYECBQjMgF8cHeFz9GOnuGF3XT1L9wncpfF4b5hHuvwhr2qUcw+a07Lv
	 NhAU5RJtkbc87Fn1fbdV0li8zw1US8mh+kBrgGrRkeMQ9CBaZh5VcjCl46OfKOEhjc
	 xwY+yF6hxkc7g==
Date: Wed, 02 Dec 2026 17:48:14 +0000
To: bengris32@protonmail.ch
From: Roman Vivchar <rva333@protonmail.com>
Cc: Sean Wang <sean.wang@kernel.org>, Yassine Oudjana <y.oudjana@protonmail.com>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Andy Teng <andy.teng@mediatek.com>, linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 2/4] pinctrl: mediatek: mt6797: Add pin configuration support
Message-ID: <BKEX3DsmX44SzwILvrST0ZaEmP_fJtxW6d1WnracnEbqaJjGoH7BfQnuzrrt9qyZm4OtjZh76Y3-8FVjk7VJFOwF91G6TKlfCpWQPY37K_k=@protonmail.com>
In-Reply-To: <20261202-mt6797-pinctrl-improvements-v1-2-86e87235fcb8@protonmail.ch>
References: <20261202-mt6797-pinctrl-improvements-v1-0-86e87235fcb8@protonmail.ch> <20261202-mt6797-pinctrl-improvements-v1-2-86e87235fcb8@protonmail.ch>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 7bb9d5ec089dcd436c1e50a99f9cef91fe877bfa
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Wednesday, December 2nd, 2026 at 6:47 PM, Ben Grisdale via B4 Relay <dev=
null+bengris32.protonmail.ch@kernel.org> wrote:

> From: Ben Grisdale <bengris32@protonmail.ch>
>=20
> The MT6797 pinctrl driver currently only provides support for GPIO
> mode, direction and data, whilst pull, drive strength, input enable,
> Schmitt trigger and slew rate cannot be configured.
>=20
> Add the IES, SMT, SR, PU, PD, PUPD, R0, R1, DRV, TDSEL and RDSEL fields
> of the four IOCFG banks, along with the pull type and drive strength
> group of each pin, as described in the MT6797 register tables [1].
>=20
> Link: https://www.96boards.org/documentation/consumer/mediatekx20/additio=
nal-docs/docs/MT6797_Register_Table_Part_1.pdf [1]
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---

Tested-by: Roman Vivchar <rva333@protonmail.com> # Xiaomi Redmi Note 4 (MTK=
)
