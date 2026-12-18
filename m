Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620789;
	b=C+2xNAyNppQT4MR16T4WpwS9xsaFUdLh8UhKv30GHmh/uJqdcD9RhYfalKezY8iszhOR
	 eoe8VZMxyEyW6xwCzW83Yikj/m+mqxM15ppY6oYaTqMQ13gS0KdMBJ87ngI6zFw57IpHz
	 ZBX7QWULygrpUXnAnLKkEbT7g7vYGmWPrhDwgjwjEHqypz6sknHdn/q95HBZXRIhehMy5
	 uhMK4JHyDWveST2r6DHubeK3EE7bHNwKs+c59YM3OtnAJ9iKsG5zz6ZGIDGBuqzCW1HGE
	 Xc2E3hGge30O01JNG8l1L6yGme4J4Taf39vhMjONRw8JBvE0920yRUaSrBbI2hXZskQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=n+gLv4IvtxOprIHcRCm+5cdhDXwccdJuA4VfnVmK2PA=;
	b=Xmd7fatftG85lEGUOfW7HgZmukZ7Lt9N4FgeD+LvnDmEdcm9V/UaZkLMmGc/QvzJ8yaN
	 tJxbZvgkltKU+f2bEjVVVq3Th2bNipmn28o95VInr3cbG5guU8vtWSocOrMEa3plmrABt
	 9Pxk6gXWjv0VhWIMw4ifW6WcVmLIb7aM8dUmaXQLFc5D22GjbPx6BiJPO5EZNJ1CopVev
	 zWlKjw4IUvBewblNfltIPxyfXMXr/XtNjmW8l+zruF0uhQEj0rvVYH5oTGMhv5lNiw2oa
	 FpoUK4X0si6pz9lIzZkGiFNxagpD1eQkLk0NvUmbEWIwcAvls/0ybsw+o56ENvUCLWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFDngSLi;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D41606A331
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 19:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7D41606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFDngSLi
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1249998f8f.0
        for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 11:06:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620787; x=1798225587; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n+gLv4IvtxOprIHcRCm+5cdhDXwccdJuA4VfnVmK2PA=;
        b=OFDngSLiE75Fok/dBd77RnA/mamu04+CLfuIcEcXc/LSP3rrfCrwisU+E8N82ttxaC
         TNSIXT8gRGbF5k7kFGWhn8PJRvdFoaC42EZ6LvCLJhVW7g0GZ2h6WAto6XWWGUFIhDta
         Q8o4faUecozTkNVDKQWLu0A/K6vu275+afAqcUcmGhucY4IcTLWP5n0xJCcCBNVB5MrE
         YZ5+8Kf+jkv4882NDgivO/70Y+jcoOQkff9zFVF7uP3zEK7tRtyal77EW6ch1Dz8x8A3
         zxdm8cHszVjWvnZZbdfRM0schE5TSGtncxuWBZEnCeVDUj1Z34qyHFv2QWMo5/IsRxHq
         4Bqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620787; x=1798225587;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n+gLv4IvtxOprIHcRCm+5cdhDXwccdJuA4VfnVmK2PA=;
        b=c1e9NOgGF63nwAE1QjcUimfoW0iOsdRPUKUrE2SLxwTddPmoyKHWVirBAaw8tZsLC6
         x+BGj9Q9O5KKC2rrc72xBadDU7Lqt9FGfKKJs96bc1UX99wSREL9j8+R5bBBMnxHuO5Q
         seyPriVwXXC0DpPOi68PYnVriEQv0i5IRrWZdNfsx8GY8g/hBgd+2bCPmtHYUTyqYVAp
         cPd4H0ecjUuTLdD4BxqrtTdIw3d+PW1z8veIA88j31egzNGPJmEz9HisQ3pvgNu5kWCr
         44fuzr/mDgqokHrU88cK6krXIFMGNwwdm7jRNvVAsWUqGYIPi1zdcoQujiJK+2VLfG4O
         A2Jw==
