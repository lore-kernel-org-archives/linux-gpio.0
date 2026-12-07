Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655156;
	b=GjzlHiALbN/Nve3yO7cuNqmnoKpJod6b2Szkg2gUq4/o+oZ9+LZkwi5q6D7/LB0F3G4e
	 Z6mNCEk7szx9kxDJKcI4Lmmd7hpw3CUsmcQ8RHrySryGsdWhK5vLNrOtvAr9SBjUGjsFl
	 99R2S2+FNskCwFA+H2aNsqQPHzwYdwwGF18qfaAZghkrPHazbpF7Ekg7C7msfclg4lhzr
	 1NMWDtgWImL7cWNN2nOD2whVKCV+4snWY+f7BFSHV3Xjl7OYvLXXGLkWmixSFBFEEJhfF
	 oNa7eZk0d/AZfsmmB+Xz4/QAhAsxYTxrW6uFg5N+QIjdAl8ermRkOJ24RWCkycrV5FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KegdKGt+9wdD3nEbbBZeD64hNzrg01+Z5t6rcPrZnsw=;
	b=PMFuL4xMg84ddf1/tRnyHhjHGks+KfyNhlTwNe9IjPxMpOQwfHI9eur/Lo7i74rpRJqL
	 xLY2zHZhcm/VpzPptzt7Y2NIvw20KY3AHE4egnZD/cCHr/L/axRXg4GtCQYWUPW3K97jO
	 I8zhjqbedqrXaq8XWzQKAdZ5mkeR7A+Tf9YGeCJQV1zlY9q5MZyOdyaq9bX/jK7sZZ51m
	 zwhgLehcH2BzCZXL5CMpmS5Q86zXHEmt6BqCaRDlk+rQjKi1i/fWt9KtUZVgKQkHkk+z+
	 GjkI/jiapIJttPk3uEiitWZWTpJeZiGvlOobKz9P5WF9Zrm4KcKBQ2VluVPbi7l5QQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bE5hs59s;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC29F606A31F
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 14:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC29F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bE5hs59s
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so26960185e9.3
        for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 06:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796655154; x=1797259954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KegdKGt+9wdD3nEbbBZeD64hNzrg01+Z5t6rcPrZnsw=;
        b=bE5hs59sSiPRCnGKjP2gAc3gW+0xbRbv0qHI4JGZNYHOjJ81dhVosQz/SPacUTUzTZ
         DvCzdmPtgZrJVVeDGONh17ozfM9E8+uvuy7hFtpQMf1vvWhGe/MGK4e/YQLWqmpefjdn
         Wke3vF/AQb+oq9siuVOTvX4eoeraPb23atO7l3B1COIuCPSEY4BVgdUEh5/LtOB4JhUL
         DIZKhdAYYhyaeS35oPJ93p4mYDrpgUmnNkgKOLIZAcl1r+VWMROEEoriHyexXZ5vzFt/
         L+28iT79QtJ7k6caXkewC99BX3P8/bZCGgG+Wwsz0jTZNuAVmDEGvGU+QiOU+G/iKLvt
         xBGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655154; x=1797259954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KegdKGt+9wdD3nEbbBZeD64hNzrg01+Z5t6rcPrZnsw=;
        b=HKfhKyL+9MNITx3Dasw8oe7BMPX4uUfyn26J82ngL1HKB8XP5vtFNe57tefbc1NHJG
         LUa0A0l1iDj2sftZsqmyaEYUf1JUiBKh1jm5F1mRrmsvHX9FCLfv4s9T25+PAY+ztVct
         3lfvGDFUwYhA93v4FQ4NrLW9n2aHRJEejC/deljg40ggcjqrvwPGLD5OhW2PLbOdvsAy
         inmBYphNrjTADLMief9DWdpP/c6FIOnlffpazwFhitr5Jp9eQJR2N+kl2i1AMdFcKv4e
         Gm+kQXQVyeXbB3bGBWZYeh84j/Sy64mFtrStl8jTBraosmZivV5Y/ieumcIlgNtBudeK
         sxdg==
X-Forwarded-Encrypted: i=1; AL+hErEzk2msPVbfDcU2saFZDadpYOR+WsLz7WrcoJT0D3koT6hkG+q8WL8gvBoKhOo+v155hFltaZtE3DvE@vger.kernel.org
X-Gm-Message-State: APuU4Z8z3CNAFa2azzXgc1C5LR7uVG7gZF1dpsebVCDFz2+9B9GXe69f
	c6EIRTJnjhXRMojYxoaA3gZmAk2LK11Rg59MeljGxXUPj0K1S9QSE8fZ
