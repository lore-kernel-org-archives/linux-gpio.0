Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423725;
	b=e/0DPr2XipYAxvVhgZffglabyFmpkfSlk1QRaWof/w5gfj/QRj0DSRXa8vtems/mrmx4
	 frKbIuxKo+UDRxAvGFMNrMTyFgGcbv8m/jLP5Y54qMLKNq4u5cLJ2fllRivlFoDKBVmbq
	 /SBjkCUQJgxLK576X1p+IcbRSC2Mz6gvgotlPWEQ3CDQislU/VGP/HLP8iORVWs5j/cLd
	 MoKqtVrBUhCaJzitndS8D1h415fKoKLlriWSng2jGjE2R67dtHZP6wbaChWz4aARixyjM
	 YF6Ap0uoJD7sWFdzumMO8MLgGFwkCHUqdzNNi+498+8Wvuh7XQCiJDFekxlvjkPQfIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423725;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HyUkGFit/fMQ5U1aCyawunzSGZZOlgdNU0JFYXAz1U0=;
	b=lEAohfPggVadJrGrLRCxSMnI7mmfm8wUjKebyoBbFJM9RSu/hq85v08LOnAOClnD5gBY
	 nFVoa/PlBlq/tqnbw0Y+fq+yoFVxctigGEvPgoWcnHzMeqDkGbdLY/+rKNmDwO6dldmMH
	 Vk2BCaC08pvVPxfQYdcQ6PPfmT/zKP/uAuvjMqsnXRN8/z0Agl4zisvllalQh16MuLI8i
	 KfjPnzPbDvu+6dGybXIyFy7zuxFCrIaRRX+fLCkSZja1f3uL6ZAzoPIhiqzirxk34oWz0
	 y5PIZvUfdD31MwUAkp4KUDrpjutGVqsxOfTwbrmQc1KSpNeYTaGLDx+GZTOy4bgbn8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XB5XGMrI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8785606A322
	for <linux-gpio@vger.kernel.org>; Fri,  4 Dec 2026 22:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XB5XGMrI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C16B81F00A06
	for <linux-gpio@vger.kernel.org>; Fri,  4 Dec 2026 22:35:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796423724;
	bh=HyUkGFit/fMQ5U1aCyawunzSGZZOlgdNU0JFYXAz1U0=;
	h=From:Date:Subject:To:Cc;
	b=XB5XGMrIIJTYKZd0rqMRxuscIV8pQy3wL4HKtIs+pmAKRrEe5lmb5SwP4k4Ms9geK
	 RrphHPyKGPfiXQF9nuW0WmULnl38BwLr6CNxuImE2j5XaqtEjAQCswrTke/KQVD/MD
	 NCA1+4q99dFwDl44306pUTvoxChQcUn9P1H4R0dO7psa67ClmGPJ0+fVg8ri2ymrVq
	 0IHpsLwawigllY4eJnCL9FFt3G4QyFGvpcnEW6waDIkUMlgouckKCn6gchRLtFbHlS
	 FtlQ7Dw5icc3E5vOwrTnxBfZq+bquPRqIuIHRiOOSS/Azdr6xE94WjI3W0UH1ri+9K
	 HRUaHNE6J11zw==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3ae2fb3fe2fso12845741fa.2
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 14:35:24 -0800 (PST)
X-Gm-Message-State: APuU4Z/YtrHjM9BTqr2ICxT4b1L5vDJXJqiM/sml6yu6Idn727vPrrlS
	necOHoh8GAkxC0S4T54mxsFRtlrQuf6Ngy/NGT1zpaYZ3PEjV1IMeVgS3kqRb+ARzUjrvUur13Z
	JPoqSJLWnCKc5bbjXOGNoK33ypatXFW8=
