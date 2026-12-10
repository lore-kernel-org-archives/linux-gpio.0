Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916580;
	b=ywQ38w4rD9DoWS+/Lnx3Vx69UU4DQI0cIGX457at3x57DoHayGiItNvv6rb4+Elent7W
	 ToR0CTvM5f5t2WXhTNNA6Ngsa8gxrf4cZSbOliWg9dmjFV8ydYUT1ittCrwwC69Vr8Eyu
	 53FG/HTwRt8pAMySqxFyCkP+bxh44wNzRZ8lheUZntHRPv7gIUDUdN8kUNOj4ef0Dea8L
	 yFie5mAKvt1K9PRA+EfFTZGPGy0Ee0oBu/JgFl1CjwazrX6+vuWUSq/AvbpfYljdwps4g
	 KYJEOhNxEUkvMO2K2C+yHiL0uFYrjXAzXVe0PGnkY8iq0Ksm8vgV6SY70uzkuGRmoBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ev6JjlyoP1XPDmejPXkHRl6+itjVzdMLK+AKhG16AWM=;
	b=beOhbepgQdlfb1QdIGd/1txaU8pkJ2OaiVuas8DVt5o5mTqj15VuIUqqMrHnUamqjdVy
	 QCNh5Cf3w4Ne3spuPIPdYwfV/h8GYPmTzdrXfXD5RHkO2fLsIhsgxzbXtlLTCdI5i5UxB
	 hZD8McLQIQ98K9JEilmSAyQOGmi5YKTE2UCiG0Ux22ct+Vk/8aXrBN4IAalJZKKaevTmS
	 FjnXWZmBog7/L7D/RG2lmMkRdLncpmWpExqB3GkrJxRdQsHbCqpcQ5IBDccVpglmNccCS
	 IYjFW5a8zlsU/1edxkQxiNRNUSZ1vOXO0jYPtqbyp2KESUVwlshMDDTkd3KCknz5D0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GyavpsHR;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E9E606A32F
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 15:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7E9E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GyavpsHR
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1123so9086075e9.3
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 07:29:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916578; x=1797521378; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ev6JjlyoP1XPDmejPXkHRl6+itjVzdMLK+AKhG16AWM=;
        b=GyavpsHR+GJ+/Hxm5IzTUVeTAKS44zTbhVeVfMsKF83rne9zV0cekYfutVoxWZhJ1R
         kjZVGyWCyulWay9syqFLV8htwTQq9yQbBKZQNyYyu/Ii6DLs7/PC6OzIGlv/87kkbg3l
         2UtsmrQnyd3C8w8vXg81k+qdbSYRi05Il/lziCbay3lE2cpI0EBVHC6r/FVUDGakL/+C
         YPXE7qn/6vBRnbD2nNXwf2iRTXupXezrqfedw+Vown3yKqInMdcsWhml2rSveNZPJyhr
         0n0iIVWApMdkrtfb6fNmez0gfHPVAkOUMy6DVkCTv21wbb7jME5JzefIaUDfrov5eDvx
         fyHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916578; x=1797521378;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ev6JjlyoP1XPDmejPXkHRl6+itjVzdMLK+AKhG16AWM=;
        b=DaO2CfGnAdMiqI3PNblHn6/nvmbwlAP1Xyh4eEx3MM2r/D9D02Esd32mB6hpQARUcF
         +yQFYwPGakuxxQ3uOVIezwSFWecOkjBk4oWDgwtbZcu51Pv0ObCP9wfIuE0O0daYT0z5
         DRGsmqSzqL8dY72zVO28BexmptaZlSH1xjT3oChNZtlfZceGQ3Z/6PDhtUCp+MwH+/AX
         E9OcLBRzU3hUyKBlltqr1wadiRbGfYPhQHt1Byj+fDLWKXknFhwY5CqI+yntkMrlBr+y
         LKKbK0vbvJWK4Qam9qu71SZ1+mBnINvC6ChMANsrX7yBRR+miEck3eImDYx4oWWEYkP5
         lyBw==
X-Forwarded-Encrypted: i=1; AL+hErHu6Kk7e7TyGqyfDdK9Z6+S5duJEAr6BzKI7lSN5NPaiHEuTnE9QbkjR+EnVP3/WRGn9IbgJHRPkFGo@vger.kernel.org
X-Gm-Message-State: APuU4Z9q1Ede/hV8uDt6VwVfJu7UMEugfgIexAkOxYM4ah7cCHekRrCy
	B74NTiEDZSu3uN92pXpmJ18gnGtebZyfOmctmb7Mfu4gmmF/culUBMjq
