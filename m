Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.201.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918229;
	b=ryVdgHg+DUNqTQgxF9aR6+I2J2sKaZLcly65IZCXjd8fW6/ENQ75EJoImQZZFFFmJBsH
	 en7lJ1fm59qBDwrFqUxON+HeGrrLPYY68mvVMq1XdJq3ibcsLHIntAi3IlDxfA3EHQBG+
	 76v7hmRTcgzuR0vp6XEjaeXSd64hBGJHBgWHNp+70rU0U936PtPI83hbEHX99cFb/g3WH
	 XjIlJCXF4ZNdyv/wVE92jYNW2/ymRK62Y9U7xYEcXD0fYZ22DDHwHKCCobc4Brig+Ym3G
	 SCz2lzrtQH53z7Rfw2gR83cNigW9zPSg9PY5LnnCOXjbHTetfqS1ijkksUkhF6lFuRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918229;
	h=DMARC-Filter:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:From:To:Subject:X-Mailer:References:
	 In-Reply-To;
	bh=n+efrGlkVRl8Tupy4GMXshThn+e/qPVFuA3YJdvb+RI=;
	b=a93Qcg92wc5WMMHBgLRsmYl6IxEHkmoUR0lK6nR/DoI1TdVwiUBHQf+yVYHJqjd8PI4M
	 3NMytJU9j5UiMnvnwHcqdJoXGU7y+xKfdTqGy7omko85kvSsWhRbxe2UQE+4zjNE9yXy1
	 KSgWtxECpJr8YlZXf6e98hT5esDwtXHQG7RxrCgfoFbicE/xaW0572wLN0axojint+g/o
	 MRzP31Z4welubpEHzN4Vc0uBsHugxksVRMW8iEnOSV5bQ69k1bSpJDsh6BJ6eeGcSRdzK
	 zK7QhmnqCdR+XJN9Jm+pav19+tgk/txeRzglunFNQ9cn9CKcOazUobxbyPXT8Ru6Btg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=walle.cc;
	arc=none smtp.remote-ip=159.69.201.130
Received: from 0001.3ffe.de (0001.3ffe.de [159.69.201.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D28CE606A693
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 15:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D28CE606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=walle.cc
Received: from localhost (unknown [IPv6:2a02:810b:4320:1000:4685:ff:fe12:5967])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.3ffe.de (Postfix) with ESMTPSA id B79C1626;
	Thu, 10 Dec 2026 16:57:00 +0100 (CET)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 16:57:00 +0100
Message-Id: <DNH6CIDZFJIK.18XP7RYSJRP46@kernel.org>
Cc: "William Breathitt Gray" <wbg@kernel.org>, "Linus Walleij"
 <linusw@kernel.org>, "Bartosz Golaszewski" <brgl@kernel.org>, "Petar
 Stepanovic" <pstepanovic@axiado.com>, "SriNavmani A"
 <srinavmani@axiado.com>, "Prasad Bolisetty" <pbolisetty@axiado.com>,
 "Tzu-Hao Wei" <twei@axiado.com>, "Karthikeyan Mitran" <kmitran@axiado.com>,
 "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>, "Lee Jones"
 <lee@kernel.org>, "Long Zhao" <longzhao@ambarella.com>, "Joseph Telaak"
 <joseph@telaak.dev>, <linux-gpio@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>
Subject: Re: [PATCH v3 06/14] gpio: regmap: add helpers to add a regmap-irq
 chip
X-Mailer: aerc 0.20.0
References: <20261209155314.2686390-1-mwalle@kernel.org>
 <20261209155314.2686390-7-mwalle@kernel.org>
 <axq8Pr82pi6mn34v@ashevche-desk.local>
In-Reply-To: <axq8Pr82pi6mn34v@ashevche-desk.local>

On Thu Dec 10, 2026 at 3:50 PM CET, Andy Shevchenko wrote:
> On Wed, Dec 09, 2026 at 04:53:04PM +0100, Michael Walle wrote:
>> The most common use-case is to use regmap-irq together with gpio-regmap.
>> To make life easier for that and to avoid code duplication, add helpers
>> to create and attach a regmap-irq domain. These helpers are intended to
>> be called by the new .create_irq_domain() callback.
>>=20
>> gpio_regmap_add_irq_chip() locks the GPIO line while its interrupt is
>> requested. This assumes that the hwirq numbers match the GPIO offsets.
>> If a driver doesn't follow that, there is one without the locking called
>> gpio_regmap_add_irq_chip_nolock().
>
> Not that I'm fan of gpio_regmap_add_irq_chip_nolock() but we may address =
this
> later (if it's possible to address).

FWIW, the next version of this series I plan to convert all but the
sl28 (and the max7360) to the _nolock variant, because there are
subtleties which might break things, like the one sashiko found out
for the ws16c48. I'd leave it up to the author to eventually convert
it to the safer one and just keep the current behavior with this
series.

-michael

> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

