Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796342749;
	b=4sJmy6yMHyHqaDpqpzG5mBlM5DerciCtaJNsw5lMLwDC8Rj84S6x2Y23HFySkQkPtqPB
	 EeR9PoCrSOZGCe0QgAR88g6mt6s3ppKqpoSnOl2Vgx1SEmFTu0sD//ksNX28+751Pc3m7
	 uhJ8b2jmqHzl3VU7/Cj6caG872oTgwlpbtQRZ56wb7NVj8ngUb1Vp0OlZw3Mt/pNv26La
	 UKN5zRXSWlsSe+eublcP//8oc4HpqSvW6dg9YAMpvPG8eS7pF4jBjbSrv/27f1eYSYHgG
	 mmMG5QaBCxbKggDIpEs1CWK7Vquzd6xPK9E1FkL7Blp+XOIYckgrBnce2yia2mTDVmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Yswm+8W7QELR4IglEzADmmMmuJzL5g9IRSkILsE/Oik=;
	b=KDZPKa6US+RJrhvWTiv0Xn+PZWpBleTmIzHfhL/19rChA/DohBMJwu5sy7QlKF2CGym+
	 Xupntxn04DSEj06Ix/8Kxx0Of3L2lEhYCjphD8Zd66UksZq3xlOoLKQl5ZbORP/X0hI54
	 FBpJtDspbf1gAe+rsgZphLTziL/17olU3/NJO0tWaiJwFH5gRpwUB2iAoX567NyOuDH9H
	 5+waYtlnL4PLXV0HvlOgBpikQb4ZJLXCdbzjpc82OtNIuF3/UKzVtK1JZVShK1s2staIJ
	 6EFYoDmbcamxdTEhwMLBljGOggsX+hRoaPS6moEQupseGpp6jOph8RL5trISDXn7cGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijGYVMj2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 607A8606A336
	for <linux-gpio@vger.kernel.org>; Fri,  4 Dec 2026 00:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 607A8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijGYVMj2
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so432790a12.3
        for <linux-gpio@vger.kernel.org>; Thu, 03 Dec 2026 16:05:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796342748; cv=none;
        d=google.com; s=arc-20260327;
        b=LRmcU9amwDjZOaNRaMNXA4dvOofTj0/dvMt0ILg6dmGJ8Yq+uvNdKMkcQ23aRPs2xt
         75CNovTpVxrhn02jA8eyJ9cI+TbkVzsEI0qZBeAsco2JndLmXMGxtGBY70OV0s4N37gl
         ih/9Hl1wdpfL3oxzyxQaLbpSydfxNkEd/SzI0ZTaDFV8e1amuOvjmAbdpJoTs+W+/GZD
         5rxSt7/ajty5se+MObsoHaKL44Yn+RKiiO+OgOQYb5S2FXD37cFY7t5Zn0cIBiYBKgNj
         g2ZypdtszPRiWodWqBKqaqCOQQ47L3CzMPEy9vxoo3NWqucVdYrjsMfTSMbFJNagQcEu
         FVQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Yswm+8W7QELR4IglEzADmmMmuJzL5g9IRSkILsE/Oik=;
        fh=NyeDkXhCuPiFoieSzIreCK0shE+ux1VDcqB4iLUsl68=;
        b=Q2tu85Uj7UqQu2NYhbmYHLEtANG8a4Na9DNjvtX4JtA7KuFdi0fCiskTPThb50BOLm
         qhsQRZCSTdywmjlFJlBFyL6QcmYWAa0DC0cf2OcsqpK/nz5cIDvE3Dw5YwVVzhmxDEYm
         2YW9Jk6fFdzpkzwiDc2luOJsWTz9S564VfhSSE/XmHFBkaeRKDC65kbMSDN4eVsl3fXo
         PzO7KN5ydsdP7ypC0kcmTQ+EodoAt5bZSOpJBQsHbpdikQjPOljTPp8N2kRQ/h5dzdPL
         A7ZdwfNLUXZGdI3IxEr7NikEAVrNyy9O1n/RMSlfuepYFtB2+2QwzRdbKa5YIeL7TD74
         vN9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342748; x=1796947548; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yswm+8W7QELR4IglEzADmmMmuJzL5g9IRSkILsE/Oik=;
        b=ijGYVMj20D4GVMpNdwlXZSzoZ/00R/qYvC6xce2xrHPz1+C3qP3B0/2XRsnvoQSfKl
         nUDaxRvXlInWbFfhRfIdmbRKn1nlMI6YA4zlfYSh5hoihhEL0ETkC5tAs8SYKsWtg3I/
         rr77cIaHTvozFRUzXDBKEauUHo3AMg5/04pXEUL13XajRJ9yHLE3ujTwcmnWSCJW10C4
         qO5w9y4fn7LNyTjyDPaUoAqXgsePgef/LqadG6lUKUggnz/tPH5eAeIRCGHl9sjAmV31
         qNv+lw38m362+M1xMGkLFeoL9coR4C0jCObEZaOoL1FNLEY0EmQys3EHvBQ9sMew1B1v
         oINg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342748; x=1796947548;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yswm+8W7QELR4IglEzADmmMmuJzL5g9IRSkILsE/Oik=;
        b=Fuh4uYRqUITZR6WwwQ3GhWGEhW/k3pATNf+vfu/ljEtX6NNv62SoPTIICMvVlIT7oA
         TRN0mpUmSS07GX2dM2VJz9sObvTk/7BHlAKHjD9cD2nQe99s7I+18XOBv9a3wmI++0pY
         OBv96sjl53TUTfAJBsCK45VbgWoF5nwwyVGm1fKfUVGnuhZTq1oZWVb4VTAcvCSWz6vX
         WYvfvFlvRDHZCGdOyMQXijBJ2gpi9LfTLvhT+Pa/461Elwc/fGUksDdGFZ6I5r3qhaAi
         woyRTcmwSffX12VqeMwKdB+B3I7hE9Q6ibXsI3aKCqbz6wLwHDqJyBNd+O3bdO9fS8tR
         arSg==
