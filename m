Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281048;
	b=z7FC4B54FM+IPqroE8h2F7b/7eWp4As0gShMFi21ab4KRMpSHrD3muUr4lNVQRKUMhIa
	 BN8Qziw9bKC91jBgIU+guQX8Z7NAVB76Bg/QLhkIhpR+EJwBcRO36VG+g8y6Rq6MJw3Wy
	 F8bSZuMT1MJNAo6cCoyH/BrOvcNFsVOWoMIu/EQSqKq9hURfj0vsWEnwvUHEo1dEPuYoV
	 2wC52/wIiL5NKuSroi+G5LPWBQBhmiaoVE6S1I8tMwXnJiqq8FR94slrA1hvTCip7aFYb
	 h9isd2Hi24F5O4ILemm5qZOkptiaK+I7+5vWmugPyHf5fu7nS89ha64pLBP15Vj8cUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=prMBYYDD2hm0B5v4Q//8O9Cv2SitcmqPxIxE+WlJMi0=;
	b=ZfuvmxRss1uUAhCH7fu93QWOk1w8Vx+1VWJSlGflDyGl/CKrTsn17ZIIIJAA6KQh2IZK
	 ffW6azSekTBJuY59lGrQIoxqyHzhaHyR+ImCjbPwMJfQUdeBnVKtlGP3q4d3G+3WhLZMp
	 xvoLGHj2/4VByCjmsb7T+WAhyrF3NMrupmTXCXs4cO2JXIDIWyi2IA23NjtJ8RqjMMYpS
	 NM1XgymQa8SLVIaZHUmMQomD6weI7xhxWQ1B1eeeIihkVVY3HRvR6HUqEXssxTa3pC8F7
	 Oqu5/tEOy1zgADeAtSRx/YLk+h1vGVY9bp2JgJBVyPRKqW6G9cNk4nXPe+pnYsEIsyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqPhxHpj;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E34E7606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 20:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E34E7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqPhxHpj
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso358445e9.1
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 12:44:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797281046; x=1797885846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=prMBYYDD2hm0B5v4Q//8O9Cv2SitcmqPxIxE+WlJMi0=;
        b=AqPhxHpjc9sZLCS5z2rAXMjGkRq1SZOdLDHXHCKLsVyd0jgArrHYLQMkVFxtWwDjP3
         NN6LPrvUTytJW1kJJpisgweDQFR/E4j0bDS7uw9Y/4grj5Oajxe1r7Wpaa9fSvIiJ+YD
         CNdC8br65z9Lowil4uuqDanOdIqRqmA5hRGgzqFs1JRVQGc4uNKC295G495araGcK/ud
         cgBeDioU4/e+aOEjnV5jXoS/dYE2MV0BHQy9x/9S8i7Wuf1N0H60kI8X55l/6PoD09U1
         v7vfQyylXBzQ4mfoTgRJA5Zf4qluzmdV5LAujM2DHUEOuJWZPaLvdgD8RTfcAgA2Rcz8
         wKkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281046; x=1797885846;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=prMBYYDD2hm0B5v4Q//8O9Cv2SitcmqPxIxE+WlJMi0=;
        b=CjZ0dlXUBjhXprcvy+esIqWnNbV/+VKbF0fvDqvYm607SfgyTPVcSItWrLrWKvNph5
         qg3AJGIgKvhov3F27BP/nTkdIPB8Zcd4YJ1jBYkwwOd+L1FDJZb7vNEcwQJvEY3LrwJu
         2yNNwSLHieeWUY2LmoHDV9lsSserFjFvYinw2aGzNv+9IU0bdNCgj4W8GeUiRzWIZ7cr
         cuCQg/QFhvz3m4lfwdxmeuuBUQjNnYGBSyxKEC6YG39PgNlBsheP2cksyfCkqpcI99rk
         r5AX8g2d0b7MI6DU9e64x/8SMJ97vVcqd5SJrrHDaIpPGKg2Tc3zv7NmQgvj1cKCorct
         z/ew==
