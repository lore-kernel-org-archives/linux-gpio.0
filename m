Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798261300;
	b=ZPdhJ7fN3J6UF5JWj2OAtKFy8Rj1ayNgfeUBAs7RkDpbUVji8228CX40ZDwh/XFiq8Ea
	 E26rdj7fiYITxLDJ6iwUQGWlwwEovoIIGBqUBBsIHqhiyk4PAyv9Myv4wugtvCVCq92Oo
	 Ew4ewvCGrkDWrK2QMVxmSA9K18XwkLA2xqWiU5WHn7WZAvbCCI8bydBai9O5k14fbnjHv
	 qTtO6ZaF7gG3wUTPcdSRLkxOD57lHYCpY6kT2Y2zZLf2m+10U8unjVnIbdouGkIZHD7L8
	 B55Qh30yYtYCElUul04pHcLxyPkwtV95a3A5dTeiH+a3R3Pvzdj14wZ7C5msVahDkyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798261300;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=pw9rRNo2N1FMgHJ/10m0gcphSYT2f3IjpCod5IDoT7k=;
	b=qCUD0zAxSOPOMQnM0tJ4tCMMK1cElrSKNP40BnPxIDGxrO7H8YbjmvyVKYL6qObhkgbw
	 8hOfT+dLldsjrRQqW/ebvp/mY3xlbBc0foBOI9Rsr/QjiwlD7osItcxi/3iyujEdLZULM
	 yXkaM9euMzD7TKdhVK2L+ep4/XhIoRx/L7MMjdm/N/nr09wxtLqE7V0gzzWppKMHUFUXE
	 +We6uLsoiZvFn1zWgOqHX/O3sQpMsGdF4/1M8O2iBq3dbYsgjI9Y7RChE8YOdvdFrjEvB
	 MnkRNOpBTGx1Rv7GSyU6FM4P6tI7qfMl6vs33WtIBe+QKUQF1pxXGxBtJluODSQ3URw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=bVtO0oYV;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A9E606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 05:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08A9E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=bVtO0oYV
Received: from hawking.lan (ntp.lan [10.0.1.1])
	by www.nmnhosting.com (Postfix) with ESMTPSA id D966340697;
	Sat, 26 Dec 2026 16:01:27 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1798261288;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=pw9rRNo2N1FMgHJ/10m0gcphSYT2f3IjpCod5IDoT7k=;
	b=bVtO0oYVCPuqlJ3zkgkLBJhwJdLEqj9Jy9/kUNM//W/XR5u4T+WZ3zEyYZLWBTXysZZl3w
	4ekLyGefTETJZn4S7Gtcr/PfsXx2cBzNBZSGu/YtZuWCLY93ephIqC3ZlQAfUoAbYrlVih
	slNeRWesjVSog9BfSzYOziJgm2CIUdrR5BbK7qoZ1s10+IqgAu+H9dFf9qERw472o+uS8o
	cM1aQq54E9OX/Ktpak7kxVe8cBbyreqP2iMsU7zUC1PMhBzrX6n3Qxmo/wrMi5u67bhUzj
	qIirlhzT7V++5SnzUT7ZgvaXYqbkBsZVp+XNXnAzzznthjic5V4G2S9twxtqBg==
Message-ID: <0331d271ae9adf417a7829533f9ab74b47e8f497.camel@d-silva.org>
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value
 on A733
From: Alastair D'Silva <alastair@d-silva.org>
To: wens@kernel.org, Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Jernej Skrabec <jernej@kernel.org>, 
 Samuel Holland <samuel@sholland.org>, Andre Przywara
 <andre.przywara@arm.com>, Norman Herms <dockseed@proton.me>,  Vinicius
 Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, linux-gpio@vger.kernel.org,
 linux-sunxi@lists.linux.dev, 	linux-arm-kernel@lists.infradead.org
Date: Sat, 26 Dec 2026 16:01:27 +1100
In-Reply-To: <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com>
References: <20261221131357.2904549-1-wens@kernel.org>
	 <20261224-0345Z-a733-pinctrl-auto-reply@gmail.com>
	 <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com>