X-Forwarded-Encrypted: i=1; AL+hErFUUMgATVjaCotDXLAIEIILeX3RGwnpkrxfYVziaGOM8+a6Zzi3PXsRXPtF+2rk5SYcPjWZilqftlV3@vger.kernel.org
X-Gm-Message-State: AB4q+uHNSsoh/VuTLyYam9uePlMdBR1JkwWTV4HRq2uo+wgcoGJxD+7g
	IPllkLmJNLIUfASO5DRixL8opdcw5+d7wGhQsQlOhdYwSu3dGEZIeZs=
X-Gm-Gg: AZFdTZfxuogrzVglYrQoQaidMrdDGJvQ07Mp9dSWJcgaZLK/oJjceVAlnO3UT2eS8dP
	SUkgGnGekjRoNXhC7AkB2FCCZjuAyY0m436cYNTYf3geTOveuHdeUKsbfTcdIOdBubW+oA1/fz2
	+na2rBqhbt7M/O358VZ00al8kOBp5qVwj0cPAWo4ijqP0o37gSsvRi2usTtJyxJ4PtQ3fKKslu7
	3IIUGciBNtHNqlSRV6gZmL58MkYcvRN0dWGvDo++ICh72EMyOzrJVCjL2TFC6Wd1BifP5XoN6Jj
	q88MoqdFteWm8NX7lNaUGkHEnYlHnqI2wQAZOGG24WALVjmiLsrbaXOGixeIZbXXT+XCCh+ie0Q
	K8LQV1EEe5GwEX+Pj2TaYEYeR68EwwesoArtyXtQF0AKDOOm29hmJje/gRAQM6WmFlh54kSeD1C
	4s3ncNxwJQEDS5ItfbnQBnW5BACYXIwuFJqyjS0/HCh9sdQSBFmtRo4Sr7MYAhbH5lV5J1jj0Kq
	hjMuuRw/IxL3qQaAmiOo1gtdT4++U/0cHNv3l+im3SLAH71elIJWMORkHmUH5QjS8MK+0ap96Ec
	aL8hUTStxOxtnPNPT0EalQMfpE5DdIXxudmDOw0fZfn410Tm9gjgu+yN7kw3cUYaZ04e8NUGIto
	A0y4Kje8m0ivpFs91EMnk2BFCRLNJV4scBLbY
X-Received: by 2002:a05:6000:1843:b0:4eb:65e7:b4c6 with SMTP id ffacd0b85a97d-4ec1edca97emr13163128f8f.25.1797620787113;
        Fri, 18 Dec 2026 11:06:27 -0800 (PST)
Received: from gm-5411 ([93.145.31.94])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebb679bb54sm15022117f8f.49.2026.12.18.11.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:06:26 -0800 (PST)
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
Date: Fri, 18 Dec 2026 20:06:22 +0100
Message-ID: <20261218190622.46273-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214204345.140939-1-gianfranco.mariotti94@gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-4-gianfranco.mariotti94@gmail.com> <CAHp75Vf3YiLVMyym+afyNOin6qYWgzk95=-ryboTZZT8orY+Bg@mail.gmail.com> <20261214204345.140939-1-gianfranco.mariotti94@gmail.com>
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

On Mon, Dec 14, 2026 at 09:43:45PM +0100, Gianfranco Mariotti wrote:
> On Mon, Dec 14, 2026 at 07:28:37PM +0200, Andy Shevchenko wrote:
> > Since there was no support for it, just use reset APIs and reset-gpio
> > driver instead.
>
> Good point, I had not considered the reset-gpio fallback in the reset
> core. That also helps on our board where the reset line is shared with
> an audio codec. I will switch to the reset control API in v3.

I tried switching to reset_control for v3, but hit a couple of issues
with reset-gpio. reset_gpio_probe() requests the pin with
GPIOD_OUT_HIGH, which resets the chip on probe and wipes out the
bootloader IO_DIR and OUTPUT settings that fxl6408_probe() reads and
preserves. Also, when CONFIG_RESET_GPIO is not enabled,
devm_reset_control_get_optional_shared() just returns NULL and leaves
reset-gpios unhandled unless we keep a gpiod fallback anyway.

So for v3 I went with devm_gpiod_get_optional(dev, "reset",
GPIOD_OUT_LOW) and fsleep(1), like gpio-pca953x.c. With
CONFIG_GPIO_SHARED now in gpiolib, shared reset GPIOs work with gpiod
too.

Thanks,
Gianfranco
