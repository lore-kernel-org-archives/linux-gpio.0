Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201600;
	b=YpSP6Ntvjv5gYw+SG4F1p56gySkls40sB+ZYJZNeXUXgM+YI07zOZF1IWEpdufphkW0t
	 4FEmBbwc/W+KXh52B8UvFbmd4mAe0LJyFAeG7u1AD7yZw4Lp14UofM3Edhu9DpCzAE2A2
	 8+7cs1NA185nb1tACeQhmzmsSCoEXVEt2IbEe2Mj0B8BcHJIXBN86DskGsM4zQfCzLkd0
	 vf5xldRGd1HDQDX+gsh3AcLbdFIGyx8ah5PsARgozCOgiD2VsWOnfIRtZzKwLFRrOUUIy
	 3HNe0uPzf7kfJUmSkVPQcdmCKhI+yqcwaznKEmVQQP8yn0OuEdTAKB79HvjpKGZHGQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201600;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4T3js2VmrpaUDHGuEDfsVCeeaoM6sCGRLioP4vAI7Oc=;
	b=vqtMK2cvnshIeXmusMtAmCcnXy1UmkfFcfEoXkh0yLHrMgXAuVbmZLxsOIqUeaV30aCy
	 FPdtbFusPnhAANjMl4qVIqSWUX9UQib+66+Y/r6XcR/wnDvKyyrubgGuSxIp3f2peTl9t
	 zWA3o7kTrzd8nfVxlVHOLtcUHPbGnFr4hsDkkvw7Zf4PvV+a+6pOcHTJhDZF27qVAybaV
	 /nGcgW5Ydf9NYtFMDoCDBcl/oOtZcVcfaRYFNhhJy8S5WNVVILbLW3o5RmDMGvRzFlAVw
	 /YvEsnH7uR2nsIXN/yJ5jcX0Aw2obx1UvpVnUjdUoNkfHdWd+BZAv2Lv5P4IdrQr/eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BqOR1/9L";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8CE18606A68D;
	Wed,  2 Dec 2026 08:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqOR1/9L
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id F10911F0089B;
	Wed,  2 Dec 2026 08:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201599;
	bh=4T3js2VmrpaUDHGuEDfsVCeeaoM6sCGRLioP4vAI7Oc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BqOR1/9LdU3mY6rNx5z0mUjRwq/s1fquJ03KRHHeUP7GcY7MtKO4gG3ze9EyIJpoU
	 QNiz2464QcBqJaCTnxD88S3WRFYybojkt6BujkZs5qba2Vzjj18pTjnOQMBmdED/LV
	 nfFm8koIc+UIletH/taLg3rhcOpP3FGwMKkGPVLVxk5cpPfh5Kr+CA64Z2t4J1RB5o
	 vUgiIdpQdYr6jtJ8GKGNAg1SI4xnDngrUUGCvo9oX7+sC6wioBAys8yr1ADxI64t4P
	 9tYoCtRhea9HSzcMjOhmkRtO+Vtvuo8kvfZdziNsy07pGHGAw9MB5pMGFT0t+eRpbP
	 Itfdyr9SQkzfw==
Date: Wed, 2 Dec 2026 09:53:16 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: pinctrl: qcom,ipq6018: correct the function
 list
Message-ID: <bwzibbykmrchmxgjflj4shjw3slyrdycfxiqvez2vm655sz66a@t7253jg23nec>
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

On Sun, Nov 29, 2026 at 06:59:57PM +0100, Julius Bairaktaris wrote:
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

I checked it against docs and it looks correct. I'll wait for an Ack
from the DT maintainers before queueing it.

Bart
