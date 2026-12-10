Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895375;
	b=wM25mvONntBQzbEQbHq+dT0ObvckMqdwjq4UcXPakzUCqtp0GZfAJNStPnMsRNJAC8nL
	 wZuE2vJcUXNGUGe5LvIYFIimiTkRLrbCncB9YrHJtHJcqe72MUZBlJc4M91BNHf6fVa/P
	 3T2CBvPhK7OlAkGSrQD0NByU/OZQLlBjPU08a/PcFLX5oeeg0OvFARe150E9Jvoc4MHrV
	 CJxeSnwLAtPbr4Ftdjf6uicT/kOIYAq44+/BelgrfodMWvvDsLAyFfp/0e66DmLarhI/7
	 ejLyMimV8gRrbfA4KxQfLRAPhT5evBNy6gmCZtFYzU8o06ZruKcHwJAIb6quCMsjo/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895375;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EheokE4FfQTKyk51qyVweYkcfXUWBySQjW76XmoprEw=;
	b=UCcMUxlCW9yT6hwoWTcrnibWGM/truJSFxzN7fDFEs0RsgmVFOZF8cyNFSmnrHsPSDri
	 DhBPssqqsr0T0naScopAC514J4jPrjrBuYIsRAVYJLOaIbvhERAL1unpEJ/qTn+2AvzGX
	 Zx/6zVVObaWr8mdYs/q6iXgF0UpcrzSIkapcsBD1e1/jChdJ7SyuCYsgzngQL7aW8J8Cc
	 wT50VdWOE2pfmsNw5tPZDUHItlr+sCdhXFjgFG5kIkO7sgkEjytlg3eWSHKO3fD005QNN
	 O+twX9PL/MF6BM30/AmrLzhYW8YL/OHQOv+LDzsH9SrqS40N/bv6p7VXu/fDFkUZUuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JuBtCQGL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20833606A31D
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 09:36:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JuBtCQGL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF8BB1F0092B;
	Thu, 10 Dec 2026 09:36:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895374;
	bh=EheokE4FfQTKyk51qyVweYkcfXUWBySQjW76XmoprEw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=JuBtCQGLmA4luFcjUyWVwy+aPYPm+PL7+LLNW6FAzV5XPnJ8/Nk/W2uY3AeKc2roT
	 VG7gV53YaAqq9UTXF5as3VH9Ap72zfQItx37/QEJCBo+gIY/6iNIYgfOuvNKD4AhhQ
	 M+DVJptBJNxIxLIQ7Hjlim0m8+ASWuvj7jZH6lN+l9o/fZSME1RtOpqOimz/4lpi3F
	 GkDT/ThfENjGpQ2sHpQc6OLgRkZ4rIXQbt7VBrdL+GMc042Kysr2JcCO8a7SZ2UnMP
	 oP3ZeV+d5W4Inx4lmZ/pZcK36Wnpg8BTFmblkTAgYeNBwOYSnt7OHfKSe34sjPqOpC
	 5NPwp8mAD4jng==
Message-ID: <sashiko-outbox-260687@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/4] gpio: Split fwnode_is_gpiochip() helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>, linux-gpio@vger.kernel.org
In-Reply-To: <20261210093024.842770-2-andriy.shevchenko@linux.intel.com>
References: <20261210093024.842770-1-andriy.shevchenko@linux.intel.com>
 <20261210093024.842770-2-andriy.shevchenko@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 09:36:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpio: fwnode_is_gpiochip() drops const qualifier on fwnode
  parameter
--

commit 38c0cfa96a43482677b646c3ba9190c116d15905
Author: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

gpio: Split fwnode_is_gpiochip() helper

This commit extracts a fwnode_is_gpiochip() helper in
include/linux/gpio/driver.h to check for the "gpio-controller" property
and updates for_each_gpiochip_node() to use it.

> diff --git a/include/linux/gpio/driver.h b/include/linux/gpio/driver.h
> index 37e552bab309d..bea418d9144d2 100644
> --- a/include/linux/gpio/driver.h
> +++ b/include/linux/gpio/driver.h
> @@ -890,9 +890,14 @@ static inline struct gpio_device *gpio_device_find_b=
y_fwnode(const struct fwnode
>  }
>  #endif /* CONFIG_GPIOLIB */
>
> +static inline bool fwnode_is_gpiochip(struct fwnode_handle *fwnode)
> +{
> +	return fwnode_property_present(fwnode, "gpio-controller");
> +}

[Severity: Low]
Should fwnode_is_gpiochip() take a const struct fwnode_handle *?

fwnode_property_present() and sibling helpers such as
fwnode_graph_is_endpoint() and gpio_device_find_by_fwnode() take a const
struct fwnode_handle *.  Omitting const prevents callers with a const
fwnode handle (for example from dev_fwnode() on a const struct device *)
from using this helper without a discarded-qualifier warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210093024.8427=
70-1-andriy.shevchenko@linux.intel.com?part=3D1
