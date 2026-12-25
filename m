Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222473;
	b=CWDSUH+bN0DVIZ9XnXycPS91esW6c1qKAyL2zXrWsj2CPj0IeAjMacpU9Rm7zElevWQ9
	 6hChL+ZZNlxpb7jbWr1u8jBHBua0NwNzav+EErNX5FeotYXJWYFoczD5IhmkDreCire3K
	 BsHGqQ1+Wc+rrSQYoMD+Xf+naNKja1bo4ukHHePaj3MMOmt3BofI4+OdOB9ysEi0fqnGo
	 Dq3WPytwRIYB9hy4TC8su+XaaTHHx1U4hvlS4i585iZrm2Y96xXlaastASSI+PX7Kj7lE
	 YukYQwo8CVpmx54xBDMOdzJ443WM25QioLR16G8GUqJ/58A9O4tSfWY2bVm/Cmh30vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=agSCBtkkv6bmRQI1/jwKXPV6pOAiI0toMDDddJ5mny8=;
	b=ubhdyPqTF+nhGTkNZuIZNKkGqdPfE30Wi0nIiW/MRwb/7BZIwVaw1pId9fv+1NJ8HLoG
	 Nkp9j1Dc9aZkRr2gPNrn167NIhdKdakN7sAjycRGpZgrJ+olGGLJhRvctxseOBHR3p+mx
	 1O8UWqkZkOS4cGbb2FS6CUerwN+0554IDUqkoHmyeR6HC4VYBFX2L0UYsRCccYrfZlZoX
	 jbaa//v2LXxRPDWz63lLShn4In+x3lko56duabDXBv2qJH9cgZ4t4M696r1F2rdVCvahl
	 AfAoFAK6/zfQyD4B4jguVoo6FuqrUh8nlktbphzx18UMFd0+zvxYnQHC/cIrPVmzggg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRvQsKMb;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 926E5606A322
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 18:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 926E5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRvQsKMb
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38af265f23cso7635477eec.1
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 10:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798222473; x=1798827273; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=agSCBtkkv6bmRQI1/jwKXPV6pOAiI0toMDDddJ5mny8=;
        b=MRvQsKMbBOpl7K1vFEkdCqodvKn9NOZIC/MyXy3RpT4f+0r4P9m/FAiFA+B3sXqzwI
         94QFSUyeF7L5Roswuasnt6uBgHeMVcRunqlcZvQskPbUrmkgFNCp7Ah5I1m7YpxfJdEm
         MOtmHqoxA4uQiVxf92b7XGgRj3IkQ5vMa8nOaEfCqwtyt3FXeoAk9xY0ynZSKr8FVM5T
         0u/ZZYVrvcZQklt69r0L+/8Wa82SKL7oT/dOfQN6+qroLzZTLy7qvUTZ2S3U0JKAAjca
         ayCSp5xvlDcDISHEmGfX96gBRlwDk3DX2fPdA2pWyhfzdQzVV7iBNVokIgY5ATViG3oR
         lH9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798222473; x=1798827273;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=agSCBtkkv6bmRQI1/jwKXPV6pOAiI0toMDDddJ5mny8=;
        b=1dwKMAoqub3GF2qlU86SQ/yLQ7WAIjpSZFxVh+D8h1pi1l+AaQ6EDNA7kYn0lfAzdW
         ZhpC7OGLXNKCmJgaub7PWYSsRPx5kASVXTsNgyzr5eNuIlHoYBDGTL9d7XqgFYd+MtBq
         AdX4OHBUEgG+8gkkLJmkVAEn9z5/fgChxoeKmSDZa2W8n4gIqJvrtcrPqoG5/ARFJoM7
         tMsEsy06qzDfeuAXRo+LqFQHH7Dn1M6PYGm4UcKlwofuMxGJnxexD4ynKVorJVbSW5cS
         aV7F9CgTTZ6DLso8zxiFXUOUer0AoBkrK6BMXwYfSysQKBhJKpaFuCMtSPiot2u7iMjq
         EixQ==
X-Forwarded-Encrypted: i=1; AL+hErFfJaewrsJE7f+m1zGP0ZvZngkjHYRoJOfjcIdH3ZKQn/v5XaznVIyxt7GzTcaDCEJuv3VO8v15Dsai@vger.kernel.org
X-Gm-Message-State: AB4q+uE9mejjPZ/nspiR+SHY8o8BjScY2SlPBXLUCRg4Aqt1ln94JsLU
	ZZrzi4G/Ve1v9GOrWdE2+/gAljxfy7wbgsaYMDCQKs8HeifzEwazkUBJ
