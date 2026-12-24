Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110171;
	b=rnU1akG+m6rfNqVkwwc0IE0cAEx0o9QB5M3c7aWAp7k8ZSv3s6Bg/0E0Li1EaERXakjU
	 2MBni8akRLIKcr9d4DIOD8f6ePx+x8wMBrU1I4wt62PVBk+bp0/OnasjAoPbAqXneNtG1
	 qj5GeDlexVMjMlz5z78gx3aSi1CqXCt3C4fVqKlruEapBho0wD2AsflPB42RiZBc84/g9
	 UPbdmx190co/Rg2DN5VK7SFIJL87KsX65WhAPFYI34vxp7Z3cO6VOGCvWceA69Y4iOCJX
	 fTAYauQNZepqmqd18aysrjrkgrGUAYDBQFJIbAP1hNlzvPj4seagc41mbOZJ/NmyGKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110171;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZV9yRXuFJfarDPtS2fwYiyqYP47fb2dRaaKkBGndatY=;
	b=w6NEef9wQG5L42uPnPSvifcC9L8jbZYLY8Z13+E7azfnjfqXq9Asp3+6r1RInT6h/Gr9
	 pfyUF3ss2Nf2uqivios/g8v/kliPPUwTk8ViuLMcnX9KCl45JjevnLvRa7PKCm7aVQSx5
	 RsstA4jdInjlcftROs7j6Xv1zV6DLUQ6VRCzgLVB5tlcETRo48CqOTPX8ZipY/BRDpN+Q
	 WxHwtLiUQsBHHPrZ+mPSIMD7+yON9F8t/Zu0+rKksnip+0U3SPZW0IMVNg8+FnAXA3Mhd
	 /vQ7dFD14beoHR+yvYsmHLw7+g8tfqqj2UG0JV+pDWpaPVYbgvwZXiVSvOEDs/oD8ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AH6aALL8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BC1606A31F;
	Thu, 24 Dec 2026 11:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AH6aALL8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F0971F000DA;
	Thu, 24 Dec 2026 11:02:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110171;
	bh=ZV9yRXuFJfarDPtS2fwYiyqYP47fb2dRaaKkBGndatY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AH6aALL83c4BfLYtC+f3DxUZ7rPilF+HODYU7ZV2zT03PFEOFPYvBqPrIH32AI0jY
	 Sipi7K12Nx2whp1WN4DjbujIijiDpzyfVZXaSknx9xzznyjcfJlVcVnZ7LBJbwY4Wh
	 C7bD+eADXcomefp0Hf/rYuFbG3suExILKj3pjszhOTUMV9agXRllIgnTaQHXcDC6tq
	 Rg0wO1dLZAkkAFLH9QRBwYqkY+0lZNLBwQI9msDfaKmXlq53RCoPcHM0CulUeLhfxe
	 HuIIHujwJPp33exOhZMlKmpYqBJZylfLhAFLG/mhyN10TkyYMteS4Nzre3Z5CJ+3Vq
	 twPaw46zcP/KA==
Date: Thu, 24 Dec 2026 12:02:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Francesco Dolcini <francesco@dolcini.it>
Cc: linux-kernel@vger.kernel.org, Fabio Estevam <festevam@gmail.com>, 
	linux-bsp@toradex.com, imx@lists.linux.dev, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Frank Li <Frank.Li@nxp.com>, linux-gpio@vger.kernel.org, 
	Sascha Hauer <s.hauer@pengutronix.de>, Linus Walleij <linusw@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH v1 1/3] dt-bindings: pinctrl: imx8qxp: add ENET and
 GPIORHB COMP_CTL pad macros
Message-ID: <20261224-spectral-wakeful-guan-fcaa1f@quoll>
References: <20261223104142.130916-1-francesco@dolcini.it>
 <20261223104142.130916-2-francesco@dolcini.it>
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
In-Reply-To: <20261223104142.130916-2-francesco@dolcini.it>


On Wed, 23 Dec 2026 11:41:37 +0100, Francesco Dolcini wrote:
> From: Francesco Dolcini <francesco.dolcini@toradex.com>
> 
> Add _PAD macros for the ENETB0, ENETB1 and GPIORHB compensation control
> pads, as pads-imx8qm.h does for its ENET ones, so that a devicetree can
> configure them by name in fsl,pins.
> 
> Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
> ---
>  include/dt-bindings/pinctrl/pads-imx8qxp.h | 3 +++
>  1 file changed, 3 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




