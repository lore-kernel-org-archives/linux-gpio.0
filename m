Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797225806;
	b=aS/3Mm8f/cGkmPMObTFAH0jwNMukOZq/pQ5DGqrD75FqxJ5J1ddgb/vLI9z/9GGslkU0
	 kBxOgreJCpGMUoA8svejp7uosuoov6mRZ/NInPyO7LdXHw/XfLXcr+Ffx7wMJQvT288CN
	 3/FdvRBPeb9RaJGPm+6t9bnKcDD2K1PfDnCHhf+TgwmTpIPCEaxlnuTSXyqkJYU+HGL0y
	 MxDHXmrIbqf2xgSH1lalp6yYGnwXhtDcJMObZaEkFUzUjbj/S//aNPY3HTwcMMgpxhhZ0
	 4U/FSiqDZ45iL0PnaR5v/oYW6DovZ7qXUyegyZFw1d8Nkau+Z7knNnfrlJqnsZ81zBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kbMlNoN7wf9uCjfqBIwqdpmLd/WQ3GCuYnKk+H/sgEc=;
	b=KI4sXfpx6zo3CAmHZweOWSp1BbCxepjfWvMsYrA415vl23X2SVsN1ktzPTvzUrmgJRI8
	 E4xctZQvfo0itkdWXIyBJbj4BTx3up18Tv0mzWfQu2zWlZS2ZL9wK6b2cyYNGj3wz/PYE
	 bfOMvqaukG3jl1IqDR6na10+NAw22tFepp3rbARrvvfXY3lT/jc0C3lHkRe5gU5X4+lWU
	 UlBHbZCzJQI/NGvDTBSsYFQvOaURd4/0Mo7jqJryhKzS2bRtaTITJ0VxILHYi+8Elg8Y2
	 xVLwdBZRGNJ5+sNKrURiK1LNLQ1hLc4Pmk0JyvYZyIFKj7kh3uTep9oFX07H/UoSCtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=J99VTVi1;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE10606A329
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 05:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EE10606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=J99VTVi1
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso1920862a12.2
        for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 21:23:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797225805; x=1797830605; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kbMlNoN7wf9uCjfqBIwqdpmLd/WQ3GCuYnKk+H/sgEc=;
        b=J99VTVi13dgJ4Qpz7Q0WNLfoyXEpNSViyar4by5Moz7f4CtyFTDwMUnapj1NduFcI7
         bss+TlbuJSeQp1rgOObTkrwz7TnJunH39vS0v3CJYAn1uHn9FBw4l/4+GbBZ5DsHnqVI
         jNeqtv3srdGtgq/ngjUFDKLB9BVag1+lGEGHC+iLC8jJ6hhoyMSe3yD2Gxcl9i21f9m3
         O8MuHEhDB6coOGuIfAVsAppHraf6RNA2sBEYD7BQO3XznrRhvpr6tvsDjTNuT+Ik5IDq
         M71ElNZa3IhRPcvom4zmCkJ8O9s2T6jTfB/6FLVSwA3GUMBwkvLgTn7PPr8FcGXmfgl9
         8Abw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797225805; x=1797830605;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kbMlNoN7wf9uCjfqBIwqdpmLd/WQ3GCuYnKk+H/sgEc=;
        b=r/cLoY52qLlzYPab7LzALVxAnekAzE1JKaqwNija0SfOyW8K3Hd0nCv/a22U/si14o
         pSDddbH8nZa8T7Mx7vgm3HW0oXy2Ujo5lMgAUvDWna3WyhQWe4oLSBZU5vY9RJjFVgV5
         OqLW5/DMKiNDTajqLlDyNYceAeYy1hrUeHA8d82DEVS3rRsj+Pi5beKyFxjlsULniTZ+
         9YGo/UL39T4LHFvrdd2YQfj29XRfnYjUX60WJjBH5j85+3UYE+50tu96JUeXFv0aSCp+
         ufBzBgZ3rau7vMJHFDtZi1pY8ZXZRAe1thEa4A0e6XKe2Bpen9L66Gk72oIEZtaBaHB2
         Vi+g==