X-Gm-Gg: AZFdTZfgvr3zr/j9zN5y3AYa3YqBwk+M4aNiyxfA6wuUg6PkzcXTvTSG4KjlEbG7Qau
	oD1M547aGB0Z0t4v1BBMnXefvPnlXFb3l/Y9YspwuqAXSnP3tsotqix6mZ/uDBD+8YcZCEUPMcM
	Ag/3YaiWqXWQHOBWln55Fyz8ukJJlj6EjA5q40Tgue9vOemvcTW8I4vMQS/IDU0MRJtzFb0urTQ
	OmwBmONDI+FD+YFCtZqipXHf8ZmB1eA0n2/BTtOOh6jbvXFFHXn6Sm2FrBG9+1LY92sPZNFQNI0
	k3SJJ2of3myLp3LwslFGno5exPA6CChe7kloNDG/gC5IXgyQspYaTsTatYVCREb0W3wzWoKx2nd
	SFdNOC4Xcsz4jhsXr/klEB8kVXsfWgdqARMGh6jY39JDvmM5+84rdMkTFzlBcawr7ce6I/m84hR
	XSBkt5UMlF2bGlWMRtRle2AOUx5NY03HxKOJhWLJn0vSihF4X6Q78Z02qBP6YdaD4vVWnZ3Tbig
	ydQrX1e9YX0RsC4qS/KeiNmmmi/DDjlQPJOBSs+FKgeoGZPmeFxy4ql8f6XxwnNjgH0i6PWt1T6
	WKHXrUlda2EVupmwMrL6fB3pi5MHXkfrYqqLJGhvp4Q1GW2RXgOno2Gs7JbwpD1UQs7w3DOeM92
	YOWDehF8huQvOCLyrqPQWh+qols5mR6H/C2JESn0Kqy9/AtHkEoM57JAx2/sB2qqN+9VGz2+kur
	I=
X-Received: by 2002:a05:7300:7486:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-38b182d1fc9mr16798651eec.6.1798222472490;
        Fri, 25 Dec 2026 10:14:32 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm60484758c88.6.2026.12.25.10.14.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:14:32 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Enzo Adriano <enzo.adriano.code@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Daniel Golle <daniel@makrotopia.org>,
	linux-gpio@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on A733
Date: Fri, 25 Dec 2026 15:14:26 -0300
Message-ID: <20261225181426.16662-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <CAGb2v66SPP4rKPT6H4hLwH3kPUSO8VeX8jDAZ1wS0xRUOBWtkw@mail.gmail.com>
References: <20261221131357.2904549-1-wens@kernel.org> <20261224-0345Z-a733-pinctrl-auto-reply@gmail.com> <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com> <CAGb2v66SPP4rKPT6H4hLwH3kPUSO8VeX8jDAZ1wS0xRUOBWtkw@mail.gmail.com>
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

Hi Chen-Yu,

On Sat, 26 Dec 2026 00:34:30 +0900, Chen-Yu Tsai wrote:
> Good news is that my coding agent seems to have figured out a pattern in
> the values of GPIO_POW_VAL and SGPIO_POW_VAL that can be used to determine
> the revision. I'll send a new version next week.

Here is one more data point to check that pattern against. I now have a
Cubie A7Z (V1.10) as well, and unlike Vinicius's it is Rev A:

  VER_REG           0x03000024  0x19038100
  GPIO_POW_MOD_SEL  0x02000040  0x0aaaaaaa
  GPIO_POW_VAL      0x02000048  0x01044440
  SGPIO_POW_MOD_SEL 0x07025340  0x000aaaaa
  SGPIO_POW_VAL     0x07025348  0x00000005

Read once on v7.4 + sunxi/for-next with your patch and other A733 series,
booted with regulator_ignore_unused:

  PD, PF, PH, PJ, VCC-IO  01  3.3 V
  PC, PE, PK              00  1.8 V
  PG                      00  supply (BLDO5, 1.8 V) was off

On another boot, without regulator_ignore_unused, GPIO_POW_VAL was
0x01004400 after the regulator core had disabled the unused supplies: PD
and PJ (SWOUT1, 3.3 V) then read 00. So on this board 00 can also mean
that the bank has no supply.

The board runs from the SD card (PF) with your patch.

I can test the new version on both boards, but both are Rev A.

Thanks,
Paulo
