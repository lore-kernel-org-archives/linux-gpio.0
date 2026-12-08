Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761307;
	b=32zSwUplOTLsMKPLoadE+U3Gs0+CSGPE/uYHn+PYVTt3m/XyhXc32HytgdmBXBYCUO0a
	 avOa0gZWv48DvPfhtoWlxMekXAQtxvTyRGzjNx6ZRRFBgSYiOMOEYa/wMPW1+67Fo0rdh
	 fELVBnULd/m2c/2FDiZz9KpyXa3ooKYRuRrDvDQj5yr9nH29UbNDl8MBPh9I+6gW5U9Uy
	 GsZJEZ8pxVWx2gkz9vA9+wqfNrghRkGwkmYWJrtDlnzKsuRo06DZrvlon0aYR/MV+qR6S
	 z5ElbkVQhfweezClLIm6zJ1Tu5JfBo/qxxBEsLMowuDSfKmvRJNfhDBg9HD8n+Lfz9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761307;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=M/fwGmtBPfH+V43yspPt4sxlMXb1cjme1TN9LhrqUyU=;
	b=Qqw/81EIs0wxbSD3ELXy4FbkgLRpY7nYk4HDSd2lq8Gvdyx3VdiO6Nh9fRAKOF3skObg
	 4oYXLJHLkZIN0SCOihmvr7Sop7Q6uw+VfDKogaUBGvTccyCgxB5dpQnhHWj+XKq6dCHYx
	 VUtDBPCDMFOzKBljcnJOIUVE40+X2RVPA4RpZ4DvmBIICfg+VaIiHVrqNqSkx+Hffosl0
	 aDm0N1GA+Ywlo9BFkzoec1xoiL/hvg3lFlZw6/UwKWyJtdATCY1iG3VlKaECLObi/AFVh
	 vB7um2q0lhEr4vFfMn/QG276OJEwx5N3oqSYrYWA2DeH+pk2Uo5wYsUBb8iRaPnGgcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XwEpAnXQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F373C606A31D;
	Tue,  8 Dec 2026 20:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XwEpAnXQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EA8E1F0092B;
	Tue,  8 Dec 2026 20:21:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761306;
	bh=M/fwGmtBPfH+V43yspPt4sxlMXb1cjme1TN9LhrqUyU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XwEpAnXQdqcOlvUoph1E0rFUoM5Qq3wfeSc02mSEnw0ihtQ0Ai0GvpNWGldNDd9nF
	 m6ILJRkdeEzl8Gkd5Ex5aTpIj/SXtGP6xj3utY2j6uLn44AIO6hQ5p9zSqJStxHeVw
	 nYMMI5vqlIIMUuEQ5OWXjB1MwJH0TLJywZ9rzHrcJ7Z0Nstfub1ZuR3Jl7R0g1MIQ2
	 k7J2pvD30HNkhEfH2ASD/a7HQYmWCYv0cDDmapFExzmGTCflZcG2amgX9sfgiC5OKw
	 H6k7+8goTsRuNHyWMKdIP2HSV9Mfewjh8rWWpNjFabK529pqgEze+CnoKJogOYH2XQ
	 7wn96Vj88P22g==
Date: Tue, 8 Dec 2026 14:21:44 -0600
From: Rob Herring <robh@kernel.org>
To: Geert Uytterhoeven <geert@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [PATCH] dt-bindings: gpio: renesas,rcar-gpio: Mark gpio-ranges
 not required
Message-ID: <20261208202144.GA2409176-robh@kernel.org>
References: <82760d1d522636f24cf48c451cc29acabf7a59b9.1796730892.git.geert+renesas@glider.be>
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
In-Reply-To: <82760d1d522636f24cf48c451cc29acabf7a59b9.1796730892.git.geert+renesas@glider.be>

On Tue, Dec 08, 2026 at 12:56:58PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> R-Car GPIO controllers are usable before pin control support is added,
> iff the pins used are still configured for GPIO operation, which is the
> power-on default for many pins.  However, without a pin control node to
> refer to, the "gpio-ranges" property cannot be added, causing "make
> dtbs_check" warnings like:
> 
>     arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: gpio@c1080110 (renesas,gpio-r8a78000): 'gpio-ranges' is a required property
> 
> Fix this by making "gpio-ranges" optional.
> 
> See also commit 8d447982585eacdd ("gpio: rcar: Convert to
> gpiochip_generic_{request,free}()").
> 
> Reported-by: Rob Herring <robh@kernel.org>
> Closes: https://lore.kernel.org/20261207180339.GA1439594-robh@kernel.org
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
> ---
>  Documentation/devicetree/bindings/gpio/renesas,rcar-gpio.yaml | 1 -
>  1 file changed, 1 deletion(-)

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