X-Gm-Gg: AZFdTZdinr9cwPTIIdzm69IZ8u0IpjviSTJqRcROMnA1yV6rwKyUCFv5dDT3JnWjTxC
	xotN+cRhti3IhJTah1L/eu36u4k654IZZdcRzOOLUqrFF/Rodmc0fPzmFpftKxWtuEQkGb8Cju0
	1FRh4T2DdJYQrtUsp2ARvBHOyQlFjBctZheFh+v9i0uIXabIIyYkpKKcsmz/O33aunH7l8ecEtN
	wMm5ZlejhxW3SZ59PTKScuazYdk4C1+NY+DcXq6sP3PAa3YGETzLSn/vBGqo5nPyJyRyE1yhx3L
	SqDS/KdToYfLILNey8E68LyeCuMPH+h9n4bI9FsLBuWuXrGBybG8plt4z0d59J0dXEMBXJurpW1
	mrguxnihNLvGYQbIPbDqOv3a/yO7MuxEZxZK2/uscyRbNtat4YxmWSKaJNG0QKq+NQS0ipW9i2t
	PoP3Q+lhDZa+mdgZWdxkBHGU/q9p5m8jWTxwwKRtApkyIJNCWgszA1PuehbuETad1h3UuVk0NUY
	TU41D6sDv5NoPjC3d4tyzAzmh0IBmTj1undsUbgHnCIQjFf9bZoGh5rMmK1mGI7WXPryUyXs8qu
	7taV3lneu5P6NyKhdfKpvd5+GMtSjq8q3uJVr3jCAF/VQlMqGEdozAJJz2uOiZfQNkQVZTjeNiv
	BGFGuW1Y608sMldPafVQXq0z7YS0EwZOPgoo=
X-Received: by 2002:a05:600c:3104:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bbeb8c8fcamr232176005e9.12.1796655153823;
        Mon, 07 Dec 2026 06:52:33 -0800 (PST)
Received: from zkzkzk-uk ([2a02:c207:3013:3986::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm24220424f8f.15.2026.12.07.06.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:52:33 -0800 (PST)
From: Denis Pisarev <pisarevden@gmail.com>
To: arnd@kernel.org,
	lee@kernel.org,
	mfd@lists.linux.dev
Cc: arnd@arndb.de,
	brgl@kernel.org,
	linusw@kernel.org,
	broonie@kernel.org,
	lgirdwood@gmail.com,
	alexandre.belloni@bootlin.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	Denis Pisarev <pisarevden@gmail.com>
Subject: Re: [PATCH 10/14] mfd: remove unused rc5t583 driver
Date: Mon,  7 Dec 2026 15:51:28 +0100
Message-ID: <20261207145128.19039-1-pisarevden@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20260909132153.1596191-11-arnd@kernel.org>
References: <20260909132153.1596191-11-arnd@kernel.org>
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

On Wed, Sep 09, 2026 at 03:21:47PM +0200, Arnd Bergmann wrote:
> Ricoh RC5T583 support was added in 2012, but no upstream code ever
> defined the corresponding platform_data, and there is no devicetree
> support, so this is all dead code.

I tried to disprove this and could not. On mfd/for-mfd-next the probe
still returns -EINVAL without platform data, and nothing in the tree
instantiates the device. The NVIDIA Tegra vendor kernels carry a copy
of this driver, but the board I found using this PMIC (Cardhu PM299)
registers a separate downstream "ricoh583" driver, so I found no user
there either.

One bookkeeping note on soc/board-remove-7.3 (1982025236bc): Bartosz's
cover-letter ack ("For GPIO:") is on no commit of the branch, including
the four patches of this series that remove a GPIO driver (rdc321x,
adp5520, rc5t583, wm8350). His reply predates the fold of
gpio-rc5t583.c into this patch and quotes a diffstat without it.

Build-tested on for-mfd-next (93360adf2793) with ARM tegra_defconfig
plus the four RC5T583 symbols enabled, then again after the patch: no
warnings in either build, and the rc5t583 objects are clean under W=1.

Reviewed-by: Denis Pisarev <pisarevden@gmail.com>

Thanks,
Denis
