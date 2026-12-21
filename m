Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869221;
	b=4z4qVYka4qaWB/RY6YEBltDdkAdGb3q7nm4qDwj5/Z5vSOBMGPHqBhCjL9rpjCKD+RIv
	 2aWR4R/oWg6k+rmVjT7zUCUg7HQvEbEIFLKtzKLuHWd4hBNFgXx0LpiKdFi8YK8C4unfg
	 gaXdVAvrYVWLAn/kvJmODwPqKa5/H//yiDa7tHXzBnVErI02rVXVublBRS3b3d8xnzkWw
	 AX30x4p0Z8+pI/ts53I4vZpt7tlc97z6JtFTU/R2YdfKO+0J0JmaawNATyDy8bMhVtxNG
	 nbuoTWihPfLaioP4gMDfXtBo+6vakTUJopYlDkuWWUzE523lse2sFRts8h7xCYMM6IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869221;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=k3z9bp5wySOPi6BkidFA0/UTAB0gM6cfI0qh+fUKfvY=;
	b=zTXvSfy4Fno6ymZq/cOT2nQNNQvfr4GZs9xZYHN2iFm56/OpsxNca9kvc7QpUAnAqhQI
	 gNyMi8hiQZXLFWtxQLMSnyzq4py7k9tnQsg38pIQ2VMR2Qja8Tg4Dauabe/JsFSmVDoDK
	 h1AggU4lRLzWs0bTu3aMB+tJXDzlVGHRVnfHMgZUnxEV8nf73lfnZm4+inIrIyLrd1b4G
	 OFWMJcjX/iVjGsiVoMf6MrO1gpic3RCyYko8z4CN7DsmoSk2GuIzOVAd7CFRVYSUpH1gJ
	 B59jTxfM4QRxm/mi9BD4SPawQ6HPWu65PqGTI7yLCIq337eKIOWyy4sMvBTPG/HPhxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltPpGBIl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D89F606A31A
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 16:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltPpGBIl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94B931F000DA
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 16:07:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797869220;
	bh=k3z9bp5wySOPi6BkidFA0/UTAB0gM6cfI0qh+fUKfvY=;
	h=From:Date:Subject:To:Cc;
	b=ltPpGBIlueSTnpHM/DlddlW+iRkA2uzBBojYlkQA3eTWrdHYKcr2Cg/gXUNwOSTdR
	 inQzabvvzvOGdJ7RU8V3HU+pqRghjzyswv/I5Oprjt+fmPlS0zhytQKZKBv3t/Ag64
	 0LBPguaq7D1Zzueh0IHGJT46D7pQobyh2tpbegcoE0No0CmGGOxNtHrZg5zVHmUjpI
	 Af9GVj5joWLTTlHpwJxoZbNWW2I/U/csKZkPFO/+72AER7LY/HBt5tDFjP+ej4vdUZ
	 vn0ZO8s3CLWW8+VIob19/iYwkb5w9meUHI7lD/xLKc4UyIEEWg5A00qJekIkXkyjhC
	 WwL3KArn134Qg==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3974c774fso2932424e87.3
        for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 08:07:00 -0800 (PST)
X-Gm-Message-State: AB4q+uF1QwKo5LUqnrMrVpTbHsVUrYNLXweRvbZ8OJVwa1lmYqLEj3Rf
	3Agclr64Y8mAtuTlHSheF5QKseS3nusUSe5XbmGK2Rs6eq4cZpTNFQABafLpffSDZ9RibFv/FyL
	84POna42K5vSR78Y3fIFxvBUEWZ3EgZQ=
X-Received: by 2002:a05:6512:2522:b0:5bf:d353:27ee with SMTP id
 2adb3069b0e04-5c580ac9ac8mr1948692e87.59.1797869219149; Mon, 21 Dec 2026
 08:06:59 -0800 (PST)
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
Date: Mon, 21 Dec 2026 17:06:47 +0100
X-Gmail-Original-Message-ID: <CAD++jLkwAPCz7yewmUASLhRoh_SMSUz=nK=jUxLyJSDDrbzFcA@mail.gmail.com>
X-Gm-Features: Aa3M54qj31eNuHQOzdzVaro530jtRQzXy9B96P7TUZVMTmr30mdodjnVMxyLUbg
Message-ID: <CAD++jLkwAPCz7yewmUASLhRoh_SMSUz=nK=jUxLyJSDDrbzFcA@mail.gmail.com>
Subject: [GIT PULL] pin control changes for v7.5
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Linux pin control <linux-gpio@vger.kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Sudeep Holla <sudeep.holla@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Linus,

here is the big pin control pull request for v7.5.

I did hear your message of trying to get the pull requests out
early and go on julledighet, the tree was finished last week
and I started writing the signed tag, then I procrastinated until
today to finish it.

Anyways there it is.

Julklappar: there will be merge conflicts due to stuff pushed in
for fixes and some new development in parallel. The proper
merge conflict resolutions are in -next, I wanted to say I used
git rere to keep it consistent but I didn't I just manually looked
back at my old resolutions...

drivers/pinctrl/sunxi/pinctrl-sunxi.h
Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yam=
l

Those are really nasty. I would recomment looking into
linux-next.

drivers/pinctrl/cirrus/pinctrl-madera-core.c
drivers/pinctrl/intel/pinctrl-intel.c
drivers/pinctrl/pinctrl-as3722.c
drivers/pinctrl/pinctrl-da9062.c
drivers/pinctrl/pinctrl-max77620.c
drivers/pinctrl/pinctrl-rk805.c

Suitable christmas sodoku, piece of cake resolutions.

