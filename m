Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144277;
	b=qJQ5uHi6vE80pf7KrhG5CA2EXG3zQuzBvfOTlIMDw6+Y2bTG0Io6OC3mjl8UY1Pvys7N
	 2SP7CQoyTbUfm+edydeOuZlIwOaOdrineAW15lM72embPuuo5gv4gPt+FeOqMv7Bqz05H
	 jnH86oM9kxv8FLZkLtuC35QKumltQ7J2OQjFrbZS8Enz60xM4q/RQWkzNUsYt4H8/bQTK
	 po/ne04nqBvjq7uRb4mQry3siYvxNFPUGKVxNoibPsOjagr0goP1b1QCJWdr7+/gOPAep
	 QIsyQZ6nX21jq/n6Elkkx0n0c3WeMQHbsDprM2gAJtB3xSbjZelCH9gc7Ejg+8jbOiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144277;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GusHcmQCM6PGmP8dxb+VusKI1CwgcUJdNRNR9BkKotA=;
	b=cGX3guXfnsS5pnH1BwJ154CjNlvk1zqP0dkDkkpmnPjFWsOdq5KVP+QxiP2wS7cuYbsm
	 ajtQU2b8ITHzj5FcoYb4RpsgQqvoOJgUeN2Q3Qp3xb0orra2y5VbJJXuACaAgBWNwnvhm
	 GZ0VVtimRWpWwpTT49tvMSF0+0gMc7PMxsDqZX5OHY9au0xWIrVQ1ZKnhjiSjFNYWkI1j
	 SMFMGSpnbmgBeE5AosA5u+3wTao7Es8c+f78KitKiT75uVFLpvlwlr04BLPQjP9Au3Cfu
	 e9Fvp4wrYwnjxV0HCcsF7fhvWzTPtphQiH6BXQQCvo4XrKR6wsTrhBW1e7vgYNe2Aog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lYQL+ovW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9821A606A31A
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 16:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lYQL+ovW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2770E1F000C1;
	Tue,  1 Dec 2026 16:57:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796144277;
	bh=GusHcmQCM6PGmP8dxb+VusKI1CwgcUJdNRNR9BkKotA=;
	h=From:To:Cc:Subject:Date;
	b=lYQL+ovWn1ok55qUxM3oK/lSqbJyZ2dlxeIKM5EmYDpFy5pTiOaBstTQ0JIECgJCj
	 D5sY8LnneysIe5fQ8+9TOElsJH7Lzy9SLB8f0jAHctvW2c9G0j0TkaqZadsZviRmjs
	 EyDM7bIdDCur1QAPXi7TaDnz4Lhq/xMENCBGYLhjzUojRwSLsWhPBbbYQRHADz7q7N
	 RDQoKK7T1UXepbokmhSRV2ygTO37gHl3SYCIzLLvjMtfCyeOkJGR3BJV56vh+II2v0
	 irp6CQOEru0jsYkCDR33sd8BDa0XT7TuActqpBVZgJMJak7z2QAoaMJmgmLyiCO+6p
	 LtTxQ7VCskxaw==
From: Sudeep Holla <sudeep.holla@kernel.org>
To: linux-gpio@vger.kernel.org,
	Linus Walleij <linusw@kernel.org>,
	ALKML <linux-arm-kernel@lists.infradead.org>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Arnd Bergmann <arnd@kernel.org>
Subject: [GIT PULL] Immutable branch between SCMI and pinctrl due for the v7.5 merge window
Date: Tue,  1 Dec 2026 16:57:50 +0000
Message-ID: <20261201165751.2692571-1-sudeep.holla@kernel.org>
X-Mailer: git-send-email 2.43.0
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

Hi Linus,

As discussed in [1], here is the requested branch.

Regards,
Sudeep

[1] https://lore.kernel.org/all/CAD++jLmprmY66-AcAXHEn5_6i4ah_LCqRQ16NiznE5pfFhrFng@mail.gmail.com

The following changes since commit 09fd63fe687ffa2d6594cd31d6fcf5fa7740a63c:

  Merge branches 'for-next/smccc/fixes', 'for-next/scmi/fixes', 'for-next/ffa/fixes' and 'for-next/juno/fixes' of git://git.kernel.org/pub/scm/linux/kernel/git/sudeep.holla/linux (2026-11-02 11:33:33 +0000)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/sudeep.holla/linux.git tags/scmi-pinmux-updates-7.5

for you to fetch changes up to 19d67bee3e111f8d19a71f41bca029334ac02aa1:

  firmware: arm: scmi: Add an operation to set the function of a single pin (2026-12-01 10:15:14 +0000)