X-Received: by 2002:a05:651c:4207:b0:3b0:122:d139 with SMTP id
 38308e7fff4ca-3b00444398emr7459701fa.4.1796423723545; Fri, 04 Dec 2026
 14:35:23 -0800 (PST)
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
Date: Fri, 4 Dec 2026 23:35:10 +0100
X-Gmail-Original-Message-ID: <CAD++jL=_iYGebfReDuw18a0dV+yHy+-mQukKnT7n1iyaWdN1eQ@mail.gmail.com>
X-Gm-Features: Aa3M54oE7kQIRZy7Ik4BNK2oN8s0jTkRwfklzJ4UQ_Jj6vdioxmPReLtzSmRhQE
Message-ID: <CAD++jL=_iYGebfReDuw18a0dV+yHy+-mQukKnT7n1iyaWdN1eQ@mail.gmail.com>
Subject: [GIT PULL] pin control fixes for v7.4
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Linux pin control <linux-gpio@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Linus,

I have a rather high patch-spot activity for pin control this
time around, I suspect it can be attributed to "the usual".
It's all good as far as I can tell, I do try to keep nonurgent
stuff out of the fixes, including any theoretical out-of-bounds
that don't look to serious.

Please pull it in.

Yours,
Linus Walleij

The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f=
:

  Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git
tags/pinctrl-v7.4-3

for you to fetch changes up to 2a670cba36ef501faef8357b4648192cc37d417b:

  Merge tag 'pinctrl-qcom-fixes-for-v7.4-rc6' of
git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux into fixes
(2026-12-03 15:25:08 +0100)

----------------------------------------------------------------
Pin control fixes for the v7.4 kernel

- A big set of fixes for Qualcomm SoCs: the majority involves
  properly marking "EGPIO" (external GPIOs) as being, well
  GPIOs. Then bugs in pull direction reporting, config cache,
  dual edge IRQs, off-by-one bugs, pin patterns and pin
  definition discrepancies. Remove some nonexisting pins
  added by misunderstandings or erroneous documentation.

- SCMI pincontrol with GPIO add-in has some additional fixes
  relating to milliampere conversions, reporting of off
  state.

- Wrong component ID and dual-edged IRQ fix for the Ingenic
  SoC pin controller.

- Bias fix for the Airoha pin controller.

- Raise the poll timeout to the right order of magnitude in
  the AMD pin controller, this will affect AMD laptops.

- Pull configuration fixes for the Rockchip RK3506 SoC
  pin controller.

- Fix the register bank for the Tegra 186 SoC AON (Always
  on) pin groups. (Out-of-bounds access, sadly a big patch
  but a necessary one.)

----------------------------------------------------------------
Bartosz Golaszewski (18):
      Merge tag 'v7.4-rc1' of
git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux into
pinctrl-qcom/for-current
      pinctrl: qcom: fix a use-after-free bug in system shutdown path
      pinctrl: qcom: fix incorrect pull-up reporting
      pinctrl: qcom: spmi-gpio: don't cache new config until we know
it's applied
      pinctrl: qcom: sm8250: mark egpio as a GPIO pin function
      pinctrl: qcom: sm6115: mark egpio as a GPIO pin function
      pinctrl: qcom: milos: mark egpio as a GPIO pin function
      pinctrl: qcom: eliza: mark egpio as a GPIO pin function
      pinctrl: qcom: hawi: mark egpio as a GPIO pin function
      pinctrl: qcom: kaanapali: mark egpio as a GPIO pin function
      pinctrl: qcom: maili: mark egpio as a GPIO pin function
      dt-bindings: pinctrl: qcom,milos-tlmm: drop nonexistent gpio167 from =
pins
      dt-bindings: pinctrl: qcom,ipq8074: drop nonexistent gpio70 from pins
      dt-bindings: pinctrl: qcom,ipq6018: fix the pins pattern range
      dt-bindings: pinctrl: qcom,mdm9607-tlmm: fix the pins pattern range
      dt-bindings: pinctrl: qcom,sm6125-tlmm: add missing parentheses
to pins pattern
      dt-bindings: pinctrl: qcom,sm8350-lpass-lpi: fix the pins pattern ran=
ge
      dt-bindings: pinctrl: qcom,sa8775p-tlmm: fix an off-by-one bug
