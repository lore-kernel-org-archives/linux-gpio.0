Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286621;
	b=ApR1ohHBGeLs/Q7ICXN16lhJ0Ja5git58lfJEHImkRUkJGd50RL0lvXvusDVSkp66i/2
	 1Oj0BLdX0nD+MogrX4llKu9VibafBiv2XbFLVL4IoRtphm03gszlkitdevtQL6zX3dZ/w
	 9lZI3PlSO+4A5kbZ2yfWT967v7rbqNOmOzG6K7YjCidDtvWwiOMH5sdIt7SfFGHAviiuU
	 pjzdHTTbnOTGmlDRJGFoBiB9MJ0O8EZyTrYKoXxBRpAL0xaT8BLpKk4qudjUMvGsfDrL8
	 XvsMsFnmV4pYD2PoRLjqB53hm7fw4nJs764ia+3OGrpv79MWy5yp0O5x0OvVFGniM9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286621;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=jyihEOSZLGe5IYe44QVhEolsYLsqFldS7A3eX2FxQEI=;
	b=KKzmdCmm75/cDqHSs7P6j9BaDM+rgVpt26cdxaWI1az0TrTBfHSdEZBrD03n85WlTdQw
	 k3sJC0F7qejPofcQa1KvoTZgzqBb4wNBB1efAxyzx/Aa6KMRI5Kpy6BRvQ75XEk32RLiY
	 OYCuE5QimQVIswnFhKbC7qTp9qcBSMaCkgzZ9dAgJPCblAAP5twCvDJn9gUV+OxBu99t4
	 PYomxDf3LAVP/GapKJdA3zppU288zmCdz0PajPMG1McEF6tbS+mISwYppkqW3jZ8AcFyC
	 Z+BiM2/yjofduMkGfRYnd61FKqkHoGrfMB8wN/JLJV5tvFylRdlkMEPL6scnRJhzDDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b="mX4ROOi/";
	arc=none smtp.remote-ip=212.27.42.5
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE128606A32F;
	Thu,  3 Dec 2026 08:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE128606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=mX4ROOi/
Received: from L30177.local (unknown [78.242.1.252])
	(Authenticated sender: vjardin@free.fr)
	by smtp5-g21.free.fr (Postfix) with ESMTPSA id 8D53F6013A;
	Thu,  3 Dec 2026 09:29:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1796286612;
	bh=PIJloDIlsFkmlGVGpCOMHr8FE5n/02aqpdz6Oxzr1cs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=mX4ROOi/DCRTRzuZwqipAcjHsbeOhVuHHrB9bIjytCDNYaVxFzRnmsTXbcqiaLDsG
	 uWwFdB13AhMJ6nORBZ7vGQ15HMe8FTIfB6fuwXvFDD6U6Y6GyypWKseEMtZ888+bLb
	 lgO5i2r11ncbpfgr4KGdWqDglkHU6O0DcPHvI6LWGNzbiSOxMOHh3ApOuuhL8VebIs
	 jsT9t4n2zz+whmd7aQg7bqMIEIMv5vwhfrjB0oJgIX9Kz/3P0TOtIyifiPela0ZQQK
	 F+h3Xzd0StD5eQknqYgolBUaeltgdiLGsPY9/DxDZ+xA+Q8hU6g0oGuV1YwtFKy655
	 P/QkJzBzy/Zow==
Date: Thu, 3 Dec 2026 09:29:46 +0100
From: Vincent Jardin <vjardin@free.fr>
To: Linus Walleij <linusw@kernel.org>
Cc: Dong Aisheng <aisheng.dong@nxp.com>, Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>, Jacky Bai <ping.bai@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	NXP S32 Linux Team <s32@nxp.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Shawn Guo <shawnguo@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev, Vladimir Oltean <vladimir.oltean@nxp.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>
Subject: Re: [PATCH v8 0/6] lx2160a: change the pad muxes through the RCW
 override
Message-ID: <axEoev0-d17JT5VY@L30177.local>
References: <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-0-d01bc837593e@free.fr>
 <CAD++jLnRWZrLfyBGGOikx_eeYXirahuB7E7yuDhB6KoSAQoA5w@mail.gmail.com>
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
Content-Disposition: inline
In-Reply-To: <CAD++jLnRWZrLfyBGGOikx_eeYXirahuB7E7yuDhB6KoSAQoA5w@mail.gmail.com>

Hi Linus,

On Thu, Nov 26, 2026 at 01:53:00PM +0100, Linus Walleij wrote:
> Once the review is complete, can I merge all patches except the DTSI
> patch through the pin control tree, i.e. does it have the right ACKs?

1/6 now has Rob's Reviewed-by:
  https://lore.kernel.org/all/179615294580.2975946.1139966437623174144.robh@kernel.org/

so 1/6 to 4/6 have their review tags for the pin control tree, can you
merge them ?

5/6 and 6/6, the DTSI, for Frank.

Thank you,
  Vincent
