Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893689;
	b=e+mpKURdxSZ7TRqs1J0gDIEbWa/moitb196JQrgWnJeZxB9c1X1QXchLikfac+yOj3Q3
	 6UvTtQWkKuxoWy9CqEMOQ8fZQFKGo2pz+owldvPrBzgzBj3ST0f8xaWmab9aNnIcelYst
	 /piKpxt06ZYQVbwFJgyZ00s0g3qyoThgdOcAF8ild6ZbI7LKKxIZ8aCk5PwfKJU1wqyHO
	 nQukEIleJUPGG7J4uJRtoWt9ZdZq0N9c4neZdWud7BGDsCOVy7e7TO15clw9HFDxH3gY6
	 QqDaB8e2XnpT3Bqm6uXScJnom7SZfzBh3uMMbAVuk4Tb5DM86BaEvWMw7zHYrNBO2pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893689;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UDzSQR7GyRXkFGDLY9/FcaXqPLELhu3UTWjTsfokcS4=;
	b=o+3bzszPAyLENfVOlUSots2P1BTBkaL5rHQH0sDn9PFhzuf0MIEWeMq+jTRNlsLNRjfI
	 ArtLrENPMYlDrR+PNJw4ikuoKDkLnlEZNpIPVFuf+Q5pvLMArDIU/zdb3cJVTknJUHzol
	 JZYASIXeEz4vLy8fxf7sNKeBISfDC4ds2qFsq3S4hSm0EhjF5wP8vPRP4nKN58UQthztm
	 iDdE6dHoueC/jJk9Neft5EnwrZodlXozrYajVfwp529b5Wn2SiF9ABoAblDzmxxVPepMj
	 OzB7kvFlr23pElhLTxU+CkjhBpdEjMmEyziONqKJUrNFlM6dtDQt5lijaFp6wV5yLLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouRXB374;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id CA0DE606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 09:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouRXB374
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 724F51F0092B;
	Thu, 10 Dec 2026 09:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893689;
	bh=UDzSQR7GyRXkFGDLY9/FcaXqPLELhu3UTWjTsfokcS4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ouRXB37420CYbmKgzF3qVazld8fLj4HekYOuODi/2vbXwQj86X44VPk1GNpQ2VcfK
	 ShTXpehighby20Yii2qnc7Wikm9uUVCpR3qlcIU+VN2onnd3TJYtOy7xiPUW8zJfOx
	 DWDgD0Bu1vfcujYvQTVavEe58hV1cF9+PyQsO4GoHBol1hLuJ+i9S+TZshqLDLpYVs
	 rufr8Rgtv7GYLyry+HAyEabUM9ohFZdOissDgPxPEzilNxXjLEfKjKtPnsbdpTsYIo
	 zv2SWowZJ9LFetwDqoecjiuzTChIzXwSdMJ2xagn5otQgFsgmjvN9DiGSjZ0qFboXA
	 RNYwslSTEWY4g==
Date: Thu, 10 Dec 2026 10:08:05 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Linus Walleij <linusw@kernel.org>, Lee Jones <lee@kernel.org>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Jacky Huang <ychuang3@nuvoton.com>, 
	Shan-Chun Hung <schung@nuvoton.com>
Subject: Re: [PATCH v2 0/4] gpio: Unify the GPIO controller node check
Message-ID: <cjejuqsabb2pdv7qaxm636oeb4hc2svogm5dloygcykap6lsvv@e5l5smypg2it>
References: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
 <s6a7nuzcqxrlw7qgfogdk5bit45nhuw2naflrmzutw6gzpit63@k4bf4rdks7id>
 <axlsdGiciYDpL2JM@ashevche-desk.local>
 <3gmbzyws2milstwis7eqjzef6ynbjnielvhmn7a25t6r5do35s@2zk4b7agffig>
 <axppidbfBJ6fZN4S@ashevche-desk.local>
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
In-Reply-To: <axppidbfBJ6fZN4S@ashevche-desk.local>

On Thu, Dec 10, 2026 at 10:57:45AM +0200, Andy Shevchenko wrote:
> On Wed, Dec 09, 2026 at 04:16:07PM +0100, Bartosz Golaszewski wrote:
> > On Wed, Dec 09, 2026 at 04:57:56PM +0200, Andy Shevchenko wrote:
> > > On Wed, Dec 09, 2026 at 03:26:43PM +0100, Bartosz Golaszewski wrote:
> > > > On Tue, Dec 08, 2026 at 07:35:09PM +0100, Andy Shevchenko wrote:
> > > > > There are handful of drivers perform the same check in different variations
> > > > > over and over with a potential to make subtle mistakes. Unify the check by
> > > > > providing a new helper and convert a few users as an example.
> > > > 
> > > > Does this series have any dependencies? Sashiko failed to apply it. It
> > > > looks good to me but I'd like the clanker to sign off anyway.
> > > 
> > > Yes, it was written in the changelog. And seems you applied that dependency
> > > already. Do you know if it's possible to restart Sashiko?
> > >
> > 
> > Arguably it wasn't written very clearly ("based on"?). I suggest using
> > b4 dependencies.
> > 
> > And no, I didn't know I can restart Sashiko. How do I do it?
> 
> It seems no button for that, need to send a new version.
>

Ah, I misread it as you knowing this can be done, not a question.

No, I don't think it can be done, even when I'm logged in, there's no
option for it. Please resend once your dependencies are in next.

Bart
