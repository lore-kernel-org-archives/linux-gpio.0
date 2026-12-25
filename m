Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798199082;
	b=xfzEx26P/44Kzrdc+hBpFdIY/AYl6D+wLpB6kXPqeIO34+L/WicXvBZ2yRllFZhiUHoz
	 YVzotaIqZ+OjQ+wt+1a1k/zQXP7tnKQ9QrkjZbfHKZaojoOT/HKUtcRuP21NQdx7WXG/s
	 tzNvqH5Q2oZbdfGVtKcuQEVaRKTdxKVCTIhH35QGLuiTshqVH1iSxsBuAM+DB++drXdAO
	 AoP6IOV5verUGlVHoPu2jJwYAFxJsu4IiscWd/Su5jE79yemzum5QwBCBppYL3iwHxQHw
	 f18brqfu8X2ilvEOf1bik6wcPc49ln/cCqYVheIglbO8GNWO6mA2ykdC6sg1GDnz9Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798199082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=236pgPFYkTpabrl6U8VoKPf9vXGuhqHX2OCe25z4S2Q=;
	b=Bbgz4M0+RXZ7DALj28KlWe3UMkBXfSLzplpJqWX37fh7/gqnVi1T9V0ZGRDxbJns+L60
	 OwG66OdKMgfB3T/TG81mIkliZ/38mj3f/ETNhf5miT8U9Kpt1rEXhV93kpuy41kl4GbvZ
	 p8iqfuLwzjFwvpmn4a3QqR00em2d5EG6Vu0X2KmFb5uu9jyXrIH3QbOyDOSUFv0FYgwnI
	 J8qt1PBGzITYnYXmKbn/URAs+0x9nz0EjTAA4i7v3DYeWm/J5i0ElkdGFQaS4eJ4NeVzC
	 A72iRA3dbpHAVzt9Vy/CM2HV9M3pm7kWCpIJ1FAC5bx25PJ2HPDuPzmU3u+fl0S3gRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t0kjXERZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFDAF606A320
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 11:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFDAF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t0kjXERZ
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-952461c2ccaso53664785a.1
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 03:44:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798199080; cv=none;
        d=google.com; s=arc-20260327;
        b=atax4clccazszu1Fe+vbzIOJP16vxL7LsdJ6Vj4x+bfN8I1HWD9hePTW7bkOXfO960
         UvNZhKqK8CfCk6Kdi7VCSLPgk7+nHtUAb72Nw0UvOKgIs6JtlmP2d/BKsJJtenV1VebM
         u0VekJv/g3bb2gID3Wn9UO8mSiI/be9mREjz6oqakOlNxN/N9rbucCZU8LnKxdO33Xty
         Xx0NB/BlFfM/SCBdR+ensV5mzDxWgzXGUyWCwe6jgszhPg/aFBeWn1iAbNiOfWTgFpwq
         LkNzIidxCYk8+JsDcpMZuewCsa+SBKxp0Vj7ai0+iNojn3HmtZ7l0C9Rx+M0F0POwF3q
         v9TQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=236pgPFYkTpabrl6U8VoKPf9vXGuhqHX2OCe25z4S2Q=;
        fh=HFRLA6HQR2PS637/4SmGRlYZAUM52e01VRmOunbiT+k=;
        b=Qe+UMsiIT7AtENWvCVX9ltnwDgLWIY80XGT4uEVODGF3LarYoasCQwqo9gJU6BVOOP
         bx+KbsnV1F/QydVe1cbBwF0lvWUrzpMPu25N8mARHziLIWR+DXHtbvftkZNYVq3MCoNL
         jNQXmzTO7AKA2l8OaRJCO6qn6+qhDzlyVvnRU+s8aSqiqUyrB+/bL8ffMLA1Ji/Iyr/R
         mEM93DyoiupBZQO7DMM21Gd8M9Y3qXljY62HPPKMnPY87xyHusYrc3EGfQ5m6ZEo//1Z
         yL25WEy4k52cL+MMwici4sFE9b7EQTPzXOzDt2spERDS56NRLI9FnPkwuDzwPk3Uhw1d
         0Xug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798199080; x=1798803880; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=236pgPFYkTpabrl6U8VoKPf9vXGuhqHX2OCe25z4S2Q=;
        b=t0kjXERZ8yBI7OoNd1CF2Hqbx+LcbxTORAsT/7sWnL7O073OBpldq2YfEGNZJkEcBR
         p7Cr41QozwHbnkDxbRCxzNxiHwAhOp+gtfCOMoN8i2Uu19Ndu83v+rFprLXhWRsb3vUs
         94k0w47WRxGD/6LLipDUvB8vH9UVDP1ugnXMOVSQQVPsL7OGDP976c5O3SOd8CWLx+c9
         fienc4Dd7o3Sb8CmPaW4aQV/InT+sVc/fZxF2Mg7cwEC5piyZE28DwhLRuKh8XYbcPre
         UzxB54r34YZ7NMcu3WeiPhgDAOZOxfPPOmHiDxq7o2V9uZCt0iZj09fhdr1IlFNiyNVZ
         EfIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798199080; x=1798803880;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=236pgPFYkTpabrl6U8VoKPf9vXGuhqHX2OCe25z4S2Q=;
        b=xlOu28fDS+tcAa+fUkQGv0O73ogCItC6K0KLSnztVzQ0IIjhuu9u2iL4phuKMaguQa
         2mHyhRb4pG3Y9+M8ShXAr6B3hJShPBZNWzzXHeea1GXsjVSc3MZugF/ERNeDfSETNzLG
         EhqXl82zaBZa/rJ21MX8dY5mYvwERJs55A9rmvblNrWJ3Tcghv4bcDsgZIxGyytyKO5x
         yBQRyaKlmh5Nt3RWfG8RusnxXVWD4v1MVQN9FsjeNlv550j4kvq3OYIn65bRuvEh1sMF
         PA/qZdKW5DZfITLQUNQkH60Vh7tMfuFJD0ztdNLE736mjO/NlMELrFZ6IzACvo7NH8ls
         7bgw==
