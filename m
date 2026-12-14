Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249209;
	b=zIH0yZXqD0QmL27zbw0liDxh5zosI3m7UDYkLiWCgubQmkJqZTKLJFgzz3hWd8xWP5O+
	 WqbKIe5FlqhtijAHTaET8/vpe1GDWg7jAcB26p20WAP32x6gQhqJzJu1+YyHpLECEd1n+
	 B/gYL4iOvCQVn1rgPg88WshuvLbI1zh8eKmdHvMRyYr64eAYatCdDeyQCBbMnZQJ7w++G
	 TpeCS9qWVmEJvBPyGNzr8JHgZiOBdM7rA6j3lDMQcgltwqjWem8JCwDwNDp2VVvwACPQF
	 GQX432xtbv8lEGzpHjLITMlhADMH64PunQVfKm88rYw0ZNBv2MxhD7PhB6qiZXNgQ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249209;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=OIAibSUcgj/jpq80C0SPeWju8i9oBI+JJHmS8qsZB5A=;
	b=si5rq/mm+A6tvQtDcHco68QiEO1De5EH4/6dP6kMd+m9yuZ9Wch25ZrrtwNywzCvuF9d
	 muwEerhLQ9/1Gy5Acmt+4XSexUfs7cwP82V+sU6g3CGCvsw2uNMKdvbVOO/JU8sRUoM7i
	 fOeBU6Ij8C/w+QJ9yX0TjtumImVTAmR6OGY0AI1nGGFMkV5rG9UxIQz5k5fyaBGPUk1ry
	 PQwi7lVgzsojGNEhoTpE1mugl8kda1dTDs1OgWez2pTz4yV7aYjLv7z3U0Hv70fZRJEPj
	 hJ5f6YXgzq14NudttJyJSXRL1sK5q9RXWzk/Po+kxyrECXj0ABuoWFTQ8lttRadlWuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kac2lZaR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D419E606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 11:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kac2lZaR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 657731F01563
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 11:53:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797249209;
	bh=OIAibSUcgj/jpq80C0SPeWju8i9oBI+JJHmS8qsZB5A=;
	h=Date:From:To:In-Reply-To:References:Subject;
	b=kac2lZaRqRP8OyHL7JF4Xeh5lUiuk6goVw/dAU0qZcfuGV860EPVX1zERNJE568ld
	 Xssk3k+ia1v2NvUST3boSwtIx/WT9+WGNHtK4Bp3IGcRSRro3jxU5CUeGTAEsS2o1Y
	 0VCaIYjmxBabpX4AJIbeTrA24E0vArvQxtn82NP3+tZAuMcG2aQkSccAHXiUIgXZfY
	 60MyEGhr8tL3YSITZB7oNhiuKZM6zGqgIaXXY4Nu9qyb/rE9JKLryB8PXd8Ogpmr8r
	 US5ipOVY/Q0BazEueqGwTCxevI9wSOa3ixW5FzOhKoM7o8ozQXC1i/AsrvHYHHrMNQ
	 xCgvMxxk3X3Ag==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id 685B1198003A;
	Mon, 14 Dec 2026 06:53:27 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Mon, 14 Dec 2026 06:53:27 -0500
X-ME-Sender: <xms:ttgfa5nWJ0ZSxIuM5vxDuCfJ-_O0qCm05jPbYPBdC6FVb4W0j8TNWg>
    <xme:ttgfa_qoXgi8Qp_BOLdgyAgIEC6EqZxHfl6Kp7zPKItbapR0lCIoU3skdLB1jNLFA
    CFU-gP9IKTJtskjxEPZKhko2SrOwPTzIfmbI5wkiTp9ANGysSLpmBkZ>
X-ME-Proxy-Cause: dmFkZTFotv9Gn91G+opZT+yuW7RsO+TSAQDa2iFyFIDb4E0sPR/1WtMoRZbl5qAQ5bk+oi
    knowcEE0qaOHpKgLWDWh3hltVPzFhGd8mkVkzazW0ZvRBm3xnv8cyqu8jJ0CcI0lkIeFW1
    4G3IJZKA9thlhcuvdS2Sye4xCvaAj22wbYgoiYqokGPivItTXPQHxbAsCBmfRvpxr3jfQ/
    wvSOg3npeVAh2RQCetR4i76hnyiS3McmPLmE5eUsQTQXD89aFd+oFT+decWCofJpU3GorT
    10LtaK/qAetQrExnoscnxyxGSNAfuypalwl8RiBpOD4/IT4TH7AfkBdR0t+cHnB6nqNVdr
    n/D3oTslfRmnO37d3RFhZGQVqgHs63L4/R/kOrWBJF9H96zVfjYZGHkaxbni55JjSNBjvM
    PEq9gz3LuzfGFyKhfwG7Jm7393l6P4HtOTAAWazK09WAdbwnQ64BIMFJWm6gEP71+oLiYt
    eHQRy3fEv1hjqqyME4Xl6B1Nxl6bxa2u4eQzB1QpTjpjLHcPQZP7mxy+UUyBvtXfc1HEWr
    uht6tKrxoXKN22MTdicIoNFsBw0aYdtlyV3o1S4r+pqlf63a+jPEDFTBsdfMOz2ES1lS5y
    Zxm7B1z62g9t5DBEnTrVds80MS0hdPYE0K28/lsgEiabiorOneDx5dgOO/NQ
