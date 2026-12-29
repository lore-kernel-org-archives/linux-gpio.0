Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798568965;
	b=weQ7QM/ArNvuHZifiKuJZqDlUzYZefKkpjH3B8aVtAppogrUxeLDI1hpVg5+JRHSgd6O
	 tx4fS2j1W4mM+ISEG2OOBkHjw6f/Xy7+pK0dXP9l3Ro/b2GV6NoYnlq8b0iyt2Rzewtz1
	 LIQhYtadFJOVcV6vn4Lo+vsSYNTJTUCOoSh/OMOs+sLHadQATW8W+r9l9Z/rTlLVwUNr0
	 JSGFZ2WiPnP5c6zNhkGHl8ePknqSGugKU5Ay791plWf8tm3sPZwiDBMTUD4yPm5r5BPjt
	 TZJzF0SK+lDoGTBnjtVWVvha5bkSi0C+I3HAoxufkOpXpAw7IR8B41vLZUv609utfzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1bSsBf5OK0884fu5KIqOY4RCMzbgtulubVKmCIxSPOw=;
	b=l6AH1f2AUVSXjO9nCc9RitODus7d7b6NIBPnen/sL/ZQDF7ADcCR/3STB11NwtB7jkU8
	 OD8OpqAQyxluG+v827pqnnwQwUOTw5hV4iCTWTAu4FVmN/I8WP8HAvm3F6SzDsCFtCyz8
	 fFzTNOVoBnIxVx03mYflCrjJyVVvrF64GaRN5N4d2B5GZNrM4k2OaXI8VblL6Xdgt5mG0
	 ieefg/gTOcSZ9A0e7G3uJ6vK3QnBqPdMK0rP6LBY7c8Gb9fUsgFO6JMiZLg0524/tgeso
	 au5+P1ZxchZMPaisKJlFwP8mIBhkwi1wH1TMV9BlCJWTn7Sb5OtR0oW4uUE+9yGteqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cykian.net;
	spf=pass smtp.mailfrom=cykian.net;
	dkim=pass header.d=cykian.net header.i=@cykian.net header.a=rsa-sha256 header.s=google header.b=AZnDFrxd;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568F8606A31F
	for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 18:29:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 568F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cykian.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cykian.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cykian.net header.i=@cykian.net header.a=rsa-sha256 header.s=google header.b=AZnDFrxd
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-954596b8e8cso690027185a.0
        for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 10:29:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cykian.net; s=google; t=1798568963; x=1799173763; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1bSsBf5OK0884fu5KIqOY4RCMzbgtulubVKmCIxSPOw=;
        b=AZnDFrxdnx6y4Q9hPLOlcCW4OQsyTfh9HGFnNynZvY5ILAbYKMcTFt1RSpBXqhLQdj
         bbgBizLvvCRv0lWur1QfzLnbu+uAhGHiarrEUeXfLHFuWwL78UhCudsq3fA+064BFTZc
         wGIDPLVieP+JEJOFNZJQUhs6Tu3v9HrP3NSP0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798568963; x=1799173763;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1bSsBf5OK0884fu5KIqOY4RCMzbgtulubVKmCIxSPOw=;
        b=rCTkg+hvC74/hhGE0fDdz3HiALl4bXwmWUYpQyOU5ApXPSfKu3v4JdID+AGuSqqMO/
         JdKLD/+y/cZgA7K+1pxpaLfQlb8rQpfsr/eMDdxXe7+q37B6d2NcUrbyCFhxQ94KwVOJ
         Tpt5tyKipUP53guywMWnQ1g2r1GXg10ocKbp8UdmrPjZ+HIzEvcZSg7nlkwWrGePV2Dp
         m05fjzqaxZ59JTxCkm9G8GorIq6jPPvHWE61ayObWDk3bl0Hd1t+g25okSHT6GuHADgN
         949M2+DrOisxxM0b9LS9ff4SEdpVirCLBlFrCf5SwArAqYp9j6QRyDIf/Ri4ws4vXhvX
         +keA==
X-Forwarded-Encrypted: i=1; AL+hErE16UjFOOKXMs6808sSDexjVpYmiS2vgWB+jkh53QN/9YMIVvbVUboWOKXO1Yc9ZlTE/MYRhPr+7hEa@vger.kernel.org
X-Gm-Message-State: AB4q+uE5m+2PQ+YMuBYVSqZPPj/0qOKlo8qtKLJYLhHlzVSoy6MJLf0L
	FJBF4uckbnYfMp/jrSK76ex9yL20euxSVX8GhNuqK6ikenYu/QifSb04usOGmVx3UeDwen4PL2h
	iKhVrMQ==
