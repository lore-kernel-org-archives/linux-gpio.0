Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293445;
	b=b9t70QfayiQlZfKHKJenko4Qgon3UaPoO2MhX6RspJUMr8b73sB2RGdFKldWNOopUtA5
	 VF7pYuiNMZx54mg1ybc7PlNkX8QjsihHAZ8NhRIu8YmAMmlumsbfWgGtBC+ZRU2ebOAcw
	 hzdeO0j4DcuL6pvshkqzm6nBRHH0V6BGE/Yn9Cqlzm3Xjc3ZqFIa8kWg1Y9Ce6MOAkFt2
	 jb9ktZXIKsQGIjaofZJtF10U8GXkUrYCAyeYxmB4RXat9DA3PviZDaGe+yn1h1zIWkFPR
	 spt33o+6MyfbcsuwdNKK2TRO30MRb6YHk8QduLwv3fhESdriBa4VEjYK1R8mc6i7CbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293445;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=i0RzC1FSrRMrfkOK9aKDwjkE8P6UY8I82M9tV4qlS0A=;
	b=tCt81RgoUFeg5VSZc7OzU4GhtGTqWO24oEixpmW0s/XawjZj7Eeqv+yjpu1uMYGdPmXw
	 BKIxYNHtnVImnLrcIpvRqzDu6qiTQZKSHtqYcwiR6J8JZIB7M+mcXMDPcqhk+hItvsTAD
	 2YtIajMT5TLvoh0/FnJXhxfuibPt8YgMa8gKXV1Ss4JW3FGJ/tjL1nhFVSKnMAdm7yzJ3
	 xONTAWUBnFH2kiubWPnC6/PPhBGrGEl0UQ8i5Pmrl3GTGWc3bwF6+pp49GVkUg3tbOBmI
	 KJlJ55SpchQPybaKKFTC4sVRdhhuZ4pprdp3BjDBNfYa589qqDE4l0mY23xtmkBgKQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9872A606A32D
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 10:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9872A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-99e740a7131so6373821241.2
        for <linux-gpio@vger.kernel.org>; Thu, 03 Dec 2026 02:24:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293444; x=1796898244;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i0RzC1FSrRMrfkOK9aKDwjkE8P6UY8I82M9tV4qlS0A=;
        b=vfI291nS9kIZp5hs4QhAf5jzoLC9PRHlghd7IuG1dUr1m/6zau/M1/NJ2zS/wigr2w
         44wVwUiozaUNfmHi7jmGxWT19p1G3WhRnFEWGCROx3knWilnf9cswhrVKU8w58g604WW
         Dl6xn95Q++jPbX3sL/l1k/I9QGmj3pskksBHDje7NN6j3fWwQqDCedIefnM24xISg3C6
         kL69txq5a2zBV7OFTppKcdxwLukzRSqBeTPQxKLgTnKF41b8jrJy8uBHMzPYpcZVYLM8
         uyc0n963ET+85YjkMJeebhddaNP4jqo8TRwnh2oB/orV5T/Pb7nLzU3jmLIHGpNkV4dO
         j3bw==
X-Forwarded-Encrypted: i=1; AL+hErGALsVBC27UldmyuBaLD9+BwN8UMIS5S634lMpBeNF+w+z1eMbnDfZZiB59spi9hul4FqpQVlhtuJNl@vger.kernel.org
X-Gm-Message-State: APuU4Z/Qtkl/jLCX65qwpWRSIBID3NLbIdWZshlf3qGtz6GVOqir4Shi
	NpfNdtyT3oMeHMtwjPhhPo9jwrTv+7OQA8rjfFVAAT7H1UM37rGBLeVaaKU+P1/a
