Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798138850;
	b=5R7o94BpxDFDxDCjogntgQjKapijZo9aVC+cEpYmWb6jAKXXumbKYg+veiPqUIkbFlgB
	 Yz0uTu2cJju8J/zarsLt/MFYmahRvXyJft35aqDOa6LXkj5k8nEUWVeoprbcMCLs2PhHB
	 sKdVAQz+PPETYdlu2mCWvdsGRYBG8Li3VLsRDE9bAm9uAF2H02v/hLEYYGNpnlnIJUL0d
	 /y857fgZWjUDDgLEF+rke8J/FMMU4cL/ebPrkWYzpfWBh8CdnaCak8dFkzAHZDrH3hUwV
	 M3C+9EDP2SjRE+i+6reFlYEg8Pp53XVEcjGDoSEuT6Nn+TEtiII0htER2+rwjoVSU4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UBfYc4CIsUgISg3xgekB9wUpy5SX/2f1rtTRRkbyX+0=;
	b=si2OVnpf650dmTqLchmZotpkRMT6Avf1aJLzSaaXVqEeVMIEuqUQRD2gh+OAV0KrxSyY
	 VjJtBs6S4S35vmRpPXPo5pLll2qOqEJzFGrD1b4tMM/G/nI/FF27lCHhMiJixA0Mx60Dr
	 0wOvmIcYjWN9wtfAm2GpiGMnC3YteZOalMKlijiBYt3QJ3p/9zZ7jgQz8tcOv5UKir+1o
	 KGAMHub8mX8qwckKIL4oIrn9kcNsV3cGFCcBxbbGy9gTX/rY69plHb2ULG6Faw3wWiPvu
	 z0+Bs4eS3nENZ3LMNF+SCc2Gr/1dbjfSF7aNuoNQubKQpuWrdu5zeqNTaQ2q232AO6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Htq/15xZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A94606A31F
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 19:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67A94606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Htq/15xZ
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6d3b66201ceso2560320a12.1
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 11:00:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798138849; cv=none;
        d=google.com; s=arc-20260327;
        b=dyrNOR76qJHtu63mXl4bXMC6PfRONhIjmx+WOtz97Pe3OHBru7XBbCgtUWmS9ecScX
         pwy5AuBqJrdkbshIJX1xhO0nKufYpbCLdpW7+C5BdYarsN42b35sE9G2/dOB+U64WBW3
         gwhG0OmBoRUGook9QfMQFs0UmEwqxtYGUkoFOEuLdHXSWS0XpfrfTbQaqZUHrB/cuI2b
         whu0UOTQj16mvmjq4WFqy5ZXscAJM5zz822mWpHfdGmCh8LFgyJUt1FwrfiwAO4zvCnl
         f+QV5+2q9lr04cXIj4XEcKcsN5sq8J+WoA4JaH8Afso4y2wGqYwBaNB4Ew2hsHZ0nVY1
         CGmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UBfYc4CIsUgISg3xgekB9wUpy5SX/2f1rtTRRkbyX+0=;
        fh=3nzQmEAePwvPm+RyDLDGnTswZYoShAdAy5fajzCLi2c=;
        b=Tx0xCjZ54KX6ZX55Wb5iMBemUX2cQPAxYV+Pb+ZLMRYgYIIkjmHk5K3MxV9obAHqrx
         rOpxpTjc7wyve63rQgKjG8bo0t7EBRluldzk4obkAJOTOB2pPXS6m+YGUS8XLpyqlRNp
         VG0/j6YRpRR4n7PZOlcPZ0G6bwkprwQdWqfiSvrrD9CFnHKxZHcKqcmXQhPUAkx9G5s4
         Xv3WiHHDih8bHGvVn4fYrcaLZ7lwvMzPIwgiGCjZF39t+an9W+2yt5QNondwfGTlA5dn
         qrDRqMdnPBJY9ILL3QZYL7GvF3Cn7EWcP4+nQcmIBW+AP48ZUWsL/lAtHrLKszpqgwNW
         JdQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798138849; x=1798743649; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UBfYc4CIsUgISg3xgekB9wUpy5SX/2f1rtTRRkbyX+0=;
        b=Htq/15xZXNE3FFbAd1eoVgRbvPrI9JrakX+9A7J0sMOBdsfxcg8fLF7ebUvzEVtaO/
         7JrenfOTfLLNTWwRRIa8SpNq18CkPv2OQh2XGDhaNnoGBijnwhG9MN8BGhQL+ropnFxI
         AlbH7iPqSpTlnEYTFqWjLKeQBlmT+tfy57xqv3Smrc19h4kKJJ7N3RLley424Ojc2Pjn
         QwcLVsxFndr6eZBEyz+O6yt1r7jIR7BgE1XNdcMfsfSTGDgibo/I0DS3bAH1W/eOIr/l
         6wqAVKxY9KGXEEJcuqevK9zb7lqQagNLmuUefuB1cDQGGmuVP2WvKYEgMveAFBxqJMDf
         sfmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798138849; x=1798743649;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UBfYc4CIsUgISg3xgekB9wUpy5SX/2f1rtTRRkbyX+0=;
        b=b2UkX4YrxcLohVjacr2aqksw82BAHEtcXEsdhroMA5YyaMXAfG+h7oE0f6zcASs0U0
         d3wVvzow9kD4+y0R+2Wh4gVmWxpRUbCErSJbYf7BwQTfbtTRjwG58/KAbsfCw8ts7zuE
         fv9d1V3uFDwXzqABiTUAA+cIeCfbEhWeZvrtVniKwXGrnJVtxiehW2+Vz52QiEN6c3PW
         R0jh8/oN7f/3iidiQIRWoJ21oSIv6ZvlCU6Y08ozwGfqsgBRqTZRyjwKb2DGMV58V2j+
         KE2RdBqJ2q6W9K1GrjzOmahAN8CO4kdvjP9T8qWVBsfWcsN9sD6OJ3Q+XswGcTOx57Wb
         aE/w==
