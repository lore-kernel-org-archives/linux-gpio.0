Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892273;
	b=Zc+H2kKBu2kBfrFag4+Uaofz8IQ1TsN45C5UO6CVzUG5NjpydS/2+37vA7+dkwNnqmEM
	 kxN30L32EGlLrHtTJbJbYRyZPU0Sh+Q2cyX/yT84s5PrQcwwoca/2UoB13zWG9C4CsvzG
	 wrK6RzYRzdPQKsTjWXxJyaQkytyu3rEkag2U9iSmBoomUUJrlvYBy/btqMtuLAy9XQd3A
	 1jy3mI39lOIcqOveAgovG9IzAzi7uIS6GM9x2hmC48KWxjxEwGb2quzdDR68/4qnD1VvQ
	 O4UUChr97ROWh8HnnTAQNQ/qi+HfohtwZv9VWK5y/5Lc2Rz4LsOryHA80G6EeJ9rnrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892273;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=h+ClZW4qhGXD2NhTm6b5OXgRvzpGbZELomHZcfI4iPk=;
	b=EDwobtZY8UxX6xn5KttvbGZEYknExwG68ISwYJPMs44SgsqKK8edfbbqw/6S374kFYFB
	 /smORYXPWN3DfnTdTno8/19Qu56siyffV8HP9e9rly5zTHqn9A26w7utEJZOPO9jgYSEH
	 63dSSHI7C80FGUFHuvHD6HZUKbSVQFapZbRIyicEQBN7D4z6FMhV1tKJb6gi4AxBNd8uW
	 gjKv6rSdS3zx5Atpj7M6N1IXS7yIof5MQEamWI4Stp/lo5LHaGaZMo/xyo06io3vMkqTc
	 kRXdP9eR0w3WR3WGO+YZcFHXihKFGEW9td8YmsHVHI2NIJkOP9vjUfrGEvF3xhmXbmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gr9XSlJR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4319F606A69C;
	Thu, 10 Dec 2026 08:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gr9XSlJR
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3FEC51F00A04;
	Thu, 10 Dec 2026 08:44:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892273;
	bh=h+ClZW4qhGXD2NhTm6b5OXgRvzpGbZELomHZcfI4iPk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gr9XSlJRo2CezeUMqDrmWruWPNsAA3E5xKsfLTM2rejTlnCBNPz/K/cCh6iz66PZG
	 /WNxrorvLUmuX8sqNTL1O7MlLLP/8XbfKpggY1iUyupjAjhhgbfyDyJ4DbdXhsd51b
	 bOZOT2flj7/hwNzcUgyv6S+aMY4Z8ahkh8ZZWUaw7V6MoggyvyH9xLUaFIC5Hj6eTt
	 P6anIOh2xZnoLEkUg0kTbUKEAcBBdF9zmV4YazIXM7wsN5fxIxOzqhkq9MMpLQrTqX
	 zD+fa7gz3UySBliUJ+k5GF7UcwMtTBW3JVtqVheIPIP/kfAVr2d/YVc1rkHJvslaY+
	 waZbyadWbZMfg==
Date: Thu, 10 Dec 2026 09:44:29 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Maria Garcia <mariagarcia7293@gmail.com>
Cc: linux-gpio@vger.kernel.org, Linus Walleij <linusw@kernel.org>, 
	Guy Morand <guy.morand@bytesatwork.ch>, Theo =?utf-8?Q?L=C3=A9brun?= <theo.lebrun@bootlin.com>, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] gpio: pca953x: Fix TCA6418 multi-bank I/O,
 caching, and IRQs
Message-ID: <4zfnhkmulszvnbgnywngjjdxmchsywpnzdqmvolm36d3c7n5m4@q3zvxzl26wgx>
References: <20261123113234.197852-1-mariagarcia7293@gmail.com>
 <20261209143321.95348-1-mariagarcia7293@gmail.com>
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
In-Reply-To: <20261209143321.95348-1-mariagarcia7293@gmail.com>

On Wed, Dec 09, 2026 at 03:33:19PM +0100, Maria Garcia wrote:
> This series fixes multi-bank register access, input register caching, and
> interrupt handling on the TI TCA6418 GPIO expander.
> 
> Tested on TI TCA6418E hardware across all three banks (single-pin and
> multi-pin reads/writes, Bank 0 bit reversal, live input register reads
> without stale regmap caching, and interrupt register latching/W1C), and
> independently verified by Guy Morand on his hardware.
> 
> Changes since v1:
> - Patch 1: Select BITREVERSE in Kconfig for bitrev8() on architectures
>   without hardware bit-reverse support.
> - Patch 2: Complement reg_direction for TCA6418 in
>   pca953x_irq_bus_sync_unlock() so for_each_andnot_bit() switches output
>   pins (1) to input (0) rather than skipping them.
> - Send directly to Linus Walleij's current kernel.org address.
> 
> Maria Garcia (2):
>   gpio: pca953x: Fix TCA6418 bulk transfers and input caching
>   gpio: pca953x: Fix TCA6418 interrupt handling
> 
>  drivers/gpio/Kconfig        |   1 +
>  drivers/gpio/gpio-pca953x.c | 124 ++++++++++++++++++++++++++++++------
>  2 files changed, 106 insertions(+), 19 deletions(-)
> 
> -- 
> 2.52.0
>

Please don't send v3 as a reply to a previous thread.

Thanks,
Bartosz