X-Forwarded-Encrypted: i=1; AL+hErFTNjqOFY7OsJA/65ziqRcakWPsS4vBzaOkFlIU8fj/g4MtuGu0YLJZVtc68Apro2UnA8LELZzQW/u5@vger.kernel.org
X-Gm-Message-State: AB4q+uG9ru4i+CbryOoKPuM77MmhM6oOPExiWCOa4TMZuCjbwqNCVQTn
	TjEHwVAPRNmWsMER3TXf3bA8u2XhyslZNr9kNgdrST/G3h5dHwkSzChSGk7xlh3uCcI=
X-Gm-Gg: AZFdTZf5pjfIOCNkRNPI13K7+Nj+MMhl1s4zftyQh3HfM9MoR0yREMax3bPaY2qmtoA
	tLGNH6dtrtmh/tGbUQoWHjQxts2KsFwTpsPP66QzC9NGvfIdrgwGuBgti8X2MFvgxOwD9WNoG21
	hNeILRjcuhHhcxkF7J0e2XMmeyNjcZcEzE1mYY7DXvZ9cg7jWESNYFCekEGxdr6uUe5lXzP17d3
	G816ZiYaLt7Zf+qGdNC1ZxKEfvtZzJDVoz/YPj3tmi4QfITTDdIZs0MZvXAGUsvYf4GLD8NSxUV
	Ri7E3iw9PnMfK58NwbRdpiQp01+LRCh5722LhKPW7uYcDCBM3iwSfaDaALLQ3oIA17dXi8jLOis
	Z2elBxfQRq+pU0F8s+KxVPiOUakCkIMnhAu30RF3lYa01jTikcGfPXwWWj8/n9GGe+GHECsqeJg
	doRVHPFX29cwm7X4P5SRw4ye2EaAd6/uUZirDL/xGOolU36yZqqzmqtHujt1PKWNVOxghp2ijey
	hjMWTXKNV9zUJT8jZcbBCmEdNuHU+uQDzRWo3Dhuyotj8Uuov7zYxwEU654N+r3CSGXPI+dt93l
	oito9hdnYseLWv5OCx+zL3KmJOxyKQ==
X-Received: by 2002:a17:90b:1cc7:b0:3b8:b73b:732e with SMTP id 98e67ed59e1d1-3b8ea0260a9mr4513753a91.51.1797225805198;
        Sun, 13 Dec 2026 21:23:25 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf508c5dsm15033803a91.15.2026.12.13.21.23.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:23:24 -0800 (PST)
Date: Mon, 14 Dec 2026 10:53:21 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Yuho Choi <oss.patchbox@gmail.com>
Cc: "Enrico Weigelt, metux IT consult" <info@metux.net>,
	Viresh Kumar <vireshk@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] gpio: virtio: use the virtqueue passed to the event
 callback
Message-ID: <ax99SVob0x2cpCBE@vireshk-B250M-D3H>
References: <20261213063656.1523948-2-oss.patchbox@gmail.com>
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
In-Reply-To: <20261213063656.1523948-2-oss.patchbox@gmail.com>

On 13-12-26, 06:36, Yuho Choi wrote:
> virtio_gpio_event_vq() takes the virtqueue from vgpio->event_vq, which
> virtio_gpio_alloc_vqs() sets only after virtio_find_vqs() returns, while
> vdev->priv is already set.  A device that sends a used notification that
> early (the spec forbids it before DRIVER_OK) makes the callback pass NULL
> to virtqueue_get_buf() and crash the guest.
> 
> Use the virtqueue the callback is given, as virtio_gpio_request_vq() does.
> 
> Fixes: eff5cdd745a6 ("gpio: virtio: Add IRQ support")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