X-Forwarded-Encrypted: i=1; AL+hErFcyH1KhdcUIIvYQQkzJ8sMoiyt8pwpDFTHb2+sZyytzfllPeediUx96b6GsTMRkk9KXOblqDAyMFQw@vger.kernel.org
X-Gm-Message-State: AB4q+uE8JVhRCt6deJa9bLvpLUdkrirx+eWnmJmkDhSDEy2E1AzCH61D
	Uf1cEQzF1jrlH3l9Ukd+iSlY/XLR74mOU6bsOI3jZEn2Kslv9UBz7s2lnM2YxlRfbSiXQS7I2nG
	5dU/7dXVJVvsCDgo0stAnWzqj6GCYVEc=
X-Gm-Gg: AZFdTZdXo+iOHQERHczFmg74tv2IFuxcyNeu5tV3FpwLiUr69Duf82ab8NBIY11rjhY
	rJk4y872Vja9ddxv8BSiGkGt5GRBjfD5If7dfrL/11RJDWF97qb+69RlLFHhCJYDQkJdWeE9YvJ
	VZR3+I/iDibpAr6Jm3haquhctJLUdRoQ2DRmWfaPzcR/EzZAg1aOMs9vORg/FYh5xUIHKGjXajr
	7hH/vuHlZJSWcHPnsaxivVS6+6Xy5eJBW2N8+W9gKPS+MAf9sWvFPS5n39Ts+3xI6JaR/uBQxWV
	aBlQxzTL3GbO6dgYmd6JFTsiSAxaT+Zhq3ECl9P9rA5kULvHpD4DZ993wZ5pWb8DeaOxd13L32S
	6lO7JPVvdgpJPkuWei2rmbB9M0UXNJ9drIhLhWQ1j0INKcQrkfy0h9FGXhMJqDJvhjZW6Co9Rn2
	r+sgMXCICcdy7O01YyZ18TLst8Xjrlz+0LBh5i508UC6G+qS/AQkwdn0dA1uWXFhG118jJwn0OP
	mrDzA==
X-Received: by 2002:a05:6402:c9f0:b0:6c6:7d64:4bfa with SMTP id
 4fb4d7f45d1cf-6d2ff5e6d67mr5739166a12.23.1798138848552; Thu, 24 Dec 2026
 11:00:48 -0800 (PST)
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
 <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com>
In-Reply-To: <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com>
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Date: Thu, 24 Dec 2026 16:00:36 -0300
X-Gm-Features: Aa3M54qXh-v63yvyWc5QHo8YSHZ3mPuzv8G0AYIMKuaip--323Agjqhgnb1uxU8
Message-ID: <CAAc-3v+iYy9kK-O1wZnQVQ=D99jQxw6jFa=N6xiZK7NQ3NxFPA@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on A733
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Enzo Adriano <enzo.adriano.code@gmail.com>, Linus Walleij <linusw@kernel.org>, 
	Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, Norman Herms <dockseed@proton.me>, 
	"Alastair D'Silva" <alastair@d-silva.org>, linux-gpio@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Chen-Yu,

