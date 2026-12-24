Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133410;
	b=nL4j0G40QNzQGtRl1B/bA86Yztd2vaY5G2JdPxG5umq66kQOjo/tpoNFH0I2D6wgR51U
	 AcsRGZOK5kblMeGPMtfy5xhlHUw0GYt7tz5P9iW6gS4q5xEnX7GslwnvoSt5rU+5lUEaG
	 bpE3ZweS6it14Jmf3YtI+RqD8XGteqIvPNLqv+AdRIrBQyHxdmugfSMC15NMMlIgNphQ3
	 BH8qH02/578kJqcHMyf2941K+fDgPbBTN9qPH7860VFIiyim0r3W9YiS9z7zfE05Gjnaf
	 3IL/mroUjSajHPvKEcHXaw8zjXt+St4OKcWa2kM7dbjwvSw4raRSkOpFgbU8DlIDKBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133410;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dTU0cLACwixf2luUw5zN5MBksi9848cq0iAv8yFb8bU=;
	b=BkXPvawsRnPTzcmLCmsK+KvkkWawKgF9BtrowQo0jNfXOxUKBAqY34HvJkemSr1ES5HC
	 Pin0B5nWLc6+tWpDN6hEbZ6hmaCggK5K7dDoYdx0YtEPm6n1XLgIMw535Im5OLuXIESPY
	 kNMr1tq50m9tIropIwZzXFCPHPBlrzUbdyt979SmwqgE97bsn/jXR7KcyfxJZXsrh68Wp
	 MQHTZtAzsnQJDDlgPBIViwkqXPIV8/snIjNaSqjwLWOSS+wkJGB9fe+X6IyCrTZRs8+jW
	 XgUmIxsSjtWeqk6V4ttpzQGYneYKN0vQom5GT7jcU1QL5BeWt+S9HydnK0SlgHh+FQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+lkk0g8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2040F606A320
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 17:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+lkk0g8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEEBB1F000D9
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 17:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798133409;
	bh=dTU0cLACwixf2luUw5zN5MBksi9848cq0iAv8yFb8bU=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=e+lkk0g8IrlarQgBRqh5QDB9gtdOVt3rQE2SdjYt8w4DYlTVA2RMWu88qsiwb11hd
	 WFXWIqBLsQSDsrWKt1VUCYzeteQYCyKpGiTjOGhBG4BAI4K14ZtjN5XaksQ3sZBNuz
	 U4psqmlH3nLoR87S48B1wp1julZSy8O5s/q1iEFd9PvQDrG9clPmgdTXPY51b1Kv3b
	 gus8Y/mKh76l/AlecRSyW+a724Zn078N6J1L6ZPpIokjuJOqRF6BhHZSZxkUV3NC1c
	 3of9VMz+bD4fYjrsUwME9Rw0XOOq6+qg1v1IZo/cIgLCvCg0e+UBCBT8gQnJjfo9Mb
	 WDTeFdd+v0i4w==
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-9a35686cde4so653187241.1
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 09:30:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHQYP7BjEAdcJY86D6xOzfKvfY2heKLX95yNTPqRAZAwST/UFtmHkJmxKZj4aDzQHqG3OM6B6CyHpN9@vger.kernel.org
X-Gm-Message-State: AB4q+uGAzwsOZwXHp1yF2T2H9Gn2wi+kwgEr0iyVXQ84aaRiEVGNnT8k
	5xy5TYBq62szRkeu2ma7eObYnrsea1SjYnoUzOV4y8tPvCXF9JSYzQldHGAis4vfD1Ty5OwQ4zQ
	j8YJW+O1fbjZrygIGeGM3lGMYoDVurpE=
X-Received: by 2002:a05:6102:dd3:b0:7d2:cc5a:f0bd with SMTP id
 ada2fe7eead31-7ddc000aed2mr3267788137.19.1798133408906; Thu, 24 Dec 2026
 09:30:08 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221131357.2904549-1-wens@kernel.org> <20261224-0345Z-a733-pinctrl-auto-reply@gmail.com>
In-Reply-To: <20261224-0345Z-a733-pinctrl-auto-reply@gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 25 Dec 2026 01:29:57 +0800
X-Gmail-Original-Message-ID: <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com>
X-Gm-Features: Aa3M54qMtWES9C7U5XIA_jSLwxHkBszXCXEn2tIfJ6Py31glbLcDJn2ZmAXNy6c
Message-ID: <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on A733
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Jernej Skrabec <jernej@kernel.org>, 
	Samuel Holland <samuel@sholland.org>, Andre Przywara <andre.przywara@arm.com>, 
	Norman Herms <dockseed@proton.me>, Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, 
	"Alastair D'Silva" <alastair@d-silva.org>, linux-gpio@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 25, 2026 at 12:34=E2=80=AFAM Enzo Adriano
<enzo.adriano.code@gmail.com> wrote:
>
> Hi Chen-Yu,
>
> On Mon, Dec 21, 2026 at 09:13:56PM +0800, Chen-Yu Tsai wrote:
> > - Writing 0b10 (0xaaaaaaaa) enables adaptive mode as intended, restorin=
g
> >   1.8 V eMMC at 150 MHz 8-bit HS200 while keeping 3.3 V banks (SD card
> >   on PF and RGMII Gigabit Ethernet on PH) working simultaneously.
>
> Could we check PC on the Cubie A7S before changing all the banks on
> both PIO controllers? Norman reported that with PC left at 0b10 by
> the boot chain, mmc_select_hs400es failed with -110 on his A7S [1].
> Both 0b01 and 0b11 worked for him.

