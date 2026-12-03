Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265962;
	b=QG3cgdG+XlzJeI/W7gnA3pyYwKaYHhxgQ2saydDpd/SLRJmcXuFW2eA4HVXywBRLGzc0
	 lU9hDIPWVfJmYSdFzIjlSx5LvK+UsrgJ9KM/UMO6WN6//Bb9n6uQ96Cm1S/nIT89XiNdp
	 xgSmS3i10ZV+ghZHAYZUsCA2ZmPc86ebsvj6c3pd59h5Q2NsKrCH4UOOr57Xq2uwc476x
	 zydJob3O/+vzdREvU8OYeaxkPTRqnFEl1SDqBwCt9Qvj3AG3nSV6z0pnPEgsyjxa34S1c
	 L+uw1RvFt5C9i9uj5rrMRiieMgE1K2Eiq3Jb1t5PmEedgZzXCSmKJk9jRoJy5PRPc5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sfonlJfdd8SqIYCFkZbXSVH2NFN+YOgaRb68OR9Hsyk=;
	b=wkfDZDFCrWL+vPm8sv3yul2LVbS+yMm4KvxWY4Gp8+iK7dGVHFijvvTxYWb1Gt1mLgnV
	 NdFwE8djF7H8DAbMGnJQ9/svvlqGvYpuMgBmlpJnN4USekbmu3oQWl+gsv9BMon2sidor
	 JCLFFG0+z4mY5403fF0tHdD1Lj3R+XCpy2nXpA448lkUK6qw7U+qr9rwy9LC4gbHNEzDc
	 lpegbjN7/ZYbChef3VpmzTZ8Bbp3HwghHVVdx92YN1hlnkCVsYlenmlcZT4BFRjJPdDqk
	 aHXd21mC24ULeHLB8hMP5smm1ZvDFZSlAmWd/8IB42CC4mmjc3mMn7eEQUGKt6B+/UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LXjiSbdN;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 315FA606A333
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 02:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 315FA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LXjiSbdN
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so9383542eec.1
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 18:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796265961; x=1796870761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sfonlJfdd8SqIYCFkZbXSVH2NFN+YOgaRb68OR9Hsyk=;
        b=LXjiSbdNJKHmogJop4BcfGabosOmkaSWSnbhNcvEr2ZQzdIxJeb/bwfQoC0C9qs1Xo
         sBtOCAHpACY1N73JJShTmhlKqJWx4A+EjFL2rVuo70Uaz9OwQEkX9YpOyWMAlcVQlsha
         SrBh/h3EyQWhhwt+tCPxDh0kPeJS1mwyEYeLR8alc1JNDzBT/T4ZPEONwiDnm24jwF2B
         akCqtHG9d5ONHpdR1MkrAMNKk+QO4m87J8V14DgjVCjQQAqW/KNSzklid0uIacfhrjNL
         aGzW6Y5ZBaHmiuZ9r1JOZQYbS26NhSIVredRtdoBqrN2yk+7baezU6mjgSiXpGtKcDDT
         UICQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265961; x=1796870761;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sfonlJfdd8SqIYCFkZbXSVH2NFN+YOgaRb68OR9Hsyk=;
        b=11fL4aj8rstVIUjCEfBjpnpBVT0MMuusconXYkwdw0pvCdplEVZqvZOzMEOGBHLxWw
         hEM25vtIqTF1f3/UWiiaQw5fgHmTfoCUf27iqLZW/2Q5uxUJjMo/oxIqUqgdM9L77Z2g
         gLY/d0+IHDrDpt3ZTeBpe6X7i9DHkNbGnai6GIYQZVsbdG3lOLy+F1lj/bl3GYNUcFsK
         KsaZ2lygrT09bmDuhYHBxZ3FU9hRPtcX4dj57fFK3qUdAE7QfmMdjMUmLLgCOZUV8RTi
         /FNUux70cBWXKJh83izrxd4f+JRExvBZ7XxwrgCNPIEUyT7o5bAGXUv4JvDdEeOANo5B
         +iwg==
X-Forwarded-Encrypted: i=1; AL+hErF/rVVkZvdIiDLgvcIhhapdq5kADkA62JOvRhZJL50KemnRS/z9dS/cAnRXlkG9sHnPEfFgCwDHI39Q@vger.kernel.org
X-Gm-Message-State: APuU4Z/B4lLxqsLbjyW6pZsAG53jgp4YdyaLrdevQXItJAew0XD2D5j/
	lmR3c5W8Xj0N875K11qbnSTefmj+OWO7UPjKbiflHLfaqCaOnvCblcsf
X-Gm-Gg: AZFdTZevFUfaQwu2aC4USFrpvSamZQoS8+mfIu9AzdOsc6T7ZEUGcRjAKTM9PHrEhzL
	ABZhQDTOgdJcwXsF1jVN8NjX0AhmfyQlYK6ORCp5BPwPZFvj3ap9nOusnleWnbqC5D01Ax5DnO3
	PWhbtVuQ/rjroiXg2MaZ+4VROMrNIGGbzIdba9VOi7z/rUWWq+ONnTryq7rTvnpPZriw2mZvnSl
	9lF6NP5AW8jDfieBC4x9WmuCESd9lW6NiAGnSCL59qq6B4CJ6yV3juUjdiyVpSMiSpw1JcTXmvz
	0rEo2EQAHKeE3SQ+Ujd8WnowaMA0F33vvlCyQu5rnQxzvcXVDOh9Rzlp8zwPNv5S4ic1Hv08lX+
	IR8E6/V3PgxTXCGuudH3pWVS77irYac8bnWw2EwJA68LL1ljCdDRv+bewk6GNudkuKqqc/Slnz/
	J/Xv11GG+WTh1Dmz7QDSODBXgccUsG6g1uqmyMgSdfUnMw4m8ARMge8htwC6EkdKLjn3aym8HMm
	eEI29BnWpgCZ2NnK6ZApc4M7ICSZO9swwWZIfeFTaaMTWh/az7U4BW3/puy3h+s4x2pzvet6krP
	pXADUvMMLnUeq7KEV9UMp9bbBtiRquoq1XoTEo0r6+VezmXbS28Vqqs=
X-Received: by 2002:a05:693c:415c:20b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-386c4f1d23dmr34056237eec.21.1796265961242;
        Wed, 02 Dec 2026 18:46:01 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:6099])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm110161104eec.29.2026.12.02.18.46.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:46:00 -0800 (PST)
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
Subject: [PATCH v4 0/3] pinctrl: sunxi: number the IRQ banks from the first one that has IRQs
Date: Thu,  3 Dec 2026 02:43:34 +0000
Message-ID: <20261203024338.13729-1-pmazzini@gmail.com>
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
 drivers/pinctrl/sunxi/pinctrl-sunxi.h                     | 7 ++++---
 6 files changed, 21 insertions(+), 13 deletions(-)


base-commit: 5ae02132d8038b5290a21e05c0fa5376472c191a
-- 
2.52.1