> Getting the SoC version over to the pinctrl driver is a separate issue
> though.

In my original A733 pinctrl series [1] I used
arm_smccc_get_soc_id_version() and arm_smccc_get_soc_id_revision()
for this. My Cubie A7Z reported revision 1 (Rev B). I'm not sure
how widely SMCCC_SOC_ID is supported across A733 firmware versions.

Back in October I noticed the different POW_VAL polarities in the
BSP and the revision check in boot0 [2]. I only had Rev B hardware,
so I couldn't tell whether the SEL encoding itself differed. Your
Rev A results seem to explain the discrepancy.

I don't have access to the board at the moment, but here are some
readings from earlier tests on my Cubie A7Z.

  GPIO_POW_MOD_SEL
    Cold FEL, no SD card              0x0aaaa69a
    SPL/TF-A/U-Boot, no vendor boot0  0x0aaaa6aa
    After vendor boot0                0x01155550

  With Enzo's v3
    GPIO_POW_MOD_SEL                  0x05555555
    SGPIO_POW_MOD_SEL                 0x00055555

One thing to watch for when comparing POW_VAL across boards is
whether Linux has already disabled unused regulators. In November
I saw the following on the A7Z:

  GPIO_POW_VAL
    Before regulator cleanup          0x020bb880
    After regulator cleanup           0x020fb8c0

PD and PJ both changed from 0b10 to 0b11 when their shared supply
(SWOUT1) was disabled. PG, the bank Enzo asked about, read 0b11
with its supply both on and off. PC/PE/PK read 0b00 with their
1.8 V supplies enabled.

I also tried changing just the PF field in GPIO_POW_MOD_SEL from
U-Boot before booting the vendor 5.15 kernel. With 0b10 I got 22
SDR104 read timeouts and couldn't mount the rootfs. With 0b01 and
0b11 I reached the login prompt. That was one run per setting
with the same card.

I'll check the full set of registers you asked for in early January
when I have access to the board again.

[1] https://lore.kernel.org/r/20261012184130.548261-2-vinicius.eduardo.pedr=
osa@gmail.com
[2] https://lore.kernel.org/r/20261014183516.172060-1-vinicius.eduardo.pedr=
osa@gmail.com

Thanks,
Vinicius


