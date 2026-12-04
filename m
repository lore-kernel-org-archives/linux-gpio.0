Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376080;
	b=pV5075cXRkHtOLU9Iu5Oy35zUlkpnAP8LD6howB47w/Dz+NVqfGjR7i16qe0V/NtgMP9
	 ZIHqPru2gezp6GAPtlxz2mBX/AgUb0ly2zIZqE6H8WwlcTuF9zdA4r4CyBMuFrDGWdcgt
	 N18etITm3UFJc3hdKeMwWA2D/wv6K9Gb+uPm+7kGZoJgsZT8BSanU9sdSVf8Dovpi9Jtc
	 6UW8gb8zC0AeFVuDrvlOQZaCauyFfzWIPT2CCKqcKnnrp2FKdhUkqD+dzIbsfJt4IY6mH
	 TL4hqx7JJjut4yrkOzv+Slsh5WMGJE/Pjzd/D6QfCDMD6vISnzfh6Iy6JrTMn12CJ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376080;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1W+JD2HIJ6pQh3Hw/OLun3O/1KSqJTCuYRpjEBg2wSI=;
	b=dLutABoWDSxje92kEkmvxYvl1dDFnnUiTnduEj7c1VzkEWLD819YvfATyYG0ye9MUp9h
	 +aCKWvf06FsfUnUB45B8xsbGFECWzXU2e+QOXi0rc8Y8ntCPM6ABUZFBb888wJnuw9WfQ
	 fjALFA+H/fO6x2iGcj6n6N64m8C0tU1kqlWrzNahpuYfVsm9VkRrqiows3dZOtQqUqAUl
	 MUW889kU7HcqrEZJdgbtPVN9hsLckGdIFgegN2k4kOum17Lcj8Hc59Ot9ho4DJI/ZUq15
	 rt3wX+cwZcAIA+b+xtOIaeO1Uglt2m/zs9eyBUa64ZiJ9juj9swX84GlNtgNoeT3Zjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=7M5miiEV;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF691606A33A;
	Fri,  4 Dec 2026 09:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF691606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=7M5miiEV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=1W+JD2HIJ6pQh3Hw/OLun3O/1KSqJTCuYRpjEBg2wSI=; t=1796376079; x=1797585679; 
	b=7M5miiEVZhAR6oWOxjqDw9ebJfMqkm2vkCZHmUeFUgLh2lKUEDrtaG56Yh3+6vmyG0m7iLk8gSy
	mtMfpVF77mOcNMYgQdrz4+T8lHSTUp1M4fZUjpj7BDRjIfOdNXq0Qckehojc2CGBgfJVh0+qAJ0nY
	UupM6I9xm5jFpP3d9AjcMPDIWPM83pb61pwawpD/nnXUSJ4ZFZ7TDYY5ZEHBiZmgnxS96075dfl87
	LEZSVWHv31Yj+TZximCMNNXq/Sghf60EwyXfmqhnigyDpy6EfXAAqpAY+9UteL24mGD3Lf0Olyxgc
	/vzgtJ4AkJsPXuwand2dlnMCeCekbrBxH2Ag==;
Date: Fri, 4 Dec 2026 10:20:52 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Alexandre TORGUE <alexandre.torgue@foss.st.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Dmitry Baryshkov
 <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>, Laurent Pinchart
 <Laurent.pinchart@ideasonboard.com>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, "Christoph Niedermaier"
 <cniedermaier@dh-electronics.com>, Marek Vasut <marex@nabladev.com>, Maxime
 Coquelin <mcoquelin.stm32@gmail.com>, "Tomi Valkeinen"
 <tomi.valkeinen@ideasonboard.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <devicetree@vger.kernel.org>, <kernel@dh-electronics.com>,
 <linux-stm32@st-md-mailman.stormreply.com>,
 <linux-arm-kernel@lists.infradead.org>, <linux-gpio@vger.kernel.org>
Subject: Re: [PATCH v2 2/2] ARM: dts: st: stm32mp15xx-dhsom: fix bridge
 reset polarity
Message-ID: <20261204102052.4378de32@kemnade.info>
In-Reply-To: <1633a685-9cb9-4278-8fd0-12ee7dd29226@foss.st.com>
References: <20261125-tc3-reset-v2-0-32eefcaf1460@kemnade.info>
	<20261125-tc3-reset-v2-2-32eefcaf1460@kemnade.info>
	<1633a685-9cb9-4278-8fd0-12ee7dd29226@foss.st.com>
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

On Fri, 4 Dec 2026 09:15:42 +0100
Alexandre TORGUE <alexandre.torgue@foss.st.com> wrote:

> Hi Andreas
> 
> On 11/25/26 12:37, Andreas Kemnade wrote:
> > Reset is active low. It is apparently set to active high to work around
> > a driver bug but not to indicate an additional inverter in the signal
> > path. Correcly describe the hardware.
> > 
> > Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
> > ---
> >   arch/arm/boot/dts/st/stm32mp15xx-dhsom-overlay-panel-dsi-rpi7inch.dtsi | 2 +-
> >   1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/arch/arm/boot/dts/st/stm32mp15xx-dhsom-overlay-panel-dsi-rpi7inch.dtsi b/arch/arm/boot/dts/st/stm32mp15xx-dhsom-overlay-panel-dsi-rpi7inch.dtsi
> > index 518c269a1dba1..6342a6e757c12 100644
> > --- a/arch/arm/boot/dts/st/stm32mp15xx-dhsom-overlay-panel-dsi-rpi7inch.dtsi
> > +++ b/arch/arm/boot/dts/st/stm32mp15xx-dhsom-overlay-panel-dsi-rpi7inch.dtsi
> > @@ -35,7 +35,7 @@ &dsi {
> >   	bridge@0 {
> >   		compatible = "toshiba,tc358762";
> >   		reg = <0>;
> > -		reset-gpios = <&attiny 0 GPIO_ACTIVE_HIGH>;
> > +		reset-gpios = <&attiny 0 GPIO_ACTIVE_LOW>;
> >   		vddc-supply = <&attiny>;
> >   		status = "okay";
> >   
> >   
> 
> What are the changes since v1 ? As Sashiko mentions, it looks like a fix.
> 
This patch is unchanged.

The issues Sashiko had with v1 went away by changes in Patch 1,
Patch 1 causes the gpio framework to fixup broken hw descriptions
so the bridge driver can use it correctly.

If Patch 2 is applied without patch 1, things will break. If there
is another user of the hardware description with a correctly
behaving driver, it will fix things.

So Patch 2 should rather go into v7.6 or through the same branch as
v1.

Fixes tag would be:
Fixes: 77a5fde00b9a8 ("ARM: dts: stm32: Add DT overlays for DH STM32MP13xx/STM32MP15xx DHSOM")

Arguments pro Fixes tag:
- from a point of view of a hardware description provider, it is
  an important fix

Contra Fixes:
- does not fix a practical problem using the linux kernel.

Regards,
Andreas
