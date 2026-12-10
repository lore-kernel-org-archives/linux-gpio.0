Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895700;
	b=vkFxQlnlv163GfgGy4mv1qHHR7l0D4BjuwDxVi+lsn7QnCBu1CUpgSVpvHbjw40bHFpX
	 cLiM1oM8rywL6g/WESuN9aISJkP1Th5VS1mtVhG58qyNuyfVHO3mv/LY+D9GNf0Bw9kEu
	 4hjeTgdiHjVMeFxutrke0aFESIUpBV4hJHfJ7rK+oTVZAbkPuJZ5fNfrWf9rEaxKSLLZC
	 LX8nUI9T9eqcykInWkv2Moddi6gj7kS8HggHdnEhROqzSv5Bhf3Bvn2CI7Hf2tru5aKe+
	 HYHuqtTdCabOkp6jd5qMOuLgW8IKm5dkzmRB/a2ru8U4DRpAFMD3AV0pMl/0FI5Bi5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=E4XloFoZQ2Gfs1j5eJPxI1dWWs0hdXxfb9cSkObTqOY=;
	b=NBVMoGhOC8h7OmZ/C50/xH3CVuw6gBX+UtX1HOxjtph9BOe7JsCaXbNX3RJPzpl4emJp
	 hvWoqBl8STpOmpWfL7xcC5FbE0oteQ4kyHfBQR+IBnMP1SpjkYeX5ehT8X1Wf6vDoyfQQ
	 Yc9YtVs6afRP0PFIxxawXs4QE7jeQNZgaoJEsDI7xU0qR3eXWkhUg8Fg8U8meO24vuqS1
	 z1KIw+xRFuQiCDDkbeBuu1THbq4oH2x9bSbNt9bLKpXeTJ7I29N4fsJyKW6vsAzvWhSw7
	 7CNGDMZnAAY56wdokUoHOB1VYcT4ewnS1YMXZmlPL0EaKG96RyuKLHiovQeBY7UmiHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aOYoCJCV;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1624606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 09:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1624606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aOYoCJCV
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f1ae9cd0a2so13913635ad.1
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 01:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796895699; x=1797500499; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E4XloFoZQ2Gfs1j5eJPxI1dWWs0hdXxfb9cSkObTqOY=;
        b=aOYoCJCVfkhgWoDgX7QxUV1bo93il1c8+4qS7mB1JWq/IcgAboZkK2xnJUjHb0y2Jq
         SB/Kgmr3Z0CjotrgxL/L1fJr0XIwstpifUb/+hywdGO6FFZVT/tw+qUghEieOYUJhzDT
         Z8vWr4u/kYVctml/kgxCE+MetFl3qeeKi3LASmUjK5p6dg1KHxocgyD/hyEQdStg4Y4s
         2NB9uw6e7FBH7PiJHN3AGVGi8IhbTC8TQlpWyiU0MJwg5LaHcORUxZA/CSUSgdKrJknz
         xVwWC698IgIJs6mJEPwWoP4T65b67NHjoEnyf8OoAym2j++NF82tFCkMbevJRsv/Ro70
         ldIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895699; x=1797500499;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E4XloFoZQ2Gfs1j5eJPxI1dWWs0hdXxfb9cSkObTqOY=;
        b=vwiWkBk49lbeZnRq1v4otRklRRsBMtJYbKItQlCEG358rGw5D0JIZFLkopsMpTwQrr
         e2UChBK06HfjlExSvG+ADp0Lo7jphTxKtMP1Jw97bROWkWggGJEbYHKN9Yv1Gs4uiSQW
         qGhhPL9hSdQBFgjHNqwmU0TwwvKe7JsBZtPTIfQuY3G16oxOE6O2WaIfd1gf8eC615KF
         YI7z7/D40GOF3mETXYtSUPtnfXDPALfXeJM+g7dFkSUkfe/dra0bRptwCq9EjeWf0GZ2
         kYZcYXGIUJ+/I225Cr+bUf1ylxVaOBd6174AL/MIwhAf/U6kyHkeCABoIdRokIu14Ey8
         3lJw==
