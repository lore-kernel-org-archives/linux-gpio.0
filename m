Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065140;
	b=WB62oTxePKamVmiKeRld7LrHOxIsB7f6t0ORPKjOcu37YJoIlB2xwRKihT0Gvo3DrguK
	 WpDFIjDb4UThQddMw1T3us9gP4oeMhNpq///ds4x0GIalfR7A841R9+5bJeVcIV2PfjWL
	 1+shrOqiOv13JlQGgD19Z1M1zpQfhIAFTrQaoaNKYFUwIFh5/Njyox5QpJu8ys07HQe0p
	 cw+56h8zZGvzF0arF3DvWjxN9ps5MV0zmWi+GPapu+UV8UsiOo3Y7fiWYW2g7mbeNlTwe
	 vxzGijwTE1N7xLCYW3grOtufouVib57TA84ksZimFyQhXDKYP6XjxyRkHH91uXrMWpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID;
	bh=aIsZJXI5Lo8+PdPjRJD0pmSaBhJe4j7wUZ+UtDA9w08=;
	b=CNqqivTrytN9Kn2lukKkP7v9RpmKmrI56EQY8ill/zzuethHXcwbHIKu0wHWce5NZ0G9
	 l8TyORj5yFv2Bm/aKa1XylJl5KwA9IXFsIpC1CcyCd99gGsFOWIqqWj/58mFCV0XN4Ooo
	 u9URBktHXRs4HxiyPyXOTPW51AOSA71IYSlRcwABE4hQjjvBV/44kgET2qqK9Qq5vKb5E
	 wAcBmAiFSPYH2ogtAviMpnAUE5ZVFx+7KPKXbwhZRiCCqcMDuhQ75AlwLu6e8n7TPwVob
	 DGZKv/fBHvzhQFkHyeOUihvqBSAU7+Ibcf3lmhccdInVoLMAikcfEnKwKgGg2DEPhyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usGbu5Cc;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BB1606A31D
	for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 08:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2BB1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usGbu5Cc
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so18435711fa.0
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 00:45:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797065138; x=1797669938; darn=vger.kernel.org;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aIsZJXI5Lo8+PdPjRJD0pmSaBhJe4j7wUZ+UtDA9w08=;
        b=usGbu5Ccj96xELMCElijd5J2hE9yiQvnqaPvB5WAC8SQwMJf/juNKjuBvCvcWHV2wO
         y7wnFeaOrOLrugbkX4YxazYlNK+2TB6kFTOaGh0bRB+JnRl/w+cIjYtM6Yx7vXLT2hcG
         U6hcQk94ViosvepfcMH7PNW4VTu0AEaMwaar4XbszA1H7CNZ3xt/zjDVdnrer2auMzKu
         6J0xWekT2/5pOkK2Y/4Z9CJSRBs9XT0wqyJ4CYMdbEftRzLhkSwVkd1CV5v/6Rnd5h29
         lC0PePQNCxz5uAnq4YWOihxGtBXAxNOmHemkXx/QSmtLnc7Sp6RGlXxceRvZoGaInfF5
         YNnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065138; x=1797669938;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aIsZJXI5Lo8+PdPjRJD0pmSaBhJe4j7wUZ+UtDA9w08=;
        b=vmWmolumEsBy1H9BBMwjO03CErWOFAa0CB5GR0F+Y/gnvsJ/xGvKi75bzCXKuWEbNR
         EgIi33zTq5ez4ZV58FNqUJ+VIqOicYNvXyKf+aL9/4iopIjHoamrjfPU/PJtv8IHLlJH
         NBV8wG+Fs4InuwtUgUWw/p7Gyhai5s22xaIYYKiXR9qnROK+/IG/oeSqfZLqlJWmA2NQ
         tdK//kn6WC2E9fLDt1oEgi1JCZEtxQIrDXptHpYGB6oNodq5BSZhx2d4ybhUdk2p2CS8
         LXH4gcuv8Snh9dthmX+Fp/QL5nz0sq2Sid8mCfXm98MxWmJkeqU+Moj4h8AoUDN21WWV
         Rqtw==
