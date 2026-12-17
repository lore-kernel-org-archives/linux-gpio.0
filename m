Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476234;
	b=Bl46HDcKRe2qFycTRKXVkQ20uexOXZN8WrSwp5wJ9OI7tQEvsm/pke1OdyrRWfXKT2Xu
	 9dHz2sVJhiuX4cp26Q2wRMeLFC61CWOgZY1xCHKIHPhi2duVJ4k3P1JhJbe7UntwsYJ7b
	 N+MGl5omFmxrVeDscM1Rf6qCowfn/qFXz6nsDoF+46cJvkK/uPYIydufhFAnRkQD3Lidx
	 175eOn9+GxuXzdrv06f1/BVnKamszphSREg1gf3TXvbbCfuv/ClN/cqIxS7+3WrZJSKPp
	 YiShnYWa0Unm4WlHijCUlkcpyx3o075yYLEwTZYezDk7P3btpsEIk0C3xEq5KA5OAfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=3XgLZN1z5fNdMRxCPQenbDVoAeu84/EKJK27DWhUr4s=;
	b=uH3TBXQjUGIs96S9pSMTYg0w3HE4jXiIdVCQkty2mIo1QXBnZGton4mUceHYPPBfd7GI
	 R8Xcwyz5/ybDH1Kjze3uI9i8P+wAtKTSmh1mKoseXsY+V0GMSutoNEuqVzTSQiNQKxCAZ
	 1yPwkh1VrUfG0Qt8mW9QaAz2f6LH7e/I64fQMIamJvLk98aPCv1Ouz+BBuXMeAdtAeuqH
	 5fBHE7iH2k4vXQecDZfG0JMozrxblyljnEOQMfhk780XdYR+osOuvl2fOaEKNPzGfifAL
	 0J8zXXOyb9J6BGCy81c8yHDIjYiEEcEu7ekyAAPaLfix3wddxv8+V5z+UXfdmad9uXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zl29CW9X;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C81606A322
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 02:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C81606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zl29CW9X
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cc758830601so204070a12.2
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 18:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797476233; x=1798081033; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3XgLZN1z5fNdMRxCPQenbDVoAeu84/EKJK27DWhUr4s=;
        b=Zl29CW9X3W0HHLcQd8s1xYV6f4gbUXl+XQ3Py4DkJ8jtIxD5s5BS3tmMV3orXD7S6q
         0Gq2MEvYXpfvgA+a/RvzPjtIMZl4nrmyokSLZxhX9Fpzx/KQbkbRTxbN+GUwhR5g/V5S
         lJf9mUqclSliHifoqQVmOdLlqx30LeigLxuSqkZUJpSGapdNTtbvVi+qQY0AabB+QbgW
         J4Ow5SyK8rVNSvQ9ypfyZ+OkWAdNZ0EXf7MLXbsztC6d59yF6FWtznXwMIJdy+8tYI2U
         g7qlH8ytsDUx0PEuQ92VUormb3Kao4vMBXA1K8xU9z9NhjZcIcEcoyhL4JcFt4hNt0vk
         fXcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476233; x=1798081033;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3XgLZN1z5fNdMRxCPQenbDVoAeu84/EKJK27DWhUr4s=;
        b=YzoXxOcgsV1W1DlbPUR9wTXxc515IVSt2SPzHKR8Ap+6y30ZpPzMa+6Gdt3IDXaLXh
         gPlU05LJO9iY0xDFbm9xtIzT4YjpdiolLLZCCKyCEM3H0dTHlMv+O16bgS2eS5FMmzB4
         XZmO4c1QKD6YQgAXWSkg+SyVGZwWNlhWJuStboZVVKliXD4eU4al4K1QfOun5+CoOHlK
         LckykBU/XtNAmu3DBIIinR8Bas/4dTrXiteK8xvC4/IIGWKdB5c6YyEPiVi8+OXOLQhT
         0vwAqjTwi4ovA03j/AV0Ok+BfyK5JQc2HG/NCeoq6x6AbYvqGRHfQ3LX/tLQX+Y62ATp
         J97A==
