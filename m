Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927194;
	b=nWmgRfTS/QXWhZ47chqjhtgZlWUIARn2J5aEWphrfxDxwADwwnREOCjyXUliVsaiOSyJ
	 qTDYsP/QxLu1Ajvagri0dVr1Dji5fFDJ4qbDSSt8ggdA8Cskd4Dz8rRU9jaJoO5ZDG9Ef
	 W8rRvj5MgAG1MqA9tVZ+s7dkVh7kA0OvX8qufO4zDrkGND2wv6AEsvXw6slLt9a1KlZHD
	 x0EdGxR++jOJYxWqYSuF5+cKYFe7jinmSNN7a/J2g2/7RSj/VWlGfGsvbIlj02cLwC3TJ
	 YdXQ2lqgjegclw1M14vnlXrzpcR1leNOt2RVnDq2Dy1XeiLVrNZdRnfrcHq3TjVS4eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z6lJLlmgJGIJ17IZRE6dkkLMakA7p3BexW3Ma0tMLOY=;
	b=bdGSHPq9pFa6N9WH/ZZyMXHwGrpjBFCkzkyqenPsBCXw8z5RGoXdijYYK0m5jhWtJ1BM
	 C1mOWP13QZ/ZQdbwuBZGQd9qEeO+VGPhvk4qzhrPp0T94reLx1JT2Dhaapt7rLvU6eIwB
	 pyWLNx4p+LRrf61TjtSkEkPXnrBz1l3H3W5NDBtQbFPCsq5g+lBlqDVuM0/Z5yR8jwjZD
	 YjXyyT+ZDz5tVFncfOeHHC7ClusfV8HdjfnwAIUz3wRZTCS6G/iDu4syMHOWgnQBeJUeW
	 ChEQvSsxLx6AfU8+ugYJveHktX1mzP0jITUfc1rOY1BWEQPJAti8+E3pn0H00H1Mu0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtwGVKwA;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C9BA606A31D
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 18:26:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C9BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtwGVKwA
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso30860f8f.1
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 10:26:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927192; x=1797531992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z6lJLlmgJGIJ17IZRE6dkkLMakA7p3BexW3Ma0tMLOY=;
        b=vtwGVKwAnkIddyiaR6M1Lam6ecNdxEoYaE7bXB+fvlsFt3AXpHkGaUvPJPGa2IdFmE
         kOTUa74majpBBOM2nP0gY5UJv4+jpYRnQjCXXUn/6FwQX1edfr/JJHG8UiQSSm7V47wX
         fzIpvY/Jn7oKaoRWv0it8DqXF+/YG8fcfPW1EWnrDAdSnsAktnkg7Nb0BUmOiYbsdCtz
         C87E+1L7Z0kq67VFcIj8XvbtBxNT9zV4WsnVHb5PiqqRUOdD7CKVJB12j7p+18VUXnwM
         D8QQ5DZF2jcE2WN1a3zd3zsW85QrycVw0WN6xdNfNewLvPj+LoGOw23okRZxwrAo0g/H
         ApXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927192; x=1797531992;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z6lJLlmgJGIJ17IZRE6dkkLMakA7p3BexW3Ma0tMLOY=;
        b=M+tr3ZAHzHIqKBGlNW8YP3aOG98lu5NWWHCPDG5EnbqQidv4U2XfpIpsoREK/K6uh3
         68CaBbdtciIRxVobdNnamer1eydb19S8nkCPqmAEIdYTjAItwDw7OHStore4BZW+KAr5
         +V4D/ILEEOexf9KWWnszz0gucypywxN+LI2dqjnOnWJDqtqyVOVUvUgBD5Na5YYrTgBX
         +6jPsqEEaTrX5ypTewF5DNlRMALmzyPzW+xSC5gw7VxaNVuddKbE8HX2vaDMaf16pauw
         NieEbrTS5AhWCIF2qSn6BATi4ukaDP0Bd7B9JTbaNj07IPwGzjlLGH1UtPUC14Eo9pOr
         o9mg==
X-Forwarded-Encrypted: i=1; AL+hErGUdRzN/gaTlwaGY55pnV4FK0ukatQGj5MmJ8F8Jb+j/1U1dp1EQNi279GgM4G4dIiGvA9KJLuVGjlo@vger.kernel.org
X-Gm-Message-State: AB4q+uHv66vuWLVdV3IwH/zWSV9mHRENYGFWjGNIa1LKWyqEe137KLQt
	KTxNzDdn5el8YWz74l/a5EmDC1PvTNJEeHoqzkNvb36k5I+8YEuFZBJj
X-Gm-Gg: AZFdTZfFUGT7dWE7ScUF1VrDsrEnBwX+dF8GhKEshY/Rdry84d8B/zPggXqZGi7k5cD
	wRsA8VL05w8v2gYj5zNaLwMtH2wg5KV27QxK/cYs4YZpMu8M8pPwjNIqpBGwbMtSfXl+vVK1l/P
	VPPT6xuDbFjEvifNklq7s4tmoqjwgF3fa2yx2b3KPl1+1C2hCBz52Z9JxX03GZ1gC8LENvBrAOd
	OQnYmGMNWZ6oXDD5Te+eSymyV8tOzVcvUdLHVSp6wvXIBL32tPJQ0rtJAVSP1nkHh+kFabUDU3+
	lyYNn+Ypt88MX7PPjizApnYgqSt+bpxIG//GhmRuniraO4cPnoS4s9G1HLvhSIZeqzqNGOnIYim
	lVwkbLShzwx9acbLCSNCcwhDKqZEIxVmDftvX+rbSonbpC9/P2jZfQ7IGuwo3f9mJjtX7fSXpWM
	hxMhoJXe92bhwClbUc11N47aJUTiFR2dJ06BRI2RqYuTTzT7o+XJIZawI3TpHQoAyxUD5yVOOKR
	hmh9S7EJlZrE5+QuYXDBWvDL0PxeT4c9zkKaKFlJ4LadSd5PJ3ReRbVskxEQ2rywAF5PaqiUvfr
	KApQ84F1QzQkV5ceHEbt1R7gxUupxdl4dA0/rDk1Nl4oW7z9Gk9q7fY=
X-Received: by 2002:a05:6000:2c12:b0:4d8:d2c2:eef9 with SMTP id ffacd0b85a97d-4e33acde53amr202208f8f.5.1796927192349;
        Thu, 10 Dec 2026 10:26:32 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b7315sm29692f8f.52.2026.12.10.10.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:26:31 -0800 (PST)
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
Subject: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from the first one that has IRQs
Date: Thu, 10 Dec 2026 18:26:16 +0000
Message-ID: <20261210182619.377618-1-pmazzini@gmail.com>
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

v5 RESEND:
- rebased on the pinctrl fixes branch (Andre), so 1/3 and 2/3 no longer
  carry the V861 context
- add Chen-Yu's ack on 3/3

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
 drivers/pinctrl/sunxi/pinctrl-sunxi.h                     | 7 ++++---
 6 files changed, 21 insertions(+), 13 deletions(-)


base-commit: 04b93ac5f0824e34715cd00c05785ecd149cd88d
-- 
2.53.1