X-Forwarded-Encrypted: i=1; AL+hErGvBmUQrld49h5U8beNJqJKWNQkN9jIKMoFvPB7ESauI2qSbiRmD2sSt7fFxqB9clexfcCU2b6NQtIP@vger.kernel.org
X-Gm-Message-State: AB4q+uEtT+iYBUFN2MuqkhAKxWBz4jyQZVrNLmiezQZzz07wZH1FupXB
	bMYtyrtcCncwEciC1dfDCwAKQCVa7lrahagYqv79z4Wc+yXZ1nbOwKzXjo6Je4V/5Q==
X-Gm-Gg: AZFdTZf4UmCfeEOIZZsvhEZV+YbXVdiAGCUyFVINV9TEe0nT6w0Z2K8S3+ZrU7p9NdC
	9Ijv8L1tayH+pEq/dYbpdxx+L08dKaKlMEb8U3SenxsGWGqj49/QrUwhN5lA2005VuF82iYW+eM
	C7k9ETwYpJeSwra9VWZrnwu1E3wOIKJ5i4iLIKUgVXt3CXvnnk6Ma30DMWSNJ3pwxOqfVjaHnSn
	CmpnLMw50veSBhZjJ4T0OHzibJTsZfXhpewER4Sgd3qwRuKhAQIn1BRW1gkRM9cQQKynIW8tgBh
	N6hF1NaJrSSot0tNGYoV2Li36ZzvbwgaBNRIieHJE1k9Pic+3vPwywjDkLOYhLfe3SQ+YYtHtbM
	KjrSG0ol6DMtGuBQ0oZNPCyWHJc7rL20s5r2dQckQOAvS4GlTw2FSoYl3+9c5G7z93NcBP0PlXB
	wNaD85LKOaTFnwjPpoix3hOA5tyaVdbp7m0gSB8kqsNkMhljEyldEXFUeIo700JBIIxIZMDIKsF
	UUVVCvdOdR82dfL5EnZ7YoSrX2tbQ8u3pQfnqsaE2dyhMvdU00XwvQCdyNn8rKB1pI3vh70NHod
	NQxv5jADgnFoxL94D1yjpBiZ7FPeIh7u7zXKgcvboVY0WQD53YFEqspoG7lpb+E6wNMrouLRoRI
	1YbvfcxT7ywFM274/Wcc=
X-Received: by 2002:a17:903:32c1:b0:2eb:3599:aa2a with SMTP id d9443c01a7336-2f42c53be18mr63404105ad.56.1796895699038;
        Thu, 10 Dec 2026 01:41:39 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331931sm35593065ad.11.2026.12.10.01.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:41:38 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linus Walleij <linusw@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	soc@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
Date: Thu, 10 Dec 2026 16:41:32 +0700
Message-ID: <20261210094132.870763-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAGb2v67yz2bZE_fL4zDSgig0mDjmz2bqXROiTvw6MCorwK--0Q@mail.gmail.com>
References: <20261202103853.3885406-1-jjc@jclark.com> <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h> <axFXhmo9SIPVT_F0@arm.com> <20261209080241.628879-1-jjc@jclark.com> <axlxU3dL_SMTyOGo@arm.com> <CAGb2v67yz2bZE_fL4zDSgig0mDjmz2bqXROiTvw6MCorwK--0Q@mail.gmail.com>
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

On Thu, Dec 10, 2026 at 17:35:54 +0800, Chen-Yu Tsai wrote:
> The problem with CONFIG_GPIO_SHARED_PROXY=m is that USB when builtin
> scans and enumerates everything, and if say a USB hub has a shared reset
> GPIO, then the onboard device driver is going to request that and get
> deferred probe. The USB core then fails the whole USB port / parent hub
> probe, and retries again (almost instantly). This gives you an USB message
> storm and probably never gets to mounting the rootfs to get the shared
> proxy driver.

Hi ChenYu,

That loop is what happens on the BeagleY-AI, and it is what my
onboard_usb_dev series [1] fixes. Maybe you could test it on your
board?

[1] https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/

James