Autocrypt: addr=alastair@d-silva.org; prefer-encrypt=mutual;
 keydata=mQINBGactvoBEADBFM2HqfQUUM4j40ZQPyYzmnM8S6zrycO0ipDDPMs7nZMzyzGzOdqfS
 VB/tuYvZOOKVWzJuWJ5aT/YyHx54r3L+D5hTkEG0sXPVJky3yTS9sbHEMSLBHb8TVVuhPVPuieV4g
 Nkqg5POMTidk8xAw50WpV++tUlewXVSciehnuCQPXhXMP7FcCh4uO8LdN7E8m7ir1LafKTFfoWPah
 KVT8NGG9r+ucrFcN5F+VnHxTDaI68yRPkNdtUWmp22wIX1KwDCtKFrndYO4p5Hv2hlDKomsuIIHHn
 muQGRwuh0xpf0nVJNF8ETZHMzxQLfo3e/HvxBFOTkwY9w7CuuQFZchbhS0I3PfmGT0+jiNcdfqjDC
 fPPB5uhy+DkR6wO72vuwFYUrpU2mdliDSdKEtWBHulnXMJjpBOXetfIwhI8G2dTVg59lN5i9DvJZc
 7y1Sp+qfZQ4P9qpYZyQEKR4GNDOdnm6F2LW2cZkcyAU/Ii765zdDMTQMIzZNSxT/FcDd0K1voTNRl
 QHbQw+kmIMhzSv2JefcC9oNbE0XYzcBDNP5T3O/4itOQ90GCKQEPAbIPeBjlQif7kkyvo/H6yv4s9
 duuK7zbJD9AID/+KGLkpU3p68VDB/C2ZSb9rQz3p1CJNSfsX/CPk7sPqA7RKZ4a2B0hSJ2pJCncNZ
 KXtMlkkm/FmewARAQABtCdBbGFzdGFpciBEJ1NpbHZhIDxhbGFzdGFpckBkLXNpbHZhLm9yZz6JAl
 EEEwEKADsWIQTQGemDFwqYyU/dBWv75AdnjVo60gUCZpy2+gIbAwULCQgHAgIiAgYVCgkICwIEFgI
 DAQIeBwIXgAAKCRD75AdnjVo60qHZEACJnLfpS71Hk8bX0CLCNJ5wgqdZD3pBHEdbv9Ux9kRlZp4a
 ZFwlg9ltwBjl2dZP3PLtD9xQdsdYKVippKd5a7ZZC2y81oDaHjeC9LnPYn8+ce3mGE/+gRyoNfToY
 N06DeUNJKSlZ9t11UIqZCgfp12u16/Yrigy8C4ihEeHXlLhNX6JkeJR5gsHXJnC7vSuMZY+Qz2R72
 ZidWg+cd2WDMGop5sbTvc+55q94A7vTMlWzaix5HdbEUA3sd2U0dMBju5QodRGGhDQMcCu64TydRD
 MtMzzOk9ThJ036ze3HASWGOppyQmaw58k+XNzbHlr9Sc1LsFUNF7zpWXac2rzlywbyRAdFIT/TC76
 hy9zOkwIo2nwA/tdIwLx1j0UZPpAMQmcDUvJqZh6sE+fv6HN0yMPr+sSYJmriMt8Z6leCEHQXOHVI
 SI5z5FvV3coMmHYRq6aXpfs/8SLiYgkV3B0HE/E18Y3j1OkeLYoqIH1VfzQZeCSL/S77NYvk60/MV
 1HFSyqLdUR3uWZI4uZzoEcMoB0GX33uCTp2Ntc00+wSntwekCUQLCMLUb7dZrbpVuobHoWWtkiD2I
 uE5kAiaVwwwzM0BUwiM6VzVoKbeECz93rdsNtwoDqM0NtzoISC46H/BKVQ9mRNXDO4ThEBpJ4H2Tn
 mPNRYYcR0u2mNy1EJII04w==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-25 at 01:29 +0800, Chen-Yu Tsai wrote:
