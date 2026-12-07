Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675408;
	b=Bz9jBoweIoIPvbgmDHLp9p0XKP8iYLb1bOpusV00EupNaK8kCNx19Lqn/PVnhDNYdtO7
	 2bi9CvUrIaRbWdxYsaTDD/j9aNHubbjc93pWTlOiwh/fGWfupLpKDDw2KQvcvGTIZk2qw
	 8E1Z2nEIsYZcxwVtKLz+a5f1YFMSUOObwNOkjjVTRDFXip1PiNmwRgJApO8XgZc2DCWSs
	 bbjgFc6hq/HOIkzhyHcYxIn9SBqIdGTq3JZ6rAwzSDt2ltqu6l9L/1ToN5wx+8ck8aTTC
	 wi5dPWlwwvJjhceUrcavVelXLYabrOqcMR58JsrSRDgkp0dKokau8D4C3k/jD7MroKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675408;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YHGLPWzMY4sVpGyodUpYjn71o8cJRGL161GsvEWAIrk=;
	b=SDrzo1oUzCCoAnvpR70kVsg8yV07bjsM/FPzvVJ7omwyhqUZ4sR7LS57LbwdhQcEeDg8
	 QiteDrNUIeg7Ijmt3bUbCx/2vPpFjhWJ6dqkVjiA2UXiuLR68CQvGnOuG3+Fe9BqTVOB6
	 9RYvufhwqk054jFpfiKohNEq4xqPTkBDQKeMZJBvesRQ+lQyHSWC9Wu9Q/AQT3FcdYmlx
	 Px9m1zPBQJrVVPjWtKIEX3iTGvippyQ1Z/sQjN6BxlVXgYkeceE6qbCQQQyYavBgox+y2
	 +kkEaCG5JUD//aQC1mBX8R23G2N7DY8S/MT3aDy0n/SalP8K7ZlqfFOy4gBwEzP1muw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aa9TeFwj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A87606A333;
	Mon,  7 Dec 2026 20:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aa9TeFwj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 431C91F00A06;
	Mon,  7 Dec 2026 20:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675407;
	bh=YHGLPWzMY4sVpGyodUpYjn71o8cJRGL161GsvEWAIrk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Aa9TeFwjBcWA8NB33iJyWn/rGHKVLsWfFu2LhjeIiMRmgLexXlZ4fjig1QIjo7fcI
	 x1ZHU113X6SzxIvtgGdcu5XcLpNCFsYGGZBt41KNZUgm5vyW9YG4HFJaPp37AQ7MRN
	 j+RIqt57GbbF3An1qZAuWgVCNa6VwJG/ulQDQj+EJYMU/wsMZI1ERKNJqPz1FT+1in
	 9jz0v6asILLxFZrHuHToC+wPVIcn6bsgRetjMR8aXgMRKMyP+wA2H3JskanKh7JEo+
	 UrVtrNyaMlmVe/bQNwIP4E6kixE4fnX7QZ/vshUooj8THTlM+vHF9NVNsSdZ2ZdY4f
	 2Ab7Yd5E4n78g==
Date: Mon, 7 Dec 2026 14:30:05 -0600
From: Rob Herring <robh@kernel.org>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Julius Bairaktaris <julius@bairaktaris.de>,
	Bjorn Andersson <andersson@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: pinctrl: qcom,ipq6018: correct the function
 list
Message-ID: <20261207203005.GA3277381-robh@kernel.org>
References: <20261129175957.2591505-1-julius@bairaktaris.de>
 <bwzibbykmrchmxgjflj4shjw3slyrdycfxiqvez2vm655sz66a@t7253jg23nec>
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
In-Reply-To: <bwzibbykmrchmxgjflj4shjw3slyrdycfxiqvez2vm655sz66a@t7253jg23nec>

On Wed, Dec 02, 2026 at 09:53:16AM +0100, Bartosz Golaszewski wrote:
> On Sun, Nov 29, 2026 at 06:59:57PM +0100, Julius Bairaktaris wrote:
> > The function enum of the IPQ6018 TLMM does not match the functions of
> > pinctrl-ipq6018.c, which have not changed since the driver was added.
> > 83 of the driver's 122 functions are missing, among them mdc, mdio, the
> > pwm, mac, pcie0 and audio functions and blsp3_uart to blsp5_uart, the
> > eight qdss_cti_trig_* functions are spelled qdss_ctitrig_*, and 91 of
> > the listed names, such as cam_mclk0 and gsm0_tx0, are not functions of
> > the driver. A board that muxes its MDIO, PWM or PCIe wake pins fails
> > dtbs_check although the driver accepts the node.
> > 
> > Replace the enum with the functions of the driver.
> > 
> > Fixes: eed1015c4c42 ("dt-bindings: pinctrl: qcom: Add ipq6018 pinctrl bindings")
> > Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> > ---
> > 
> 
> I checked it against docs and it looks correct. I'll wait for an Ack
> from the DT maintainers before queueing it.

That's more than I would ever do, so probably not something you needed 
to wait for us on.

Rob