in GPIO count

Cl=C3=A9ment Le Goffic (3):
      pinctrl: scmi: report an off setting as not set
      pinctrl: scmi: refuse an inexact drive strength in milliamperes
      pinctrl: scmi: convert the drive strength with MICRO / MILLI

Elkin Cruz (1):
      pinctrl: tegra186: Fix register bank for AON drive pin groups

H. Nikolaus Schaller (1):
      pinctrl: ingenic: Fix hardware dual-edge interrupts on X1600

Haipeng Lin (1):
      pinctrl: qcom: sc8180x: Add missing dual edge GPIO IRQ errata flag

Jonas Karlman (2):
      pinctrl: rockchip: Fix RK3506 pinctrl support
      pinctrl: rockchip: Fix pull configuration readback on RK3506

Linus Walleij (3):
      Merge tag 'pinctrl-qcom-fixes-for-v7.4-rc4' of
git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux into fixes
      Merge branch 'ib-x2600-fixes' into fixes
      Merge tag 'pinctrl-qcom-fixes-for-v7.4-rc6' of
git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux into fixes

Martin Blumenstingl (1):
      pinctrl: meson: meson8: fix I2S pin group names

Paul Cercueil (1):
      pinctrl: ingenic: Swap ID_X1600 and ID_X1830

Takashi Iwai (1):
      pinctrl: amd: Correct irq-enable readback poll timeout

Vikrant Yadav (1):
      pinctrl: airoha: fix bias readback in airoha_pinconf_get()

Vinicius Pedrosa (1):
      pinctrl: sunxi: a733: do not switch the mux to read IRQ lines

 .../bindings/pinctrl/qcom,ipq6018-pinctrl.yaml     |   2 +-
 .../bindings/pinctrl/qcom,ipq8074-pinctrl.yaml     |   2 +-
 .../bindings/pinctrl/qcom,mdm9607-tlmm.yaml        |   2 +-
 .../bindings/pinctrl/qcom,milos-tlmm.yaml          |   2 +-
 .../bindings/pinctrl/qcom,sa8775p-tlmm.yaml        |   8 +-
 .../bindings/pinctrl/qcom,sm6125-tlmm.yaml         |   2 +-
 .../pinctrl/qcom,sm8350-lpass-lpi-pinctrl.yaml     |   2 +-
 drivers/pinctrl/airoha/pinctrl-airoha.c            |   2 +-
 drivers/pinctrl/meson/pinctrl-meson8.c             |   6 +-
 drivers/pinctrl/pinctrl-amd.c                      |   2 +-
 drivers/pinctrl/pinctrl-ingenic.c                  |  37 ++++----
 drivers/pinctrl/pinctrl-rockchip.c                 |  58 +++++-------
 drivers/pinctrl/pinctrl-rockchip.h                 |   1 -
 drivers/pinctrl/pinctrl-scmi.c                     |  53 +++++++++--
 drivers/pinctrl/qcom/pinctrl-eliza.c               |   2 +-
 drivers/pinctrl/qcom/pinctrl-hawi.c                |   2 +-
 drivers/pinctrl/qcom/pinctrl-kaanapali.c           |   2 +-
 drivers/pinctrl/qcom/pinctrl-maili.c               |   2 +-
 drivers/pinctrl/qcom/pinctrl-milos.c               |   2 +-
 drivers/pinctrl/qcom/pinctrl-msm.c                 |  17 +++-
 drivers/pinctrl/qcom/pinctrl-sc8180x.c             |   1 +
 drivers/pinctrl/qcom/pinctrl-sm6115.c              |   2 +-
 drivers/pinctrl/qcom/pinctrl-sm8250.c              |   2 +-
 drivers/pinctrl/qcom/pinctrl-spmi-gpio.c           |  11 ++-
 drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c        |   1 -
 drivers/pinctrl/tegra/pinctrl-tegra186.c           | 102 ++++++++++-------=
----
 26 files changed, 186 insertions(+), 139 deletions(-)