X-Gm-Gg: AZFdTZd7LNNdVNVnXTsnYIKIzKxujLI0qn2UHXGRINkTWmUpa3mqT4vmFju10bly9bG
	+M7IY6lTW1zc2CH4MxO+h5MMn2lBxdf25wTuPQdbSP3yqdhvGsHu/C2YXP5FlUS0hLuPzAvK72g
	C4bEirn7h9I7loq5TnqFbdfdZMZQwOQMpeHCcQ+RJNJYxOOaQtcCSz5MLp7KdsRNtiujlLL8Qqp
	W/XCdq2ntSdimnG9SOo9aywct97dbMilqhv2SXi5ZCs5IQThploa3q6RtvfFZc6bkR5hGZxkM+2
	/G/gxw1uK/+8QjpvMwrgA8/UflMZmvtEfSe7cvRqrT9tWawPlGG+r+c9w6WJ24rq7dixumlmU+G
	R3gxtGHUJhJMfgpXe3w+840WGKonyVN+cFs1rbLBqlsBr19nUIIb5653mKz0XcCz+geAXiDtCXY
	GM170fgBZf0W50qXH/fWbEJ0MXmlY+IsJNILNBXUdQTj5mINMMOSF3im1fJxqM2M9M1OkaqQwf4
	de7+Mu6lfxB0V2U4vcvaYkFni6lYQRu6ZyC94S+k7ProCDf5rgXW2V/E9Zcnguivu/9RWjKBRDw
	qaItNWfaSn1DHTQ/Qlcd3xrahPRq8KGeptiP6ykCp71hS4Xefy6aFEx610FwIE3bN0ur06jxvnZ
	o
X-Received: by 2002:a05:600d:3:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bc155dbf70mr58381795e9.26.1796916578046;
        Thu, 10 Dec 2026 07:29:38 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm53997405e9.3.2026.12.10.07.29.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:29:37 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH v5 0/3] pinctrl: sunxi: number the IRQ banks from the first one that has IRQs
Date: Thu, 10 Dec 2026 15:29:23 +0000
Message-ID: <20261210152926.355111-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The DT pinctrl helper numbers the first IRQ bank 1 on SoCs without
PortA. The A523 got a DT interrupt for its unimplemented PA bank to work
around that, the A733 would need the same, and on both PK is written
past the end of irq_array.

Number the IRQ banks from the first one that has IRQs, map them to the
hardware with irq_bank_map on the A523 and A733, and drop the PA
interrupt from the binding and the A523 DT. The B288 (IRQ banks on PB,
PD, PF and PG) then needs no made-up interrupt.

v5:
- rebased on the pinctrl for-next branch (Andre), keeping the V861
  irq_reg_base in 1/3 and its minItems: 1 in 2/3
- 1/3: add Fixes tags and Andre's tags

v4:
- rebased on the pinctrl fixes branch, where the A733 no longer sets
  irq_read_needs_mux
- 1/3: only start counting the IRQ banks at -1, comment the A523 and
  A733 maps, and explain both in the commit message (Andre)
- 2/3, 3/3: add Fixes tags, reword 3/3 (Andre)
- add the review and test tags

v3 RESEND:
- rebased on v7.4-rc1, no changes
- add Rob's ack on 2/3

v3:
- apply irq_bank_map to the A733 register layout too (Sashiko)

v2:
- give the A523 and A733 an irq_bank_map, and drop the PA interrupt
  from the binding and the A523 DT

Pablo Mazzini (3):
  pinctrl: sunxi: dt: number the IRQ banks from the first one that has
    IRQs
  dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
  arm64: dts: allwinner: a523: drop the PA GPIO interrupt

 .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++----
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi            | 3 +--
 drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c               | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c               | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c                  | 4 ++--
 drivers/pinctrl/sunxi/pinctrl-sunxi.h                     | 6 ++++--
 6 files changed, 21 insertions(+), 12 deletions(-)


base-commit: 1f6b42ff9a6d50b4fdc385a5b0ad2c7581b50fa4
-- 
2.53.1