X-Forwarded-Encrypted: i=1; AL+hErEWGrS1ADVq4SkaKB3SAqcjxcGCguW9lXQCP8D0t24mGzg1mAx9d040zWw0idO3RKkUcbf1VbVlH75o@vger.kernel.org
X-Gm-Message-State: AB4q+uECqvun+E5jpB0bss+B4a0ziKaHEah4xbSMe88g5Gkg0xHu1uR9
	HTtA+NO+gm3874UL4ppf/vdhBwF7qpwkzS9JbYfxxN/vysq31veBzkzTwBJ9EtnBS+kJDHcO3Rh
	QgBGNczZyqYFe7sUFi3w7jeimI+Y+uL4=
X-Gm-Gg: AZFdTZfSib6JUzi3dq7+2pGN0iAtYlN1a3GzMpju7DNpOJFUUUvnTpIFa6PjrPcFbOU
	vCs094O/weHIjy5upgZ99DI2AGCkecD63TSjdpl/M89FjIHafD0jvSE8aFKLrme0TpflM09FH5k
	FoA8f1JKlwglT9djI8oBtH4iJhTyK2+DSVYH87iCVvf+S5raSwckAzj9aL4mnUAargibgQPYMC0
	K4zYUJdgd8TGPbyK0ofsyrRuFidSCbZ69fr6W48475sH0ftCJzCjZF5nUFjxf0CgJZnPdLFT+lS
	kaw1aZE3PsL2kPWI9D2Y8yPRIPkJmJ1aVizV/a4zWQ2nlChzVC0S3KusAO4MFRN8BUxeCvY1rlK
	bvHmd0lj6tOkEOGDfgMSgcAy+k0ZhT3VyXK+ZkOnyxtudJY0Wcvd4o/PVrw==
X-Received: by 2002:a05:6214:c89:b0:924:9436:54c2 with SMTP id
 6a1803df08f44-9249fcb1361mr284185596d6.4.1798199080612; Fri, 25 Dec 2026
 03:44:40 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
 <20261222-sc2-pinctrl-v2-1-1c5966113162@gmail.com> <20261223-bazooka-mantra-61d57d5ce88e@spud>
 <CAEsGsFnOomk53qAh4h+Y7oBvnjXay-5hBZt3mmcQbpV6t3uVLg@mail.gmail.com>
 <5516705e-6ebf-43e8-b923-c6ddad5bba39@amlogic.com> <CAEsGsFm5Ptp-f2s3D4m2G75yqF8=W7s96ia4x4m0S5dxjM+ByQ@mail.gmail.com>
 <2263aff6-6cac-4bfd-968e-fd695f9c3f16@amlogic.com> <30369e77-376a-4886-85b5-172b65022905@amlogic.com>
In-Reply-To: <30369e77-376a-4886-85b5-172b65022905@amlogic.com>
From: Mayank Raut <msingh2127@gmail.com>
Date: Fri, 25 Dec 2026 17:14:30 +0530
X-Gm-Features: Aa3M54rL_fV2zXcvSHLxbevE2UxNM-GfBw6TYtcv5jbtWUtAXa4buq811ECYwds
Message-ID: <CAEsGsFkyTuq8BYta2UGiQ4wYDUE9YiMcbvAHp1xBsu3OyAaPew@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: amlogic: Add SC2 peripherals
 pin controller
To: Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: Conor Dooley <conor@kernel.org>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 25, 2026, Xianwei Zhao wrote:
> This brings us back to the inconsistency: GPIO_A14 would use an offset
> of 14 for pinconf, but an offset of 0 when used as a GPIO. That's quite
> confusing.
>
> Therefore, I would not recommend making this change. Keeping the offset
> starting from 0 would result in minimal code changes, and we could
> simply add a brief explanation in the DTS comments. What do you think?

Hi Xianwei,

Thanks for looking into it. I agree, offsets from 0 keep pinmux and GPIO
specifiers consistent, so I'll describe bank A as a 2-pin bank with the
datasheet names in a comment.

The registers still need a shift that the DTS cannot express: pins 0
and 1 of bank A are bits 14 and 15 of the bank A GPIO registers (bits
28-31 of the drive strength register) and bits 31:24 of PIN_MUX_E. So v3
would add SC2 match data with a multi_mux entry for the mux offset (24),
like S7, plus a per-bank GPIO bit offset (14 for bank A) applied in
init_bank_register_bit(). That is about 45 lines in
pinctrl-amlogic-a4.c, and nothing changes for the existing SoCs. I'll
test it on the board before sending v3.

Mayank
