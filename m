Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826173;
	b=CheULXaZPCZ1xLAp3lMdiwb9/yonEL/PULZgslUpBWD6dZs6k/bv0o/jr6V0+DTA1CO9
	 yHX+NWG1daBuPPfC7hVp4eQ+ZnI0OJYZVnDv7NTCgWUKnxDbf/Z0hkoL4r1zRHWUxSi9N
	 Q/YnGWr+6orGmta6BfTyrvBtAftqaRsU3zPnC7O1tUeGbaD9iQLa2v49uADsfA5ptd/Xy
	 +caW/pEXDRCBlszzz+j/QdoWUni0bTydMRGou00zqLYR8cDBrMvDn7TKYHFcRfF6xPXAN
	 SQzJZKQZuqdLUJPl5uuo460Esn8Yp6zARd2oFVZ5sAhwvlerWM3gxptZ7WgH1fUijRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826173;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZZACydqy41QHf9tNxiLI48YI5OFPAq7czsJVt/FeBxk=;
	b=rpWWKa6Ivv5IiLrTnXB2dA6AaOzETGGJlc79YEjRR/LRj8cBURLx83As0XBhWhbISgFo
	 phHiBfacXx4z4W6UMT/4sVn1hsf9lxx52t31zJkCPNCY+XEnW/frgAL8a/eCs2D+MCH7D
	 C/JitZFXBIJIyeB/jVfwKh6Vg0xn2+W+tbsc9yZE87jQUDzcL9Ixwgn6zL1mZGnp9W37y
	 o2LXTCFQjmdX7wEMY5bbJq7TfkY3dLD7s/tPMFYekxVctrSW38HjlE/gbIczkB/2u3h/a
	 RLU9SnwhxOQpyD1Uk1KvFL2mP9IyzgF4wUCfvNbHs/VXSpEUi+H0+3HKo5dufcGMTBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPhQNKKc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 84D48606A32F;
	Wed,  9 Dec 2026 14:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPhQNKKc
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id AB58A1F00A04;
	Wed,  9 Dec 2026 14:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826173;
	bh=ZZACydqy41QHf9tNxiLI48YI5OFPAq7czsJVt/FeBxk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HPhQNKKcTxVi5pexfzFa3LxM+V2ax36NawciIApT0Jc8EXLEE1NqIzQtYl+CefztS
	 mHDk5dAYDNwMmj0fK4BLtJyAbgxT6ryo48axWoh6j1OneuvNtYOq7WiaCd0MMLX+5s
	 jFd056TaF0ueRzj+Kf5lPgXwMBkMDpe7pgzMsVF3+Rb/NgT9LgeNmjL+euDKOc1V/s
	 DH/sG+tbcluV3FROKEtLGAEskIDFxfzb4OMfdpw6umPnu/nAXcC31hMFM2Ftdk1vnJ
	 YzO5R+bG+F0SI9WxO1uJGwWf8tV83f6swyXsXjJ2T9iYK1a9bzMGEFWpgqMvSdFl8j
	 6uSnZ5QRNdorQ==
Date: Wed, 9 Dec 2026 15:22:49 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Hiroki Nakajima <3na7nanana@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] gpio: cadence: Restore irqsave locking for the generic
 chip lock
Message-ID: <kfkozrmyewasjby6kyqz4uoxob2tzw3erb3eknimb5gajudou3@yuumdowojcbi>
References: <20261206032608.4004905-1-3na7nanana@gmail.com>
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
In-Reply-To: <20261206032608.4004905-1-3na7nanana@gmail.com>

On Sun, Dec 06, 2026 at 12:26:08PM +0900, Hiroki Nakajima wrote:
> Commit 76045e90400b ("gpio: cadence: use lock guards") replaced
> raw_spin_lock_irqsave() with guard(raw_spinlock), and commit
> 47ecff3839ca ("gpio: cadence: use new generic GPIO chip API") carried
> this over as guard(gpio_generic_lock). The plain guard leaves local
> interrupts unchanged while cdns_gpio_request() and cdns_gpio_free()
> hold the generic GPIO chip lock.
> 
> cdns_gpio_irq_set_type() takes the same lock, and the IRQ core calls it
> with the interrupt descriptor lock held. The GPIO interrupt flow handler
> (handle_level_irq()) takes the descriptor lock in hard interrupt
> context. If a GPIO interrupt arrives on a CPU that holds the chip lock
> in cdns_gpio_request() or cdns_gpio_free(), while another CPU holds the
> descriptor lock of that interrupt in irq_set_irq_type() and waits for
> the chip lock, the two CPUs deadlock:
> 
>   CPU0                              CPU1
>   ----                              ----
>   lock(&chip->lock)                 lock(&desc->lock)
>   <GPIO interrupt>                  lock(&chip->lock)
>     lock(&desc->lock)
> 
> Use guard(gpio_generic_lock_irqsave) to restore the original locking.
> cdns_gpio_irq_set_type() already runs with interrupts disabled, but it
> is converted as well for consistency.
> 
> Found by static analysis; compile-tested only (not tested on hardware).

This can go below the commit message, we don't need that info in git
history.

> 
> Fixes: 76045e90400b ("gpio: cadence: use lock guards")
> Cc: stable@vger.kernel.org
> Assisted-by: Gemini, Claude and OpenAI Codex

No need for this tag anymore.

Bart
