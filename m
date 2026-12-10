Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914182;
	b=NEdN8eGwo1RzV4Eg0phlTMkTxNvbeVjCuK7SxPDEzy1ltEd7moMlUI4UMZmqqaXxnAvD
	 3LQZBLlXhu1L0RJ+YbTAa6hKdbGetE/+fe1zx9wrfdRd6awE5GiY17+xgSkk4v7c6QbMs
	 EFQHh1FFbz+Mu/0ybDuVHE1XDlHDcdwSDOLtHzmaLAQOL4HfxEPqyOK7l4aUY871Eum92
	 FaBskCKJMjOop69H70lUQNNVCdid7K7dJK7UpNwY6jIclTi9w30RZ0Uh64l8oR6LixCWR
	 vkMUKcz+EN7G1dBn9vo2vkdf3LmwotninFFr+sW3L1VpW2gf796+7OQ09afFzLj/xvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914182;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=b9Gw2opsUw2DclTXwO9saURwqoGKCJrZbfuptVG2a6I=;
	b=UZpcoAXmwp140+4taZwq5Ev3+6YeeRYsekrtJ8kpulwLWP57iCybnHiQcT9EscVc6Ack
	 Juk3ltndyTII3UZeEgeyLpCZdsf8OS6TfJGCZ7KFOdH7hOP/BJjOlZ9Hsas4itjhXu2sM
	 5BKu74KQ5Amtsfspk0B1TBKvYEahiCirVblwvaKpXoUaxlRDHUKfmaksz9NmI/Hw1jIjO
	 Mr565xf0YNIK3016qULwBrRUx0EZ8IXNT4R6A+fucX96O0zqrvmAzNXYdnHoUKGV4dFcY
	 NJkHajM1ZDBUU9rObmCfYFtnaisW3gPM3Cwy9IdZCh3M18AX/8xTNCFTcYXpM/gHX0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cy0HTqb8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 31083606A31A;
	Thu, 10 Dec 2026 14:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cy0HTqb8
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CC0E51F0092B;
	Thu, 10 Dec 2026 14:49:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914181;
	bh=b9Gw2opsUw2DclTXwO9saURwqoGKCJrZbfuptVG2a6I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Cy0HTqb8g/9nKLJ/nsul7YdqJF7GkqrVYZZMIHyZbUw1MQDHh4N8q3NE7HvOg7tWW
	 4yXfWODdm5bJmK6/xHJoGudiB4+RauuK+bI4BTJ5un/chlsogEnSlPKxvRo9vhutep
	 aiBbBo3WjoNDeNcN1JmDCejeeYTuLr4oBSQMMt+0yYLbtdjQbLt8l1Hp6wIHhfFUsI
	 hCT6oKOpJSM7S1X8U8b+Di6vFPPMFJg1TnS3l4/LNxt2eVQ9eYEXjTCBvYQp7QgH6q
	 0J79kYXy1ysFZJv3erimS7zndNFCrqa10hW0pP5ShiFnBNGJmy3UC1ySNnXI+tjxey
	 g8VsJ3/s8tuGA==
Date: Thu, 10 Dec 2026 15:49:37 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Pufan Jin <cyan2254650260@gmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Linus Walleij <linusw@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Krzysztof Kozlowski <krzk@kernel.org>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/5] gpiolib / reset: resolve GPIO specifiers via
 gpiolib
Message-ID: <bzfl2kte6xd2jhxskzqwnfjzclkrarnjngfxilijusxjfba2eq@cve7m3udcghy>
References: <20261205064355.137581-1-cyan2254650260@gmail.com>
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
In-Reply-To: <20261205064355.137581-1-cyan2254650260@gmail.com>

On Sat, Dec 05, 2026 at 02:43:50PM +0800, Pufan Jin wrote:
> As discussed on v1, drivers/reset/core.c should not call
> gpio_device_get_chip() or chip->of_xlate() to parse reset-gpios
> phandles.
> 
> This series moves fwnode GPIO specifier lookup and translation into
> gpiolib:
> 
> - Patch 1 adds gpio_device_find_by_fwnode_args() for OF and software
>   nodes, translating specifiers and flags in gpiolib.
> - Patch 2 makes swnode_find_gpio() match a consumer's parent
>   gpio_device when its fwnode matches, so multi-bank controllers sharing
>   one fwnode resolve the bank selected by of_xlate().
> - Patch 3 updates gpio_shared_dev_is_reset_gpio() to match the
>   reset-gpio software node offset against entry->offset.
> - Patch 4 makes reset-gpio read fwnode_reset_n_cells from platform_data.
> - Patch 5 converts __reset_add_reset_gpio_device() to use
>   gpio_device_find_by_fwnode_args(), removing the #gpio-cells == 2
>   restriction for devicetree providers and the flag check in
>   drivers/reset/core.c.
> 
> Changes since v1:
> - Moved specifier translation from drivers/reset/core.c into gpiolib.
> - Added support for non-2-cell devicetree GPIO bindings, multi-bank
>   single-fwnode controllers, and OF flag conversion.
> - Updated gpiolib-shared reset-gpio matching to use entry->offset.
> - Derived fwnode_reset_n_cells from platform_data in reset-gpio.c.
> 

In general, I think this is a good direction. The fact you present two users
for it is an additional argument in favor. Apart from sashiko comments: I
would love to have the new API be a bit more high-level, something like:

struct gpio_device *
gpio_device_find_by_reference(const struct fwnode_handle *fwnode,
			      const char *propname,
			      struct fwnode_reference_args *args,
			      unsigned int *offset, unsigned long *lflags);

Where fwnode is the firmware node *referencing* the remote GPIO
controller, propname is the name of the reference property (for
instance: "reset-gpios")  and args is for storing the parsed reference
arguments. This way we could move the parsing of the reference into GPIO
core as well.

I would appreciate if you could include kunit test cases covering the
new API.

I'm also Cc'ing Dmitry who at some point proposed something similar.

Thanks,
Bartosz
