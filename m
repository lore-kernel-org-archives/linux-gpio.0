Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201269;
	b=Gn2leBPljCSNJQDBt9JjogywamBlt6KcOt4NJNZueHoxUcephqtFhpxWGmFhytq5yYfN
	 8rBtdZMV0OpHyBIAuCJCv0G986ZssjOCs5aY7KVLI9d8KAjksQxolZaAgfRPkg/3ZoMKw
	 kq5iJ093cHFIS49ZTdRs9VTn9p4CTtTC7u3MhQR4pofP8cC1c2svC2k81szmT+ZF0SnvS
	 Hrds+sqP8PS0Wla9NANXn3NSZ/kHDtJCqv1Wpiwa86knel7IAdCoEs+1Ll6l9L3Valjmj
	 JZCVVF6Fc3hJ6RE4Vzs23V7Mp+DOhOzzG2BVrMUpOjmHq0BXEGQuw6kEEu6l6z1T5Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201269;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3WcVOKCqhR3rFk6XaMCbey6RC/tP7BE7TExDZgh62uE=;
	b=lKRyFHDiByyYEJf+JnjKwK268L+EW17rOQWqieNztwf2tBcx1tFMvx3J/kNN+6OgrhoQ
	 gvO9i2Dm45ceD4Pdeul09ipS/KTVaYq/oRf2l7jExflzbRwSLqwSYUR2oJK3Kn58Q9oYQ
	 lcEgA79/JGobfSMe5OcrN60y2XA0mb/8Hu/S2Jp7mdaskbykw0fxNEq/AXT9lD0vzVjQI
	 oQyGa08lpJzu8atsbOqr4H9xb4cbYR5lb3uUrOqeNG+keYQvnC/c9d9xpHgRxAkRYZysG
	 hr3tkZ2hc67Jia/GK4UzK9uH+iqakOBZV23PRMC0IGh8REsPrvCTlSf6goyqNzaSVlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RnhvS3+X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C068F606A33B;
	Wed,  2 Dec 2026 08:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RnhvS3+X
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6AD881F00A02;
	Wed,  2 Dec 2026 08:47:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201269;
	bh=3WcVOKCqhR3rFk6XaMCbey6RC/tP7BE7TExDZgh62uE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RnhvS3+X1O8OuL/J7+650Pn0+aHdTR9HCyEjK9bIBAhcs7vA9QGbg7uDuqJfSnG+e
	 6jpreSi8S8vBfToUcldDMiFB4BH4Mvq5S8DXeck4s85jKIaDXA3rw4N+nwI9Z6dmVG
	 wffLN7v+AqH5qRkFHr0GdZQ4t2FlEsR9aaQOrp3hfRTIEHlKXIGk8xgp47SMUWjGQL
	 l2OAtqrbucMLWyOAjU6r0r+0zlh6zI/nv4QzI9OKcCCRa/zZDsUJxrZFuKAL4sAmrT
	 CmWpR1dr17De4OWdGCyPOm4TGZ3bTEIp4Zg35wBJU7zdhEczHbdg+q/jI8Tv3dkFJe
	 wWYrzCq7Gf4KA==
Date: Wed, 2 Dec 2026 09:47:45 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Lin Tzu Yang <rongh7426@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] gpio: virtuser: refuse the atomic attributes for lines
 that can sleep
Message-ID: <romn6ojdo22ayq6as5z222zspitxci3ae63b5jpxn5zu3uabqt@tm4qehpnutrb>
References: <20261201144950.901806-1-rongh7426@gmail.com>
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
In-Reply-To: <20261201144950.901806-1-rongh7426@gmail.com>

On Tue, Dec 01, 2026 at 10:49:50PM +0800, Lin Tzu Yang wrote:
> The *_atomic debugfs attributes run the non-sleeping GPIO calls from a
> hard irq_work, but they are created for every line, also for lines on
> chips that can sleep. Using them on such a line, for example one of
> gpio-sim, makes gpiolib warn and the chip driver sleep in hard
> interrupt context. Reading value_atomic of a gpio-sim line gives:
> 
>   WARNING: drivers/gpio/gpiolib.c:3689 at gpiod_get_value+0xb4/0x128
>   BUG: sleeping function called from invalid context at kernel/locking/mutex.c:623
>   [ BUG: Invalid wait context ]
>   cat/108 is trying to lock:
>    (mutex_){+.+.}-{4:4}, at: gpio_sim_get+0x30/0xb4
>    ...
>    gpio_sim_get+0x30/0xb4
>    gpiochip_get+0x78/0x150
>    gpiod_get_raw_value_commit+0x10c/0x2ac
>    gpiod_get_value+0x74/0x128
>    gpio_virtuser_get_value_atomic+0x34/0x9c
>    irq_work_single+0xb0/0x1e0
> 
> and value_atomic writes and values_atomic reads and writes hit the
> matching warnings in gpiod_set_value() and the array helpers.
> 
> Return -EOPNOTSUPP from the atomic variants when a line can sleep,
> before queueing the irq_work. Lines on chips that don't sleep behave
> as before.
> 
> Fixes: 91581c4b3f29 ("gpio: virtuser: new virtual testing driver for the GPIO API")
> Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
> ---

Thanks for the catch. Makes perfect sense so I queued it right away for
fixes.

Bart
