Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130072;
	b=VgWKBdiD8v5Xa3bm4CW5IU6EXmLLCMU4zMYrfnVobLecfKJNJxx0tJ020iFiAAeIxBm0
	 BsMkwk3MmCUAKGKBN13JX8wxRQzJT7gdvSxjadwtj5LnQ0NyE7m5FO4PiGTYlwqp5Aw05
	 s09yALH2a8jijhiCJAsFV731y/p9dlAoxX6bY4rYG9S4X0thJ+elq7Oguw5ICQ9KeD2qV
	 jiaA9yAXXZJ4kzfWk3adGYBJ5FlxUi7ySohO8cxEbnWvm7jfebCqYQf3bg9ygvODlNn7+
	 wKWZDG5gGNZYGWtShI+gqzrQQqGABNMv2lCKzBm79FUIMNwpQaG6Rd6fEJZcURY9rEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=0vhlSZAD4V8q3YDVrrwHjFnQzXsKKGDa+NNgrySTiLU=;
	b=P1zGusVXISPjorhagR9rqd0/eB0YJyIwJxz2mCG0SZU5aVbBzvYrqQ2Uq9lDpRa8hi6K
	 jiMY0xG1ZHqJnwN9ijrQw+RnKCNE69pfweCkWcSkspZNmnbooT5yU7A2chSMi3m0Gl6e5
	 gW+POUrzaYEJ7mB3HzFQJgsrtxLxIVHS2NhjrIAi9LE497yLdUeoXQCuyKfDEHdVNp9oz
	 LBQ2mPOW8YwFx/jr3Uz8yUoixx16DUbtQt6Yrq08+BpBkafFWQfCvgqByd2r+rdwIqTKN
	 tGJu+vHVu3uGFJagXz67agFdlrG7UZOwEB1cq5KUJYrTmP2mW8/2MoKXIjbCnDg9f1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIIpifX6;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FAE4606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 16:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FAE4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIIpifX6
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-953962ef897so292451585a.2
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 08:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130070; x=1798734870; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0vhlSZAD4V8q3YDVrrwHjFnQzXsKKGDa+NNgrySTiLU=;
        b=JIIpifX6JUK1wJnkCd7VBPoLKy6fEJ/pwXSVgvYK1jfZZJS8S35YDngrpAl16EasVB
         dx4KUAbm3H7vhm1RVCXPtk4DwmHleWuuZsX8Re/3OtQCjCyqJwls4608K1jT/Am+CNBC
         4RcqCLmdmq6cGUAENBL5uuw1JMmgVinto9cjJ4hV45oioxyivedBxDCyyIpgCIx1JXHj
         j8prQ/HthY/t9es6NFfk9Xr2hGYL1aJ1BX4dL9kLVVVP3Q2TiHR45Z0PtMJGzQl6XDTJ
         S04NlJtm7JSfWpLCMQJzBtPagTLYMRnxBM8FtVxguI8/TIHAiZugVP+EcalVPXgmgy79
         YfTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130070; x=1798734870;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0vhlSZAD4V8q3YDVrrwHjFnQzXsKKGDa+NNgrySTiLU=;
        b=zgboRxLpIVAUs+4M4t+UF14+mntiFgX3FXIfvyskgNYgij0JA+a0pOq9DTq2yZOTEY
         kPtRCSgpClrQqItaq28TCfrB8Deg4JzdHBwOgf4LECc47ruSy1xSfMsEdHaSrsnRQKNG
         x+yJWwtmKiF8BuOAQ8DzNqA4fWBXr0J6FzW46tqUtaIkfW7WR+mz7myiimQSwAC/A1QK
         yYXQ/V/oTKqO20Wle+3W+loY+DcvUEwX468EUkumudyf96rPsXjMhB0b3XrsULeDqU4F
         R4iJcGofjbV1dCFVnwFVZJkgIh39vYRrtZ/t33N7qCoKwANzbosWgrgGLAWcvia+BIon
         v3+Q==
X-Forwarded-Encrypted: i=1; AL+hErHohfCM5OVEvtssLqTGODn6ZVReFHdqR/4623LjAjorYKQy3z9UtxGEZXsx33HXaRA1fEEnnjH8AHAs@vger.kernel.org
X-Gm-Message-State: AB4q+uEKuE89VAS+bmrGvsUBa6z8DEPPsyvlTxm0plMnX+FL7oJRwHfw
	uQzrnfjZ6iUZ3oLGPlWdOTTN6LpROXtyLwBVCuvwleC9W1LV4bcJYDWr
