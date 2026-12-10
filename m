Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796882766;
	b=XAbfLsTmt+U9ip4g7n15EODJTQ8eibtzcdDgPHfS57Smgwl5GSteCHcEw1S58i5ju3XU
	 mUd2DAghFuZMCdwZMA3fMZ/uZptv21a2znVmVksgmm97lq5NHZ9ODRADGF7/iHC4HZ8vp
	 U/JodErKfrAiMG6aNYEaXoq4BLfv10edPeys7qKonRmxhb6J66srQ4QjnkxjHE/CdxhBa
	 lebMSdHO04DleI/vlK08cv1TtQd4cUKGrV3wkyGGhrCQ2VoBGFxtfRufHCFNjZFyBaX7A
	 xiaxvpJGwRU7KmW+YEZibUDGwpnWE37Y/9XFGBZIeWnJibD5FkoqlRxeHTtc6scg4Gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=g7GuoeINcIet5ecMxaehSSc4+2LUVaklkXFUcqCrBME=;
	b=c6HkBMaxTWVHWKHAzeWkucC6hStyZyJBtk5IA8VZfApqA2TWvLQG6vn6aQeXipW5H733
	 nK28hZu9LGhL3EmgrgdO9RY6hLwzgtEG7kRq2VreA5L5JpiB1b87F9nmVKMJ4lD+cRRit
	 75F5/4dQ3NTbqnlEKSGA7ErYSzGcpY+SW+rC0E4KyGHJPoRWPX5Fm7GsYBj6J9l/LATcn
	 h1bPcQcVtj0whcGkbtBpsfevTTSm/iMl8A+cnUbQEsxPhNnWlvTRAtHM7R2wgvYHEF21n
	 z6195eHe7y/jUVbKhH+bGdt6ZNXx9RmrD/XijQrwSF9kIXheBLvavUYZ8Dg3172QDNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=nIaM8I05;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53FC5606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 06:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53FC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=nIaM8I05
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c553eed3da8so216773266b.1
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 22:06:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796882760; cv=none;
        d=google.com; s=arc-20260327;
        b=k8jWJDy43lB4SUKKrMrl/laE84tcElld4qhYqDYCfVX2gO/P6t1TwqbFIHjPmsQaT3
         Sl09zn3IQQDMNULXmZlezWKBJuPUd2KHBAqSnPHzxOxizj4yg1QTOoxaQxR2nLY4aZrE
         SOZ0tKsds2EEvHdEo7rP8o5vZQywH6dwYf0PucIl0CI5505pxkWaiXI7xCI6034wrtkH
         /cxGaznlWo7zKnNtzfaNJnUJEkL2W5gCPYz2+EQodnVLOfz8Z1UJrRsro5cOOMl43DA0
         40KxVUTdoUTQhvslxU1jXbGOyHKS07OOCcbXz7nI14FqQoMnhDMU98xw9eCAcsTFkksf
         aZEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=g7GuoeINcIet5ecMxaehSSc4+2LUVaklkXFUcqCrBME=;
        fh=3Sgamss3sRwWk14qWPIly8eQ7Nd6bzxSQSDnYAA/6qc=;
        b=kC/9bZqzdgLbOV+H/77m8GzrkOkHFet6TlSPZw01u2vRGFgUtOD1/XwW8lajo8t8B3
         W1SCt32uZX3J+2vyd/OAtatH8njc3gmRtWyVrzULUhRcl18qBnjgjJuTvJb7WGtwiACH
         jLu1YarTaFHKedlvaVQqMBLFu8ol2j8aUIbMGI16iDLljfVL62E8NdPjNHjIgOch8S+n
         kkAxppd1MiaSDUN2dfkxN14fLxYQfpYox6xo6jVAaoUO06g49+nC9XS378QHsgn5U8eV
         zfOVYpvmA9Z6D0kDp5/QhhKrPYctAHQEHhRFJP4U5E5gZHAKEb0UeHRu8ezCIRhCf69D
         MBGw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796882760; x=1797487560; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g7GuoeINcIet5ecMxaehSSc4+2LUVaklkXFUcqCrBME=;
        b=nIaM8I05uw6xmMnl1MVU/Lt9vJAhpJJZOxNeNelwV7A2kRItf7n/XHVagyjBdsKAkO
         7yAYDribC4oNsZIeh+s3KeRnGmzViS6oghSSf3ChobFe+IiAfNq0/1K4uEbJfHp7LVDw
         PWnsHiNYgNml2wgIQgGnMgxBp+SIkykunU8/9kXJCwZkCTR19zIZT1e9rvoZi8FGVrHD
         pXpJxhcPHWO3P/aYMwArcPB/7hPebN1auhqj3MzKImAZ6emY57D3J9/0dWZlU7y6QwvU
         ygD9dei81ntF0FODgw/SJolDh3MA83QFN/JWs19oi08k4mEvvjiGrV5u0H2uunf3vNkI
         3iHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882760; x=1797487560;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g7GuoeINcIet5ecMxaehSSc4+2LUVaklkXFUcqCrBME=;
        b=iv4ztgFEyhpYAOIJ66tZydala7AyFkNvTnW6tQWT269xIbBxi1+8x6trfKVAv+x6Rj
         WZA4bU9dZqEx1eDjTIi/EaylAyZZ3KWYFx0+L9uHwIk5GLpQw6MGi54+P04dBsZZIDm8
         4TIP0ZLNGEyyqKptddulXDCYVs+NhL43rsAyZnh0ojA4pRdbjCqqkoBXQlxHNhLZnaW5
         NQ37RvXt96hDhalboaAHGWGA43hgKD62QvuQLXMrHPvNEwWq7np9w9Vwr0hZG16BEQyg
         Kdw6w2Hg1EuT4ZXk+iLAbvF3Gtr1MB/PSWS503JIcmjQQzKNiOLEBIDmVek1mzH0ceJ/
         UT2g==
