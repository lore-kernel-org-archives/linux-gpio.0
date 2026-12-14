Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281690;
	b=yRZme7PbKnVKijwJdCn8QwgB7SLv2me5y8kLksLAmknkacyen/bjXHXk33+SXT3Qd50Y
	 KJ2rg5sPUl3VK4S+u0LXqoca9uJC+HbnXbzE95I36dgFxpWjVRGg59hSe2CRIsKoEC4bq
	 ev852BTT+QAWePrftyHXj0ViI07udQeXRAdhQtgt0x1C/vs8Ps/o9XjdTc8CE6rrN4+1X
	 9eZUHyUpRu6xdWT/V3eCuSFpmCPCep0ets+e+ltqTP83p7kWmurDp3gudfszMhiVGjnLt
	 7iDQoeBpttTad8GewwXadPH217uUPRTK3Ae1S+I/MM8Q1bibvjKbetshijstaChevkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UoGCXtY31qQRDc0rYgWZzqHe3Uu3RO2vsvjCKnpNY9I=;
	b=FAF/WeWlDG9gxgurPICShBQpTxNFNsQBP0ylSQMsWLECEUkB7QaPFYvU2RFF3ReXkpXF
	 vLKZnXkcEfh/DFCR4ZrXTho+VFHRtajxG8yxldmF79J8PP4xA66sMVKdZceoISn3VvMgs
	 sEYAJMINJnk6yJLBb4xbv0hlmg2gQOqBYPq0cw+DO5AwdNOLSoGec6UQDb5zFJv+ryr3I
	 9UIc+xoKbW3NO8/NGBTqbgEksKZA2WXEMWf5CbyYGD3kMfmF0cCKTqpg15U+v74ZVxoxn
	 6XL5mUxhB6jEq6Vkfyqo4RFOzYKpBtSf0ZqEAmN0dAxqShPZpYEGsgxvKTYxZpNri+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P91RaZjp;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C07D6606A682
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 20:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C07D6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P91RaZjp
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so486415e9.2
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 12:54:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797281688; x=1797886488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UoGCXtY31qQRDc0rYgWZzqHe3Uu3RO2vsvjCKnpNY9I=;
        b=P91RaZjp5tkQMesoWa2BcsTvZGPvikGiADW1l6je6r3pFtSV/6vwXvmSVY6rSNYlSm
         Ywnf3vdM4/tMd9iarbRsiB9SfFWlejTq2zVIBYnrU0rPIjZiJeRvKa1J3131gVC0JDaj
         vNGNxl/NtS/kYm4wG/9oHUc8DmRCb9aMEmL+YKc9SYCXTOpC0hVXpPGP+2fmxY/w1dQJ
         2gdvzCPcdPWzffyE0BwUhatT+mOOtD/1KVPggHonzhtcvZe1e3fr8sphE4TZhAUHmwGB
         s15ZfpCs0+kFn0W7mEl2LqzQaS+hgAUQ8nNWgiskTSvxDo116kSk8zDqIK0+sI2rzOzv
         xopA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281688; x=1797886488;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UoGCXtY31qQRDc0rYgWZzqHe3Uu3RO2vsvjCKnpNY9I=;
        b=mJpD19R3yiA6vVNpu/cjHV+FD7F6XX3oF7oMsb7TRy0Ldz+nz64VYJTgTnb+P9WL7V
         EbNAEIm4cy8k3QjwLNuMI5FkKL6EOMOPC35M2I7KqcnDjUVcWRSt6jU2ZSH/54MbOLOj
         EU4qLc6jfWB4yIbUd+qgwTaUb9+OmVxZlUEgsFqnMaZNqeb/TzhOj2RKLU5YWNZv7+bP
         qldx7c341GE47SPmq3vYJObkSBSe39FoWdlDDqcldHuZCl7BAbuOXoBWD/rBWMK3qMD7
         V7ALci6RgUflamWtmXFODSPlhlnVyb8l1GvfaYAzx0Jk3YIZPNtK7JJP7E0XjL6QK5SP
         qHOQ==