X-ME-Proxy: <xmx:t9gfa1YPPjMCAK8tr-U7ROzohBeU5cbMVrm5qmuoX0Aa92SVF2iw5A>
    <xmx:t9gfawu3E-ijOkjKdsxUJUYIs6sNR_LTnWDz1svOSSuUfPaQJyXkkg>
    <xmx:t9gfa3GEkapK7XM3xbnwity5FVKqlNjArHElMge4BSSWFJJEJ_lGtg>
    <xmx:t9gfa7zh8CT52ZKrdzXhiFEHviq21z9sp-94UspVUxneKn-pKnD5GA>
    <xmx:t9gfa2gNLXvwRLg5la4mkrYSXWvqhftBXNchV1UxXhYVzo8Hh9l7bRC_>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 25B172F8005B; Mon, 14 Dec 2026 06:53:26 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AIwb5l8H4bXs
Date: Mon, 14 Dec 2026 12:52:51 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: sashiko-reviews@lists.linux.dev, linux-gpio@vger.kernel.org
Message-Id: <12221111-c0d1-4212-8d46-2e1e58d5c00b@app.fastmail.com>
In-Reply-To: <sashiko-outbox-268485@kernel.org>
References: <20261214114051.3127-1-kaloz@kernel.org>
 <sashiko-outbox-268485@kernel.org>
Subject: Re: [PATCH] gpio: octeon: Expose lines 20-23 on CN30XX, CN31XX and CN50XX
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Dec 14, 2026, at 12:49, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] gpio: octeon: bit_cfg_reg() accesses MMIO past 0x100-byte DT
>   resource
> --
>
> commit fcae4af853364f429e69f6c64081465ffefe951b
> Author: Imre Kaloz <kaloz@kernel.org>
>
> gpio: octeon: Expose lines 20-23 on CN30XX, CN31XX and CN50XX
>
> This commit increases chip->ngpio from 20 to 24 in octeon_gpio_probe() on
> CN30XX, CN31XX, and CN50XX SoCs.
>
>> diff --git a/drivers/gpio/gpio-octeon.c b/drivers/gpio/gpio-octeon.c
>> index bfa1eaee5836f..f8fede47d943a 100644
>> --- a/drivers/gpio/gpio-octeon.c
>> +++ b/drivers/gpio/gpio-octeon.c
>> @@ -104,7 +104,11 @@ static int octeon_gpio_probe(struct platform_device *pdev)
>>  	chip->owner = THIS_MODULE;
>>  	chip->base = -1;
>>  	chip->can_sleep = false;
>> -	chip->ngpio = 20;
>> +	if (OCTEON_IS_MODEL(OCTEON_CN30XX) || OCTEON_IS_MODEL(OCTEON_CN31XX) ||
>> +	    OCTEON_IS_MODEL(OCTEON_CN50XX))
>> +		chip->ngpio = 24;
>> +	else
>> +		chip->ngpio = 20;
>
> [Severity: Low]
> Does exposing lines 20-23 access MMIO past the 0x100-byte DT resource
> mapped in octeon_gpio_probe()?
>
> In arch/mips/boot/dts/cavium-octeon/octeon_3xxx.dtsi, the
> cavium,octeon-3860-gpio node declares reg = <0x10700 0x00000800 0x0 0x100>,
> and octeon_gpio_probe() maps that window via
> devm_platform_ioremap_resource() without checking resource_size().
>
> Configuring direction on lines 20-23 calls bit_cfg_reg(), which returns
> offsets 0x120-0x138 and extends the unreserved writes past 0x100 (already
> present for lines 16-19).  MIPS64 ioremap returns a direct XKPHYS address
> so this does not fault today, but the range is never declared or reserved.

Right, and it predates this patch: lines 16-19 already use the XBIT_CFG registers
at 0x900-0x918, past the 0x100 bytes the SoC device trees give the GPIO node.
Nothing faults on MIPS64, but the window should cover them. I'll send a device
tree fix for the MIPS tree that sizes the GPIO reg to cover the XBIT_CFG registers.


Thanks,
Imre