X-Gm-Gg: AZFdTZcYBZntZZMR922vNRiPmxAbFhJEAjKH8MsJ2ksKcKOPjQEpFK5at8dVDVuJDt7
	FzONkBQ4T476on417WSEUXv0m3R1lF5frpWlqBx2NYXWTsv2YLEgtjVpGifch+gVKY+EGG2CXU6
	Ygx6PicLXC+u7cUqi1GOVA7C/DJhyARIjkY4zxvOEc4w094N55a/y17Sw54VRqXR+kYOOTn1Yvl
	rWdW9w2PK6zqEnLeyTmHQOby9ZtpNNXjJ56aiEb10hy7mGVRqMTSdhlFzUkZw7s3xH/nan6KxMX
	j5Ah+ajbFeKpOyUFVqRYgv46GushYeCGRxQdXGrugqowubO0FRIJwelx7wEjkMV1mZa5Z+RjDjI
	22pZyJiR+xZchU9fXwjectPinTDQjm6R3I+GxLrU3s9z3ZkmIua5A9veicAEvczxKXoNhjyGzu7
	b4ofKzezhismkxP4T0w48/+mPIlqYdUSyrDAKMngdBOrWtCo4uhZ/FU0rvzYITI+nYYFFJ8GjOH
	LLd9mClh8Jy2ZBMILFHgvKbznvNaUXNLmdAzY9eWHiMrtAyIMVOf/Jet2C6l+93eHUDYSxZhdIl
	k+DSO6Hp9e4+mnHIx24bcb4RPKdmyDf6KeFDfdoQ9wiO7O6VJbldS3CbEpvxB79j/DSa2fKxEm4
	hIvnWZzjJZH0+FZ+Lel+iPlk=
X-Received: by 2002:a05:620a:1a04:b0:95c:5f1f:88c0 with SMTP id af79cd13be357-95c5f1f89c5mr44608785a.80.1798130070479;
        Thu, 24 Dec 2026 08:34:30 -0800 (PST)
Received: from AMD.home.local (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f6b37sm1324694885a.25.2026.12.24.08.34.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:34:30 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: wens@kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	"Alastair D'Silva" <alastair@d-silva.org>,
	linux-gpio@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on A733
Date: Thu, 24 Dec 2026 11:34:28 -0500
Message-ID: <20261224-0345Z-a733-pinctrl-auto-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221131357.2904549-1-wens@kernel.org>
References: <20261221131357.2904549-1-wens@kernel.org>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Chen-Yu,

On Mon, Dec 21, 2026 at 09:13:56PM +0800, Chen-Yu Tsai wrote:
> - Writing 0b10 (0xaaaaaaaa) enables adaptive mode as intended, restoring
>   1.8 V eMMC at 150 MHz 8-bit HS200 while keeping 3.3 V banks (SD card
>   on PF and RGMII Gigabit Ethernet on PH) working simultaneously.

Could we check PC on the Cubie A7S before changing all the banks on
both PIO controllers? Norman reported that with PC left at 0b10 by
the boot chain, mmc_select_hs400es failed with -110 on his A7S [1].
Both 0b01 and 0b11 worked for him.

That's a different failure from the -EILSEQ at 50 MHz on the A7A.
Norman, could you check whether your A7S still reaches HS400ES with
this patch, and whether HS200 works if you limit it to that mode?

> which states that the GPIO groups default to adaptive mode and that
> "In adaptive mode, each bit is set as 10 in GPIO_POW_MOD_SEL."

Which revision are you using? In A733 User Manual V1.00, section
18.14.4.6 gives 3.3 V as the default and says to use 0b01 for adaptive
mode except on C/E/K, where it says 0b10. Section 18.14.3.6 gives 2
for adaptive mode, but the tables in 18.14.6.1 and 18.14.7.20 list
0b01 as auto and 0b10 as 3.3 V.

Could you share GPIO_POW_MOD_SEL (0x02000040) and GPIO_POW_VAL
(0x02000048) on the A7A for the failing and working cases, and check
whether changing just PC (bits 5:4 of GPIO_POW_MOD_SEL) is enough?
PF and PH working at 3.3 V would be consistent with either fixed
3.3 V or auto. One other bank to check is PG on the Cubie A7Z, where
sun60i-a733-cubie-a7z.dts specifies a 1.8 V supply.

I haven't tested this patch. I don't have eMMC on my A7S to check PC.

[1] https://lore.kernel.org/r/wzwsbUKM-fEhYpTIhswvHly5oyuMCPDOExJEWjbSf-OS3Lrwx2H_l9CUfuMITJUK5CyEz4pNojUFRzjDDczUQmX_LmSWwF7DVSceD34XeHY=@proton.me

Thanks,
Enzo