----------------------------------------------------------------
Immutable branch between SCMI and pinctrl due for the v7.5 merge window

----------------------------------------------------------------
Clément Le Goffic (3):
      firmware: arm: scmi: Stop reading past PINCTRL_LIST_ASSOCIATIONS replies
      firmware: arm: scmi: Report the pin-only and GPIO flags of functions
      firmware: arm: scmi: Add an operation to set the function of a single pin

Sudeep Holla (1):
      firmware: arm: Group interface drivers under arm/

 Documentation/tee/ts-tee.rst                       |  2 +-
 MAINTAINERS                                        | 18 +++----
 drivers/firmware/Kconfig                           | 55 +--------------------
 drivers/firmware/Makefile                          |  9 +---
 drivers/firmware/arm/Kconfig                       | 56 ++++++++++++++++++++++
 drivers/firmware/arm/Makefile                      | 11 +++++
 drivers/firmware/{arm_ffa => arm/ffa}/Kconfig      |  0
 drivers/firmware/{arm_ffa => arm/ffa}/Makefile     |  0
 drivers/firmware/{arm_ffa => arm/ffa}/bus.c        |  0
 drivers/firmware/{arm_ffa => arm/ffa}/common.h     |  0
 drivers/firmware/{arm_ffa => arm/ffa}/driver.c     |  0
 drivers/firmware/{arm_ffa => arm/ffa}/smccc.c      |  0
 drivers/firmware/{ => arm}/psci/Kconfig            |  0
 drivers/firmware/{ => arm}/psci/Makefile           |  0
 drivers/firmware/{ => arm}/psci/psci.c             |  0
 drivers/firmware/{ => arm}/psci/psci_checker.c     |  0
 drivers/firmware/{arm_rmm => arm/rmm}/Kconfig      |  0
 drivers/firmware/{arm_rmm => arm/rmm}/Makefile     |  0
 drivers/firmware/{arm_rmm => arm/rmm}/rmi.c        |  0
 drivers/firmware/{arm_rmm => arm/rmm}/rsi.c        |  0
 drivers/firmware/{arm_scmi => arm/scmi}/Kconfig    |  4 +-
 drivers/firmware/{arm_scmi => arm/scmi}/Makefile   |  0
 drivers/firmware/{arm_scmi => arm/scmi}/base.c     |  0
 drivers/firmware/{arm_scmi => arm/scmi}/bus.c      |  0
 drivers/firmware/{arm_scmi => arm/scmi}/clock.c    |  0
 drivers/firmware/{arm_scmi => arm/scmi}/common.h   |  0
 drivers/firmware/{arm_scmi => arm/scmi}/driver.c   |  0
 drivers/firmware/{arm_scmi => arm/scmi}/msg.c      |  0
 drivers/firmware/{arm_scmi => arm/scmi}/notify.c   |  0
 drivers/firmware/{arm_scmi => arm/scmi}/notify.h   |  0
 drivers/firmware/{arm_scmi => arm/scmi}/perf.c     |  0
 drivers/firmware/{arm_scmi => arm/scmi}/pinctrl.c  | 51 ++++++++++++++++++--
 drivers/firmware/{arm_scmi => arm/scmi}/power.c    |  0
 drivers/firmware/{arm_scmi => arm/scmi}/powercap.c |  0
 .../firmware/{arm_scmi => arm/scmi}/protocols.h    |  0
 drivers/firmware/{arm_scmi => arm/scmi}/quirks.c   |  0
 drivers/firmware/{arm_scmi => arm/scmi}/quirks.h   |  0
 drivers/firmware/{arm_scmi => arm/scmi}/raw_mode.c |  0
 drivers/firmware/{arm_scmi => arm/scmi}/raw_mode.h |  0
 drivers/firmware/{arm_scmi => arm/scmi}/reset.c    |  0
 .../{arm_scmi => arm/scmi}/scmi_power_control.c    |  0
 drivers/firmware/{arm_scmi => arm/scmi}/sensors.c  |  0
 drivers/firmware/{arm_scmi => arm/scmi}/shmem.c    |  0
 drivers/firmware/{arm_scmi => arm/scmi}/system.c   |  0
 .../{arm_scmi => arm/scmi}/transports/Kconfig      |  0
 .../{arm_scmi => arm/scmi}/transports/Makefile     |  0
 .../{arm_scmi => arm/scmi}/transports/mailbox.c    |  0
 .../{arm_scmi => arm/scmi}/transports/optee.c      |  0
 .../{arm_scmi => arm/scmi}/transports/pcc.c        |  0
 .../{arm_scmi => arm/scmi}/transports/smc.c        |  0
 .../{arm_scmi => arm/scmi}/transports/virtio.c     |  0
 .../{arm_scmi => arm/scmi}/vendors/imx/Kconfig     |  0
 .../{arm_scmi => arm/scmi}/vendors/imx/Makefile    |  0
 .../scmi}/vendors/imx/imx-sm-bbm.c                 |  0
 .../scmi}/vendors/imx/imx-sm-cpu.c                 |  0
 .../scmi}/vendors/imx/imx-sm-lmm.c                 |  0
 .../scmi}/vendors/imx/imx-sm-misc.c                |  0
 .../{arm_scmi => arm/scmi}/vendors/imx/imx95.rst   |  0
 drivers/firmware/{arm_scmi => arm/scmi}/voltage.c  |  0
 drivers/firmware/{arm_scpi.c => arm/scpi.c}        |  0
 drivers/firmware/{arm_sdei.c => arm/sdei.c}        |  0
 .../firmware/{arm_sdei_nmi.c => arm/sdei_nmi.c}    |  0
 drivers/firmware/{ => arm}/smccc/Kconfig           |  0
 drivers/firmware/{ => arm}/smccc/Makefile          |  0
 drivers/firmware/{ => arm}/smccc/bus.c             |  0
 drivers/firmware/{ => arm}/smccc/kvm_guest.c       |  0
 drivers/firmware/{ => arm}/smccc/smccc.c           |  0
 drivers/firmware/{ => arm}/smccc/soc_id.c          |  0
 include/linux/scmi_protocol.h                      |  8 +++-
 69 files changed, 134 insertions(+), 80 deletions(-)
 create mode 100644 drivers/firmware/arm/Kconfig
 create mode 100644 drivers/firmware/arm/Makefile
 rename drivers/firmware/{arm_ffa => arm/ffa}/Kconfig (100%)
 rename drivers/firmware/{arm_ffa => arm/ffa}/Makefile (100%)
 rename drivers/firmware/{arm_ffa => arm/ffa}/bus.c (100%)
 rename drivers/firmware/{arm_ffa => arm/ffa}/common.h (100%)
 rename drivers/firmware/{arm_ffa => arm/ffa}/driver.c (100%)
 rename drivers/firmware/{arm_ffa => arm/ffa}/smccc.c (100%)
 rename drivers/firmware/{ => arm}/psci/Kconfig (100%)
 rename drivers/firmware/{ => arm}/psci/Makefile (100%)
 rename drivers/firmware/{ => arm}/psci/psci.c (100%)
 rename drivers/firmware/{ => arm}/psci/psci_checker.c (100%)
 rename drivers/firmware/{arm_rmm => arm/rmm}/Kconfig (100%)
 rename drivers/firmware/{arm_rmm => arm/rmm}/Makefile (100%)
 rename drivers/firmware/{arm_rmm => arm/rmm}/rmi.c (100%)
 rename drivers/firmware/{arm_rmm => arm/rmm}/rsi.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/Kconfig (97%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/Makefile (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/base.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/bus.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/clock.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/common.h (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/driver.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/msg.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/notify.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/notify.h (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/perf.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/pinctrl.c (94%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/power.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/powercap.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/protocols.h (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/quirks.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/quirks.h (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/raw_mode.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/raw_mode.h (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/reset.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/scmi_power_control.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/sensors.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/shmem.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/system.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/transports/Kconfig (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/transports/Makefile (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/transports/mailbox.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/transports/optee.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/transports/pcc.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/transports/smc.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/transports/virtio.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/vendors/imx/Kconfig (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/vendors/imx/Makefile (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/vendors/imx/imx-sm-bbm.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/vendors/imx/imx-sm-cpu.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/vendors/imx/imx-sm-lmm.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/vendors/imx/imx-sm-misc.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/vendors/imx/imx95.rst (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/voltage.c (100%)
 rename drivers/firmware/{arm_scpi.c => arm/scpi.c} (100%)
 rename drivers/firmware/{arm_sdei.c => arm/sdei.c} (100%)
 rename drivers/firmware/{arm_sdei_nmi.c => arm/sdei_nmi.c} (100%)
 rename drivers/firmware/{ => arm}/smccc/Kconfig (100%)
 rename drivers/firmware/{ => arm}/smccc/Makefile (100%)
 rename drivers/firmware/{ => arm}/smccc/bus.c (100%)
 rename drivers/firmware/{ => arm}/smccc/kvm_guest.c (100%)
 rename drivers/firmware/{ => arm}/smccc/smccc.c (100%)
 rename drivers/firmware/{ => arm}/smccc/soc_id.c (100%)
