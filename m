Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621132;
	b=xqCt9RR6iB9zOoe9BiMMwadJz4TC2iLePbuI8MeicrZnDiMExXcNCS3IFJWSD15cMJPJ
	 YxEmxURBoigNc89dOhZr2c3HhvWg5PNskhVVTHvKT6/lpMTgb8v7mYXddWEcTeY1tkm7l
	 ArHwu3OfTuqhGsH1H1sdAgVzVO3y/8b807n2hjYcv4afuZce6oh5cM7SxKzOaQFRRNUK8
	 u4grWozhy9rS5E38h8lyXbiAqUM0EbkzdGAnqQlX48yb6kLEvhpPGKFU8Q5fQy+CwlUCb
	 986CMQHOZyL78g3N0IpSx4vICVpuHVVqGvJk9gMiptX8R89JsEjWya/ekrDJhl/iuyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KywyANMXqlnFCP+3thRNqYEvr38JTxb3VJAQQ2jB/uM=;
	b=gE1CK2B+UTETAn7+/bbqG3PixJ0RN5+ybLfqAvYVg7EwQgyGeWulncSi0z8AvTZlv4g0
	 9Gia2TMSPLT81rxG7CWer9yJA5reVtTGUPf5fJiibgPNdeGHXFldvgcicdbhJAvtJzQ2S
	 24xfLvJdTK0KEyOyBxzFZYjvIiX8puC1hRKOxQx6//Kq/KEBb8lJdRWZKQwEFX+CG+CPZ
	 VrUpeCE0m0oTc0mQu8FZ0cswqY5cbRbDXrf9aUiS30Tp+RVIXJ1628OJwmiUp0e4TPJiz
	 NMcvTWFBHGi2VleY9XshfkJbc0u4iOOW69n7UKPv9O5EpRbfK2RhApxRcIbqkx/QVKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BjimG2Qu;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF12606A32F
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 19:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEF12606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BjimG2Qu
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-49412eb1474so1511724f8f.3
        for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 11:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797621130; x=1798225930; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KywyANMXqlnFCP+3thRNqYEvr38JTxb3VJAQQ2jB/uM=;
        b=BjimG2QuMrrE2Pk99mH5px5JT1c2n5270tZLLU5MF5Gbl42/g7eAXjQGOj9LKmL6q1
         o7ypa7M4KsCRBjvbCZToidbN/w1iariWaQhLJLYIAwyWYIWsDCw9nia8nbol6e7fhaKA
         1w0/cIMsNa3axm7M9pk6aFz3ADpwKhhLHDY0dDzxw5q1q+U4cTfYd94xQYrnRkm6VGd3
         VlASUA+pzHjRn4wo4EwZJDzj3s2SvBwWidZ9sgDgflv/51jKKsCaE81nPyN529XMVlMa
         nia7+SCpCGW8+S0j7JE15zdUNUa5+uzYfeaEp1soi05gKrCJLskU2hUeW2lQBdQAeiw7
         yjZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621130; x=1798225930;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KywyANMXqlnFCP+3thRNqYEvr38JTxb3VJAQQ2jB/uM=;
        b=lHgjeFxTnXEguEI/nMTYBu1z2Xj6RwlhkZySFADELrX8MGNDGTR7Wt2v2IpMlBMiuz
         g938RtyUvhkGq7v9eAuAkGPbxXdZuQc0mFJpru10b6qzE4A6wd3jXSKsQ1XgFGC4uyoL
         XYo3/2WPaeZax2U0awUY7uGHXdtWNv/0TKJaibFheiuAGBfy+aXD/lFDDGC69U8QFaYB
         P8l+XsYZ7RBpwNKUqz3BL/NpWsm3yYJ6Gx59NULKbbBGkxTj8tCSkv7qFAPoKI86IbDz
         luXznpXhAu7wWfvIZg5+qkJbLoUIeayOEmeFdM5Dw6U7MclfHNYELIqtXuOcA4KTQIi5
         dbGg==