X-Forwarded-Encrypted: i=1; AL+hErFmnThhu5M3mftEPKJ1n//5DCkPt64NAdsNalxRtmnY/dm8g3ssCkCEeFOQ45yGLjKnCSt58WGboFiA@vger.kernel.org
X-Gm-Message-State: APuU4Z+TTpVGcD9nXng6eUORgUKmuWs3B1GRKE2Yj00eVFuMtGFtVPZN
	2GMO6nzOgpJx6qTgudpm5aqTFKvijxW52t1gA09Fcze75O1yKc8L0UFYmefbHCKTsBYQkX4Egea
	gZRt9sppsVDVCO60U0agWBvLoZoj9NzE=
X-Gm-Gg: AZFdTZcydEewjkigzs16cTcK4+AkAXrzZz+C81lTRqci2DYigj9Cminr5R1RyLY9JGX
	XrzlPsG1Y6iVVxKsfAYdEUnl8yqnHQ9RP9aKSHm0TLy/3tX/QbkK1YcH3BpvkJk8PG7gNPe+HeK
	qe5l2dPYg4b2kFq5NZKi8pB9VRAMdoisbAd6nTu4O09Qw5IKOzeIP0pQeQDUEHKY3nyMhHD3Pqk
	s4JpaRtl9FO5ZyRvJ2HsuMZhCrV8/Wv4LI6dByVymgZ1GW/Oq1khxiY4CTeOIX+Ip/vVDVxWogP
	TxyU/C8JbWg5t77g8flvdam83DnC/QALUhtomb/qBMg4iNwTonMSLyOSXtBscyJrX1wUCKnGcjB
	MdRLNeAA6l6OnU6S+C/KgJGYo8mfAkwk+uuyUlGqwkjnfqjvNNCkNDvlf5lzvbvIvr1qIkWWb9r
	KcPv77D4VT0L0QlCnPkJFWgEC8V0LqzeorWpv9UIZLcumGnmsuvFcw8TbpKhax+Iyl7xpEToROO
	cvP/FqWbNmBA3Xf/GUF298WH/VvCd/Bmp92f2TWMczNB7c5Lg==
X-Received: by 2002:a05:6402:c9c4:b0:6ac:c1fc:8a98 with SMTP id
 4fb4d7f45d1cf-6bcc225a1demr232302a12.42.1796342747686; Thu, 03 Dec 2026
 16:05:47 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203205606.3905705-1-lee@kernel.org> <20261203205606.3905705-4-lee@kernel.org>
 <8d62ea51-d733-4720-b6ef-96ce81a3cbd6@lunn.ch>
In-Reply-To: <8d62ea51-d733-4720-b6ef-96ce81a3cbd6@lunn.ch>
From: Rosen Penev <rosenp@gmail.com>
Date: Thu, 3 Dec 2026 16:05:36 -0800
X-Gm-Features: Aa3M54qqN0EKqUBZxlTbDLNiyMKkHFN3UDjNS6qar1JZdxrVLNmNK3vFAquXYvg
Message-ID: <CAKxU2N8KdVR34K7nM68D8m5UMHkE4bpsW4OkCfYJSAdGO2ns=A@mail.gmail.com>
Subject: Re: [PATCH 03/10] gpio: mvebu: Clear chained IRQ handlers on unbind
To: Andrew Lunn <andrew@lunn.ch>
Cc: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Arnd Bergmann <arnd@arndb.de>, 
	Jason Cooper <jason@lakedaemon.net>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 2:11=E2=80=AFPM Andrew Lunn <andrew@lunn.ch> wrote:
>
> On Thu, Dec 03, 2026 at 08:55:01PM +0000, Lee Jones wrote:
> > mvebu_gpio_probe() installs chained IRQ handlers pointing to the
> > devm-allocated mvchip structure, but neither sets suppress_bind_attrs
> > nor removes the chained handlers on unbind.  Unbinding the device tears
> > down mvchip->domain and frees mvchip while mvebu_gpio_irq_handler()
> > remains registered.
> >
> > Register a devm cleanup action after installing the chained handlers to
> > clear each bank IRQ handler before the IRQ domain, GPIO chip, and
> > mvchip are torn down.
> >
> > Fixes: fefe7b092345 ("gpio: introduce gpio-mvebu driver for Marvell SoC=
s")
>
> Does this bother anybody?
The issue is, Sashiko is enabled in most places. If not merged, it
warns on other unrelated patches, preventing merging for small
obviously correct patches.

It's very annoying yes, but there's also a lot of technical debt.
>
> https://www.kernel.org/doc/html/latest/process/stable-kernel-rules.html
>
> This patch is from 2012. If it did bother somebody i would of expected
> it to be fixed by now.
>
> Linus has been pushing back on patches like this, and i don't think
> stable is justified here.
>
>         Andrew
