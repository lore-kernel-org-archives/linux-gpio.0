Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590467;
	b=QdYEmN6xI95sQ7tEIz4qu9a+LcT/V721xNz8HtxpdPMyu9t4v9bK2c6DOx/eiFK35azH
	 j9m/ZwxiK/uhQvc4FHadITlgVQ7UVzu81SaVqRI5+26MJckqPGYBDEXQoishlM1uHFL0f
	 3xOe8JTuANa+SUcbZSgEREhX+5yuoDE1ATB/3B0uM4r/smWZSS9sFPQW0GXwoY44klDCp
	 /mc1EFyOhnEl6Y+BQt38PcP9nhZc+KZn5INxOq9PL2CP2uMHKmC6RRvVYolG285WstDZr
	 iraIeZPgtvtGYAXa4jmiOnJd2pMBaI5MHtIdrnoQksYJwKncYBFMFFqMTrqkxVSY41w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590467;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7KvNED+n8KQtHcJSqYL1ArfCjdP8ZFBLm8bSvlORxGM=;
	b=HxYP3TqalQYy/kGMTiq2gD+0XW/oCuqvhZIe49d2KLA1AJlfaG3Z+bO387Xvr5Oc7vCs
	 F43pDcpjcMd0UB85jF3qZZM5CiNF6RWi+VgjFu9j3Fkj57HH4c6ZaiMjkLpjycXZjie6V
	 l1IyjizZ9j0RhoxQII+66sgAD29gSW0CmUFbYrwGSeBJV+4E0Y5gJwWevvvCgz02cwLLU
	 c7O8xAl8jit1ObVZsr0vvTjOfRVK4v7ht5WGpXaTw96vZHlIWzIFJcD1uYbOaeaIjZadi
	 7TAFyH7iFLf92IuGNayPDl+FQqFInheghZfZg6zaEkn4g18rwL9EZMlijYCp/LqxSRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2jLIDvA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 88209606A332;
	Fri, 18 Dec 2026 10:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2jLIDvA
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4CF791F000D9;
	Fri, 18 Dec 2026 10:41:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590467;
	bh=7KvNED+n8KQtHcJSqYL1ArfCjdP8ZFBLm8bSvlORxGM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E2jLIDvAl72hHNjcRKbvzcFdv4Zvq0fb+gD2yAoJOZG6gUih+yJNTJs/P6FoM75JQ
	 cNvi5qjEpxpw+28vApYPxagezVFiU8R47h9QFm3r2aWO+AVP9NcC3y2m9H4XvNC5Jw
	 5GOVdSiA2zS5OojMXbtg9yjv8bOncldsg5yexruUke56w6i8w40SWCscw9LYu/nSFA
	 dMZazYTKf7m7TrzKjqDKsi6hsFCvgoCzXcMsPRiGpbeqILcy4ek0AClnh13zCC4PQl
	 GxEPaT1iLzHdmSvaBg9kH2EXlbW1J2otdGPXuoEObHBfyonk+tpJRhjhMBhI6YHPEK
	 NqLIOEpOpbDtw==
Date: Fri, 18 Dec 2026 11:41:03 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Shenwei Wang <shenwei.wang@nxp.com>, linux-gpio@vger.kernel.org, 
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] gpio: imx-scu: mark the chip as sleeping
Message-ID: <lkacuk3oj4szsyp2y4gjvc26phrw7wbrzc3kg4ihmqjbe2ux6n@o4awmotp4dmi>
References: <20261218011013.1668682-1-sashal@kernel.org>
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
In-Reply-To: <20261218011013.1668682-1-sashal@kernel.org>

On Thu, Dec 17, 2026 at 08:10:13PM -0500, Sasha Levin wrote:
> The get and set callbacks of gpio-imx-scu take a mutex and access the
> line through imx_sc_misc_get_control() and imx_sc_misc_set_control().
> Those call imx_scu_call_rpc(), which takes the SCU IPC mutex and waits
> for the firmware's reply. The chip does not set can_sleep, so
> gpiod_cansleep() is false for its lines and consumers may use them in
> atomic context.
> 
> leds-gpio is one such consumer: for a line that cannot sleep it installs
> a non-blocking brightness_set callback, and the LED core calls it from a
> timer callback for the timer and heartbeat triggers. An LED on one of
> these lines with such a trigger then sleeps in atomic context each time
> it toggles. The GPIO aggregator likewise calls the line accessors under
> a spinlock with interrupts disabled when none of its lines can sleep,
> and the *_atomic attributes of gpio-virtuser call them from hard
> interrupt context.
> 
> Set can_sleep. leds-gpio then uses a blocking callback run from a work
> item, the aggregator uses its mutex and gpio-virtuser refuses the atomic
> attributes. The only in-tree user of these lines, the fixed regulator on
> the imx8dxl EVK, switches its line through the regulator core with
> gpiod_set_value_cansleep() and is not affected.
> 
> Found while looking for other instances of a report from slockdep.
> 

Same as the other patch: this really doesn't need a novel-length commit
message. Please use a shorter one.

Bart
