Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418719;
	b=jc9Un/OloEOT+E3+XPNRMwozm58Z+A/wIad4tnKUVqDuvJRmOGs0ajoWyaZjtJPE1J8A
	 60ABhcKNLxI/Hm65ZXQVf1+7qny+dTHdajMVQBpknDkmSCQO/BHkNSiMivPZLzpMoOQ5i
	 n7wkYwKbjFoLC0VGMPz7JbL+Z1B+kDM8or7FTBJ+vCXaPkKkedHEqMcbWDD0qiUNPF93k
	 m1aJECDIv7cbXVnL15cmV55l2NsSYGUBmkU6a7ruruO2A66GMO4pUU1BEfG+MPHrousJ2
	 LydMjFfD/OuWRZ75j+TLWbFAb/jGwaTl+cStbVrmuJ+pg9WyoMJvHJMFOn4zng1QUJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418719;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=4eSVZfi0zMK3izfEYBIHZMo3U9oXXPPWRRiPZveXo88=;
	b=G8tRQNNM8ZqGwdQ6MuB/abXytIh/VL3x/I3NT7Mhz/1iRFCiDunyYX9VfJc12kfXOlLz
	 GaGx20maF6X1NdIxJkAqbQLwwzFSDpiggJA7bvLgHLzOjEslCQzVnFpL4XWC62+0WvKpt
	 M/dggKGJ49xyfWWvVuM0jOIIxyrg5vg6AeWGkn3KfY/lAx61h+gNwJmZ6UNcnJa/9+LKK
	 8F+KxOYLyzhhiu6TsElUgzQWHs7R+1BikLerwccu0s95wrEM9wKJ7TP2TnVCySRphYzpn
	 9wfBKZMAtKGzRG+wg0UdqTOQmTy4xlu+OeYmpDQJgfjvUWwuyTbHEV9Px1CRWBAWm+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5wuddsw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF7C606A324
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 10:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5wuddsw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D5EB1F0156B
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 10:58:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418719;
	bh=4eSVZfi0zMK3izfEYBIHZMo3U9oXXPPWRRiPZveXo88=;
	h=From:Date:Subject:To:Cc;
	b=G5wuddswIIckcleHVN+HHuqIpsu+NQI3E0xLl+0zE1fWleuKVbQuWlZaoyi9VcQjP
	 +c3/g36UqPtDjYU/5fPBR0SmIiG+XnM8Rly1uG4AYt6TIi/vh4nz3Fffv3PAkDGe74
	 20yPj4EqwKWaUHPdsWTG0OLZFri9Bqa+0xG8BdYB5FyJhFhUXh3uGbhuTgBQc7J613
	 JX45OF3w3nvTnZD5ar8RUAapS6KW/M0EntsgKhD9k7x8+u+Z1zV+CSZNNJzBxEZsel
	 zikGWST6eIq/sRCpGJDF9I+/AUwUzEH2RRQ0RNOBkSXjLYwiUKzcWHf6EqqAld0pOG
	 sltHOq2UpVmJQ==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a79f3793so1571500e87.3
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 02:58:39 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEOjTGNaSobpfsd9VAD9EGCX8suWMF5YvT249/5sVRwgTQkQFKrjxfFqG91pS5hZzmzH+Fs00loZS0u@vger.kernel.org
X-Gm-Message-State: AB4q+uGnBUE5hP/AL9y+r6nFupR9pnaWy92Imqtn/dzKSzG5KiAqSjxQ
	mLwhZY0FeC/QNaXlzrhPCOVCq93RyZBM+C1/J9YKpoBQyToZduyZht1HFfAQVDa9rne9j4KiqdB
	gz5uDafMYqRa81w8QIX55v6W3WCRGr6A=
X-Received: by 2002:a05:6512:3c90:b0:5c3:98d3:242c with SMTP id
 2adb3069b0e04-5c54ba3f6dcmr701497e87.0.1797418717872; Wed, 16 Dec 2026
 02:58:37 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 11:58:25 +0100