X-Forwarded-Encrypted: i=1; AL+hErE7qRdrUyyIw+eanDqJ9/35tY6pdjmkucNCUWKTkCcERGSVp2qYFZZ6Ma0ZKepijZ2dgoNLI8FdfK0v@vger.kernel.org
X-Gm-Message-State: AB4q+uFTc++LBPd9G+DF+LK49pAV7jf3TRPHlgmLMlCEOmnwuUjNEfxB
	Y0gbT8xzJcX0vRjvQJS17LX5IdGasb69qSJ/ETuYx97pybr9jfbVrr8W
X-Gm-Gg: AZFdTZfmnbbpgenKRhHf/AdA9FRNiLq5rI6/lkyO0HKpLkqZC2ezX4LryLyiVvXIOby
	1uJW+1nxAa8JMJ/0rEtLOl2Xw1d2k4Xwzcl8UMDu5qNIAw8fqnUL7tORULg6fhcIfNocZVQ4kyU
	4AWvcaCwRmTlY09ROr8YguojXTJF1AQH2NFmZJ0DiWCOx1DJotU/DRc5mfNkprLQZ/1cEvX+BpI
	OCzkxRxTW+FouAKuDtW8Qehemwo+yMTv7VwhFXstuyTV2m/fH9B6nkHANYXfrVpJwz7/HRVF8uo
	L0pj3EuCJ6jtYxRqxaIMZ6Y2ITkCJR+Z0KYLkLi+VGTjtngyMeoYARilV3MmWNyfb2yMJtykJDx
	s6ELar2sT9n8FpXrLN9i13MTe7GSnzcXrF1s5xTEK37fuwWmX2JzhThSSpGmQ42K7U/FKDVSG4N
	F/tTcyDcRUVR+KTs0/n3d4XfmVklFgVdFNDhDa3SrEoi9uxbS1BWAj+6Qf0YmGPy1RW25mfalcU
	7dL4skAAi/740d5rYaMQGGuegf5iGo4rKhn1AZ33qyxgOOWk6yimFlacHCZSBEkZVcT4RxX3kZS
	8dAli94hKgRC7pq2COhCChoMSUaFjWIzPxt1rdq+u8MBOkGFOLpn2T4=
X-Received: by 2002:a05:6512:b93:b0:5c1:ace3:1313 with SMTP id 2adb3069b0e04-5c5189507demr102465e87.29.1797065137838;
        Sat, 12 Dec 2026 00:45:37 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c518f36a01sm58709e87.11.2026.12.12.00.45.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:45:37 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Brian Masney <masneyb@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Stephen Boyd <sboyd@kernel.org>, Jerome Brunet <jbrunet+clk@baylibre.com>,
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-gpio@vger.kernel.org
Subject: Re: [PATCH v7 3/6] clk: Add Cortina Systems CS7542 clocks
In-Reply-To: <179685725722.364129.13176771017870447526.b4-review@b4>
References: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
 <20261208-cs7542-syscon-v7-3-94bc3b586968@gmail.com>
 <179685725722.364129.13176771017870447526.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 11:45:22 +0300
Message-ID: <179706512247.4.6828433271457472473.cs7542-clock-dividers@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

Hi Brian,

I made the provider selectable on ARM without ARCH_CORTINA_ACCESS
and kept COMPILE_TEST for other architectures.

I also checked all seven strap values in both GPL trees [1, 2].
The nominal APB rate matches CPU divided by 4, 6, 7, 8, 9, 5 and 5,
respectively. AXI matches CPU divided by 3, 4, 5, 5, 6, 5 and 6
when rounded to the nearest Hz. The standard fixed-factor helper
would report 141666666 Hz for strap 6 instead of 141666667 Hz.

I can account for the rates, but I have not found a description of
the physical parent. The code only reads one strap field. APB is
needed for the system timer before CPU and AXI are published.
Using CPU as the APB parent would require bringing up that parent
early as well.

Do you know of a reference that distinguishes a divider on the CPU
clock from separate outputs of a shared PLL? Would it be reasonable
to keep the nominal rates until we can verify that relationship?

[1] https://github.com/futuretekinc/cortina/blob/aafa3821f0934eebe8137726d4e6d5994c1ac3fa/linux-2.6.36/arch/arm/mach-goldengate/core.c#L272
[2] https://github.com/futuretekinc/cortina/blob/aafa3821f0934eebe8137726d4e6d5994c1ac3fa/linux-3.8.0/arch/arm/mach-goldengate/core.c#L272

Thanks,
Fil

