Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796239621;
	b=kCmyEY8V+VDf28uoQK2YDug0kCi6ZjVADKz/oSHRhi0QFEP6srMPfPOUSBOyrkFTxOx/
	 4gi/PYbq6r+bIxPqODilygbX7VZaixFreEEwA+YdW7s5UeUZNt7+QscwX+0dvi3u7Ge0I
	 6/GrnpYTz/gv8JR60SdeOkEFuRXmf2dyb4taMo5U/dokE0WBLRXPbtLWum+gPZDzJCEPu
	 1pQ4igEimYR4Ek8VnmaAwXzdC6BY06lKqU8ntlGQ6mLPVLCqfN0D7sURpgwaTh4IYSlPf
	 dtBKiaeYByIO/2ERvE5W6AmSSKWGOwhye7QG2qxvNr49WGnYg3hNHDPaBFraWIurlgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239621;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=UDG7rQA1YW+C5ueP0zc1Km7HWHA24N4OSlURFJU8JyY=;
	b=I8rj3B3AkLVIK/fdzWqpaF92W2jmc7Qym4PqCBPw8Dwdi6SfM8U/R1dne4oqFB0mZoMY
	 Uv/BGmj6DDw81UddTKczLsDYvd+/hiINC/yYABMMjB7BDT2eT05qoO2ED8DWHs5G97JTu
	 ly+q50QWqoCDI4/2w42RqLDbYt/gMNDt+X5fI4NbIJL0HABjtmWuZZakHVGOJV7Pikr8G
	 4ODMCt8h4RLGlnEtlieAptgbBN9l1vAWN8QT5sUwHyzFCF47IiaohplLqdo1nnDYGsWBT
	 OygZhDB1nUoYAzmJKageedkGCkQDjtBtgrB7j/HnKxP1rqZnMTQKZcqQsN2zb+9Ppug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=PQiDb4Ee;
	arc=none smtp.remote-ip=79.135.106.29
Received: from mail-10629.protonmail.ch (mail-10629.protonmail.ch [79.135.106.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8565A606A33B;
	Wed,  2 Dec 2026 19:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8565A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=PQiDb4Ee
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796239617; x=1796498817;
	bh=UDG7rQA1YW+C5ueP0zc1Km7HWHA24N4OSlURFJU8JyY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=PQiDb4EeeagiSo0olQMExw+ZE+Vd3+6lx0MFR7tRbaAFRwjQ3h3tuL89TBqllOPrW
	 xKo3OVGcfFIqhtrU/V1DqzKVv2OXPSI/OFtwBKBCfxWi0t4f1TwLbN9fc3eVsSfgw6
	 y+xqvlEobTs25DGoDz1++pjMl/bpQON1HfD6hyWOXeuosFjHNdLPFXVRMNnn9wYluj
	 K8sa34v1+icd953cjmgqdwtqTwnEPlnd+Gqd/msYGb6T880VbPaMyqnDmmGteUMeAk
	 Ym5tHcqOWspS4wjtR9wknL4qwmNb4ykTvyHIGukpnm4JGlTDCHRoZFrJOy1FzKQOnc
	 w1F1RkD9iXHpQ==
Date: Wed, 02 Dec 2026 19:26:51 +0000
To: bengris32@protonmail.ch
From: Roman Vivchar <rva333@protonmail.com>
Cc: Sean Wang <sean.wang@kernel.org>, Yassine Oudjana <y.oudjana@protonmail.com>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Andy Teng <andy.teng@mediatek.com>, linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 4/4] pinctrl: mediatek: mt6797: Add EINT support
Message-ID: <_vFb3r5kDATAykHHhW5Wad0nnzJc1mpx6XP-qFW3i924QTbZLO7I1dc6ssUnA0cCJLgwLDTTboyLm0Sdxm2Ib4UlQCGDraKgZDtqERSFpP4=@protonmail.com>
In-Reply-To: <20261202-mt6797-pinctrl-improvements-v1-4-86e87235fcb8@protonmail.ch>
References: <20261202-mt6797-pinctrl-improvements-v1-0-86e87235fcb8@protonmail.ch> <20261202-mt6797-pinctrl-improvements-v1-4-86e87235fcb8@protonmail.ch>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 02ef3cf7af74b9b3fc50f8beee0d611b18e39e9b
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
> The MT6797 EINT controller supports 192 external interrupts. 174 of
> these are routed to GPIOs, though EINT70-EINT72 are unusable as noted
> in the EINT table of the MT6797 functional specification [1].
>=20
> Among the GPIO EINTs, only EINT0-EINT15 provide debounce registers [2],
> sharing the same debounce time configuration as MT6765. The functional
> specification also marks EINT16 as debounced, but there is no debounce
> register for it.
>=20
> The EINT signals for the EINT0-EINT16 pins are only routed to the
> controller when they are set to their dedicated EINT function (mode 1).
> The other GPIO EINTs are routed to the controller by default in GPIO
> mode (mode 0).
>=20
> In addition to the EINTs wired to GPIOs, 12 EINTs are wired internally
> to the PMIC, the C2K modem and SSUSB. Define virtual GPIOs for these
> after the last real GPIO (GPIO262-GPIO273), as they have no physical
> pin. The remaining EINTs marked as "RESERVED" [1] are not included.
>=20
> Add the EINT number of each pin and describe the EINT hardware. Also
> use the Paris PM ops, which handle EINT wakeup sources during suspend.
>=20
> Link: https://www.96boards.org/documentation/consumer/mediatekx20/additio=
nal-docs/docs/MT6797_Functional_Specification_V1_0.pdf [1]
> Link: https://www.96boards.org/documentation/consumer/mediatekx20/additio=
nal-docs/docs/MT6797_Register_Table_Part_1.pdf [2]
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---

Tested-by: Roman Vivchar <rva333@protonmail.com> # Xiaomi Redmi Note 4 (MTK=
)