On Fri, 25 Dec 2026 01:29:57 +0800, Chen-Yu Tsai <wens@kernel.org> wrote:
> On Fri, Dec 25, 2026 at 12:34=E2=80=AFAM Enzo Adriano
> <enzo.adriano.code@gmail.com> wrote:
> >
> > Hi Chen-Yu,
> >
> > On Mon, Dec 21, 2026 at 09:13:56PM +0800, Chen-Yu Tsai wrote:
> > > - Writing 0b10 (0xaaaaaaaa) enables adaptive mode as intended, restor=
ing
> > >   1.8 V eMMC at 150 MHz 8-bit HS200 while keeping 3.3 V banks (SD car=
d
> > >   on PF and RGMII Gigabit Ethernet on PH) working simultaneously.
> >
> > Could we check PC on the Cubie A7S before changing all the banks on
> > both PIO controllers? Norman reported that with PC left at 0b10 by
> > the boot chain, mmc_select_hs400es failed with -110 on his A7S [1].
> > Both 0b01 and 0b11 worked for him.
>
> AFAIK, HS400 is not supported in mainline, but HS200 is probably a good
> enough test case.
>
> > That's a different failure from the -EILSEQ at 50 MHz on the A7A.
> > Norman, could you check whether your A7S still reaches HS400ES with
> > this patch, and whether HS200 works if you limit it to that mode?
> >
> > > which states that the GPIO groups default to adaptive mode and that
> > > "In adaptive mode, each bit is set as 10 in GPIO_POW_MOD_SEL."
> >
> > Which revision are you using? In A733 User Manual V1.00, section
> > 18.14.4.6 gives 3.3 V as the default and says to use 0b01 for adaptive
> > mode except on C/E/K, where it says 0b10. Section 18.14.3.6 gives 2
> > for adaptive mode, but the tables in 18.14.6.1 and 18.14.7.20 list
> > 0b01 as auto and 0b10 as 3.3 V.
>
> Mine is v0.92.
>
> > Could you share GPIO_POW_MOD_SEL (0x02000040) and GPIO_POW_VAL
> > (0x02000048) on the A7A for the failing and working cases, and check
>
> On my Radxa Cubie A7A:
> - VER_REG (0x03000024, read with bit 15 set): 0x19038100 -> bits [2:0] =
=3D 0
>   (Rev A)
> - GPIO_POW_VAL (0x02000048): 0x01045440 (unchanged across all
>   GPIO_POW_MOD_SEL settings):
>     PC/PE/PK (1.8 V)             =3D 00
>     PD/PF/PG/PH/PJ/VCCIO (3.3 V) =3D 01
> - SGPIO_POW_VAL (0x07025348): 0x00000005 (PL/PM 3.3 V =3D 01)
>
> > whether changing just PC (bits 5:4 of GPIO_POW_MOD_SEL) is enough?
>
> Testing all four 2-bit values in GPIO_POW_MOD_SEL on both a 1.8 V bank
> (PC, eMMC 150 MHz HS200) and a 3.3 V bank (PH, RGMII GbE):
>
>   value | PC (1.8 V eMMC) | PH (3.3 V RGMII) | Rev A meaning
>   ------+-----------------+------------------+---------------
>    0b00 | PASS            | FAIL             | forced 1.8 V
>    0b01 | FAIL (-110)     | PASS             | forced 3.3 V
>    0b10 | PASS            | PASS             | auto (default)
>    0b11 | FAIL (-110)     | PASS             | forced 3.3 V
>
> Meanwhile, Norman's Cubie A7S results (PC failing HS400ES at 0b10 and
> passing at 0b01/0b11; PF using 0b01=3Dauto, 0b10=3D3.3 V, 0b11=3D1.8 V) m=
atch
> the Rev B table in 18.14.6.1 -- including on PC.
>
> > PF and PH working at 3.3 V would be consistent with either fixed
> > 3.3 V or auto. One other bank to check is PG on the Cubie A7Z, where
> > sun60i-a733-cubie-a7z.dts specifies a 1.8 V supply.
>
> Well that only narrowly covers the current boards. The driver should
> work regardless of what the board wants. Maybe some board wants 1.8V
> for other pin groups.
>
> The crazy part is that it seems there are different revisions for the
> chip, as seen in the vendor BSP:
>
> A733 Rev B (SUNXI_SOC_VER_B, VER_REG 0x03000024 bits [2:0] =3D=3D 1) chan=
ged
> the withstand-voltage logic compared to Rev A (bits [2:0] =3D=3D 0):
> - BSP pinctrl-sun60iw2.c switches from SUNXI_PCTL_HW_TYPE_4 (Rev A) to
>   SUNXI_PCTL_HW_TYPE_10 (Rev B, setting auto_power_detect_mode_reverse).
> - U-Boot board_sun60iw2.c inverts GPIO_POW_VAL on Rev B for every bank
>   except C/E/K (0 =3D 3.3 V, 1 =3D 1.8 V), whereas Rev A uses 0 =3D 1.8 V=
,
>   1 =3D 3.3 V on all banks.
>
> Norman, Paulo, Enzo, Alastair: could you check VER_REG (0x03000024 with
> bit 15 set), GPIO_POW_VAL (0x02000048) and SGPIO_POW_VAL (0x07025348) on
> your A7S / A7A / A7Z / Orange Pi 4 Pro boards? For example:
>
>   ORIG=3D$(devmem 0x03000024)
>   devmem 0x03000024 32 $(printf "0x%08x" $((ORIG | 0x8000)))
>   devmem 0x03000024
>   devmem 0x03000024 32 $ORIG
>   devmem 0x02000040
>   devmem 0x02000048
>   devmem 0x07025340
>   devmem 0x07025348
>
> Once we confirm the Rev A vs Rev B split across boards, we can select
> 0xaaaaaaaa on Rev A and 0x55555555 on Rev B (or handle per-bank manual
> mode per revision) based on the SoC version.
>
> Getting the SoC version over to the pinctrl driver is a separate issue
> though.
>
>
> Thanks
> ChenYu
>
>
> Rant: Who thought it was a good idea to change hardware behavior
> mid-production?
>
> > I haven't tested this patch. I don't have eMMC on my A7S to check PC.
> >
> > [1] https://lore.kernel.org/r/wzwsbUKM-fEhYpTIhswvHly5oyuMCPDOExJEWjbSf=
-OS3Lrwx2H_l9CUfuMITJUK5CyEz4pNojUFRzjDDczUQmX_LmSWwF7DVSceD34XeHY=3D@proto=
n.me
> >
> > Thanks,
> > Enzo
