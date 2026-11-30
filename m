Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051569;
	b=e8VPUjR7ZPfUe5hpUEFfBn9IuglZ2juAZB53q7goubKYPXV7/u3Jy4hYo2qskJy4/Oug
	 YzB4RkQ/RBoAEG5vi3l/FJH6tDBMxA68kZTPs3mLVBb6YKHYUETqjNHjqWknRS/pUB0SP
	 TjL6ZWbZSvhuPzjx0plVaRjIs8KAJpqrf7iU4g6dHBNqzvlIl2rXFeQx8l2lf0SqlW2bj
	 pG0WkBhAc0v/itjgwjMQp7WyNbZb11cPsivDdT3lgZtMGZeftzgMo+bAjhEgHG4zVRvM7
	 i4SWaGlVjn9zdcJSv1cji87awKoevSje4jpd76AgjrDDAjb8MK4IVSkuA4Hgie2MO3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051569;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lVXyBUEqfm0b6ef8AFn9HGcB/Ppx7bMsaoZqoccxTjc=;
	b=KQc9OFSyG5A6/cAOluxS7Zddv92KFW8oFupcBxj9HyqIIjk+M6mHXDRLDg7e1pm6xWTn
	 uCGdpeBm66VQ+tdaFwb/K3DKKYDPyDuvLsWLJMD+vOErnHQ1Qu2T4X47NhhHzf/zLauIf
	 vy7sQUIhvYYkTqD4E5mw9XjDhp61i+5tzldsBluFuhYdWd7Mm1D8pYAcSCrb37eXu6YSc
	 jsv5Aas0Ov5RDF378YV2zylcTUtpYAIBJzz+Z4CFuMgdPeNN1uDIhbCfHVXZuZYgF/m9a
	 Pt2M+90v/j1x1d4NlUAj0c9AwArJAKYCnXl2U2smwIuKyg/kE1HRmaZ+WdHIBA6yZpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsOt3zUG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 89449606A685;
	Mon, 30 Nov 2026 15:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsOt3zUG
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DD6C81F0092A;
	Mon, 30 Nov 2026 15:12:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051568;
	bh=lVXyBUEqfm0b6ef8AFn9HGcB/Ppx7bMsaoZqoccxTjc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AsOt3zUGDnvVC9BvoBPxQpesXS/1ct/wQ5ZvWI814Ir1LZ0cPslQIOu+ny2haaECX
	 Ux1+QN/tHHcn0GPXNhfvrsyS0B9dxwdNP193Trss+FPmkgeQinT01I8gtZnV9bO8pU
	 ljQNXp3ifJrVoS6MBr/20/xWTuv2OaqFhGAstzi4XGHc80glKMfSuHx7ryv9GFSxIo
	 U0mLayEc/bxb5yI6WGAT3F1WMaymyVnBrkTMOqgolMiZnAV9bwlhwwQQFe+70NYNDN
	 bS1kUhMPg0oU2ySJRh4LcBISUOTsf4DjnZ/X/gUlOLEvWEIn5QmCCzWz8HNhF0ytzh
	 fv/ogJpx1VL7Q==
Date: Mon, 30 Nov 2026 16:12:44 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>, 
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Christoph Niedermaier <cniedermaier@dh-electronics.com>, Marek Vasut <marex@nabladev.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, Linus Walleij <linusw@kernel.org>, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, kernel@dh-electronics.com, 
	linux-stm32@st-md-mailman.stormreply.com, linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v2 1/2] gpio: tc358762: fix reset gpio handling
Message-ID: <2j5ril5llrx63zfukensa44s6cc6hstuerswkmjce2jj7zl5lc@67pjm6ykyvbb>
References: <20261125-tc3-reset-v2-0-32eefcaf1460@kemnade.info>
 <20261125-tc3-reset-v2-1-32eefcaf1460@kemnade.info>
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
In-Reply-To: <20261125-tc3-reset-v2-1-32eefcaf1460@kemnade.info>

On Wed, Nov 25, 2026 at 12:37:20PM +0100, Andreas Kemnade wrote:
> Reset gpio is asserted when the chip should be active, deasserted when
> the chip is enabled. That is the wrong way. Apparently users are working
> around this by using GPIO_ACTIVE_HIGH to compensate for that bug but that
> is not correcly describing the hardware.
> Since this chip is used in a RPi Touchscreen hat, apparently with
> devicetree overlays floating around, add a gpio quirk.
> Also prepare for using the reset-gpio driver.
> 
> Fixes: 3355f4ee561d ("drm/bridge: tc358762: Add reset GPIO support")
> Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
> ---

I don't expect any major conflicts so let's queue this through the DRM
tree.

Acked-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
