Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797209681;
	b=TNrSntxr9Y//zMeMkeszo2UQ00mh99RCMCwkWm3oarhK6z4P1aGiGsfyJB2ynfXlu+sl
	 Z+j+/Bnwcj4k1QplQNRE0ShaS1ipK1Ppr4HniQ2OYZvqxETzlJ4ZD96gSJYq+YMWDD6Gt
	 ii7WwwQKIIinjKMOdC1bPJ41lU6HMEEeAIF3bVf2SbMYdSPOrk4hBjYcN03iyHArPrxff
	 54ocGTOoxXLiSw5rthLXq6MYo9VRHe/PHjZqScPStQOxYiqXp14F3HLmVqv0fXt6yg2q0
	 GADNt4twF43wlJXFrNttJO86isDu3srFbD1/CZmJWTrkNFcxtBlOoHUKCU3yhq9Hlxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=lCWjogQ8mEd9nLnyHXrEO7blejCo79cFmCrRlVILGhI=;
	b=VM2ncqQrdiUoOQf1ZlUZO4TL9IdlD1XX7nZXJAARck51mFxuYmR33HbOn0MO8dMeVN3x
	 GWSKT1wVKuPkzLPIsfWNGLc2hCESkHm8tQkW7svDp+pP2enN2Rr/vEaZER3D4Wn92B4t8
	 wi36dExc3uw2jZUJmG0+VVZOObPlUneDdSfzicNvdXfvt7/N59bii1oYQ68RDukYsxHAF
	 J4auxWG0PQpSsMwRxaCQ/F6VO/pWD8zlqN1P3uT86jdeqGd6+3ralP2HtqciLnWs21Ryn
	 +CFFMU1Yl3kRilHDvexWmhs3jKm17o4diZELRzWZ1bHVmfH9Mz2eXvMlEXwxq1KZ/2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFvoV+F6;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE690606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 00:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE690606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFvoV+F6
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso525138eec.1
        for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 16:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797209680; x=1797814480; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lCWjogQ8mEd9nLnyHXrEO7blejCo79cFmCrRlVILGhI=;
        b=RFvoV+F630lhcfINkLUCDvU1pX+UD4vpCHEVbtWJu/D1/jAlDne0uWvOzJ6IYrGomK
         ksPQ/u/iQmZXhmiwehS+s8QItVVJK2+R67lwRyLkhGHwRSxb/PVpa3O4qw6n5Ny5cIHU
         hvpAXeoieWhCnx2+NiBwdEa5NMiXeaBY1RrQmyVbcQ7P8XPDWvvH4NtV39fF1O7Wsxdv
         ooaWIrMGbdVk3lbQlZoI5FhqMIghM8LLnRtHECmTfCQuMfV6xxzNlKhQYtWU+6xh6+Hy
         bMH+fXw1434zKuH8MogzGmswVDiPgFUQzd9eR37uMyVVtEAkYfGEqy+M8pVhQn4+yTjb
         dPtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797209680; x=1797814480;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lCWjogQ8mEd9nLnyHXrEO7blejCo79cFmCrRlVILGhI=;
        b=VhNDzDywiafayyYK+pHw25mxltyYA7TrU+oA4bbJRjDF+bTEccFrynVoRw36S1KWk/
         DEk/PzrstC4We797XAUqEFU8qYXi+wmjl1tmC9S5WNVSckYnGxYQKq2LnhRowevbL6b3
         wI6dztMK7piBvsEkrwWUvK3JEvHdjDz7VXkgMdrOpznsVDYErLGWeCGlw29FHCxoQRlI
         /RgiZZEeOPydXQRTAWWZ4YnVejMpUgS2t+5WQodFD5bXuS5IUvvUh476ZalsORVKqGyg
         JKRn7S25L2zJ0KXN/LgaTEYIgQPsseTjfUWGVQ0MINnLvyMwkx/yFEbNpXWFwgiIJg4w
         53Lw==
X-Forwarded-Encrypted: i=1; AL+hErF1uTSUDo1a2YVIqy54iCiVDo3TPkGW+/xA+P7AM6MFmkml8iq5DvNg0nUAdG12mHfojU2W+Sk0eDkp@vger.kernel.org
X-Gm-Message-State: AB4q+uHSXT2NpIlDcFb2U1VOJPS5Clg9hRMqO9RGvxhoKsx3Y33htNtF
	P/NVkGtlhv0DgvuDF4YDyGYANxfKUBwm65CLAxlWQd2JNGzcBaTGOdNw
