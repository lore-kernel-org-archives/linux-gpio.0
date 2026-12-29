Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563480;
	b=KF4E7K5yewoTe5Fr145e9KAoVrZsNJpus08FD2LlzzCiKDjX+buqzQbIkl4FkvwSIZ2V
	 t4cDICq7Hn6AcPgczTZdg+rpjQGe6wWh4ke/TZWqEnQ7C4ZjdPoZoCBgFHZ6DYxRbmi6F
	 Ch8GVHSxGs1Dkls9iVY9Kcny6sIcsbqBgHWcj/ECow5GiykpiUug7nW3pp1Cdh3igG6nQ
	 nyLA/4vx4le1tFBSkzgs1BC2OCFlq4xd+9+W9W12v8D15qLAxtqnNsDyTrKplb7onCBc+
	 DZ6Mt4ZGApo8ro3V6CCAv8XcSSOOC7rZ+BhT1z4scvmxDhWoN9cYrqOdYbqHYhMtfhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563480;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Fr/cMTLhzMPLdJDf7Vz68AYeFlkCHMYQp2W7bLT3P1Y=;
	b=UsN/6WYGQFv0NzMvhLIhLEKU4w1MOzjrtmgoO2jWS8lTw6aPRGMQGeaH/xy1P0bRilMy
	 +rZXGYegA8SaVbPFMVJiCyAlqIpuNTpIFAMMMl0Vr3uR8kEdoe5kRaoLg7/EHUM8QbbLf
	 7o//J4mNpKDh8ku/OiRgC+2hxADIbjnpV+ysx4HFG6z+DwMWec/87Nj89oYo8HIuhe+YY
	 t31EpX2kPtvXHRd8bCy4vZar++GCIjs8g1eX18GWRSdDrRgWCfIZwstYVetyy1lp2hga0
	 /qqBZs/8EANjlCEarxfIEjW092CbuYfUUyAHPLhEVP+Xnfgp1jiX13jKp8IZhYWwreg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=e4fLuvlt;
	arc=none smtp.remote-ip=109.224.244.18
Received: from mail-24418.protonmail.ch (mail-24418.protonmail.ch [109.224.244.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF90C606A335
	for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 16:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF90C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=e4fLuvlt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798563477; x=1798822677;
	bh=Fr/cMTLhzMPLdJDf7Vz68AYeFlkCHMYQp2W7bLT3P1Y=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=e4fLuvlt3mEpa9F3wHapH3SMQsyT3/FpjzDv2fqo7B47CtzRLQ3tbHLXK6OVWGmKZ
	 UoyHJy5hxBSTfS3q9P5y2gktjs3W9chJOC7tEcK8dvxDnOthb5hAbLsuAobMvE1fNr
	 5FqEOPNTNrx91VwHfjEJg+1RBOUXVOfVqgB6xJPleStaP83+Vbn2WcFXFOWEOLOGbg
	 HHCcAKUh99uk6XsLV33GHaQRrVhy9R2sb0Y8v6/YEaw8Z+Okl5reoiCk09Jy9Rj92u
	 PIKHceVUnRNv6ZwQwwLxqFKK5nw3cAWQ7fZFxNL9vec3kO2UmsKDwcNKXkmXd7rn3o
	 PWkAGdfpV14fA==
Date: Tue, 29 Dec 2026 16:57:53 +0000
To: Enzo Adriano <enzo.adriano.code@gmail.com>
From: Norman Herms <dockseed@proton.me>
Cc: wens@kernel.org, Linus Walleij <linusw@kernel.org>, Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>, Andre Przywara <andre.przywara@arm.com>, Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, Alastair D'Silva <alastair@d-silva.org>, Daniel Golle <daniel@makrotopia.org>, =?utf-8?Q?Paulo_Jos=C3=A9_Rolim_Braga_Filho?= <paulojjj@gmail.com>, linux-gpio@vger.kernel.org, linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on A733
Message-ID: <GsSfLn7gaQJUMjo5981L49dJm0iAb1mU49hi6i2h6CESwcd28ey7YHgDvbMCxaXeSfN-Mn7w5oLZ7SanirGl3Jd12uzl6V2I8vzNZV9gfQk=@proton.me>
In-Reply-To: <20261226-1905Z-a733-pinctrl-rev-reply@gmail.com>
References: <20261221131357.2904549-1-wens@kernel.org> <20261224-0345Z-a733-pinctrl-auto-reply@gmail.com> <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com> <CAGb2v66SPP4rKPT6H4hLwH3kPUSO8VeX8jDAZ1wS0xRUOBWtkw@mail.gmail.com> <20261226-1905Z-a733-pinctrl-rev-reply@gmail.com>
Feedback-ID: 144388465:user:proton
X-Pm-Message-ID: a615c516a0868d68d265408e731fbcc4c81af328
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

Hi Chen-Yu,

On Fri, Dec 25, 2026 at 01:29:57AM +0800, Chen-Yu Tsai wrote:
> Norman, Paulo, Enzo, Alastair: could you check VER_REG (0x03000024 with
> bit 15 set), GPIO_POW_VAL (0x02000048) and SGPIO_POW_VAL (0x07025348) on
> your A7S / A7A / A7Z / Orange Pi 4 Pro boards? For example:

My Cubie A7S with eMMC is Rev B. This is your sequence, read today on our
6.18.71 kernel:

  VER_REG            0x03000024  0x19038101
  GPIO_POW_MOD_SEL   0x02000040  0x0119ADB0  (on our kernel)
  GPIO_POW_VAL       0x02000048  0x020BAC80
  SGPIO_POW_MOD_SEL  0x07025340  0x000AAAAA
  SGPIO_POW_VAL      0x07025348  0x0000000A

PF reads 0b11 here. The SD card was running SDR104 at 1.8 V. Another A7S
of mine, without eMMC, gave the same five values on our 6.18.70 kernel.

> AFAIK, HS400 is not supported in mainline, but HS200 is probably a good
> enough test case.

The eMMC is on PC, supplied with 1.8 V. On 22 December I tested all four
values on this board. I changed only the PC field, while the card was
runtime-suspended, so the resume initialised the card again with the new
value. "4/4" means that 128 MiB of random data read back correctly four
times at 200 MHz:

  PC     HS200   HS400ES
  0b00   0/4     0/4
  0b01   4/4     4/4
  0b10   0/4     0/4
  0b11   4/4     4/4

Every failure was -110 at the switch to the fast mode. This fits the
Rev B table for PC as well, with 0b00 and 0b10 =3D 3.3 V, 0b01 =3D auto and
0b11 =3D 1.8 V. GPIO_POW_VAL was 0x020BAC80 every time.

Enzo, this should answer your two questions: with 0b10 in PC neither
HS400ES nor HS200 works on this board.

This is one board with one eMMC, on our 6.18.70 tree at that time, with our
own mmc and pinctrl patches. I did not run your patch itself.

One correction to my mail of 27 November that Enzo linked: I have not
tested a boot where the boot chain leaves 0b10 in PC. I only changed the
field at runtime.

I can boot the new version on the A7S without eMMC, with the SD card on PF.

Measured by AI agents (Claude) on my boards.

Thanks,
Norman
