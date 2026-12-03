Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267053;
	b=4tB5T0kLojVprspddEYDTmPiQWnfpcO/fOE4xvfucGIoftGgJdgPMJPl81/NQwDRZWLc
	 x/M91rkLYfBn8G2jnXXqkSQiEfpx0bJsCKPI+QHalFg0+y4fizq/Ln25EM2g5yzIC+KBm
	 gQv2A5Q2/RJ2+7AjITq/5ylgFQ2cv+5XovZSq0tUSGoim7rRG9oZ6c90kC0bktxi37c/8
	 mD3rWVevyyEyAFXkCYLj2DDINB23ZDmtq8rpv4J5OnsjOWsLoQ+X/AMM7BwLNe64g1PWP
	 gby5pa+jA3Ew14qKKMsU+2lnEGXaQBrgb2tVHZrVP9+c18ZUyof1cuZVJRZ9fO7lOwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XfbIEs6/L+c1NgzUwudamUyTxqMBDTStpvtaU6UBkYI=;
	b=tFBBVoNbGLfJuuIMxMl86Xhc1hNgrgNpZ0n2wW7h7DBBmfHmJDYDdlaf8T1lvLADJhL0
	 Si1c7F46QdyBIDuzwQ6S6AyK6xP0c2FwXBTaEU/keCQXhUllb3SMAo4QAWlZQClTgQj8U
	 6fW+sXNGdtVCzuYeGhaltzen54fdJcxfZarG5hxAgFMgIkZCbNmQjhUXAvfKArtvdSy2/
	 GBxMpQXdUWrXkIH7ZzaBXnUElQ0chXlVxJYCHw+4L3qr5luTuNI6cfnqcXP79gM5Jg2Uj
	 jF1dkwRl9VXloXl6ja/aBdBiMXsV/QLvAuu4+keRebVw3W/FALp43O5E+EsUlYLgvOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yaGh2yTw;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E2F606A683
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 03:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7E2F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yaGh2yTw
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-385c497bf94so3802346eec.1
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 19:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796267052; x=1796871852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XfbIEs6/L+c1NgzUwudamUyTxqMBDTStpvtaU6UBkYI=;
        b=yaGh2yTwVrnFGB757HSwOQDPqQohazpt0OFT8W+w930lHn1ajDJa7iseg/PLFWS12j
         q1R3CIVEHplxqzhg9LQDb70dqf12oQ7PHP/3jcQ267fDK1GxaQHaJhtGtr6SnK/+0OUp
         Y+QM63w472Et2rTlLcEkuknSdhK8Ig7/AK9Rs//oMHvtczwT/LAbT/Wg7Nat5FHs8viP
         Xg9g68aFIgQARYehdUfbzw1dLJU1DjIOE/oP0IWT15D2NatvLrgdMZ+DiBvEdvbOYo18
         FVGZsXYn01H35Tknne5Lvjd4r0ewRE91kUr+ZI6fUd2Sqexb2WZUA7YO8fUNpD1q0vUf
         IHlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796267052; x=1796871852;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XfbIEs6/L+c1NgzUwudamUyTxqMBDTStpvtaU6UBkYI=;
        b=td4krYrqBFzWe4Oz2utIPdCYLzUqkIcTgBccPmRAGhkvPu/fR33KDwn2qbj47idq+p
         8CZ1H1am4DwT8tYcwpp4LQRrDV9zB9K7OrNUOjengtP/PpM30frOwpTYwuZe8htfnMOH
         13tYYFnoaep3Yn/G/0YkHMoN1+iG1TIWEc+DhP74XNIJAqWGxpwFwY4xI7/CoSbwrWvn
         bJPLFls9KiZdtsajb2SGNm7FHljAlHsyfmuVYoD1rj076ptpNjlcEO6t6MJL8of3iva0
         l/a+SljEs8MdaLHuQXC4CMv5NoLXp4zZ+WlmXrcMSutkr4M8uiKk25ymuVAdvfU8hg9i
         EeYg==
X-Forwarded-Encrypted: i=1; AL+hErH1ndlDaLhE5nVsABBtNKu1XWrT5LpJmk2OjOHyjus7RU5/qFVXTc9W2MUWIYm5ZeDonmEoDmS5Wxqm@vger.kernel.org
X-Gm-Message-State: APuU4Z8tObCdXC1Mw/6cM3GFCxXsM89MAYsbfn+DpmotwU8mum4TMMwH
	13bUQM30Q3pa0LMPs4bzepvfyIgvdsssukpvOPrGoIL3i1sWgd6wRZ/j
X-Gm-Gg: AZFdTZdKpoB5HjK5hlXL74f3HeWDHRlJXxY1g2zX1BHtgyJCZx39PyKiPEMVG/Ri8sx
	Q98SOJEAt3N2lO4KL8Rc1ANwlgAJYKCfz1EunyW40NBvVUT8ZMCpcfo9muC67Tj6jw2R6n/07zo
	0aopu3w5bUTOpD3w7kmsPEbfUGUNSWJejft4w+e7/zsivwIcr29gPjz315VSSuu7ICn4+zT+0VC
	nGgooUcNkHMWdMdSoVVrj15JOLyr9yKVEWopyu8bNTEuvfXvszatILUuvv9EGMY2TcZ11+ZEExV
	cTq0XpSjeWKibQpZ1D2O+XDT+IIsAhJhTGN7dWhsHVWb9bMw8et7wxESHmEzr9bn16eHmdvdINm
	GO0K6BJ2GE5asDpSPfpuSnqysC62niTaBUFoezPO+qh64sT409p8K47LzItjggxB+91xuNIGsRE
	tcVuA0BG1L4PA/2V+200rwGpCm8qrhwIptgKtw9Vjx/I6doeScp0t4d6GIhkCYp08S9iqXD9ms5
	SYPKAPs5LCrIE1me+eRV1i07MD8VorpjIpBs1G38pPpIeacnjMdNhMUAb8A3RrUitKEWrR/ihIL
	okXaTs3zuqQllm0THlk/9h7Wov2yLng1gr5Z6cG1rY5KUgko5fZ1hTA=
X-Received: by 2002:a05:7301:d805:b0:387:4455:b38f with SMTP id 5a478bee46e88-3874455b9b8mr424602eec.32.1796267051577;
        Wed, 02 Dec 2026 19:04:11 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:6099])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm108654618eec.19.2026.12.02.19.04.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:04:11 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Norman Herms <dockseed@proton.me>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH v4 1/3] pinctrl: sunxi: dt: number the IRQ banks from the first one that has IRQs
Date: Thu,  3 Dec 2026 03:03:08 +0000
Message-ID: <20261203030308.17770-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203024338.13729-2-pmazzini@gmail.com>
References: <20261203024338.13729-1-pmazzini@gmail.com> <20261203024338.13729-2-pmazzini@gmail.com>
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

As Sashiko pointed out, this is missing:

Fixes: f5e2cd34b12f ("pinctrl: sunxi: allow reading mux values from DT")
Fixes: 3fa025dfe1e7 ("pinctrl: sunxi: support A733 generation MMIO register layout")

Thanks,
Pablo