X-Gm-Gg: AZFdTZee8gsR4bMZk0HurJjyDcCYJsH5Zo1O5K0HvA10IGlhv+MaeCLRdTsjeEtAiDF
	IELzJ6iTzwya8cywvaYOieOwy+JFANOW6mhOoxuCAd/ivsCAjQzBpvQTmtb7DvHXGvz0IArY0mB
	cMDGkfxAYKWhixstO6N4miaxR53q6DscixA4saMEmPoHnioDe2VCC/EI+DKvMNGtvbjDDViZIc8
	TWnLHQSzrIL/QlIE3nYCWt3duw1JOadgJUD3tkXUusP9oFKYJLVVBcixbHSL/u64+iMI+P86Xfw
	C1La+/OoHAK1D9ldoX+XYG7C3k9Wg18z9/DWdBMN+Prc8k6O5SLrHniy1ceiDlI2RSMMXHhxOJO
	TRjn6OeNti+VE4h54rh6AQS245TbQoYA0ufKQ/moJTgwWaDBLDd844JGvJu6QLqJswjCCQZB2xI
	Z+mOfpTNZmEOWY0FA6/0ReASRW/yomkqkmhtz5XqrdeYRwkUu1BHsLUk6dJ8dkA2qnO98o3LYpI
	ABJRsdc0Jzjof7nHJ/P3HALliusnuawUEFE22QTG9D0ibOWfXuK8p3pZJJhtXoT+2JQPXr13RDd
	3is+zdfAQYHF4cPwyYnx+4aQNy1oJs3UIvaSEYlwJaBNtFhL/kBei16cn0pmkwZCNvInc/uvDpt
	xIO14wsD5lJrYZA==
X-Received: by 2002:a05:7301:380b:b0:386:b0ea:327d with SMTP id 5a478bee46e88-389fc8044bbmr4904295eec.5.1797209679713;
        Sun, 13 Dec 2026 16:54:39 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:e33:288b:2849:11bf])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm21621104eec.22.2026.12.13.16.54.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 16:54:38 -0800 (PST)
Date: Sun, 13 Dec 2026 16:54:37 -0800
Message-ID: <64c9a25dcb18fd32d0172ac1172abf47@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Pufan Jin <cyan2254650260@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/6] gpiolib / reset: resolve GPIO references via gpiolib
In-Reply-To: <20261213185656.204894-1-cyan2254650260@gmail.com>
References: <20261213185656.204894-1-cyan2254650260@gmail.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Pufan,

On Mon, Dec 14, 2026 at 02:56:50AM +0800, Pufan Jin wrote:
> This series moves fwnode GPIO reference parsing and translation for
> reset-gpios into gpiolib:
>
> - Patch 1 adds gpio_device_find_by_reference() for OF and software
>   nodes, parsing the first GPIO reference in a named property on the
>   consumer fwnode and translating its arguments and flags in gpiolib.
> - Patch 2 makes swnode_find_gpio() prefer a consumer's parent
>   gpio_device when its fwnode matches, so multi-bank controllers sharing
>   one fwnode resolve the bank selected by of_xlate().

Moving the reference parsing and translation into gpiolib makes sense,
but I am not keen on Patch 2. Using consumer->parent in
swnode_find_gpio() to pick the bank only works for reset-gpio because
the auxiliary device happens to be parented directly to the gpio_device.
Any regular consumer on its own bus referencing a multi-bank controller
via a software node still hits bank 0, and the same
PROPERTY_ENTRY_GPIO() resolves to different lines depending on the
consumer's parent.

Instead, I think we should teach gpiolib-swnode to parse 3-cell
references (bank, offset, flags) alongside the current 2-cell form, and
denote separate banks with an explicit bank ID on gpio_chip/gpio_device.
Since software_node_ref_args already stores ref->nargs, letting
drivers/base/swnode.c return the stored argument count allows
gpiolib-swnode to tell 2-cell and 3-cell references apart without
relying on DT "#gpio-cells", which can be 3 on single-bank controllers
or 2 on multi-bank ones.

Unlike the one-way of_node_instance_match() callback, a stored bank ID
works in both directions. swnode_find_gpio() can match the bank directly
for any consumer and still defer if that bank has not registered yet.
Callers that already hold a gpio_device, such as drivers/reset/core.c or
soc_button_array.c, can emit the right 2-cell or 3-cell reference
without relying on consumer->parent. It would also let gpiolib-shared.c
distinguish identical chip-relative offsets across banks sharing one
fwnode, and simplify of_gpio_threecell_xlate() and
gpiochip_irq_select().

What do you and Bartosz think?

Thanks.

-- 
Dmitry