> On Fri, Dec 25, 2026 at 12:34=E2=80=AFAM Enzo Adriano
> <enzo.adriano.code@gmail.com> wrote:
> >=20
> > Hi Chen-Yu,
> >=20
> > On Mon, Dec 21, 2026 at 09:13:56PM +0800, Chen-Yu Tsai wrote:
> > > - Writing 0b10 (0xaaaaaaaa) enables adaptive mode as intended, restor=
ing
> > > =C2=A0 1.8 V eMMC at 150 MHz 8-bit HS200 while keeping 3.3 V banks (S=
D card
> > > =C2=A0 on PF and RGMII Gigabit Ethernet on PH) working simultaneously=
.
> >=20
> > Could we check PC on the Cubie A7S before changing all the banks on
> > both PIO controllers? Norman reported that with PC left at 0b10 by
> > the boot chain, mmc_select_hs400es failed with -110 on his A7S [1].
> > Both 0b01 and 0b11 worked for him.
>=20
> AFAIK, HS400 is not supported in mainline, but HS200 is probably a good
> enough test case.
>=20
> > That's a different failure from the -EILSEQ at 50 MHz on the A7A.
> > Norman, could you check whether your A7S still reaches HS400ES with
> > this patch, and whether HS200 works if you limit it to that mode?
> >=20
> > > which states that the GPIO groups default to adaptive mode and that
> > > "In adaptive mode, each bit is set as 10 in GPIO_POW_MOD_SEL."
> >=20
> > Which revision are you using? In A733 User Manual V1.00, section
> > 18.14.4.6 gives 3.3 V as the default and says to use 0b01 for adaptive
> > mode except on C/E/K, where it says 0b10. Section 18.14.3.6 gives 2
> > for adaptive mode, but the tables in 18.14.6.1 and 18.14.7.20 list
> > 0b01 as auto and 0b10 as 3.3 V.
>=20
> Mine is v0.92.
>=20
> > Could you share GPIO_POW_MOD_SEL (0x02000040) and GPIO_POW_VAL
> > (0x02000048) on the A7A for the failing and working cases, and check
>=20
> On my Radxa Cubie A7A:
> - VER_REG (0x03000024, read with bit 15 set): 0x19038100 -> bits [2:0] =
=3D 0
> =C2=A0 (Rev A)
> - GPIO_POW_VAL (0x02000048): 0x01045440 (unchanged across all
> =C2=A0 GPIO_POW_MOD_SEL settings):
> =C2=A0=C2=A0=C2=A0 PC/PE/PK (1.8 V)=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =3D 00
> =C2=A0=C2=A0=C2=A0 PD/PF/PG/PH/PJ/VCCIO (3.3 V) =3D 01
> - SGPIO_POW_VAL (0x07025348): 0x00000005 (PL/PM 3.3 V =3D 01)
>=20
> > whether changing just PC (bits 5:4 of GPIO_POW_MOD_SEL) is enough?
>=20
> Testing all four 2-bit values in GPIO_POW_MOD_SEL on both a 1.8 V bank
> (PC, eMMC 150 MHz HS200) and a 3.3 V bank (PH, RGMII GbE):
>=20
> =C2=A0 value | PC (1.8 V eMMC) | PH (3.3 V RGMII) | Rev A meaning
> =C2=A0 ------+-----------------+------------------+---------------
> =C2=A0=C2=A0 0b00 | PASS=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 | FAIL=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 | forced 1.8 V
> =C2=A0=C2=A0 0b01 | FAIL (-110)=C2=A0=C2=A0=C2=A0=C2=A0 | PASS=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | forced 3.=
3 V
> =C2=A0=C2=A0 0b10 | PASS=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 | PASS=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 | auto (default)
> =C2=A0=C2=A0 0b11 | FAIL (-110)=C2=A0=C2=A0=C2=A0=C2=A0 | PASS=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | forced 3.=
3 V
>=20
> Meanwhile, Norman's Cubie A7S results (PC failing HS400ES at 0b10 and
> passing at 0b01/0b11; PF using 0b01=3Dauto, 0b10=3D3.3 V, 0b11=3D1.8 V) m=
atch
> the Rev B table in 18.14.6.1 -- including on PC.
>=20
> > PF and PH working at 3.3 V would be consistent with either fixed
> > 3.3 V or auto. One other bank to check is PG on the Cubie A7Z, where
> > sun60i-a733-cubie-a7z.dts specifies a 1.8 V supply.
>=20
> Well that only narrowly covers the current boards. The driver should
> work regardless of what the board wants. Maybe some board wants 1.8V
> for other pin groups.
>=20
> The crazy part is that it seems there are different revisions for the
> chip, as seen in the vendor BSP:
>=20
> A733 Rev B (SUNXI_SOC_VER_B, VER_REG 0x03000024 bits [2:0] =3D=3D 1) chan=
ged
> the withstand-voltage logic compared to Rev A (bits [2:0] =3D=3D 0):
> - BSP pinctrl-sun60iw2.c switches from SUNXI_PCTL_HW_TYPE_4 (Rev A) to
> =C2=A0 SUNXI_PCTL_HW_TYPE_10 (Rev B, setting auto_power_detect_mode_rever=
se).
> - U-Boot board_sun60iw2.c inverts GPIO_POW_VAL on Rev B for every bank
> =C2=A0 except C/E/K (0 =3D 3.3 V, 1 =3D 1.8 V), whereas Rev A uses 0 =3D =
1.8 V,
> =C2=A0 1 =3D 3.3 V on all banks.
>=20
> Norman, Paulo, Enzo, Alastair: could you check VER_REG (0x03000024 with
> bit 15 set), GPIO_POW_VAL (0x02000048) and SGPIO_POW_VAL (0x07025348) on
> your A7S / A7A / A7Z / Orange Pi 4 Pro boards? For example:
>=20
> =C2=A0 ORIG=3D$(devmem 0x03000024)
> =C2=A0 devmem 0x03000024 32 $(printf "0x%08x" $((ORIG | 0x8000)))
> =C2=A0 devmem 0x03000024
> =C2=A0 devmem 0x03000024 32 $ORIG
> =C2=A0 devmem 0x02000040
> =C2=A0 devmem 0x02000048
> =C2=A0 devmem 0x07025340
> =C2=A0 devmem 0x07025348
>=20

On my Xunlong Orange Pi 4 Pro (7.4.0-rc7-next-20261218+):
- VER_REG (0x03000024, read with bit 15 set): 0x19038101 -> bits [2:0] =3D =
1 (Rev B)
- GPIO_POW_MOD_SEL (0x02000040): 0x05555555
- GPIO_POW_VAL (0x02000048): 0x020FF8C0
- SGPIO_POW_MOD_SEL (0x07025340): 0x00055555
- SGPIO_POW_VAL (0x07025348): 0x0000000E

Cheers,

--=20
Alastair D'Silva
