Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984527;
	b=XPHR3rJfgj/0iwedvcb7aDurQaru7MTOXG9YlkSMKxq+ONfJgw9TzMX+LbSx953tlyN8
	 NavMKqGd7UXjb6DseTGZ80azcdIu0MqZiJLiUUmK6/F8k/2UOS09S8ELm17uYgDsDDlIY
	 xKvZ5qdMYPvJ4y8IJ/ZZqemPQF1GZ0mUjQ8yrt8yhZFOM4u0RJ4Z9vlZSnVfBCR3ARdGK
	 7j0rlqKaltqqezaTwOx3o6lo6dzhHSqk9gV4mJJic8U5v5vDvkf4hjaoGlRsei2lCChdW
	 u2XxawZW0FnohKVqiOXLzvIrNY6qZE3ksb04b1zowCuj+cffvEzcG/iBWUDRCOW/PEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984527;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/AyZPKF/dRrePpToquIt9wR4BI4fJUXHqx9IYhssE1I=;
	b=Rk8HHQ8LBfydRsFMUi8AsvBoIEzk4ZEOMwBMhL1Z0Y9vdsklFCRjJRoYwFE4NfSc45uA
	 xlbtaTdAVZSHhqFsDEv0fPiKkDciyAFkHiZe5w7l1+QiEHdZc8zizsmNSOGv0mViii0o6
	 r00liI7dtqZ0i/1L3VkW0R1G9/rr/GvDWR8J9aapTAPWppgiQFzcNMP3cbgCJ0ccQsNZE
	 e6eTCsyFrmWWASffURRj38NEtin99Rc+v1gGquuiEv/9kngfoB+wuFe2YBz8tjQx4mTq1
	 9v5lTopj18AjiacE+JluHdTdlv7C009bUwyJtHf3Rvkhx9FbIi6UfToZ5YIK488o8sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+7Z7m5O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 61133606A31A;
	Fri, 11 Dec 2026 10:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+7Z7m5O
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 19FE81F00A06;
	Fri, 11 Dec 2026 10:22:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984527;
	bh=/AyZPKF/dRrePpToquIt9wR4BI4fJUXHqx9IYhssE1I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=D+7Z7m5OijUpcEZB4R47RuezwwAoYEvSLxWNXtGOS4nhdIKmKskPE+DwvHhs9toGu
	 MaGGlF0L6qczHtQ0IZj9/s/XMPCWS7F8nsa48boG51HHZtEZYrM8IdkmiA+CJfPhsd
	 JA7+A4CyNfYLjLCPMJdzOe5LXyo8ajCFFqq6wPB2wKWcSpUN4KtaLn59OkSHCgpuQJ
	 3drQ3T7IKQiqOFmiWQ/JmD1wBUtzLy+AtYK3uLcQoODrBFJNhw2DptNoUCtKCY4lsI
	 iNTDGBJmk0jRX0h53yi3PJZy4d6x067iiTySwsynbuVmDhe3uNbJVAIIqSoROG1E/N
	 hYPlrbRBo/PBQ==
Date: Fri, 11 Dec 2026 11:22:02 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Pufan Jin <cyan2254650260@gmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Linus Walleij <linusw@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Krzysztof Kozlowski <krzk@kernel.org>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/5] gpiolib / reset: resolve GPIO specifiers via
 gpiolib
Message-ID: <mxzhddf4yanh5cmpfrjlcxnegkznozg733zc3b6dkwnyclwlii@gozam4ynbyip>
References: <20261205064355.137581-1-cyan2254650260@gmail.com>
 <bzfl2kte6xd2jhxskzqwnfjzclkrarnjngfxilijusxjfba2eq@cve7m3udcghy>
 <fbffb4c3-4980-4c7d-b57b-f9690a6d69fc@gmail.com>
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
In-Reply-To: <fbffb4c3-4980-4c7d-b57b-f9690a6d69fc@gmail.com>

On Fri, Dec 11, 2026 at 04:15:40PM +0800, Pufan Jin wrote:
> 
> Sounds good. Moving reference parsing into gpiolib via
> gpio_device_find_by_reference() also fixes the Sashiko comment about
> dispatching on the consumer fwnode rather than args->fwnode.
> 
> For v3, I will rebase onto gpio/for-next, implement
> gpio_device_find_by_reference(), address the Sashiko findings, and add
> KUnit tests in drivers/gpio/gpiolib-kunit.c.
> 
> One quick question before I send v3: should the API also take an
> unsigned int index parameter, or stay index 0 only? I will also wait a
> bit in case Dmitry has input on the signature.
>

Index for what? For multiple references? I think that while we have no
users, we can stick with index = 0 and - if needed in the future - add a
new function called gpio_device_find_by_reference_index() that would add
this parameter and become wrapped by the existing simpler variant.

Bart
