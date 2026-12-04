Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369784;
	b=aNCL+T+5XZ6Km+bFg4bPPWTehZSYpySWE0hiLIPvOuaCjZ5dbDRxYVBvEFluHNSG3Idt
	 ljqXnAVeiMWQeAZx+6iCM8NChC+r+0MrZJsjmSPOkFQz5feh3y3z3dp5SVpi4+6ufRJP7
	 atoFKNAgOwTCAf/M60KMzYAr3y0/wQ6vbw2NI8wzV4Juxy+Sh9QhZzzBgJfoWGLwgFu0U
	 VB/l6WCY7RTmlG0lLmy/hAe5Jd5QjSwhJUke/Ctd0+fuNJhRip5u+rhtz5hcpVAJT9poV
	 U4A2g9obiXMhJa2hGqxuLnli1u7FR6RfZAtQUOTnl0xh7B1tKOjzwhX1aBeBP4lmR+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369784;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=27dluXQVCFPvc8UqyCOI82aJ5NNDQ8/Z+7xdTrjf9eI=;
	b=nEj0U/hj1Cf6EkMe7Vx3CcrlFw2q0aNOzE9PdGJETfgnfPQ7wU8guOcUoLX0Z3V0vLza
	 YiEB6MYXwOu0gSFJcq/1Tu/gevPS7Jb4MdjwmB+MtPT4wQ/les/KlL0wf5/BgZvp+2FOi
	 flanE6mR50OUjsNUpa/2oVJpJX9NaJciq5up7v17luNTJA8eVKV46d8TdiR49t3hG0iqw
	 eJ+zjTLgprq6eM82D7eswj4o3hr8aeLhjWbf+IJhjge9nXU4MSjn5ovE1koaxbsnaTwI5
	 NYFoXUGNBltxh9M8WwrAPoNeak6dXDh67B381WBr6g9F7Rx+Cg9UtDQPoWUPCXyS6NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1yE0B789;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="1mjW7xE/";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE48606A322
	for <linux-gpio@vger.kernel.org>; Fri,  4 Dec 2026 07:36:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EE48606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1yE0B789;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=1mjW7xE/
Date: Fri, 4 Dec 2026 08:36:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369780;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=27dluXQVCFPvc8UqyCOI82aJ5NNDQ8/Z+7xdTrjf9eI=;
	b=1yE0B789prI/XowcS2vWOj1kiV8VNl3sl0k+kX6kPxBJN08SslIGt8j2ZF8g7wStkXrEfk
	c5OWnuGOCj5fyAmaKgcWoIgPvkOtg7Shffp0FCztBuOC1xIy4JNg9pSEcu5gUjvZMLE7PA
	DS4yiT8dUBsvfTbQ6wdeHCPfvJ2g26fxbhM+5CA7Bbo/QgSfBdpbKuxnNFJ2/nfFcpWCZm
	Ak2jm64kviSwrsT9c7o1GbA4mLAcwq8xTJ6PUHwaDtY5bOMB3iGbizMx+9iLWaBkz8J2xA
	7Eu1DIE3BO0ga/NJCOxAYlDAPy0MyN007l5Sac6uLMFCumjQzc3a4DsnkWRqNQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369780;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=27dluXQVCFPvc8UqyCOI82aJ5NNDQ8/Z+7xdTrjf9eI=;
	b=1mjW7xE/4xPjd91m+a5m43jiHRBQRxkTKHbK/zKPw+G6eRsaIiQhj+r/HtB6XaJxDppsER
	wE6e6Ec67lUgQeAw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Rosen Penev <rosenp@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH 1/2] gpio: mvebu: restore suspend-time irq masks under
 gc->lock
Message-ID: <20261204073619.WtUqMqas@linutronix.de>
References: <20261203225820.83277-1-rosenp@gmail.com>
 <20261203225820.83277-2-rosenp@gmail.com>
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
In-Reply-To: <20261203225820.83277-2-rosenp@gmail.com>

On 2026-12-03 14:58:19 [-0800], Rosen Penev wrote:
> --- a/drivers/gpio/gpio-mvebu.c
> +++ b/drivers/gpio/gpio-mvebu.c
> @@ -1069,50 +1105,18 @@ static int mvebu_gpio_resume(struct platform_device *pdev)
>  	 * unmasking one behind its back leaves an asserted level line that
>  	 * nobody masks. Restore only bits the irqchip cache still has set.
>  	 *
> -	 * Snapshot the caches under the raw spinlock, but release it before
> -	 * the regmap writes below: regmap_write() takes a sleepable lock on
> -	 * PREEMPT_RT.
> +	 * Hold gc->lock across the writes so the restore cannot race the
> +	 * mask/unmask handlers, which update the cache and write the mask
> +	 * registers under the same lock.
>  	 */

Why was the gc-lock being sleepy on PREEMPT_RT issue in the previous
patch but not here?

Sebastian
