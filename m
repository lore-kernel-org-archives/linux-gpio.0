Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796071176;
	b=W2BBurGlGvquGpj57n8EI0OWLSobmRuXQKCPE1Ifk0rAY7wAdVXGjP62FveW019FYqrv
	 kT69yp/Vk67QbqHCgnL/OCONNIhmeN1l0nNM5oLxztSKNWZgzcLa22kz6auiigOCTg9Pv
	 ZVNspXjBv/BQ5hSSAnKkHw9YodgBC5opSyHRejZtmOIBVUd4ohScwtos2IcPIb/8Vkvu1
	 kbJks3kNh99W83hhUBcwutHC0egDJesGSaqFApUyGeeBDsLxVsBsBwb6BUpIBim0jkeM3
	 qP3F3nFN8fmJnKRUSb7gGHXOVshlphebwV5F6v9NSaTn07sNHrP7WMJUKv6yCKFv8Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071176;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UBSXC6JZKD10fuhX6UWNVEYJiiz1q8NWFRCtwytFioA=;
	b=xAfqA1CHSnBkkiDaMWcO/IxeFl4q0JDJpoM2To5jvjPLw4/ECxL/zc3ypgNuo7853aEX
	 N4W81JjLzd0W/eBZcE5y+93J/2KxHSBObakHnlGrSt8WCHsj6ffCBWLW2ji+gm2y6lPWf
	 WpT+QaJI22u/uRl45lIZvpvCiHsdIMIMn20aLovYw3AY335yBHhJvBy4xoXG4cKIg+DWO
	 ic6v/2sojvoiLEa/ogeWXoqQzH45bImvBMmUyHkLdzmfP6Tj69nJ2/vHjOBfHNnlmjjMG
	 ve9COE8HiiIWbPvqmNNsy7lQhJ/qslA+upPDNh9n8dXTLT9HOi8VD44K6y5WLFwrnag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=HzwGe+DS;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F5E606A31A;
	Mon, 30 Nov 2026 20:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7F5E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=HzwGe+DS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=UBSXC6JZKD10fuhX6UWNVEYJiiz1q8NWFRCtwytFioA=; t=1796071175; x=1797280775; 
	b=HzwGe+DSwVREpMua6d7HD9I4n1uD+SXeVcaqSpyAVd5yKwBDMNS5SJwNc2bgQiN9VMzi9nQDduX
	NlX4PPjCcajyBbn+XqdCQM/koKL+P1uPwvdWw+gT7ggH/f6ij6+vMEYUINbFVPM5C89JHONIGBZxy
	81w5FrBISAmfoFxuuUiWzKx9Rco0bLr9nHSsRhbcJA9bvKuUI7buBrTp7tT9Wo8VSzDy4QL15/Mvq
	wI4d+ckRZYddal6UH/fdDHukxtD+BBMFecBXnnJIwcroyjLh31fQ+e6wOhdu0WH8019DDg5FD80Rd
	O/Bd/2TVMFTlTypNUhFnQ/US3OfQ9ntq4oCg==;
Date: Mon, 30 Nov 2026 21:39:19 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Cc: "Neil Armstrong" <neil.armstrong@linaro.org>, "Dmitry Baryshkov"
 <lumag@kernel.org>, "Robert Foss" <rfoss@kernel.org>, "Laurent Pinchart"
 <Laurent.pinchart@ideasonboard.com>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Christoph Niedermaier"
 <cniedermaier@dh-electronics.com>, "Marek Vasut" <marex@nabladev.com>,
 "Maxime Coquelin" <mcoquelin.stm32@gmail.com>, "Alexandre Torgue"
 <alexandre.torgue@foss.st.com>, "Tomi Valkeinen"
 <tomi.valkeinen@ideasonboard.com>, "Linus Walleij" <linusw@kernel.org>,
 "Bartosz Golaszewski" <brgl@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <devicetree@vger.kernel.org>, <kernel@dh-electronics.com>,
 <linux-stm32@st-md-mailman.stormreply.com>,
 <linux-arm-kernel@lists.infradead.org>, <linux-gpio@vger.kernel.org>
Subject: Re: [PATCH v2 0/2] drm/bridge: tc358762: fix reset handling
Message-ID: <20261130213919.0b3bc82b@kemnade.info>
In-Reply-To: <DN5E9UEG4WF7.3HAHIZ08FF1OA@bootlin.com>
References: <20261125-tc3-reset-v2-0-32eefcaf1460@kemnade.info>
	<DN5AB16C26GE.3M5Y1X38QATK8@bootlin.com>
	<20261126193423.2344f609@kemnade.info>
	<DN5E9UEG4WF7.3HAHIZ08FF1OA@bootlin.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 26 Nov 2026 20:37:40 +0100
"Luca Ceresoli" <luca.ceresoli@bootlin.com> wrote:

> On Thu Nov 26, 2026 at 7:34 PM CET, Andreas Kemnade wrote:
> > On Thu, 26 Nov 2026 17:31:09 +0100
> > "Luca Ceresoli" <luca.ceresoli@bootlin.com> wrote:
> >  
> >> Hello Andreas,
> >>
> >> On Wed Nov 25, 2026 at 12:37 PM CET, Andreas Kemnade wrote:  
> >> > The bridge driver desserts reset after disable and asserts that
> >> > upon enbale. That requires users to workaround that by declaring
> >> > the reset gpio wrongfully active high.
> >> >
> >> > Fix polarity in the one device tree actually declaring
> >> > a reset line. That patch has to go in after the bridge fix.
> >> >
> >> > The issue came to sight during experiments with reset lines on the
> >> > Epson Moverio BT-200. There are two of these chips with a shared reset
> >> > line, so also prepare for future conversion to use a reset controller.
> >> >
> >> > To avoid having GPIO maintainers spammed with a bunch of patches for
> >> > BT200 support, do that fix separately and now, so it can go in more
> >> > fast-track way.
> >> >
> >> > The devicetree change is only compile tested and is more
> >> > a cleanup, not an urgent fix.  
> >>
> >> Can you test it and report back? I guess it just means applyint patch 2
> >> without patch 1 and checking whether it works.
> >>  
> > No, I cannot test that. What I can confirm is that BT200 reset with a single
> > chip works with GPIO_ACTIVE_HIGH without Patch 1, with Patch 1 it works with
> > both GPIO_ACTIVE_LOW (which is the correct descrption of the hardware) and HIGH.  
> 
> Ah, after re-reading the details I think I got what you mean: your hardware
> should work with patch 2 + the part of patch 1 changing tc358762.c (even
> without the gpiolib-of.c changes), right?
> 
yes, for the hardware touched by patch 2 (I was grepping for possible
debris I might create)
So for that hardware (probably same situation for all the RPi Touchscreen hat
overlays with the tc358762) out thare:

Patch 1       Patch 2
not applied   not applied    works
not applied   applied	     breaks
drm part      applied        works
drm part      not applied    breaks
fully applied applied        works
fully applied not applied    works

My hardware devicetree is here:
https://lore.kernel.org/lkml/20260922-b2-panel-via-bridge-v1-9-45ff36b364cf@kemnade.info/

I will take the brush again after 
https://lore.kernel.org/lkml/20261124-tc358762-fixes-v6-0-bd38fed6460f@ideasonboard.com/
is in and rebase.

Regards,
Andreas