X-Forwarded-Encrypted: i=1; AL+hErHZPdwd5d7RNgeISg3Cp5tJ9XWYj9J8RBA+qQESROwewkMuUbKRneHdA+InBt18sSfvbWBE+dUl2+oC@vger.kernel.org
X-Gm-Message-State: APuU4Z/fix+brO/t9pyQix0kGfrcOwVH1W4xplfcmG/9AGS9JsNkI1Ye
	ZWMjV5ivMVx82jD5PDik/HNpidv9sy6HdHtN0wTocCjBvVBrgG0QM5v2EMlYovQ=
X-Gm-Gg: AZFdTZcEXW+bF9FhwO559goNA/lbEAsp/vM3MgW3jaLQS2JTBmL1d7ZFu2IFvmUpxHW
	QniaKX6F8fVB4UZzTkqMQ5Qc7VR9Fhen3ThtDuSj47+zSWnISWid24STrx0HCkBkEreAw5ZjgLb
	yrrhKll2T+3AgqOEEiY21jYKbKVIoAvIYyT3v/e4Oh7K3nLCXLvQGe/ubaJPiJVnEGYnuLx0zHS
	t90i3irnxneRHdSFPyTop2eELnXxbLI8drczSoM4RmBh98MUfZglnAj4NAt7ike3RvjI/WT1DBU
	FkSAbUUliyfyMx4ki3w9SMg4Lke8tgYtgBAXQ+ulbyw5DyjNED8P5ALP+OdOOKSh+OvYqZ0Qa0e
	gyNhOSj0KCfzOJeYV+VG8lHb1G636GnFVdy9jj9ZazFeXUmVb4kDUmO+i88/xPB59Z9qxtN/Z1Y
	T3TyWKH36CU6/te/OwUbohIMcDMZCSKruvJdfucRomPJNJZVoRNS1aY7mNvOu+t/7IzXCgNKGo3
	R8z754QNXSjjDlEhu1QfKQ2cO0ORLVpriEWh848AO859DTaJ6Bu7MHDgUOOVefAu8dq42JHWGeu
	vxP+M4kSfedc9EBQz0Wb9IucLl0CAuCAijEsawSYIwnV6xf3EZHaZ0AL1g34zwMK0twzuEn4
X-Received: by 2002:a05:600c:620a:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bc549a0ec0mr100708965e9.17.1797281688132;
        Mon, 14 Dec 2026 12:54:48 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd80859f15sm53162835e9.0.2026.12.14.12.54.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:54:47 -0800 (PST)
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
Subject: Re: [PATCH v2 4/5] gpio: fxl6408: Add pull-up and pull-down bias configuration
Date: Mon, 14 Dec 2026 21:54:39 +0100
Message-ID: <20261214205439.141980-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAHp75Vd7eSK2ArEThxbrPY-wSOfNZR7MKjCcxURoW_Xe-KH9UQ@mail.gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-5-gianfranco.mariotti94@gmail.com> <CAHp75Vd7eSK2ArEThxbrPY-wSOfNZR7MKjCcxURoW_Xe-KH9UQ@mail.gmail.com>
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

On Mon, Dec 14, 2026 at 07:30:35PM +0200, Andy Shevchenko wrote:
> On Mon, Dec 14, 2026 at 7:06 PM Gianfranco Mariotti
> <gianfranco.mariotti94@gmail.com> wrote:
> >
> > The FXL6408 and PI4IOE5V6408 GPIO expanders provide per-pin programmable
> > pull-up / pull-down resistor selection (register 0x0d) and enable
> > control (register 0x0b).
> >
> > Expose both registers in the regmap access tables and wire up the
> > gpio-regmap .set_config callback to support PIN_CONFIG_BIAS_DISABLE,
> > PIN_CONFIG_BIAS_PULL_UP, and PIN_CONFIG_BIAS_PULL_DOWN.
> 
> Ah, I don't think this is the right path to go. The proper one is to
> consider this as a pin control + GPIO I believe. We already made a
> mistake with gpio-pca953x to not converting it to pin control at a
> time, and now the burden is much higher.

I used .set_config here because gpio-regmap recently added it in commit
ab91ecbc3224 for this purpose, and the chip is a pure 8-pin GPIO
expander with no pinmux or alternate functions, only pull-up and
pull-down resistors.

Since gpiolib already handles GPIO_PULL_UP and GPIO_PULL_DOWN flags from
DT consumers, hogs, and userspace directly through .set_config,
registering a full pinctrl device and adding pinctrl DT bindings seems
like a lot of overhead for just three bias settings.

Thanks,
Gianfranco