X-Forwarded-Encrypted: i=1; AL+hErGnkYymKEv1UYA+I1jpkqoZq8Yve+Apy3VbJxSyDMQIzRrmLyXEkt5UD+1mxydc782iItvilMF2BAXw@vger.kernel.org
X-Gm-Message-State: APuU4Z/O9u+ZlcfIgKY8pLmoO8Hjp5B7LVSHdzsDXTznR5h5CJTBgfgS
	DsXEDBomVj78dzdFKSRhd5oKQ5EEeOqZdBeX/g/MkCqPUuwJUTtNUsgSep6VrTlqwhGEjJCrwBy
	upC+UmBD47NYEogaalUGpPYg+cSaWFb9/CrlsOjH4gQ==
X-Gm-Gg: AZFdTZcz9lXqxNUq/W/DJ8af9G9pQK/XJQTMxa9oMnOc2UQdUhyocnyhFi9unMx9tAT
	ZREbJB3g/bZhbOLoWFXdn1sUhsmIky7J7WMHF9Cok04hyFY77OP4L46RA9TXJvSxkSt2Pu/bfdn
	AucBNVCug+6cYjUJ+GvKVvr3i7MGIDEbRn/EHCJkxYRcsPn0FZoMGIYT8pk8lF//5qWOTZLBHn1
	fi5aB5rm4nnOLgFEJuQAtrQY6IUg+/fgeQrCjSwQfCk2XIzh/eEdN6iFR+ciIqjCPhuL65XvQmQ
	mb91SuzKZdBkCgitD9vcNUGedmwL+2U5qkxF5Iqrzu0n3m98h14+gAeH0T9ii8VCVX4XANnKRuv
	6QjT4bBvblWZIC7Ntn5uUqVyn7BfXZL+qOXVoV1DYHsIAkk6mC26t0k0kPyjTyP4CsqxuTw==
X-Received: by 2002:a17:907:7294:b0:c46:8913:d89d with SMTP id
 a640c23a62f3a-c55965d50a6mr358453566b.14.1796882759746; Wed, 09 Dec 2026
 22:05:59 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-pca953x-level-reenable-v2-0-cc0431b9484c@flipper.net>
 <20261209-pca953x-level-reenable-v2-1-cc0431b9484c@flipper.net> <axlwCzshsLmEfqYA@ashevche-desk.local>
In-Reply-To: <axlwCzshsLmEfqYA@ashevche-desk.local>
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 10 Dec 2026 10:05:51 +0400
X-Gm-Features: Aa3M54rjtTVn-J7LoRT5jJFGq-5uMRND7rIg72qgDCa2N3HSPoluvpbt26CiL5U
Message-ID: <CAKTNdwHDvgXceeHi55Y4hB2CwqewsxWUCj2+KgWHm-c8x4geeA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] gpio: pca953x: Don't wait for the IRQ thread under i2c_lock
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Potin Lai <potin.lai.pt@gmail.com>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	bui duc phuc <phucduc.bui@gmail.com>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 7:13=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Wed, Dec 09, 2026 at 03:37:08PM +0400, Alexey Charkov wrote:
> > pca953x_save_context(), and pca953x_restore_context() when the register
> > sync fails, call disable_irq() with i2c_lock held. disable_irq() waits =
for
> > the interrupt thread, which takes i2c_lock to read the inputs, so an
> > interrupt that comes in between the two deadlocks suspend, or a resume
> > that fails to sync the registers.
> >
> > Disable the interrupt outside i2c_lock instead. It still stays off for =
as
> > long as the regmap is cache-only, and should the thread run on the
> > restore error path before it is disabled, it only finds the inputs
> > unreadable.
>
> Can you use disable_irq_nosync()?

I could, but it wouldn't improve the situation much, because the
interrupt thread would still fire and hit a cache-only regmap, all its
reads on volatile registers would fail, and it would keep the
interrupt line asserted. Only the deadlock would go away.

My patch 2 also relies on the synchronous wait semantics for its
suspend-abort decision and for avoiding a data race on the
irq_level_active bitmap.

Best regards,
Alexey