X-Forwarded-Encrypted: i=1; AL+hErEDVbcQEvGy7nosF4Fk5nOpR6iH1Mgp8ORqdf4Io/e6FM0Jfm435XrOImEB0dZcnlwzJudYpj49TdvN@vger.kernel.org
X-Gm-Message-State: AB4q+uHB3KOAIyTVma1YtjxMjlFt5fWren1idUXrdCW+muqM8OVTSdjB
	Xn4LrOTM0uwVoy1mjwbyLUpHoCzxMq18AABvbAMf9qz+JMbCtE/6WI+u/qHbDQ==
X-Gm-Gg: AZFdTZfZjcY3MHW7RdJMTonxE+qax0ZdqOeDUzARliNwd6HxorRbgip+NmOvefpeC3l
	Ds79H0YfskByNz8s01aQiqEmMbk+7ht07qwjKFE3RAgPKPHjAgoolsn3rPDxj5J6lLMicnHntNX
	J/JUixjneVhWHUaaqDHluGT9Zp9ZemYtCQLT57DRr59rYaXNu1xxiYZBYf85S+dMTickEJAa9/4
	wbsi4yw5qDROIefgbDeoiNzKroxWqvsvOCb227lyfzhN++RkZ+vYF9gWENQ42u2S569GSxkPGZx
	Dv8K70Dd1C8WSJImzyMTKIDVvXcSW/DPFO9o+E1TYlTAp40qWQXDilITQqt80N4XyyImzGlbwIh
	uMJ67076Wq9oPJMdWwRUrHsRzQZvrVovupRiOZ4VL55PuC/EA+Q31mR/4UyQaSkWoNb4Omwonis
	0cWra4rWHScXU7HcfNSckCQipp9zdEPFEmKDo5N/pOx0g6y8MZfPkQexdRcQPkpPNZxaOLwnbhR
	dnV7rdIyfWrg03kFrd73gZb4mfZzR1jVLlxnBuvKWKmPgiW0JP5Y7mYmL14Yt+oV48uW4JLoUBB
	/osCpo6hIzyw0t1d5tZc/ynjvdxboavMi3kcgJlDa4JSE1GjSeQE0XFyp/9RTM+yrUbQ9UGzMgR
	8PbhgunwzAR6v3sjSW0VWrwI=
X-Received: by 2002:a05:6a21:8a84:b0:3f9:ceaa:90e with SMTP id adf61e73a8af0-429e8f8dda0mr592707637.23.1797476232892;
        Wed, 16 Dec 2026 18:57:12 -0800 (PST)
Received: from [127.0.0.1] ([2a09:bac1:76c0:450::21f:e7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80e750sm4273200a12.3.2026.12.16.18.57.10
        (version=TLS1_2 cipher=ECDHE-ECDSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 16 Dec 2026 18:57:12 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Emil Renner Berthing <kernel@esmil.dk>,
 Hal Feng <hal.feng@starfivetech.com>, Drew Fustini <drew@beagleboard.org>,
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v3 2/2] pinctrl: starfive: jh7100: Reject malformed pin properties
Date: Thu, 17 Dec 2026 10:57:08 +0800
Message-ID: <179747622893.10034.884584617892123141@gmail.com>
In-Reply-To:
 <CAD++jLkOk6+ft8JsC_onqSg6pcz9r4Azo3LjNvYzsgKAFOM-kg@mail.gmail.com>
References: <20261206023035.36598-1-zhiqizhangg@gmail.com>
 <20261206023035.36598-3-zhiqizhangg@gmail.com>
 <CAD++jLkOk6+ft8JsC_onqSg6pcz9r4Azo3LjNvYzsgKAFOM-kg@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Linus,

> This patch does not apply to the pinctrl devel branch.
>
> At this point maybe wait for v7.5-rc1 then rebase and resend?

Thanks for the heads-up. I'll wait for v7.5-rc1, then rebase onto
pinctrl devel and resend.

Best regards,
Zhiqi