X-Gm-Gg: AZFdTZetMTjxXYz1YgLGTqBvlgQOuJXHLgY45fsWthobhQq/ZIrE25kTipSnoq7EHmQ
	5JvT+27H23zbv1GiiCI6jPZK5WYCYdPhdXq9JNhFvZMvFDvK2hh/6tXYmRJ0AbfEJntK0RS7enn
	B2s6Tbd2Xcc04lYnm5qdMsuleOkWqotpj7FQBkat44XSKm163k5koe4eTLHcAo45YygfZMy7+cD
	szX+pkI2oOPIyJO67j/c07ZN87lacNNbAKp9S6JnbVZs8L1+OQHktUvds7BAakWEoTWL6MHa8o9
	LaM0Sut8On8QjOeDOwFfSK8FgetDj+wWxcml2p+/J2SJrkyIF/1pJDmuRVQETvuCKrjQkjdAjNe
	maR6AUwsgD0PPsUrgL4pjldxnfEh4O+WTelrkl4yAxG3nUpvdJizY1nHCXcsS0nScJ6gaLFFObN
	UyR5QLiZ8w4Nyy7lQ1BN7JU8aCSQ/1US0ldTNc8FjSHQinlfMOful9YBj9RmeQHzFOZ8mJacMZC
	8e81QoPhjhn138U43ueTOuWEqvJ/DRVNeMsUmbKKue27fSSSWitTxjtNhR504Ge8MNZvq/R5RE+
	bBNsQAiZa8dy+CnrjJHBSpBce7LgQfzOAUlhjq4o3tKYblDk9QxWXBcBUE85r1RXEkjjXx+kxf1
	bPpIx/rEK+RI=
X-Received: by 2002:a05:6123:6:b0:5ee:9000:106b with SMTP id 71dfb90a1353d-5ee90001d62mr20891368e0c.18.1796293444632;
        Thu, 03 Dec 2026 02:24:04 -0800 (PST)
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com. [209.85.222.41])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee91a4e0cfsm41470776e0c.13.2026.12.03.02.24.03
        for <linux-gpio@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:24:03 -0800 (PST)
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-99e740a7131so6373815241.2
        for <linux-gpio@vger.kernel.org>; Thu, 03 Dec 2026 02:24:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF7Os1XB3eTQ9HEHM9gVqhj0cLvz2OVaomqf7NTkXTWFNPDlDLhtdduKNvlEIDqVQV58/rHpIH2H7c9@vger.kernel.org
X-Received: by 2002:a05:6102:508f:b0:7cc:174b:f7c3 with SMTP id
 ada2fe7eead31-7d739674d2fmr28027763137.30.1796293443435; Thu, 03 Dec 2026
 02:24:03 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-0-2e76b87209bb@renesas.com> <20261026-divo-ssgrlpcsrc-2966-i3c-v2-6-2e76b87209bb@renesas.com>
In-Reply-To: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-6-2e76b87209bb@renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Thu, 3 Dec 2026 11:23:52 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWGYuuaJREsN79te=qUMMxfgvCpw7DSCT27vEXMOq+3Wg@mail.gmail.com>
X-Gm-Features: Aa3M54qT18zfl4eQLR7zy5Phf2tR0JCfsL5YIQMWsxliGAxVsUR5ej5HuY0rFkY
Message-ID: <CAMuHMdWGYuuaJREsN79te=qUMMxfgvCpw7DSCT27vEXMOq+3Wg@mail.gmail.com>
Subject: Re: [PATCH v2 6/7] pinctrl: renesas: rzg2l: Add RZ/G3L support for
 selecting I3C power source
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li <Frank.Li@nxp.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Linus Walleij <linusw@kernel.org>, linux-i3c@lists.infradead.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 26 Oct 2026 at 12:37, Diogo Ivo <diogo.ivo.sx@renesas.com> wrote:
> The Renesas RZ/G3L I3C pins can be powered at either 1.8V or 1.2V.  The
> pin controller provides a register to select between these two options.
> On RZ/G3L the I3C signals are multiplexed on the P2 port pins.  Update
> the Renesas RZ/G2L pin controller driver to allow selecting the I3C
> power source on RZ/G3L SoC.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
