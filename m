Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675415;
	b=S18828vGk2SN9vpg/33Ivid4Bt9JtfW1uY+/GugQuUMyAztd2beJdU1oK8xIQdoKCVK/
	 0FeyBjUfTOrRfAignVTBs9YMxxrIR5UDyUnpfJZj8Bdc12iNEjXthu+z6VPb+g61ueKus
	 PG1HVpvCcxLwyPKWvd6Ocq8Qt707tmggxO5g/OYZpA3nch22O5wHw2XBRDf2GB6xfnqyO
	 /LfjnixnLBx78AYem6RUtCW1ck4t1O6zdj/4X7Ox8i1JsNyjoNv+Kq0Er2qlcnNAhfqz4
	 YXEGASh8X25Sd/eovPs4VEXgTHoAcgflAhVLTAsq+geCglXoHCv5E7FGZ1eD00kJDUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675415;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eM6f9Z30XgdgiG5JMwkXfN4OROJHe28Thop3y/M6yMI=;
	b=uBky43uZ2393pg/e634mP/LbIeypy7iUHxH0FNWHT1TrZfdB6EAUTme80cFX3qfIvV//
	 8RkNJcxFdv64wgSad2YAf5q03fSeEqfUtOZDAAhRkApuBVZUBAWMUcCDEK4ym6SB87jlR
	 3nmODCqeJWpi/KQ8iS3vhPmIbkEFnDC90Ao/VIS/gl5UFg2TlQCBG2Gc2Gs2MHhkKhIba
	 tpTMkk9/u9ktnfZJWEfVfWEWYfXZIWCudYshelWX1oHC+wapRb4iMwIs8+g4j6+qEZ2Sj
	 GQET8z4XzmABNB6PwqGdQfyPvIOmXgw7wp3TN2Ak97UIYFTLNZvOAmbVx37VB67qRBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHHWuwBF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16981606A33C;
	Mon,  7 Dec 2026 20:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHHWuwBF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA0431F00A15;
	Mon,  7 Dec 2026 20:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675414;
	bh=eM6f9Z30XgdgiG5JMwkXfN4OROJHe28Thop3y/M6yMI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VHHWuwBFHvHNm2NJIwmjJEbbULLSOd3HYl/RW+x78P6d76eYbgxm1ium8AZ7kKs2X
	 FXV9lBjJrR970MhKOOLM77GK7d9lv9gA96LWkjdcVmK9qDO/B2VIeLClxruZgfGzO8
	 5t6RJ5NRloQR9Rb7Uxhqa+0U0XISE2nWuVrI3io+Z9I0NIQu2BjptVxetZsyRqs8/0
	 lQiJSqjRZlXkAP+6w1qXp+Q/irYrHzlR16/AYq8afwyLnhcBFjC5icgBwjbYUmqBcM
	 FBuiqwqditCs0aamDU6ks2zlMUmC3Lpoe/E5YLm00JfCNISk/Vr2X/jYyMVGpwMhOe
	 fSB2C4t8NtZ1A==
Date: Mon, 7 Dec 2026 14:30:12 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Bartosz Golaszewski <brgl@kernel.org>, linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>, devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: pinctrl: qcom,ipq6018: correct the function
 list
Message-ID: <179667541257.3280267.8275677943777510212.robh@kernel.org>
References: <20261129175957.2591505-1-julius@bairaktaris.de>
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
In-Reply-To: <20261129175957.2591505-1-julius@bairaktaris.de>


On Sun, 29 Nov 2026 18:59:57 +0100, Julius Bairaktaris wrote:
> The function enum of the IPQ6018 TLMM does not match the functions of
> pinctrl-ipq6018.c, which have not changed since the driver was added.
> 83 of the driver's 122 functions are missing, among them mdc, mdio, the
> pwm, mac, pcie0 and audio functions and blsp3_uart to blsp5_uart, the
> eight qdss_cti_trig_* functions are spelled qdss_ctitrig_*, and 91 of
> the listed names, such as cam_mclk0 and gsm0_tx0, are not functions of
> the driver. A board that muxes its MDIO, PWM or PCIe wake pins fails
> dtbs_check although the driver accepts the node.
> 
> Replace the enum with the functions of the driver.
> 
> Fixes: eed1015c4c42 ("dt-bindings: pinctrl: qcom: Add ipq6018 pinctrl bindings")
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---
> 
> Notes:
>     Found with dtbs_check on OpenWrt's IPQ6018 board files while porting
>     OpenWrt to v7.4. The in-tree ipq6018-cp01-c1 uses only blsp0_spi,
>     blsp2_i2c, blsp2_uart and qpic_pad, which are in both lists, and checks
>     clean before and after the change. dt_binding_check of this schema
>     passes, and dtbs_check of a test board file that muxes mdc, mdio,
>     pwm00, pcie0_wake and blsp3_uart reports all four states before the
>     change and none after it.
>     I used Claude (Anthropic) to help write these patches.
> 
>  .../pinctrl/qcom,ipq6018-pinctrl.yaml         | 48 +++++++++----------
>  1 file changed, 22 insertions(+), 26 deletions(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

