Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152949;
	b=DiWY96rPGLvZ43RddASZfTZE4ueovqdUXUZaPTkDK00ICwY5b9ONb6dD0QkrUlcITKoh
	 1O+nQEEkC8IexcWBP2uKg2Llb5aykOngYCTFA7raut/JHYqjY6wqyz9GTv+DQeofZvzV2
	 vM77nvcLUlqPuexKhinX3oIKR3Fi5VYKfrX7IZPnLK//41Wpm8/6FNX2fHbW2fFo+3M//
	 c68wYNK6TetHSU0O4+K5plySBDBAJAfYOYjc/ZZWMwz4DzVNz1d0hjDLfEwyurEtTY02b
	 yQy54gB4NRk7updP6PcCXFlLC70X4QyNyDeoNUjZ4az9wTp1+gt7weAV4lgKtEp98cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152949;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QWWsEm+L7k3hpsCtoMRWQ/XY8tcIZ79/uWVc21pHWYk=;
	b=HEvxj7drMhcn7IFeKO9oTF+MnBFx1Ijlhsi3gJt/pjeGmVMG4/D6gCXZZfR9bCxwBuSl
	 WGP2wqZESKmGsCyMshRkw6H71mkQEAdtpt/zrOXTRotcgIBemPm4aNCnkuxAwzWUjIYr4
	 saSpsClcPlVZN1yTb02B0Jl4qR/NuNVcUJyGLaiUSvbArFbMfzHfCw2TjvZl8/O1uqaPP
	 YN+iI7ND6sLjAIdA6PIULUdaYFXAoaFoZaCAxOZ2RmT259H3cYbelXFeMsV2Jg1zfJmPx
	 G/oZHhMX5iWZxZnIUOmLisDndctZDfK+dN3MiEB3FrWjFJRbEnmc8w6aCmthFD8IqdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A/GqhCnL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D1B606A31A;
	Tue,  1 Dec 2026 19:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/GqhCnL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8146F1F000C1;
	Tue,  1 Dec 2026 19:22:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152948;
	bh=QWWsEm+L7k3hpsCtoMRWQ/XY8tcIZ79/uWVc21pHWYk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=A/GqhCnLHvm4haA+bQi3r6IJKucE1DPfmN4oe3EP4VtuDOstdgkVvrML7MXcW9l9f
	 dQXtVjjUwIKC6PjLbaOjlZep+XItdnZmyTHVZgqDtB47AFR9qCqgGN3sQgIi+v6PTm
	 iZn5ppUe3CLGpFfCVFtOXkZHjZkqdakayjv1+W5Q79CPyjSAAXH7kHEMSMaIe6RYUT
	 IpboTEVeLfWuILohWv10NptGmfJBgKXvP4yHnWvYDTir7G9qM+CGUjVyy2tRb3Dt29
	 Px9IzyqGbo7WjTop3LZTsiEIfjt01taWyH44qDUGAc8dXLZ6MKW1zQ+6vykD3TKcnU
	 VnhTn63g60BUA==
Date: Tue, 1 Dec 2026 13:22:26 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Vincent Jardin <vjardin@free.fr>
Cc: Fabio Estevam <festevam@gmail.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Ioana Ciornei <ioana.ciornei@nxp.com>, Frank Li <Frank.Li@nxp.com>,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	imx@lists.linux.dev, Jacky Bai <ping.bai@nxp.com>,
	Dong Aisheng <aisheng.dong@nxp.com>,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	NXP S32 Linux Team <s32@nxp.com>, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v8 1/6] dt-bindings: pinctrl: add the NXP LX2160A RCW pad
 mux
Message-ID: <179615294580.2975946.1139966437623174144.robh@kernel.org>
References: <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-0-d01bc837593e@free.fr>
 <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-1-d01bc837593e@free.fr>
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
In-Reply-To: <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-1-d01bc837593e@free.fr>


On Wed, 18 Nov 2026 12:00:15 +0100, Vincent Jardin wrote:
> The LX2160A muxes its IIC, XSPI, SDHC, UART, IRQ, EVT, EC and USB pads
> from fields of the RCW: read-only in RCWSR12..14 and RCWSR27 of DCFG,
> changed at runtime through the override registers of its DCSR view.
> 
> Describe the pad mux as a child of DCFG at its RCWSR12 to RCWSR14 and
> RCWSR27 windows: the override registers are at the same offsets of the
> DCSR view of the parent. One group per RCW field, one function per
> encoding.
> 
> Each group lists the functions in the order of the lx2160 RM
> (Reference Manual) and of the driver tables, so a pair the driver
> would refuse, such as can on iic1, is refused by the schema.
> 
> Suggested-by: Vladimir Oltean <vladimir.oltean@nxp.com>
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Reviewed-by: Vladimir Oltean <vladimir.oltean@nxp.com>
> Signed-off-by: Vincent Jardin <vjardin@free.fr>
> ---
>  .../bindings/pinctrl/fsl,lx2160a-rcw-pinmux.yaml   | 417 +++++++++++++++++++++
>  1 file changed, 417 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