AFAIK, HS400 is not supported in mainline, but HS200 is probably a good
enough test case.

> That's a different failure from the -EILSEQ at 50 MHz on the A7A.
> Norman, could you check whether your A7S still reaches HS400ES with
> this patch, and whether HS200 works if you limit it to that mode?
>
> > which states that the GPIO groups default to adaptive mode and that
> > "In adaptive mode, each bit is set as 10 in GPIO_POW_MOD_SEL."
>
> Which revision are you using? In A733 User Manual V1.00, section
> 18.14.4.6 gives 3.3 V as the default and says to use 0b01 for adaptive
> mode except on C/E/K, where it says 0b10. Section 18.14.3.6 gives 2
> for adaptive mode, but the tables in 18.14.6.1 and 18.14.7.20 list
> 0b01 as auto and 0b10 as 3.3 V.

Mine is v0.92.

> Could you share GPIO_POW_MOD_SEL (0x02000040) and GPIO_POW_VAL
> (0x02000048) on the A7A for the failing and working cases, and check

On my Radxa Cubie A7A:
- VER_REG (0x03000024, read with bit 15 set): 0x19038100 -> bits [2:0] =3D =
0
  (Rev A)
- GPIO_POW_VAL (0x02000048): 0x01045440 (unchanged across all
  GPIO_POW_MOD_SEL settings):
    PC/PE/PK (1.8 V)             =3D 00
    PD/PF/PG/PH/PJ/VCCIO (3.3 V) =3D 01
- SGPIO_POW_VAL (0x07025348): 0x00000005 (PL/PM 3.3 V =3D 01)

> whether changing just PC (bits 5:4 of GPIO_POW_MOD_SEL) is enough?

Testing all four 2-bit values in GPIO_POW_MOD_SEL on both a 1.8 V bank
(PC, eMMC 150 MHz HS200) and a 3.3 V bank (PH, RGMII GbE):

  value | PC (1.8 V eMMC) | PH (3.3 V RGMII) | Rev A meaning
  ------+-----------------+------------------+---------------
   0b00 | PASS            | FAIL             | forced 1.8 V
   0b01 | FAIL (-110)     | PASS             | forced 3.3 V
   0b10 | PASS            | PASS             | auto (default)
   0b11 | FAIL (-110)     | PASS             | forced 3.3 V

Meanwhile, Norman's Cubie A7S results (PC failing HS400ES at 0b10 and
passing at 0b01/0b11; PF using 0b01=3Dauto, 0b10=3D3.3 V, 0b11=3D1.8 V) mat=
ch
the Rev B table in 18.14.6.1 -- including on PC.

> PF and PH working at 3.3 V would be consistent with either fixed
> 3.3 V or auto. One other bank to check is PG on the Cubie A7Z, where
> sun60i-a733-cubie-a7z.dts specifies a 1.8 V supply.

Well that only narrowly covers the current boards. The driver should
work regardless of what the board wants. Maybe some board wants 1.8V
for other pin groups.

The crazy part is that it seems there are different revisions for the
chip, as seen in the vendor BSP:

A733 Rev B (SUNXI_SOC_VER_B, VER_REG 0x03000024 bits [2:0] =3D=3D 1) change=
d
the withstand-voltage logic compared to Rev A (bits [2:0] =3D=3D 0):
- BSP pinctrl-sun60iw2.c switches from SUNXI_PCTL_HW_TYPE_4 (Rev A) to
  SUNXI_PCTL_HW_TYPE_10 (Rev B, setting auto_power_detect_mode_reverse).
- U-Boot board_sun60iw2.c inverts GPIO_POW_VAL on Rev B for every bank
  except C/E/K (0 =3D 3.3 V, 1 =3D 1.8 V), whereas Rev A uses 0 =3D 1.8 V,
  1 =3D 3.3 V on all banks.

Norman, Paulo, Enzo, Alastair: could you check VER_REG (0x03000024 with
bit 15 set), GPIO_POW_VAL (0x02000048) and SGPIO_POW_VAL (0x07025348) on
your A7S / A7A / A7Z / Orange Pi 4 Pro boards? For example:

  ORIG=3D$(devmem 0x03000024)
  devmem 0x03000024 32 $(printf "0x%08x" $((ORIG | 0x8000)))
  devmem 0x03000024
  devmem 0x03000024 32 $ORIG
  devmem 0x02000040
  devmem 0x02000048
  devmem 0x07025340
  devmem 0x07025348

Once we confirm the Rev A vs Rev B split across boards, we can select
0xaaaaaaaa on Rev A and 0x55555555 on Rev B (or handle per-bank manual
mode per revision) based on the SoC version.

Getting the SoC version over to the pinctrl driver is a separate issue
though.


Thanks
ChenYu


Rant: Who thought it was a good idea to change hardware behavior
mid-production?

> I haven't tested this patch. I don't have eMMC on my A7S to check PC.
>
> [1] https://lore.kernel.org/r/wzwsbUKM-fEhYpTIhswvHly5oyuMCPDOExJEWjbSf-O=
S3Lrwx2H_l9CUfuMITJUK5CyEz4pNojUFRzjDDczUQmX_LmSWwF7DVSceD34XeHY=3D@proton.=
me
>
> Thanks,
> Enzo
