Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829371;
	b=j5JBeJYzqyOawTh8SxKXHpPQbt3EucuClnCPj1TupU6kNcuQtDcLH3rArXe1bRT6CKQv
	 eSXAV8BG6gF7ODKWTWKU/WZqd+vkfMHUPfIT/IDJSD48ZmOMhDk2WS8UkjOrPN0yPCqef
	 dOWAUSq3AUAOvYtsmvkHSzlzyX3lXfUwwvQECbvx80QXh5Pxsz1OPfXand22FDYNWiO6I
	 G1V/yh5+YV3e5pHCr36rnxEo1Qztxf0cT2DfoydEYFFvrPyPgeBOc5sWgZ+Ne4rZst+9f
	 QcSjJeYz22ObRAxASM4RXWYP5duCBdsuJxZlmXSOpHwazS8IH2FMGVP4LME+c+40Blw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829371;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=twjlWxTwcljUpuyiPTapTICwfQfQvjvGTzdSPPrhMBo=;
	b=KkEBMogxsOA3ROHoZXBQhTLBwu4Bd1dglZadBpNNDit/CLbHiJ8PfDqGr1gW5eLSJ9cM
	 SxmaoCQWvm54T05vuZhJKKY24xxMOSIFBLj/opvxM7OjVjVn8q4lLYdHgxiUOBwzDeOFP
	 G+ZxBB8rxFy9aNeU6Xs4bNXAbIne0U2d9C0glGvqo0p4n06GJn+J7tnmj8kwO64xSjlsr
	 dL1nxhrfRYdBiQifc99QA9VvQFQychan0Defc4uFxgB+b1QFlBK9VAn27RM8YOFYnDHK4
	 cBHIUTXseIlh3JEAoyfqaCS1YFONVspl0ExxIPARKYmulcbYTDLuHcomOZJomQcJUBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F38DOCkZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 673F2606A33A
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:16:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F38DOCkZ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5EFD61F00A10;
	Wed,  9 Dec 2026 15:16:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829371;
	bh=twjlWxTwcljUpuyiPTapTICwfQfQvjvGTzdSPPrhMBo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F38DOCkZrxRjgdeAWnVP7yoewnY2iXAQcbwbjfbVAQgOGLvsJdQ9a4Eu90sYSBOtl
	 QQGQhfJ71adM4yv8Vayi1wmL8E03BfHpCBHuqp/cbJ3rSZtAobI7BQfVYimbSnxra5
	 zA7skAbC0gmTQ/szAmp/dRvrAhUPu001lO4i3CsHWtEZp3Sq00q6rh4loc9UB9v83n
	 GO23lSldelCxIpvBPhdrAOOF9Bl1LYXMSvPLAfpd6hKHwVOlQ5/GiKZMZqUQo2CXHl
	 ZvuTkvc6i++gL2D3QYdF8Of8WysvDcf1qI4Rx6VO1pOTNKP1QvHB7AHJOk/i0/k76f
	 Rm63hhsvF4FmA==
Date: Wed, 9 Dec 2026 16:16:07 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Linus Walleij <linusw@kernel.org>, Lee Jones <lee@kernel.org>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Jacky Huang <ychuang3@nuvoton.com>, 
	Shan-Chun Hung <schung@nuvoton.com>
Subject: Re: [PATCH v2 0/4] gpio: Unify the GPIO controller node check
Message-ID: <3gmbzyws2milstwis7eqjzef6ynbjnielvhmn7a25t6r5do35s@2zk4b7agffig>
References: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
 <s6a7nuzcqxrlw7qgfogdk5bit45nhuw2naflrmzutw6gzpit63@k4bf4rdks7id>
 <axlsdGiciYDpL2JM@ashevche-desk.local>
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
In-Reply-To: <axlsdGiciYDpL2JM@ashevche-desk.local>

On Wed, Dec 09, 2026 at 04:57:56PM +0200, Andy Shevchenko wrote:
> On Wed, Dec 09, 2026 at 03:26:43PM +0100, Bartosz Golaszewski wrote:
> > On Tue, Dec 08, 2026 at 07:35:09PM +0100, Andy Shevchenko wrote:
> > > There are handful of drivers perform the same check in different variations
> > > over and over with a potential to make subtle mistakes. Unify the check by
> > > providing a new helper and convert a few users as an example.
> > > 
> > 
> > Does this series have any dependencies? Sashiko failed to apply it. It
> > looks good to me but I'd like the clanker to sign off anyway.
> 
> Yes, it was written in the changelog. And seems you applied that dependency
> already. Do you know if it's possible to restart Sashiko?
>

Arguably it wasn't written very clearly ("based on"?). I suggest using
b4 dependencies.

And no, I didn't know I can restart Sashiko. How do I do it?

Bart