Then we have this part of the diffstat in drivers/firmware/*.
This is because I depended on firmware changes from
Sudeep Holla, so I got an immutable tag from Sudeep
with all the piled up development from there and merged
it in. In retrospect I guess I should have asked for a
smaller immutable branch, but just merge his pull request
first (I guess it comes in from one of the SoC branches)
or just trust me on this one, I trust Sudeep's code more
than my own anyway.

Please pull it in!

Yours,
Linus Walleij

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git
tags/pinctrl-v7.5-1

for you to fetch changes up to 1d64a876e8f2a7c03de384e0b2f9de5219b4f8ce:

  pinctrl: ingenic: Use raw spinlock for regmap (2026-12-16 11:52:45 +0100)

----------------------------------------------------------------
This is the bulk of pin control changes for the v7.5 kernel cycle.

Core changes:

- None really.

New drivers:

- Starfive JHB100 adc0, adc1, emmc and vga pin controllers. The
  JHB100 has this unique layout with several pin controllers in the
  same SoC.

- Samsung Exynos 5515 SoC pin controller.

- Rockchip RK3572 SoC pin controller.

- Zhihe A210 SoC pin controller.

- Ingenic X2600 SoC pin controller.

- Qualcomm Halliday SoC TLMM pin controller.

- Qualcomm Molokai SoC TLMM pin controller.

- Qualcomm Seca SoC TLMM pin controller.

- Mediatek MT8163 SoC pin controller.

- Mediatek MT6895 SoC pin controller.

- Airoha AN7589 SoC pin controller.

- Siflower SF19A2890 SoC pin controller.

- Allwinner V861 SoC pin controller (PIO and R-PIO).

- NXP LX2160A SoC pin controller.

- nVidia Tegra268 SoC pin controller.

Improvements:

- SCMI protocol handling improvements. (This brings in a few
  firmware improvements.)

- The i.MX SCMI driver matches with the standard SCMI compatible.

- Properly restore pin configuration after hibernation in the
  Qualcomm driver.

- Both edge IRQs in the NSP driver.

- Fixes for lots of Sashiko-reported stuff especially out-of-bounds
  business marked as [critical] by the LLM.

- Add some missing SGPIO entries to the BCM2712 SoC pin controller.

- Add the gp_mn muxing function to a slew of Qualcomm TLMM
  SoC pin controllers.

- Proper runtime PM enforcement in the Qualcomm LPASS (Low Power
  Audio Subsystem) pin controllers.

- Tons of fixes for things such as realtime having to use raw
  spinlocks in the interrupt handlers of GPIO chips and other such
  stuff the LLMs always find.

- Misc LLM nitpicks.

----------------------------------------------------------------
Aiden Isik (3):
      dt-bindings: pinctrl: samsung: Add compatible for Exynos5515
      dt-bindings: pinctrl: samsung: add exynos5515-wakeup-eint compatible
      pinctrl: samsung: Add Exynos5515 pinctrl configuration

Alastair D'Silva (1):
      pinctrl: sunxi: Drop unused parameter from sunxi_grp_config_reg()

Alexander Letuchiy (2):
      dt-bindings: pinctrl: mediatek: Document MT6895 pin controller
      pinctrl: mediatek: Add support for MT6895 pinctrl

Alexander Sverdlin (7):
      pinctrl: single: don't leak group/function tables on consumer re-prob=
e
      pinctrl: ti-iodelay: fix memory leaks on consumer re-probe
      MAINTAINERS: pinctrl-single: Add Alexander Sverdlin
      pinctrl: single: Also free the pinconf table of a duplicate function
      pinctrl: single: Don't remove deduplicated groups and functions on er=
ror
      pinctrl: single: Reject bit-per-mux without a usable function mask
      pinctrl: single: Drop unused fshift and fmax

Andrea della Porta (1):
      pinctrl: rp1: Use ARRAY_SIZE() to compute group sizes

Andr=C3=A9 Draszik (1):
      pinctrl: samsung: keep bus clock enabled

Andy Shevchenko (3):
      pinctrl: intel: Refactor intel_gpio_add_pin_ranges() to make it short=
er
      pinctrl: intel: define iterator variables inside for-loop
      pinctrl: intel: Update the base clock for PWM

Anton Protopopov (1):
      pinctrl: rockchip: Check the error of the pmu syscon lookup

Areeb Ul Haq Mirza (1):
      pinctrl: keembay: make keembay_gpio_irqchip const

Arnaud Ferraris (1):
      pinctrl: mediatek: mt8196: support PCIe functions for pins 169-171

Artem Novak (1):
      pinctrl: renesas: rza1: Fix typo in driver description

Aryan Sinha (1):
      pinctrl: starfive: jhb100: use str_enable_disable()

Bartosz Golaszewski (6):
      Merge tag 'v7.4-rc1' of
git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux into
pinctrl-qcom/for-next
      dt-bindings: pinctrl: qcom: add missing tlmm labels in examples
      dt-bindings: pinctrl: qcom,sm8250: add the egpio function
      dt-bindings: pinctrl: qcom,sm6115-tlmm: add the egpio function
      dt-bindings: pinctrl: qcom,sm8550-tlmm: add the egpio function
      pinctrl: qcom: sm8550: add the egpio function

Ben Grisdale (6):
      dt-bindings: pinctrl: mediatek: Add MT8163
      pinctrl: mediatek: Add support for MT8163 pinctrl
      dt-bindings: pinctrl: mediatek,mt6779-pinctrl: Fix MT6797 drive stren=
gths
      pinctrl: mediatek: mt6797: Add pin configuration support
      dt-bindings: pinctrl: mediatek,mt6779-pinctrl: Add EINT registers
      pinctrl: mediatek: mt6797: Add EINT support

Bill Wendling (1):
      pinctrl: samsung: Use snprintf() to construct pin bank names

Birk Skyum (1):
      pinctrl: qcom: Restore the pin configuration after hibernation

Brian Masney (1):
      pinctrl: ingenic: convert to subsys_platform_driver_probe()

Brian Norris (1):
      pinctrl: qcom: lpass-lpi: Discard pm_runtime_put_autosuspend()
return values

Changhuang Liang (8):
      dt-bindings: pinctrl: Add starfive,jhb100-adc0-pinctrl
      pinctrl: starfive: Add StarFive JHB100 adc0 controller driver
      dt-bindings: pinctrl: Add starfive,jhb100-adc1-pinctrl
      pinctrl: starfive: Add StarFive JHB100 adc1 controller driver
      dt-bindings: pinctrl: Add starfive,jhb100-emmc-pinctrl
      pinctrl: starfive: Add StarFive JHB100 emmc controller driver
      dt-bindings: pinctrl: Add starfive,jhb100-vga-pinctrl
      pinctrl: starfive: Add StarFive JHB100 vga controller driver

Cl=C3=A9ment Le Goffic (7):
      firmware: arm: scmi: Stop reading past PINCTRL_LIST_ASSOCIATIONS repl=
ies
      firmware: arm: scmi: Report the pin-only and GPIO flags of functions
      firmware: arm: scmi: Add an operation to set the function of a single=
 pin
      pinctrl: scmi: give no groups to pin-only functions
      pinctrl: scmi: mark the GPIO functions
      pinctrl: scmi: report whether a function is GPIO
      pinctrl: scmi: select the GPIO function on GPIO requests

Conor Dooley (6):
      pinctrl: mpfs-mssio: remove unused mutex
      pinctrl: mpfs-mssio: fix bank voltage array size
      pinctrl: mpfs-mssio: fix fabric test function "spelling"
      pinctrl: mpfs-mssio: check bank lockdown before trying to modify
pin configurations
      pinctrl: mpfs-mssio: check return from mpfs_pinctrl_set_pin_func()
      pinctrl: mpfs-mssio: move config lockdown check to the correct functi=
on

Cunhao Lu (2):
      dt-bindings: pinctrl: rockchip: Add RK3572
      pinctrl: rockchip: Add RK3572 support

David Cemin (1):
      firmware: arm_ffa: Compare notify_id when looking up notifier callbac=
ks

Dean Sellers (2):
      pinctrl: sx150x: don't clobber the oscillator source when driving OSC=
IO
      pinctrl: sx150x: move wide registers in a single block transfer

Dmitry Torokhov (12):
      pinctrl: devicetree: Factor out dt_find_controller() helper
      pinctrl: devicetree: Do not re-claim hogs for sibling devices
      pinctrl: Add optional fwnode to struct pinctrl_desc
      pinctrl: da9062: Fix firmware node reference count underflow
      pinctrl: as3722: Fix firmware node reference count underflow
      pinctrl: max77620: Fix firmware node reference count underflow
      pinctrl: madera: Fix firmware node reference count underflow
      pinctrl: rk805: Fix firmware node reference count underflow
      pinctrl: pef2256: Fix firmware node reference count underflow
      pinctrl: cirrus: cs42l43: Fix firmware node reference count underflow
      pinctrl: max7360: Pass parent fwnode via pinctrl_desc
      pinctrl: ep93xx: Pass parent fwnode via pinctrl_desc

Elkin Cruz (2):
      pinctrl: tegra: Add register bank bounds checks
      pinctrl: nomadik: validate DT pin config property read and range

Ethan Nelson-Moore (2):
      pinctrl: sunxi: replace GPLv2 license headers with SPDX-License-Ident=
ifier
      pinctrl: replace remaining GPLv2 license headers with
SPDX-License-Identifier

Florian Fainelli (1):
      pinctrl: nsp: support both-edge GPIO interrupts

Francesco Lavra (1):
      pinctrl: mcp23s08: Protect temporary masking from concurrent
enable/disable

Gary Wang (6):
      pinctrl: tigerlake: add ish_uart0 groups and functions for INTC1055
      pinctrl: meteorlake: add some groups and functions for INTC105E
      pinctrl: alderlake: add some groups and functions for INTC1057
      pinctrl: upboard: fix I2C pinmux-select set CPLD GPIO OUT not
function mode
      pinctrl: upboard: rename a struct variable name adl-->upxadlp
      pinctrl: upboard: add device id INTC1055 & INTC1057 & INTC105E
based UP boards support

Geert Uytterhoeven (2):
      firmware: arm_scmi: Update ARM_SCMI_HAVE_TRANSPORT rationale
      firmware: arm_scmi: Fix grammar s/thing/things/

Gopi Chandra Sekhar Reddy Kanala (2):
      pinctrl: qcom: lpass-lpi: Move dev_pm_ops to the common driver
      pinctrl: qcom: lpass-lpi: Force runtime suspend on system sleep

Guangshuo Li (1):
      pinctrl: at91: Fix potential use-after-free on manual unbind

H. Nikolaus Schaller (4):
      pinctrl: ingenic: Fix hardware dual-edge interrupts on X1600
      dt-bindings: pinctrl: ingenic: Add X2600 support
      pinctrl: ingenic: Add X2600 register and GPIO IRQ support
      pinctrl: ingenic: Add X2600 pin groups and functions

Han Gao (4):
      dt-bindings: pinctrl: add the Allwinner V861 pin controllers
      pinctrl: sunxi: allow a per-controller IRQ register base
      pinctrl: sunxi: add support for the Allwinner V861 PIO
      pinctrl: sunxi: add support for the Allwinner V861 R-PIO

Ian Rogers (3):
      pinctrl: apple: Set pinctrl_desc.owner =3D THIS_MODULE
      pinctrl: max77620: Set .owner =3D THIS_MODULE in max77620_pinctrl_des=
c
      pinctrl: bcm4908: Set .owner =3D THIS_MODULE in bcm4908_pinctrl_desc

Igor Velkov (1):
      pinctrl: rk805: Add the platform module alias

Jiale Yao (1):
      pinctrl: renesas: rzn1: Free maps on DT map failure

Jisheng Zhang (1):
      pinctrl: berlin: use u16 instead of u8 for the offset

John Crispin (9):
      pinctrl: airoha: make gpio register layout per SoC
      pinctrl: airoha: add per pin mode field mux
      pinctrl: airoha: make the chip SCU optional
      pinctrl: airoha: mux a requested GPIO through the IOMUX
      dt-bindings: pinctrl: airoha: add AN7589
      dt-bindings: mfd: airoha: add AN7589 GPIO system controller
      pinctrl: airoha: move the GPIO register offsets to the common header
      pinctrl: airoha: add support of an7589 SoC
      dt-bindings: pinctrl: airoha: limit the conf pins to the largest pin =
group

Joseph Telaak (2):
      dt-bindings: pinctrl: Add Siflower SF19A2890 pin controller
      pinctrl: Add Siflower SF19A2890 pin controller driver

Julian Braha (2):
      firmware: smccc: Provide stubs for HAVE_ARM_SMCCC_DISCOVERY=3Dn
      irqchip/gic-v3: Select HAVE_ARM_SMCCC_DISCOVERY only on arm64

Khristine Andreea Barbulescu (1):
      pinctrl: nxp: s32g2: Enable by default on ARCH_S32

Krzysztof Kozlowski (4):
      pinctrl: qcom: Consistently restrict MSM8917 to ARM64
      pinctrl: qcom: Enable by default MSM8917 and SAR2130P
      pinctrl: qcom: Consistently handle IPQ5018, MSM8953 and others
      pinctrl: qcom: Correct indentation

Lee Jones (32):
      pinctrl: realtek: Initialise omitted offset fields to NA in config ma=
cros
      pinctrl: realtek: Prevent out-of-bounds access in
rtd_pinctrl_find_config()
      pinctrl: realtek: Fix bit shift when configuring RTD_HIGH_VIL
      pinctrl: qcom: Check qcom_scm_io_readl() return value in
msm_gpio_irq_set_type()
      pinctrl: tegra186: Fix out-of-bounds register bank index for AON
drive groups
      pinctrl: ingenic: Fix element type of x1600_sfc_funcs array
      pinctrl: mediatek: mt7981: Add missing entries to mt7981_ant_sel_func=
s
      pinctrl: mediatek: Guard against NULL eint in
mtk_eint_do_suspend() and mtk_eint_do_resume()
      pinctrl: mediatek: Clean up partially initialised hw->eint on error
      pinctrl: mediatek: Prevent divide-by-zero for pins with fixed
drive strength
      pinctrl: nuvoton: ma35: Unmap reg_base and release clock on probe err=
or
      pinctrl: nuvoton: ma35: Prevent out-of-bounds write in
ma35_pinctrl_get_soc_data()
      pinctrl: nuvoton: ma35: Retain child firmware node reference in
ma35_pinctrl_get_soc_data()
      pinctrl: nuvoton: ma35: Assign fwnode to gpio_chip in
ma35_gpiolib_register()
      pinctrl: nuvoton: ma35: Avoid leaking map when parent node is missing
      pinctrl: nuvoton: Unmap GPIO bank registers on error in NPCM7xx
and NPCM8xx
      pinctrl: nuvoton: npcm8xx: Propagate npcm8xx_gpio_register()
error in probe
      pinctrl: nuvoton: npcm7xx: Fix fwnode_irq_get() error check in
npcm7xx_gpio_of()
      pinctrl: single: Reject invalid register width in pcs_probe()
      pinctrl: sunplus: Validate pin_func index in sppctl_dt_node_to_map()
      pinctrl: realtek: rtd1625: Set dcycle_offset to NA for pins
without duty-cycle support
      pinctrl: stm32: Validate npins against STM32_GPIO_PINS_PER_BANK
      pinctrl: imx: Validate pin_id in imx_pinctrl_parse_pin_mmio()
      pinctrl: single: Protect group and function updates with pctldev->mut=
ex
      pinctrl: imx: Avoid inserting uninitialised pin groups on parse error
      pinctrl: tegra: Require at least one register bank in
tegra_pinctrl_probe()
      pinctrl: imx: Serialise MMIO register updates with a spinlock
      pinctrl: nuvoton: ma35: Avoid double free of shared pin configs
      pinctrl: keembay: Check src before calling keembay_find_free_slot()
      pinctrl: ti: iodelay: Protect generic group addition with pctldev->mu=
tex
      pinctrl: stm32: Protect irqmux restore with irqmux_lock and
hwspinlock during resume
      pinctrl: sx150x: Register threaded IRQ after adding GPIO chip

Lin Tzu Yang (1):
      pinctrl: rp1: Return -EINVAL for pin settings that are not enabled

Linus Walleij (7):
      Merge tag 'renesas-pinctrl-for-v7.5-tag1' of
git://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-drivers
into devel
      Merge branch 'ib-x2600-fixes' into devel
      Merge tag 'scmi-pinmux-updates-7.5' of
git://git.kernel.org/pub/scm/linux/kernel/git/sudeep.holla/linux into
devel
      Merge tag 'renesas-pinctrl-for-v7.5-tag2' of
git://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-drivers
into devel
      Merge tag 'samsung-pinctrl-7.5' of
https://git.kernel.org/pub/scm/linux/kernel/git/pinctrl/samsung into
devel
      Merge tag 'pinctrl-qcom-updates-for-v7.5-rc1' of
git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux into devel
      Merge tag 'intel-pinctrl-v7.5-1' of
git://git.kernel.org/pub/scm/linux/kernel/git/pinctrl/intel into devel

Maciej Strozek (1):
      pinctrl: cs42l43: Add GPIO controlled mic/spk mute LEDs

Mario Limonciello (3):
      MAINTAINERS: Add a review entry for pinctrl-amd for me
      pinctrl: amd: Drop CONFIG_ACPI ifdef
      pinctrl: amd: Steer GPIO interrupt to low power/efficiency cores

Markus Elfring (1):
      pinctrl: renesas: rzn1: Use devm_clk_get_enabled() in rzn1_pinctrl_pr=
obe()

Mateus Seiboth (1):
      pinctrl: intel: Restore HOSTSW_OWN of IRQ-locked GPIO lines on resume

Maxin B. John (1):
      pinctrl: sunplus: use for_each_hwgpio()

Mika Westerberg (1):
      MAINTAINERS: Remove me as maintainer of Intel pinctrl drivers

Neil Armstrong (2):
      dt-bindings: pinctrl: qcom,sm8650-lpass-lpi-pinctrl: document
clocks and power domains when ADSP is not used
      pinctrl: qcom: lpass-lpi: attach all the power domains

Olivier Louvignes (3):
      pinctrl: ingenic: Add the X1600's 32 kHz clock output
      pinctrl: ingenic: Add X1600 groups for each I2S system clock
      pinctrl: ingenic: Add an X1600 group for 18-bit RGB on the top lines

Paul Cercueil (1):
      pinctrl: ingenic: Swap ID_X1600 and ID_X1830

Paul Kocialkowski (1):
      pinctrl: sunxi: Implement function_is_gpio

Peng Fan (3):
      pinctrl: pinconf-generic: widen the packed config argument to
unsigned long
      pinctrl: intel: Convert to subsys_platform_driver()
      pinctrl: imx: Use of_device_id match table for per-SoC data

Pengpeng Hou (1):
      pinctrl: meson: require PINCTRL_MESON=3Dy for Meson8/8b

Prasanth Kumar Padarthi (1):
      pinctrl: aspeed: Use managed pinctrl registration

Prathamesh Shete (3):
      soc/tegra: Add Tegra268 Kconfig symbol
      dt-bindings: pinctrl: Document Tegra268 pin controllers
      pinctrl: tegra: Add support for Tegra268

Rob Herring (Arm) (1):
      arm64: dts: arm: corstone1000-a320: Fix GIC redistributor region size

Rosen Penev (2):
      pinctrl: armada-xp: fix the soc info lookup in suspend/resume
      pinctrl: armada-xp: restore the MPP configuration in the noirq phase

Sai Krishna Potthuri (1):
      pinctrl: zynqmp: Ensure function names are NUL terminated

Selby Mashiki (1):
      pinctrl: nuvoton: fix fwnode_handle leaks in npcm7xx_gpio_of()
and npcm8xx_gpio_fw()

ShanShanZhang (2):
      pinctrl: microchip-sgpio: Use raw locking for IRQ context
      pinctrl: ingenic: Use raw spinlock for regmap

Stanislav Aleksandrov (4):
      dt-bindings: pinctrl: document the Halliday Top Level Mode Multiplexe=
r
      pinctrl: qcom: Add Halliday pinctrl driver
      dt-bindings: pinctrl: qcom: halliday: add gp_mn and gp_pdm functions
      pinctrl: qcom: halliday: Add gp_mn and gp_pdm mux functions

Sudeep Holla (11):
      firmware: arm_scmi: Avoid protocol devices in exclusive raw mode
      firmware: arm_scmi: Skip requests for standard protocol devices
      pinctrl: imx: Match the standard SCMI pinctrl device
      firmware: arm_scmi: Skip unused performance-domain devices
      firmware: arm_scmi: Drop redundant ACPI configuration guard
      firmware: arm_scmi: imx: Track copied syslog words
      firmware: arm_scmi: imx: Validate MISC control response size
      firmware: arm_scmi: Unregister notifier on enable failure
      firmware: arm_scmi: Free mailbox state on mapping failure
      Merge branches 'for-next/smccc/fixes', 'for-next/scmi/fixes',
'for-next/ffa/fixes' and 'for-next/juno/fixes' of
git://git.kernel.org/pub/scm/linux/kernel/git/sudeep.holla/linux
      firmware: arm: Group interface drivers under arm/

Suraj Sonawane (2):
      dt-bindings: pinctrl: qcom,sc7280-lpass-lpi: add ext_mclk1_c
      pinctrl: qcom: sc7280-lpass-lpi: add ext_mclk1_c function

Taniya Das (26):
      dt-bindings: pinctrl: qcom: qcs8300: add gp_mn function
      pinctrl: qcom: qcs8300: Add gp_mn mux function
      dt-bindings: pinctrl: qcom: sa8775p: add gp_mn function
      pinctrl: qcom: sa8775p: Add gp_mn mux function
      dt-bindings: pinctrl: qcom: sc7280: add gp_mn function
      pinctrl: qcom: sc7280: Add gp_mn mux function
      dt-bindings: pinctrl: qcom: qcs615: add gp_mn function
      pinctrl: qcom: qcs615: Add gp_mn mux function
      dt-bindings: pinctrl: qcom: sm8750: add gp_mn function
      pinctrl: qcom: sm8750: Add gp_mn mux function
      dt-bindings: pinctrl: qcom: kaanapali: add gp_mn function
      pinctrl: qcom: kaanapali: Add gp_mn mux function
      dt-bindings: pinctrl: qcom: glymur: add gp_mn function
      pinctrl: qcom: glymur: Add gp_mn mux function
      dt-bindings: pinctrl: qcom: shikra: add gp_mn function
      pinctrl: qcom: shikra: Add gp_mn mux function
      dt-bindings: pinctrl: qcom: nord: add gp_mn function
      pinctrl: qcom: nord: Add gp_mn mux function
      dt-bindings: pinctrl: qcom: x1e80100: Add gp_mn function
      pinctrl: qcom: x1e80100: Add gp_mn pin function
      dt-bindings: pinctrl: qcom: hawi: Add gp_mn function
      pinctrl: qcom: hawi: Add gp_mn pin function
      dt-bindings: pinctrl: qcom: maili: Add gp_mn function
      pinctrl: qcom: maili: Add gp_mn pin function
      dt-bindings: pinctrl: qcom: eliza: Add gp_mn function
      pinctrl: qcom: eliza: Add gp_mn pin function

Tian Xuechen (5):
      pinctrl: st: Remove the GPIO banks on teardown
      pinctrl: amlogic-a4: Fix potential use-after-free on cleanup
      pinctrl: bcm2835: Use managed GPIO chip registration
      pinctrl: actions: Unregister the GPIO chip on unbind
      pinctrl: at91-pio4: Fix potential stale IRQ data on probe failure

Timur Mirzoev (1):
      pinctrl: intel: Mask and clear interrupts before requesting the IRQ

Venkat Yadlapati (2):
      dt-bindings: pinctrl: qcom: Add Molokai TLMM
      pinctrl: qcom: Add Molokai TLMM driver

Vikrant Yadav (1):
      pinctrl: airoha: fix parent IRQ vs gpiochip registration order

Vincent Jardin (4):
      dt-bindings: pinctrl: add the NXP LX2160A RCW pad mux
      dt-bindings: soc: fsl: layerscape-dcfg: add the LX2160A pad-mux child
      soc: fsl: guts: add the RCW override of the pad muxes
      pinctrl: freescale: add the Layerscape RCW pad-mux driver

Wang Xiaolei (1):
      pinctrl: imx: scmi: replace custom dt_free_map with pinctrl_utils_fre=
e_map

Xiangwu Lai (2):
      pinctrl: renesas: rza1: Put fwnode after parsing gpio-ranges
      pinctrl: stm32: Fix reset control leak in stm32_pctl_probe() error pa=
ths

Xianwei Zhao (1):
      pinctrl: amlogic: a4: Allow functions without groups

Xiaolei Wang (6):
      pinctrl: bcm: Fix off-by-one and out-of-bounds access in fsel_get()
      pinctrl: bcm: Use pinconf_generic_dt_free_map in bcm2835
      pinctrl: bcm: Use pinconf_generic_dt_free_map in brcmstb
      pinctrl: bcm: Add missing SGPIO entries to the BCM2712 AON tables
      pinctrl: rp1: use raw spinlocks for the GPIO, RIO and pads regmaps
      pinctrl: rp1: use pinctrl_utils_free_map() for map cleanup

Yadu M G (2):
      dt-bindings: pinctrl: qcom: Add Seca TLMM
      pinctrl: qcom: Add Seca pinctrl driver

Yang Siyuan (1):
      pinctrl: sunxi: request the per-bank supply optionally

Yureka Lilian (1):
      dt-bindings: pinctrl: apple,pinctrl: Add t8142 compatible

Zhiguo Zhu (3):
      dt-bindings: vendor-prefixes: add Zhihe
      dt-bindings: pinctrl: add Zhihe A210 pin controller
      pinctrl: zhihe: add A210 support

Zhiqi Zhang (1):
      dt-bindings: pinctrl: starfive,jh7100: Require pins or pinmux

 .../bindings/mfd/airoha,an7589-gpio-sysctl.yaml    |   66 +
 .../bindings/pinctrl/airoha,an7563-pinctrl.yaml    |    2 +-
 .../bindings/pinctrl/airoha,an7583-pinctrl.yaml    |    2 +-
 .../bindings/pinctrl/airoha,an7589-pinctrl.yaml    |  355 +++
 .../bindings/pinctrl/airoha,en7523-pinctrl.yaml    |    2 +-
 .../bindings/pinctrl/airoha,en7581-pinctrl.yaml    |    2 +-
 .../pinctrl/allwinner,sun55i-a523-pinctrl.yaml     |   36 +-
 .../devicetree/bindings/pinctrl/apple,pinctrl.yaml |    3 +
 .../bindings/pinctrl/fsl,lx2160a-rcw-pinmux.yaml   |  417 +++
 .../bindings/pinctrl/ingenic,pinctrl.yaml          |   10 +-
 .../bindings/pinctrl/mediatek,mt6779-pinctrl.yaml  |    6 +-
 .../bindings/pinctrl/mediatek,mt6895-pinctrl.yaml  |  228 ++
 .../bindings/pinctrl/mediatek,mt8163-pinctrl.yaml  |  208 ++
 .../pinctrl/nvidia,tegra268-pinmux-aon.yaml        |   78 +
 .../pinctrl/nvidia,tegra268-pinmux-common.yaml     |   64 +
 .../pinctrl/nvidia,tegra268-pinmux-main.yaml       |  136 +
 .../pinctrl/nvidia,tegra268-pinmux-uphy.yaml       |   75 +
 .../bindings/pinctrl/qcom,eliza-tlmm.yaml          |    2 +-
 .../bindings/pinctrl/qcom,glymur-tlmm.yaml         |    2 +-
 .../bindings/pinctrl/qcom,halliday-tlmm.yaml       |  147 ++
 .../bindings/pinctrl/qcom,hawi-tlmm.yaml           |    2 +-
 .../bindings/pinctrl/qcom,kaanapali-tlmm.yaml      |    3 +-
 .../bindings/pinctrl/qcom,maili-tlmm.yaml          |    2 +-
 .../bindings/pinctrl/qcom,molokai-tlmm.yaml        |  129 +
 .../bindings/pinctrl/qcom,msm8909-tlmm.yaml        |    2 +-
 .../bindings/pinctrl/qcom,nord-tlmm.yaml           |    3 +-
 .../bindings/pinctrl/qcom,qcs615-tlmm.yaml         |    2 +-
 .../bindings/pinctrl/qcom,qcs8300-tlmm.yaml        |    2 +-
 .../bindings/pinctrl/qcom,qdu1000-tlmm.yaml        |    2 +-
 .../bindings/pinctrl/qcom,sa8775p-tlmm.yaml        |    3 +-
 .../bindings/pinctrl/qcom,sar2130p-tlmm.yaml       |    2 +-
 .../pinctrl/qcom,sc7280-lpass-lpi-pinctrl.yaml     |    2 +-
 .../bindings/pinctrl/qcom,sc7280-pinctrl.yaml      |    2 +-
 .../bindings/pinctrl/qcom,sc8180x-tlmm.yaml        |    2 +-
 .../bindings/pinctrl/qcom,sc8280xp-tlmm.yaml       |    2 +-
 .../bindings/pinctrl/qcom,sdm670-tlmm.yaml         |    2 +-
 .../bindings/pinctrl/qcom,sdm845-pinctrl.yaml      |    2 +-
 .../bindings/pinctrl/qcom,seca-tlmm.yaml           |  135 +
 .../bindings/pinctrl/qcom,shikra-tlmm.yaml         |    2 +-
 .../bindings/pinctrl/qcom,sm6115-tlmm.yaml         |    4 +-
 .../bindings/pinctrl/qcom,sm6125-tlmm.yaml         |    2 +-
 .../bindings/pinctrl/qcom,sm6350-tlmm.yaml         |    2 +-
 .../bindings/pinctrl/qcom,sm6375-tlmm.yaml         |    2 +-
 .../bindings/pinctrl/qcom,sm8250-pinctrl.yaml      |    6 +-
 .../bindings/pinctrl/qcom,sm8350-tlmm.yaml         |    2 +-
 .../bindings/pinctrl/qcom,sm8450-tlmm.yaml         |    2 +-
 .../bindings/pinctrl/qcom,sm8550-tlmm.yaml         |    2 +-
 .../pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml     |   42 +-
 .../bindings/pinctrl/qcom,sm8750-tlmm.yaml         |    3 +-
 .../bindings/pinctrl/qcom,x1e80100-tlmm.yaml       |    3 +-
 .../bindings/pinctrl/rockchip,pinctrl.yaml         |    1 +
 .../pinctrl/samsung,pinctrl-wakeup-interrupt.yaml  |    1 +
 .../bindings/pinctrl/samsung,pinctrl.yaml          |    1 +
 .../pinctrl/siflower,sf19a2890-pinctrl.yaml        |  113 +
 .../bindings/pinctrl/starfive,jh7100-pinctrl.yaml  |    6 +
 .../pinctrl/starfive,jhb100-adc0-pinctrl.yaml      |  168 ++
 .../pinctrl/starfive,jhb100-adc1-pinctrl.yaml      |  168 ++
 .../pinctrl/starfive,jhb100-emmc-pinctrl.yaml      |  129 +
 .../pinctrl/starfive,jhb100-vga-pinctrl.yaml       |  163 ++
 .../bindings/pinctrl/zhihe,a210-pinctrl.yaml       |  147 ++
 .../bindings/soc/fsl/fsl,layerscape-dcfg.yaml      |   18 +
 .../devicetree/bindings/vendor-prefixes.yaml       |    2 +
 Documentation/tee/ts-tee.rst                       |    2 +-
 MAINTAINERS                                        |   39 +-
 arch/arm64/boot/dts/arm/corstone1000-a320.dtsi     |    2 +-
 drivers/firmware/Kconfig                           |   55 +-
 drivers/firmware/Makefile                          |    9 +-
 drivers/firmware/arm/Kconfig                       |   56 +
 drivers/firmware/arm/Makefile                      |   11 +
 drivers/firmware/{arm_ffa =3D> arm/ffa}/Kconfig      |    0
 drivers/firmware/{arm_ffa =3D> arm/ffa}/Makefile     |    0
 drivers/firmware/{arm_ffa =3D> arm/ffa}/bus.c        |    0
 drivers/firmware/{arm_ffa =3D> arm/ffa}/common.h     |    0
 drivers/firmware/{arm_ffa =3D> arm/ffa}/driver.c     |   11 +-
 drivers/firmware/{arm_ffa =3D> arm/ffa}/smccc.c      |    0
 drivers/firmware/{ =3D> arm}/psci/Kconfig            |    0
 drivers/firmware/{ =3D> arm}/psci/Makefile           |    0
 drivers/firmware/{ =3D> arm}/psci/psci.c             |    0
 drivers/firmware/{ =3D> arm}/psci/psci_checker.c     |    0
 drivers/firmware/{arm_rmm =3D> arm/rmm}/Kconfig      |    0
 drivers/firmware/{arm_rmm =3D> arm/rmm}/Makefile     |    0
 drivers/firmware/{arm_rmm =3D> arm/rmm}/rmi.c        |    0
 drivers/firmware/{arm_rmm =3D> arm/rmm}/rsi.c        |    0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/Kconfig    |    6 +-
 drivers/firmware/{arm_scmi =3D> arm/scmi}/Makefile   |    0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/base.c     |    0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/bus.c      |  110 +-
 drivers/firmware/{arm_scmi =3D> arm/scmi}/clock.c    |    0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/common.h   |    0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/driver.c   |    4 -
 drivers/firmware/{arm_scmi =3D> arm/scmi}/msg.c      |    0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/notify.c   |    4 +-
 drivers/firmware/{arm_scmi =3D> arm/scmi}/notify.h   |    0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/perf.c     |    0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/pinctrl.c  |   51 +-
 drivers/firmware/{arm_scmi =3D> arm/scmi}/power.c    |    0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/powercap.c |    0
 .../firmware/{arm_scmi =3D> arm/scmi}/protocols.h    |    0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/quirks.c   |    0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/quirks.h   |    0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/raw_mode.c |    0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/raw_mode.h |    0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/reset.c    |    0
 .../{arm_scmi =3D> arm/scmi}/scmi_power_control.c    |    0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/sensors.c  |    0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/shmem.c    |    0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/system.c   |    0
 .../{arm_scmi =3D> arm/scmi}/transports/Kconfig      |    2 +-
 .../{arm_scmi =3D> arm/scmi}/transports/Makefile     |    0
 .../{arm_scmi =3D> arm/scmi}/transports/mailbox.c    |    7 +-
 .../{arm_scmi =3D> arm/scmi}/transports/optee.c      |    0
 .../{arm_scmi =3D> arm/scmi}/transports/pcc.c        |    0
 .../{arm_scmi =3D> arm/scmi}/transports/smc.c        |    0
 .../{arm_scmi =3D> arm/scmi}/transports/virtio.c     |    0
 .../{arm_scmi =3D> arm/scmi}/vendors/imx/Kconfig     |    0
 .../{arm_scmi =3D> arm/scmi}/vendors/imx/Makefile    |    0
 .../scmi}/vendors/imx/imx-sm-bbm.c                 |    0
 .../scmi}/vendors/imx/imx-sm-cpu.c                 |    0
 .../scmi}/vendors/imx/imx-sm-lmm.c                 |    0
 .../scmi}/vendors/imx/imx-sm-misc.c                |   18 +-
 .../{arm_scmi =3D> arm/scmi}/vendors/imx/imx95.rst   |    0
 drivers/firmware/{arm_scmi =3D> arm/scmi}/voltage.c  |    0
 drivers/firmware/{arm_scpi.c =3D> arm/scpi.c}        |    0
 drivers/firmware/{arm_sdei.c =3D> arm/sdei.c}        |    0
 .../firmware/{arm_sdei_nmi.c =3D> arm/sdei_nmi.c}    |    0
 drivers/firmware/{ =3D> arm}/smccc/Kconfig           |    0
 drivers/firmware/{ =3D> arm}/smccc/Makefile          |    0
 drivers/firmware/{ =3D> arm}/smccc/bus.c             |    0
 drivers/firmware/{ =3D> arm}/smccc/kvm_guest.c       |    0
 drivers/firmware/{ =3D> arm}/smccc/smccc.c           |    0
 drivers/firmware/{ =3D> arm}/smccc/soc_id.c          |    0
 drivers/irqchip/Kconfig                            |    2 +-
 drivers/pinctrl/Kconfig                            |   27 +
 drivers/pinctrl/Makefile                           |    2 +
 drivers/pinctrl/actions/pinctrl-owl.c              |    2 +-
 drivers/pinctrl/airoha/Kconfig                     |   11 +
 drivers/pinctrl/airoha/Makefile                    |    1 +
 drivers/pinctrl/airoha/airoha-common.h             |   41 +-
 drivers/pinctrl/airoha/pinctrl-airoha.c            |  130 +-
 drivers/pinctrl/airoha/pinctrl-an7563.c            |    1 +
 drivers/pinctrl/airoha/pinctrl-an7581.c            |    1 +
 drivers/pinctrl/airoha/pinctrl-an7583.c            |    1 +
 drivers/pinctrl/airoha/pinctrl-an7589.c            |  623 +++++
 drivers/pinctrl/airoha/pinctrl-en7523.c            |    1 +
 drivers/pinctrl/airoha/pinctrl-en7528.c            |    1 +
 drivers/pinctrl/aspeed/pinctrl-aspeed.c            |    2 +-
 drivers/pinctrl/bcm/pinctrl-bcm2835.c              |   18 +-
 drivers/pinctrl/bcm/pinctrl-bcm4908.c              |    1 +
 drivers/pinctrl/bcm/pinctrl-brcmstb-bcm2712.c      |   12 +
 drivers/pinctrl/bcm/pinctrl-brcmstb.c              |   26 +-
 drivers/pinctrl/bcm/pinctrl-nsp-gpio.c             |   35 +-
 drivers/pinctrl/berlin/berlin.h                    |    2 +-
 drivers/pinctrl/cirrus/pinctrl-cs42l43.c           |  196 +-
 drivers/pinctrl/cirrus/pinctrl-madera-core.c       |   10 +-
 drivers/pinctrl/cirrus/pinctrl-madera.h            |    3 +
 drivers/pinctrl/core.c                             |   18 +-
 drivers/pinctrl/core.h                             |   10 +-
 drivers/pinctrl/devicetree.c                       |   91 +-
 drivers/pinctrl/freescale/Kconfig                  |   15 +
 drivers/pinctrl/freescale/Makefile                 |    1 +
 drivers/pinctrl/freescale/pinctrl-imx-scmi.c       |   62 +-
 drivers/pinctrl/freescale/pinctrl-imx.c            |   88 +-
 drivers/pinctrl/freescale/pinctrl-imx.h            |    2 +
 drivers/pinctrl/freescale/pinctrl-imx7ulp.c        |    3 +
 drivers/pinctrl/freescale/pinctrl-imx8ulp.c        |    3 +
 drivers/pinctrl/freescale/pinctrl-layerscape-rcw.c |  429 ++++
 drivers/pinctrl/freescale/pinctrl-vf610.c          |    3 +
 drivers/pinctrl/intel/pinctrl-alderlake.c          |   40 +
 drivers/pinctrl/intel/pinctrl-broxton.c            |   13 +-
 drivers/pinctrl/intel/pinctrl-cedarfork.c          |   13 +-
 drivers/pinctrl/intel/pinctrl-cherryview.c         |   13 +-
 drivers/pinctrl/intel/pinctrl-denverton.c          |   13 +-
 drivers/pinctrl/intel/pinctrl-geminilake.c         |   13 +-
 drivers/pinctrl/intel/pinctrl-intel.c              |   83 +-
 drivers/pinctrl/intel/pinctrl-lynxpoint.c          |   13 +-
 drivers/pinctrl/intel/pinctrl-merrifield.c         |   13 +-
 drivers/pinctrl/intel/pinctrl-meteorlake.c         |   32 +
 drivers/pinctrl/intel/pinctrl-moorefield.c         |   13 +-
 drivers/pinctrl/intel/pinctrl-sunrisepoint.c       |   13 +-
 drivers/pinctrl/intel/pinctrl-tigerlake.c          |    4 +
 drivers/pinctrl/mediatek/Kconfig                   |   22 +
 drivers/pinctrl/mediatek/Makefile                  |    2 +
 drivers/pinctrl/mediatek/mtk-eint.c                |    6 +
 drivers/pinctrl/mediatek/pinctrl-mt6797.c          |  708 +++++
 drivers/pinctrl/mediatek/pinctrl-mt6895.c          | 1638 ++++++++++++
 drivers/pinctrl/mediatek/pinctrl-mt7981.c          |    2 +-
 drivers/pinctrl/mediatek/pinctrl-mt8163.c          |  478 ++++
 drivers/pinctrl/mediatek/pinctrl-mtk-common-v2.c   |   24 +-
 drivers/pinctrl/mediatek/pinctrl-mtk-mt6797.h      |  951 +++----
 drivers/pinctrl/mediatek/pinctrl-mtk-mt6895.h      | 2717 ++++++++++++++++=
++++
 drivers/pinctrl/mediatek/pinctrl-mtk-mt8163.h      | 1299 ++++++++++
 drivers/pinctrl/mediatek/pinctrl-mtk-mt8196.h      |    3 +
 drivers/pinctrl/meson/Kconfig                      |    2 +
 drivers/pinctrl/meson/pinctrl-amlogic-a4.c         |   26 +-
 drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c     |   49 +-
 drivers/pinctrl/mvebu/pinctrl-armada-37xx.c        |    5 +-
 drivers/pinctrl/mvebu/pinctrl-armada-xp.c          |   25 +-
 drivers/pinctrl/nomadik/pinctrl-nomadik.c          |   24 +-
 drivers/pinctrl/nuvoton/pinctrl-ma35.c             |   91 +-
 drivers/pinctrl/nuvoton/pinctrl-npcm7xx.c          |   24 +-
 drivers/pinctrl/nuvoton/pinctrl-npcm8xx.c          |   19 +-
 drivers/pinctrl/nxp/Kconfig                        |   10 +-
 drivers/pinctrl/pinconf-generic.c                  |   16 +-
 drivers/pinctrl/pinctrl-amd.c                      |   41 +-
 drivers/pinctrl/pinctrl-apple-gpio.c               |    1 +
 drivers/pinctrl/pinctrl-artpec6.c                  |    5 +-
 drivers/pinctrl/pinctrl-as3722.c                   |   13 +-
 drivers/pinctrl/pinctrl-at91-pio4.c                |   12 +-
 drivers/pinctrl/pinctrl-at91.c                     |    2 +
 drivers/pinctrl/pinctrl-da9062.c                   |    3 +-
 drivers/pinctrl/pinctrl-ep93xx.c                   |   22 +-
 drivers/pinctrl/pinctrl-ingenic.c                  |  641 ++++-
 drivers/pinctrl/pinctrl-keembay.c                  |   15 +-
 drivers/pinctrl/pinctrl-lpc18xx.c                  |    5 +-
 drivers/pinctrl/pinctrl-max7360.c                  |    7 +-
 drivers/pinctrl/pinctrl-max77620.c                 |   13 +-
 drivers/pinctrl/pinctrl-mcp23s08.c                 |   13 +-
 drivers/pinctrl/pinctrl-mcp23s08.h                 |    1 +
 drivers/pinctrl/pinctrl-microchip-sgpio.c          |    9 +-
 drivers/pinctrl/pinctrl-pef2256.c                  |    4 +-
 drivers/pinctrl/pinctrl-rk805.c                    |    5 +-
 drivers/pinctrl/pinctrl-rockchip.c                 |  233 +-
 drivers/pinctrl/pinctrl-rockchip.h                 |    1 +
 drivers/pinctrl/pinctrl-rp1.c                      |   35 +-
 drivers/pinctrl/pinctrl-scmi.c                     |   80 +-
 drivers/pinctrl/pinctrl-sf19a2890.c                |  549 ++++
 drivers/pinctrl/pinctrl-single.c                   |  109 +-
 drivers/pinctrl/pinctrl-st.c                       |    2 +-
 drivers/pinctrl/pinctrl-sx150x.c                   |   67 +-
 drivers/pinctrl/pinctrl-upboard.c                  |  111 +-
 drivers/pinctrl/pinctrl-zhihe-a210.c               |  997 +++++++
 drivers/pinctrl/pinctrl-zynqmp.c                   |   10 +-
 drivers/pinctrl/qcom/Kconfig.msm                   |   93 +-
 drivers/pinctrl/qcom/Makefile                      |    3 +
 drivers/pinctrl/qcom/pinctrl-eliza.c               |    8 +-
 drivers/pinctrl/qcom/pinctrl-glymur.c              |    8 +-
 drivers/pinctrl/qcom/pinctrl-halliday.c            | 1858 +++++++++++++
 drivers/pinctrl/qcom/pinctrl-hawi-lpass-lpi.c      |    6 -
 drivers/pinctrl/qcom/pinctrl-hawi.c                |    8 +-
 drivers/pinctrl/qcom/pinctrl-kaanapali.c           |    8 +-
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c           |   31 +-
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.h           |    3 +
 drivers/pinctrl/qcom/pinctrl-maili.c               |    8 +-
 drivers/pinctrl/qcom/pinctrl-milos-lpass-lpi.c     |    6 -
 drivers/pinctrl/qcom/pinctrl-molokai.c             | 1727 +++++++++++++
 drivers/pinctrl/qcom/pinctrl-msm.c                 |  160 +-
 drivers/pinctrl/qcom/pinctrl-nord.c                |    8 +-
 drivers/pinctrl/qcom/pinctrl-qcs615.c              |    8 +-
 drivers/pinctrl/qcom/pinctrl-qcs8300.c             |    9 +-
 drivers/pinctrl/qcom/pinctrl-sa8775p.c             |    8 +-
 drivers/pinctrl/qcom/pinctrl-sc7280-lpass-lpi.c    |   11 +-
 drivers/pinctrl/qcom/pinctrl-sc7280.c              |    8 +-
 drivers/pinctrl/qcom/pinctrl-sc8280xp-lpass-lpi.c  |    6 -
 drivers/pinctrl/qcom/pinctrl-sdm660-lpass-lpi.c    |    6 -
 drivers/pinctrl/qcom/pinctrl-sdm670-lpass-lpi.c    |    6 -
 drivers/pinctrl/qcom/pinctrl-seca.c                | 1705 ++++++++++++
 drivers/pinctrl/qcom/pinctrl-shikra.c              |    8 +-
 drivers/pinctrl/qcom/pinctrl-sm4250-lpass-lpi.c    |    6 -
 drivers/pinctrl/qcom/pinctrl-sm6115-lpass-lpi.c    |    6 -
 drivers/pinctrl/qcom/pinctrl-sm6350-lpass-lpi.c    |    6 -
 drivers/pinctrl/qcom/pinctrl-sm8250-lpass-lpi.c    |    6 -
 drivers/pinctrl/qcom/pinctrl-sm8450-lpass-lpi.c    |    6 -
 drivers/pinctrl/qcom/pinctrl-sm8550-lpass-lpi.c    |    6 -
 drivers/pinctrl/qcom/pinctrl-sm8550.c              |  105 +-
 drivers/pinctrl/qcom/pinctrl-sm8650-lpass-lpi.c    |    6 -
 drivers/pinctrl/qcom/pinctrl-sm8750.c              |    8 +-
 drivers/pinctrl/qcom/pinctrl-x1e80100.c            |    9 +-
 drivers/pinctrl/realtek/pinctrl-rtd.c              |    5 +-
 drivers/pinctrl/realtek/pinctrl-rtd.h              |    5 +
 drivers/pinctrl/realtek/pinctrl-rtd1625.c          |   12 +-
 drivers/pinctrl/renesas/pinctrl-rza1.c             |    3 +-
 drivers/pinctrl/renesas/pinctrl-rzn1.c             |   40 +-
 drivers/pinctrl/samsung/pinctrl-exynos-arm64.c     |  119 +
 drivers/pinctrl/samsung/pinctrl-exynos.c           |   80 -
 drivers/pinctrl/samsung/pinctrl-exynos.h           |   20 +
 drivers/pinctrl/samsung/pinctrl-samsung.c          |  111 +-
 drivers/pinctrl/samsung/pinctrl-samsung.h          |    3 +-
 drivers/pinctrl/starfive/Kconfig                   |   44 +
 drivers/pinctrl/starfive/Makefile                  |    4 +
 .../starfive/pinctrl-starfive-jhb100-adc0.c        |   85 +
 .../starfive/pinctrl-starfive-jhb100-adc1.c        |   85 +
 .../starfive/pinctrl-starfive-jhb100-emmc.c        |   77 +
 .../pinctrl/starfive/pinctrl-starfive-jhb100-vga.c |   86 +
 drivers/pinctrl/starfive/pinctrl-starfive-jhb100.c |    3 +-
 drivers/pinctrl/stm32/pinctrl-stm32.c              |   48 +-
 drivers/pinctrl/sunplus/sppctl.c                   |   15 +-
 drivers/pinctrl/sunxi/Kconfig                      |   20 +
 drivers/pinctrl/sunxi/Makefile                     |    2 +
 drivers/pinctrl/sunxi/pinctrl-sun252i-v861-r.c     |   47 +
 drivers/pinctrl/sunxi/pinctrl-sun252i-v861.c       |   48 +
 drivers/pinctrl/sunxi/pinctrl-sun4i-a10.c          |    5 +-
 drivers/pinctrl/sunxi/pinctrl-sun50i-a64-r.c       |    5 +-
 drivers/pinctrl/sunxi/pinctrl-sun50i-a64.c         |    5 +-
 drivers/pinctrl/sunxi/pinctrl-sun50i-h5.c          |    5 +-
 drivers/pinctrl/sunxi/pinctrl-sun5i.c              |    5 +-
 drivers/pinctrl/sunxi/pinctrl-sun6i-a31-r.c        |    5 +-
 drivers/pinctrl/sunxi/pinctrl-sun6i-a31.c          |    5 +-
 drivers/pinctrl/sunxi/pinctrl-sun8i-a23-r.c        |    5 +-
 drivers/pinctrl/sunxi/pinctrl-sun8i-a23.c          |    5 +-
 drivers/pinctrl/sunxi/pinctrl-sun8i-a33.c          |    5 +-
 drivers/pinctrl/sunxi/pinctrl-sun8i-a83t-r.c       |    5 +-
 drivers/pinctrl/sunxi/pinctrl-sun8i-a83t.c         |    5 +-
 drivers/pinctrl/sunxi/pinctrl-sun8i-h3-r.c         |    5 +-
 drivers/pinctrl/sunxi/pinctrl-sun8i-h3.c           |    5 +-
 drivers/pinctrl/sunxi/pinctrl-sun8i-v3s.c          |    5 +-
 drivers/pinctrl/sunxi/pinctrl-sun9i-a80-r.c        |    5 +-
 drivers/pinctrl/sunxi/pinctrl-sun9i-a80.c          |    5 +-
 drivers/pinctrl/sunxi/pinctrl-suniv-f1c100s.c      |    5 +-
 drivers/pinctrl/sunxi/pinctrl-sunxi.c              |   41 +-
 drivers/pinctrl/sunxi/pinctrl-sunxi.h              |   15 +-
 drivers/pinctrl/tegra/Kconfig                      |   11 +
 drivers/pinctrl/tegra/Makefile                     |    1 +
 drivers/pinctrl/tegra/pinctrl-tegra.c              |   10 +-
 drivers/pinctrl/tegra/pinctrl-tegra186.c           |  102 +-
 drivers/pinctrl/tegra/pinctrl-tegra268.c           | 1742 +++++++++++++
 drivers/pinctrl/ti/pinctrl-ti-iodelay.c            |   36 +-
 drivers/soc/fsl/guts.c                             |  125 +-
 drivers/soc/tegra/Kconfig                          |    8 +
 .../dt-bindings/pinctrl/mediatek,mt8163-pinfunc.h  |  821 ++++++
 include/linux/arm-smccc.h                          |    7 +
 include/linux/firmware/imx/sm.h                    |    6 +
 include/linux/fsl/guts.h                           |    3 +
 include/linux/pinctrl/pinconf-generic.h            |   13 +-
 include/linux/pinctrl/pinctrl.h                    |    5 +
 include/linux/scmi_protocol.h                      |    8 +-
 325 files changed, 24902 insertions(+), 1791 deletions(-)
 create mode 100644
Documentation/devicetree/bindings/mfd/airoha,an7589-gpio-sysctl.yaml
 create mode 100644
Documentation/devicetree/bindings/pinctrl/airoha,an7589-pinctrl.yaml
 create mode 100644
Documentation/devicetree/bindings/pinctrl/fsl,lx2160a-rcw-pinmux.yaml
 create mode 100644
Documentation/devicetree/bindings/pinctrl/mediatek,mt6895-pinctrl.yaml
 create mode 100644
Documentation/devicetree/bindings/pinctrl/mediatek,mt8163-pinctrl.yaml
 create mode 100644
Documentation/devicetree/bindings/pinctrl/nvidia,tegra268-pinmux-aon.yaml
 create mode 100644
Documentation/devicetree/bindings/pinctrl/nvidia,tegra268-pinmux-common.yam=
l
 create mode 100644
Documentation/devicetree/bindings/pinctrl/nvidia,tegra268-pinmux-main.yaml
 create mode 100644
Documentation/devicetree/bindings/pinctrl/nvidia,tegra268-pinmux-uphy.yaml
 create mode 100644
Documentation/devicetree/bindings/pinctrl/qcom,halliday-tlmm.yaml
 create mode 100644
Documentation/devicetree/bindings/pinctrl/qcom,molokai-tlmm.yaml
 create mode 100644
Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
 create mode 100644
Documentation/devicetree/bindings/pinctrl/siflower,sf19a2890-pinctrl.yaml
 create mode 100644
Documentation/devicetree/bindings/pinctrl/starfive,jhb100-adc0-pinctrl.yaml
 create mode 100644
Documentation/devicetree/bindings/pinctrl/starfive,jhb100-adc1-pinctrl.yaml
 create mode 100644
Documentation/devicetree/bindings/pinctrl/starfive,jhb100-emmc-pinctrl.yaml
 create mode 100644
Documentation/devicetree/bindings/pinctrl/starfive,jhb100-vga-pinctrl.yaml
 create mode 100644
Documentation/devicetree/bindings/pinctrl/zhihe,a210-pinctrl.yaml
 create mode 100644 drivers/firmware/arm/Kconfig
 create mode 100644 drivers/firmware/arm/Makefile
 rename drivers/firmware/{arm_ffa =3D> arm/ffa}/Kconfig (100%)
 rename drivers/firmware/{arm_ffa =3D> arm/ffa}/Makefile (100%)
 rename drivers/firmware/{arm_ffa =3D> arm/ffa}/bus.c (100%)
 rename drivers/firmware/{arm_ffa =3D> arm/ffa}/common.h (100%)
 rename drivers/firmware/{arm_ffa =3D> arm/ffa}/driver.c (99%)
 rename drivers/firmware/{arm_ffa =3D> arm/ffa}/smccc.c (100%)
 rename drivers/firmware/{ =3D> arm}/psci/Kconfig (100%)
 rename drivers/firmware/{ =3D> arm}/psci/Makefile (100%)
 rename drivers/firmware/{ =3D> arm}/psci/psci.c (100%)
 rename drivers/firmware/{ =3D> arm}/psci/psci_checker.c (100%)
 rename drivers/firmware/{arm_rmm =3D> arm/rmm}/Kconfig (100%)
 rename drivers/firmware/{arm_rmm =3D> arm/rmm}/Makefile (100%)
 rename drivers/firmware/{arm_rmm =3D> arm/rmm}/rmi.c (100%)
 rename drivers/firmware/{arm_rmm =3D> arm/rmm}/rsi.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/Kconfig (95%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/Makefile (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/base.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/bus.c (93%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/clock.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/common.h (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/driver.c (99%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/msg.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/notify.c (99%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/notify.h (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/perf.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/pinctrl.c (94%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/power.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/powercap.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/protocols.h (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/quirks.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/quirks.h (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/raw_mode.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/raw_mode.h (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/reset.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/scmi_power_control.c (100=
%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/sensors.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/shmem.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/system.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/transports/Kconfig (98%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/transports/Makefile (100%=
)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/transports/mailbox.c (99%=
)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/transports/optee.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/transports/pcc.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/transports/smc.c (100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/transports/virtio.c (100%=
)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/vendors/imx/Kconfig (100%=
)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/vendors/imx/Makefile (100=
%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/vendors/imx/imx-sm-bbm.c =
(100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/vendors/imx/imx-sm-cpu.c =
(100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/vendors/imx/imx-sm-lmm.c =
(100%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/vendors/imx/imx-sm-misc.c=
 (97%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/vendors/imx/imx95.rst (10=
0%)
 rename drivers/firmware/{arm_scmi =3D> arm/scmi}/voltage.c (100%)
 rename drivers/firmware/{arm_scpi.c =3D> arm/scpi.c} (100%)
 rename drivers/firmware/{arm_sdei.c =3D> arm/sdei.c} (100%)
 rename drivers/firmware/{arm_sdei_nmi.c =3D> arm/sdei_nmi.c} (100%)
 rename drivers/firmware/{ =3D> arm}/smccc/Kconfig (100%)
 rename drivers/firmware/{ =3D> arm}/smccc/Makefile (100%)
 rename drivers/firmware/{ =3D> arm}/smccc/bus.c (100%)
 rename drivers/firmware/{ =3D> arm}/smccc/kvm_guest.c (100%)
 rename drivers/firmware/{ =3D> arm}/smccc/smccc.c (100%)
 rename drivers/firmware/{ =3D> arm}/smccc/soc_id.c (100%)
 create mode 100644 drivers/pinctrl/airoha/pinctrl-an7589.c
 create mode 100644 drivers/pinctrl/freescale/pinctrl-layerscape-rcw.c
 create mode 100644 drivers/pinctrl/mediatek/pinctrl-mt6895.c
 create mode 100644 drivers/pinctrl/mediatek/pinctrl-mt8163.c
 create mode 100644 drivers/pinctrl/mediatek/pinctrl-mtk-mt6895.h
 create mode 100644 drivers/pinctrl/mediatek/pinctrl-mtk-mt8163.h
 create mode 100644 drivers/pinctrl/pinctrl-sf19a2890.c
 create mode 100644 drivers/pinctrl/pinctrl-zhihe-a210.c
 create mode 100644 drivers/pinctrl/qcom/pinctrl-halliday.c
 create mode 100644 drivers/pinctrl/qcom/pinctrl-molokai.c
 create mode 100644 drivers/pinctrl/qcom/pinctrl-seca.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-adc0.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-adc1.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-emmc.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-vga.c
 create mode 100644 drivers/pinctrl/sunxi/pinctrl-sun252i-v861-r.c
 create mode 100644 drivers/pinctrl/sunxi/pinctrl-sun252i-v861.c
 create mode 100644 drivers/pinctrl/tegra/pinctrl-tegra268.c
 create mode 100644 include/dt-bindings/pinctrl/mediatek,mt8163-pinfunc.h