X-Forwarded-Encrypted: i=1; AL+hErEt9gAlU6RW33h4vue2e3GQYYeIsreEgue36n8ePHy0dhyGoIdrs7ZbK9QCfMq7YaSQjSgP0nh+zAyJ@vger.kernel.org
X-Gm-Message-State: AB4q+uHAP9V1AN+Nsq3nLxJIxf+nR+tbDHL9UdgZl3C51lzGt/b0tMhl
	MwZ6co6zXslgdh/QymmT3mzam3d7ml7P1tpGQ3Uz3gpiqmyhLtQEgGo=
X-Gm-Gg: AZFdTZcuQFirf101bg/E9AnGpnA81KJY7I114mbNSQJIUTt4ryt5xfNKHcm2WbYDtMl
	5Uo69MM9a/5bnqN+8WxEgp6ky2IghU5YW+hE21ggnGI2n0FI1B+L3mvUqH2262kdgbYky0zR0we
	4Mw3ijbPZqYVMkITM787XvLiuuKCAM7+POmU1kEP1GlZZ+MF6EVNUKMwBrkGSkBLEsfFLa5TQIV
	jw0l0HL2xTfZrFd5FdAzEGkdU0LRmOG6QX+mjq3ydmAMHycTzGBBHSZrFaVb8hxXKHmk/yia7j/
	ZtBwRA4Odu5HFcpQMhzIRmr28kxqZGlCRJf7Ji5s+rcS6+nHeTcxluk/QHp352yCogGNUKgEckW
	Pco67MJ9jTOo93BnUL8d3K6nwq6onopAmMioyy7Sn/4GfPS/oWmdKzoyeXiGLAyNnPW7ZMVG09S
	inawvN3rkO3zHgKGpIfB82eB/SA5C/dyiAMgik2aVlczgPFgYf4IwCUqPL31gtIbMeB3irbPArI
	5yvW27Aq9f/bjPCMeSAl4iGywLbc3Q+MwbRX6hCLTdVD6ZsSSE4McXKnEyqW1pRLpbQQhP3yPzK
	m84rICorjZhRhdK7BvSqJe9F21VmW5ztZA3Lpu4CCIPpKlbac3tfon10yuMUIvHVa3FsPxFnvJx
	yARmZLD/jxT91nffp
X-Received: by 2002:a05:6000:40ca:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4ed710a3393mr6151767f8f.23.1797621130187;
        Fri, 18 Dec 2026 11:12:10 -0800 (PST)
Received: from gm-5411 ([93.145.31.94])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebb679bb54sm15050907f8f.49.2026.12.18.11.12.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:12:09 -0800 (PST)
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
Subject: Re: [PATCH v2 5/5] gpio: fxl6408: Add interrupt controller support
Date: Fri, 18 Dec 2026 20:12:04 +0100
Message-ID: <20261218191204.46658-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214210731.147497-1-gianfranco.mariotti94@gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-6-gianfranco.mariotti94@gmail.com> <CAHp75Vc75PZ44Q6+r39qJeZHxw7kepjpXC22ZTPm9e33=wg5FA@mail.gmail.com> <20261214210731.147497-1-gianfranco.mariotti94@gmail.com>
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

On Mon, Dec 14, 2026 at 10:07:31PM +0100, Gianfranco Mariotti wrote:
> On Mon, Dec 14, 2026 at 07:37:45PM +0200, Andy Shevchenko wrote:
> > IRQ core has a reference counting on a wake IIRC. Why do you need all this?
>
> You are right, genirq already refcounts wake depth per child IRQ and
> only calls .irq_set_wake on state changes. I will simplify this to just
> update the wake mask and call irq_set_irq_wake() on the parent line.

One update after testing this for v3: .irq_set_wake is called by
irq_set_irq_wake() while holding desc->lock, which is a raw_spinlock_t.
Calling irq_set_irq_wake(chip->irq, on) directly inside .irq_set_wake
sleeps in atomic context whenever the parent IRQ controller uses
.irq_bus_lock, such as on our board where the parent is another I2C
chip. That is why regmap-irq queues wake_count in .irq_set_wake and
calls enable_irq_wake() in .irq_bus_sync_unlock.

For v3 I dropped per-line .irq_set_wake and used the I2C core's
wakeup-source handling on the expander instead, which arms the parent
wake IRQ in process context.

Thanks,
Gianfranco
