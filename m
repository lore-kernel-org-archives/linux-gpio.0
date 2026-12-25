Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798211156;
	b=MWdqMCRkmowt9NuYUuKqRTl1YJoZlUgHJX0R1PxAci2s5LozfTqu3PEz+D2/OXDnLZBV
	 GppZtM0RZRgNaEoA8O7CZGL+sIDhML2ZcHBHEjlnYqW3crv937op3EOmuYK3BtlbSKrRU
	 iB//Hv0Heiou2WhVLAsFitrfusnxoS7yjh0K/0rumhnY4p7WF/SvHD02pBeJnQ8WP9ORI
	 dd9NWx8aRlAAyvZvRKdTjJgUa68cKZOj5bHNaNWInj6zTaWKCvysxqmfR8hLgPrjGJiBZ
	 9QVCWcYnvAxXrnbtGzUdgGCnhDsS+7HlkgrfTyt/aENLnKAmIZXrVl8jjDEFwZ6nwhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798211156;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9+uJJ9aQEfAEK5agYhYEW1SgalxaGyT1jK8bx3uZdOk=;
	b=YCEegkgsGm25OmCPaStupC1YC+MUcraByVOKMlZRGSIKxPaNH/tB2xiaZ1M+lciK25ps
	 t4MzU3bCIAWb8Ujkamaqi4qXC/npmRxnjDctkg8yDX2ut7ukPUChWlsx25MnonHvH0yke
	 7uXBffQlUfRXrUGu0/r5ZeqhrmyOxlk+iLQloLec9fnYEmmxwXy7iuvLX8bWKDqIZUgRF
	 dpmugyfPPNI/rZCLY4TGHO8z0+FBfiacl3gEpSUn4AXMdwmCOBcNX9qLkuX5OsUF0MrnI
	 zCPI/HeTEzOODFgb8cpUx4SQNlMpijffibl0H8ELdi4Lk4SS5cHEipQi+ClQLD9jHYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E3E606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 15:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83E3E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xh59Q-000000002z7-1P6L;
	Fri, 25 Dec 2026 15:05:42 +0000
Date: Fri, 25 Dec 2026 15:05:21 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: wens@kernel.org
Cc: Enzo Adriano <enzo.adriano.code@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>, linux-gpio@vger.kernel.org,
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on
 A733
Message-ID: <179821109342.3559438.2839600250701466742@makrotopia.org>
References: <20261221131357.2904549-1-wens@kernel.org>
 <20261224-0345Z-a733-pinctrl-auto-reply@gmail.com>
 <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com>

Hi Chen-Yu,

On Fri, Dec 25, 2026 at 01:29:57AM +0800, Chen-Yu Tsai wrote:
> Norman, Paulo, Enzo, Alastair: could you check VER_REG (0x03000024 with
> bit 15 set), GPIO_POW_VAL (0x02000048) and SGPIO_POW_VAL (0x07025348) on
> your A7S / A7A / A7Z / Orange Pi 4 Pro boards? For example:

Orange Pi 4 Pro (schematic v1.3.2), your sequence, read on a running
Linux after the regulator core had disabled unused supplies:

  VER_REG (bit 15 set)  0x19038101 -> bits [2:0] = 1 (Rev B)
  GPIO_POW_MOD_SEL      0x056dfaa9 (as set by the kernel, see below)
  GPIO_POW_VAL          0x020ff880
  SGPIO_POW_MOD_SEL     0x0005555d
  SGPIO_POW_VAL         0x0000000e

GPIO_POW_VAL and SGPIO_POW_VAL per bank, with the supplies from the
schematic:

  PC, PE, PK      00  1.8 V (CLDO5, BLDO1)
  PD, PF, VCC-IO  10  3.3 V
  PG, PH, PJ      11  1.8 V (BLDO5, CLDO5, BLDO2)
  PI              11  1.8 or 3.3 V, fitting option not checked
  PL              10  3.3 V (ALDO1)
  PM              11  1.8 V (CLDO1)

So the low bit follows your Rev B description, 0 = 3.3 V and 1 = 1.8 V
outside C/E/K, and the high bit is set on every bank with a field
outside C/E/K.

PH is a 1.8 V bank on this board: RGMII to a YT8531C whose RGMII I/O
runs from the 1.8 V rail. Writing only PH's field at runtime, and with
a kernel that sets PH from its 1.8 V supply for 0b11:

  0b10  no frames in either direction, stmmac TX watchdog
  0b01  traffic passes
  0b11  traffic passes (35 MB copy, checksum match)

That fits the Rev B table: 01 auto, 10 3.3 V, 11 1.8 V. So 0xaaaaaaaa
breaks Ethernet here, while 0x55555555, or 11 taken from the bank
supply, works.

PC carries a 16 MiB SPI NOR at 50 MHz; there is no eMMC. Full-chip
reads passed with PC at 0b10 and at 0b11, and write, erase and
read-back passed at 0b10, so the NOR does not tell PC's modes apart
the way Norman's HS400ES does.

The values were read with the help of a coding agent; I reviewed them.

Daniel