X-Forwarded-Encrypted: i=1; AL+hErEO7jIdOblEakZQYczFGI3hMDbpnVkAxhnS78pD+PxJaBUrXmZRi7U7xcW2N/a57Rsk6dMwxLa8gBNs@vger.kernel.org
X-Gm-Message-State: APuU4Z/lw4x9pY+BEHfJfHMXb8Ms2aoJ2KlTmG50Sii2dfT67+5dvLG/
	h/CmigITvmyTJdEX4A42LhS6HY+/J/YlHQ/LsdqdXXyCF04i4hukKOs=
X-Gm-Gg: AZFdTZeg6nIgLIPZrL6K/uqShmHEUFx678RyoHv9EN6aYska0ZYDcYeOlCwjOUaT+8R
	bDJtdxRuvx9fFe1lOCgjPUqc86BvebtqkM0NaQ4wxx8UHja52FjHo9QEknQ5L0PBtZxhAyUGHDk
	HyRcuQAKueimEd+Z6r30M8Zk8vX4n69tFGpcdDPemGW2hUuZ+BRj9pHxQ27fsAtA8CzakopLEsL
	Otd87nxiCDvwFlq7HfpRQoosWKMc/g0aLi6HE/1nbYYrR5/Bv3QuOrOcDPyVPJ7dLiV1pk03IDo
	WY8L3D6t4jaTsZDG6M70GoXKkbbT+iN+4w3MVo9IhmXbOm+KF8Lt/wLBryKxXee9GcNOZkQ+5b8
	Jayl45Z6dtGPHUFsdBpk9ysgdUTK/5yf6pqmIETjqypM1EirrIlWc9sf0QWpTP5T1aRS78zhn9O
	zTn/0BQl0TgqG+Y+9iciVqe8P9woNAFmrCFbEYwYBt/Ocuy3GnF0RApzTRMcErLP9GNnmER4iui
	l8cyNMtNaoYxH9NzNT/dZWBtWgB/Fqznm3ArlXXlI7LtrMUI0sc1S5MO2s97yZvVxtnxxtjBNDj
	+gady7Qbaa6XTGmXT4I2lWtFPH2BQEA3nlZlLWsIMi1PgtGVA8WQ93wSfJ4zKZhA2SyEfRwf
X-Received: by 2002:a05:600c:3b2a:b0:4bd:84dc:6b3c with SMTP id 5b1f17b1804b1-4bd84dc6bd7mr65342555e9.27.1797281046349;
        Mon, 14 Dec 2026 12:44:06 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90186db3dsm345371f8f.3.2026.12.14.12.44.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:44:05 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: andy.shevchenko@gmail.com
Cc: brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	francesco@dolcini.it,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linusw@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mwalle@kernel.org,
	robh@kernel.org
Subject: Re: [PATCH v2 3/5] gpio: fxl6408: Support optional power supplies and reset GPIO
Date: Mon, 14 Dec 2026 21:43:45 +0100
Message-ID: <20261214204345.140939-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAHp75Vf3YiLVMyym+afyNOin6qYWgzk95=-ryboTZZT8orY+Bg@mail.gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-4-gianfranco.mariotti94@gmail.com> <CAHp75Vf3YiLVMyym+afyNOin6qYWgzk95=-ryboTZZT8orY+Bg@mail.gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Andy,

On Mon, Dec 14, 2026 at 07:28:37PM +0200, Andy Shevchenko wrote:
> On Mon, Dec 14, 2026 at 7:06 PM Gianfranco Mariotti
> <gianfranco.mariotti94@gmail.com> wrote:
> >
> > Enable the optional vcc and vddio power supplies and pulse the optional
> > reset GPIO (minimum pulse width and recovery time of 150 ns according to
> > the FXL6408 / PI4IOE5V6408 datasheets) prior to initializing the I2C
> > regmap and reading the device ID.
> 
> Since there was no support for it, just use reset APIs and reset-gpio
> driver instead.

Good point, I had not considered the reset-gpio fallback in the reset
core. That also helps on our board where the reset line is shared with
an audio codec. I will switch to the reset control API in v3.

Thanks,
Gianfranco
