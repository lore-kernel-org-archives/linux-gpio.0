Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914808;
	b=ghE15s3FgxXWxmwSOciPXZ4dXl3+N6kV/dsOp7IiRURyY8/bQy/nefCfFbZaTDSaXtjj
	 WbqgShOppzY+ULU4Ti8nU/Rj2qGJUhML46NDBqRN2Xsetauk17UYT+7TsMPWESu1mmMRG
	 HBHFEiz83lcBvw63KoD2M1qgqqI5uvU/XF832CD6ZU5hQ18OithhfRq0+1FgO7xaCE2Np
	 DxqT+sLSfAZvmZLpI3k7iq4UNE1xSmMT793mBzzaLB/iIvL4vCWhK5bGVV6+E84HLhPs1
	 RM0aD6IOzhnqFgixosqRPql8yanZRlkjsPk0kfNvrlIf7v2MRDvRB5FEdc9snsmC6hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914808;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jXkNycrd5SlaeLWWk4MZbrwOH1S6zN+CKD0Vq+m2IHE=;
	b=kZ9l6UwR/o1jDqCNmSgy2RMiNCju+a9+2Kiv7vUJLs3m4gNo0CX7vV4OPcrjMcHlEyzt
	 dy4iWRuRobhD8jDNWrOaRWC+o0ICggX6+JnuCIMy9qY56mj3UTl1OfL46FCXsVxynjCmE
	 SYdZdLmOwZreKABb0TmmLYuph+MEPaN/Pt5Is+IL6wlYq4+gnCpex7J+KqsVgGF2JmnRf
	 Gxi3oIlzLEuNXoJe/sTIiIO8x3NLCMS3Ft1ICCWNrV3AicynEx8NF+Jy5d1VnFBv20Z+S
	 QzvPOuH9q7hEzxM5UQD+UcDJuagTMZ2WC5j8k5TW8GIsS5g8DEF5g1gdtmf2eyXQ+5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VI/9GCN/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E4FEB606A331;
	Thu, 10 Dec 2026 15:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VI/9GCN/
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 95BDC1F00A1C;
	Thu, 10 Dec 2026 15:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914807;
	bh=jXkNycrd5SlaeLWWk4MZbrwOH1S6zN+CKD0Vq+m2IHE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VI/9GCN/348Ith0Z9C1jo5ymEc4iyUK/ON4fHJfy0pIB3fhwBFP54ZKDhKBm7auzl
	 QNk/FRG6bn5ykMRWD3EIr22rwDUsFTieEE6YEP4h/FJluXuhPNQO39SXhQbqYdD0ql
	 UW4uGuM6XMDkYCHXc91NPClX5ZdE3XnwEhhaL+BrC1OR3QZ/4bodX+tuwAeUYhVWSz
	 bVJA2xb/6hi07EZrCicXgkWcwiXclJYWB/bt6eR1ymkL5BavmzzR/TVSW3y1e1ckso
	 as2kmZCcPYQz3hooDZ2irpJQzCnc85X04C0Ods2OSZxjeesO3eJ4QEEzz9AkzZtszA
	 xxBskFhdwHrpA==
Date: Thu, 10 Dec 2026 16:00:03 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Chen-Yu Tsai <wenst@chromium.org>
Cc: Linus Walleij <linusw@kernel.org>, 
	"open list:GPIO SUBSYSTEM" <linux-gpio@vger.kernel.org>, linux-usb@vger.kernel.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: GPIO_SHARED_PROXY default m?
Message-ID: <ffoqr6mve6fh3btfob5zffakx7w3mnhmb3no7emgxtihghossy@khjz2wsezkcd>
References: <CAGXv+5GFRCvWf7ahXyGcQHhth2yyOfGuknV1MM5-L2HjEQ4-Ew@mail.gmail.com>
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
In-Reply-To: <CAGXv+5GFRCvWf7ahXyGcQHhth2yyOfGuknV1MM5-L2HjEQ4-Ew@mail.gmail.com>

On Fri, Oct 16, 2026 at 12:52:04AM +0900, Chen-Yu Tsai wrote:
> Hi,
> 
> I just ran into some issues with GPIO_SHARED_PROXY=m and onboard
> USB hubs with shared reset GPIOs causing infinite USB hub probes.
> 
> My device has a USB 2.0/3.0 hub connected to an xHCI:
> 
>         &xhci {
>                 usb3_hub: usb-hub@1 {
>                         compatible = "usb5e3,620";
>                         reg = <1>;
>                         reset-gpios = <&pio 44 GPIO_ACTIVE_LOW>;
>                         vdd-supply = <&pp5000_a>;
>                         peer-hub = <&usb2_hub>;
>                 };
> 
>                 usb2_hub: usb-hub@2 {
>                         compatible = "usb5e3,610";
>                         reg = <2>;
>                         reset-gpios = <&pio 44 GPIO_ACTIVE_LOW>;
>                         vdd-supply = <&pp5000_a>;
>                         peer-hub = <&usb3_hub>;
>                 };
>         };
> 
> I have:
> 
>     CONFIG_USB=y
>     CONFIG_USB_ONBOARD_DEV=y
>     CONFIG_HAVE_SHARED_GPIOS=y
>     CONFIG_GPIOLIB=y
>     CONFIG_GPIO_SHARED=y
>     CONFIG_GPIO_SHARED_PROXY=m
>

Would the following work?

diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
index 221f48e6c2768..b9fc4c1891268 100644
--- a/drivers/gpio/Kconfig
+++ b/drivers/gpio/Kconfig
@@ -2224,6 +2224,7 @@ config GPIO_SIM

 config GPIO_SHARED_PROXY
 	tristate "Proxy driver for non-exclusive GPIOs"
+	default y if USB_ONBOARD_DEV
 	default m
 	depends on GPIO_SHARED || COMPILE_TEST
 	select AUXILIARY_BUS

Bart