X-Gm-Gg: AZFdTZdAg5gnJpRA2cDuQeZ2iJ+Df/X9HDZegIpvE6AonmY1TCiXbHJNMuYswVcT1T7
	fsFFiLgKg0w3+C66LhVERX5lgrLxIQOyaZXWO9VDS8lDbh7r10Tsahh1qZBOHaocic8rMxWAiME
	PQvuNT618BBfH+x3SLmGeJsNLy6JOwE2ZRzeiPGC7woBSVCVccfLn6fN6KTu6EBLx25U6S3rWkj
	2IwpVKY5cL040k6TR9/X2IG7BgygM64V4gm2fTVl6ez4IU8mJ2gC7E487c7m6IByHMgqnDQbD8b
	jFzVKqSyfEwzY9/So4H1ZA9KKSZ6jZgu2Ode9jlMHlEAOmJpDmBCY7+c/gxmZ7idhLbYK+oU1uA
	IwZ7u83UwIGaMpYm37CbPo+9+5Gq1Tw7BqEbtGu+hhxs5LZu449J+qLKxNxN64+PlaUmUUOl9+0
	n7xYc+fejfxLkzeAb0w/9U3jE1QegRbp/nhMyjfGEBVrJtPKk/WPfoiIIj26uuwNC09NPObqKxO
	xyOxRWSOWdBPenpLG23af9Br9EirImw8FIxYjoXDW7Be9kkkuHummguoWxO0ZszWCjpgRJoFJWv
	HsEPe7efCHd9uj96hlbKltv/GnW6evT4WtUAU+9v08oipFiGYEMzoAd9lWd+2Y0SbPjWYDpeLXn
	/WfM=
X-Received: by 2002:a05:620a:17ab:b0:954:16db:36e8 with SMTP id af79cd13be357-9562c9bdda9mr4703831485a.48.1798568963102;
        Tue, 29 Dec 2026 10:29:23 -0800 (PST)
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com. [209.85.217.44])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-962d9807ae0sm587509985a.7.2026.12.29.10.29.22
        for <linux-gpio@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 10:29:22 -0800 (PST)
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7dd7673d449so2830943137.2
        for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 10:29:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErELhEy9DJ6fq2DLMoIy45Z0jlM3JskuUQi+2263Ph/RePaUh33dWpQNHGDNFS0WRekP8HXr32dnRGAI@vger.kernel.org
X-Received: by 2002:a05:6102:b0f:b0:7d9:19e4:3878 with SMTP id
 ada2fe7eead31-7ddc00599d4mr7510314137.20.1798568961958; Tue, 29 Dec 2026
 10:29:21 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAARcAci8kyjyvHybfYi+sMr91JqOCDkzpGPed1E=GB9ScyEc2Q@mail.gmail.com>
 <CAARcAciDCkQs1xnzAomxO6D9RWxSyiWBrFnb=WWoNv9SF0oPgQ@mail.gmail.com>
In-Reply-To: <CAARcAciDCkQs1xnzAomxO6D9RWxSyiWBrFnb=WWoNv9SF0oPgQ@mail.gmail.com>
From: Bertrand <ba@cykian.net>
Date: Tue, 29 Dec 2026 10:28:44 -0800
X-Gmail-Original-Message-ID: <CAARcAcjUhKrr0Rn7h9jKjJckwmctwynGX6XVed9x1dRCHXmnAQ@mail.gmail.com>
X-Gm-Features: Aa3M54q2ktpU09hlbP5qv5X6y_X_9oT9w2A-4dvpIXUFdfP5980s_ljLi6ONG60
Message-ID: <CAARcAcjUhKrr0Rn7h9jKjJckwmctwynGX6XVed9x1dRCHXmnAQ@mail.gmail.com>
Subject: Re: pinctrl: cherryview: INTMASK accesses fail under chv_lock,
 I2C-HID touchpad IRQ stays masked
To: Mika Westerberg <mika.westerberg@linux.intel.com>, Andy Shevchenko <andy@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, 
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> On a Braswell laptop the I2C-HID touchpad stops working regularly
> until its driver is rebound. The cause is the touchpad's bit in the GPIO
> controller's INTMASK register

Quick follow up to add new interesting data, including a
confirmation of a failure mode I could only infer before.

2026-12-28 13:57:25, uptime 50 h:
  cherryview-pinctrl INT33FF:01: chv-debug: INTMASK write lost: wrote
0000c10b, read back 0000c10f; fix rewriting
  cherryview-pinctrl INT33FF:01: chv-debug: INTMASK write took after 1
rewrites (fix worked)

Another lost mask, repaired on the first rewrite.

2026-12-29 10:11:23, another boot, uptime 54 min:
  cherryview-pinctrl INT33FF:01: chv-debug: INTMASK read wrong before
unmask of line 2: read ffffffff, kept 0000c10b, re-read 0000c10b (fix
uses kept value)

This is the read that the current chv_gpio_irq_mask_unmask() does
before writing. It returned all ones, and a second read right after was
correct.

Problem: The current driver would have written ffffffff, unmasking every
interrupt line of the community, including the GPE-only ones, and the
next mask would have written fffffffb. That matches the values of the
12-24 23:17 event in my report, which I had only inferred. With the
fix, the value comes from the kept copy, so c10f was written.

Nothing else was in the kernel log around either event.

So far the fix has run for about 3.5 days of uptime over 6 boots. It
repaired three lost writes (two masks, one unmask) on the first rewrite
and ignored one all-ones read, and the touchpad never froze. This also
shows that verifying the write is not enough by itself: the read before
the write has to be avoided too.

Thanks,
Bertrand Achard