X-Gmail-Original-Message-ID: <CAD++jLmD6jHiU0r52FwuTDn6e4kg5HT65EYbq2mLPRkqPEP90g@mail.gmail.com>
X-Gm-Features: Aa3M54qA5FM5NFReFub16bONqDEMK9YBEYoMN3NaLit_USNSsbxoQu1TdJeliCQ
Message-ID: <CAD++jLmD6jHiU0r52FwuTDn6e4kg5HT65EYbq2mLPRkqPEP90g@mail.gmail.com>
Subject: [GIT PULL] pin control fixes for v7.4
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Linux pin control <linux-gpio@vger.kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Linus,

some hopefully last pin control fixes before I wrap my tree for christmas,
which is what I plan to next.

The fixes pertain mostly to embedded/phone SoCs from Allwinner and
Qualcomm.

Details are in the signed tag.

Please pull it in!

Yours,
Linus Walleij

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git
tags/pinctrl-v7.4-4

for you to fetch changes up to e2e6bdaa6ae6e78b30c8bbce186cffeb6a6e4d3f:

  pinctrl: ingenic: Fix X2000 MSC0 4-bit pin group (2026-12-11 15:00:49 +0100)

----------------------------------------------------------------
Pin control fixes for the v7.4 series:

- Support strong pull-up on the Qualcomm SM8750 I2C block so
  setting 2.2 kOhm pull-up actually works.

- Automatic voltage detection on the Sunxi A733 SoC. The pin
  controller was powered with the wrong voltage. Not good.

- Fix up the function list in the Qualcomm IPQ6018 DT binding.
  Make correct device trees pass validation yay.

- Don't touch reserved pins on the Qualcomm LPASS-LPIs on
  SoCs such as SDM670 this can lead to freezes.

- Number the Sunxi A733 IRQ banks correctly. This is a complete
  train wreck with misnumbered IRQs, hopefully fixed now.
  Also fixes up the device tree bindings and the device tree
  in a separate patch.

- Use the right disabled mux value in the Sunxi A733
  NCAT3 pin controllers. Also this was screwing up the IRQs.

- Fix the MSC0 4-bit pin group on the Ingenic pin controller.
  One data line was left unconfigured. Not good.

----------------------------------------------------------------
Alastair D'Silva (1):
      pinctrl: sunxi: use new disabled mux value on NCAT3 controllers

Andrey Derkach (1):
      pinctrl: qcom: lpass-lpi: Don't touch reserved pins

Enzo Adriano (1):
      pinctrl: sunxi: use automatic voltage detection on A733

H. Nikolaus Schaller (1):
      pinctrl: ingenic: Fix X2000 MSC0 4-bit pin group

Julius Bairaktaris (1):
      dt-bindings: pinctrl: qcom,ipq6018: correct the function list

Linus Walleij (1):
      Merge tag 'pinctrl-qcom-fixes-for-v7.4-rc7' of
git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux into fixes

Pablo Mazzini (3):
      pinctrl: sunxi: dt: number the IRQ banks from the first one that has IRQs
      dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
      arm64: dts: allwinner: a523: drop the PA GPIO interrupt

Zhendong Liu (1):
      pinctrl: qcom: sm8750: add the I2C strong pull-up bit

 .../pinctrl/allwinner,sun55i-a523-pinctrl.yaml     |  8 +--
 .../bindings/pinctrl/qcom,ipq6018-pinctrl.yaml     | 48 ++++++++----------
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi     |  3 +-
 drivers/pinctrl/pinctrl-ingenic.c                  |  2 +-
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c           | 58 ++++++++++++++++++++++
 drivers/pinctrl/qcom/pinctrl-sm8750.c              |  1 +
 drivers/pinctrl/sunxi/pinctrl-sun55i-a523-r.c      | 19 +++++--
 drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c        |  6 ++-
 drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c        |  8 ++-
 drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c           |  4 +-
 drivers/pinctrl/sunxi/pinctrl-sunxi.c              | 10 +++-
 drivers/pinctrl/sunxi/pinctrl-sunxi.h              |  9 ++--
 12 files changed, 129 insertions(+), 47 deletions(-)
