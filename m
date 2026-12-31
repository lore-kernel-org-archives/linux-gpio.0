Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798706919;
	b=tsZQcr4HpTFa0a5E8VZM8VE0w2VPNJga/4fYk1zRZwl7CZ0YdAP6gH0XaNK6plUXvCb9
	 x61DoU98Zrlv34vNlVkYJBB5xepLEkrTSQ43uCm1KVNRVzFuXot/2QhbcjT/tw7dnEWRp
	 yF544IHsJOcv+hIwg8eyvaSPcYVKpKXcm6WOTSmROBTfyyFpQGRoYgV1O8IaxIkYoIe2y
	 EkCYn6fkMLsoKnxN8RNAEySkJaWxGFfr++5cGWPrB1vKceTq85LV+Cv+mRKbzgWi8AQjJ
	 BfyI0eeDAS+XXPN/r0lwvZXUt1YDpM+CZF0rNow0UQUXGn2TYqFpTUFx1EjRioQ32rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706919;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=CXMZlaEr95bam8ZqOIxKP6dyH/gKkCNxTZt8sb+cQY4=;
	b=mLMlHRzHUzY1WBIlFOc6D/nwE4+20SOfFNwnGdPDaqrKvWQqUT21cuziDJSg7bZyE1Ly
	 qkR0mm+1bVP8Jji3zCFovnKzj8iI5ELJ1apG+LCAYt5h8gWd26JabKDdArJdcfv8zcQ8T
	 IyklsADMXyJqQm/pf2BM572fKephX3E/CxqeNEhz+yhNvlxYI6tpixLGWZQ6t4tx+wtHZ
	 6YnHbdSFa1JZofzLTE0veuc4cFXU6ybiBNEFW1kX/KEeHyP3NHLuUUcwbLAuMgnMFKNvk
	 sXgisqvWRjbp4FsnLimtPsB5wDZuktFb66396eQxRZ2YfzvuuKZ2dg8sa1UwH89dEgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EWcyDBTv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57A7606A683;
	Thu, 31 Dec 2026 08:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EWcyDBTv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798706919;
	b=zsZweh4kr3EEyvNUFV05X7eBum56vhrDQKTj8X/1bXkPpcYaiczlASvEfyPADNcBE9yo
	 cXGtpk8qVQly15Aj2XYza+unK597vZRgMf4ZimEi7oXbhhkYY0EzLFRHjFRSU36an0h2D
	 Eo9qw5leKnJ9D9pN/iroaHCcetJNrI5hdcls9iVIg+Ui2pDlrMEY8MOwlT2+chD/hjTfl
	 UOGhMIOZfHVrB/lmA22RNLFKzaS6LtxQdZJlMbvHe9obz61PfZ4qgm6UxYisOnq43jpY4
	 Y6IwWwKRjrXugDFohogLmvhhOGVU8Bf6j1S+DZ17Po/fBNqrac9by+hSRtrgxvLmifQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798706919;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=CXMZlaEr95bam8ZqOIxKP6dyH/gKkCNxTZt8sb+cQY4=;
	b=P4qvzf8bMQDs6iC8YmHenT9had9uDFGU4lwsDdckseBXl6FQlqkmyk1B04zqZAAbISvy
	 mcZ97kWHVp2ike6spm0VWGYpWZeYuYm/5lowCaOrKNEPLt62YCTwblcKOlnl2HiPqymj0
	 V1LrrJjvy0WvrD2Jtj48XAKJUF4K9IXghh9fEyo32y31n/NjQQCOsjLisWY+G56yfmSlI
	 xMueR++PCzWwnefxLmNn4lDyV17JnbskjIJcuYWKmeR9C3mezZdla8xzzGA+oyuCwcMmS
	 Q8lueT8HojPFCLMcRz0sfIdOmf89tNYPcoxDKqN6pwIAovorAEVC7z6YXV69t0SCopQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BF0541F000DA;
	Thu, 31 Dec 2026 08:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798706919;
	bh=CXMZlaEr95bam8ZqOIxKP6dyH/gKkCNxTZt8sb+cQY4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=EWcyDBTvkfeActuUTP4GIHMI489oorSbG8t7lnd/9QCgz2GtciqNWoOhfjrauLNjE
	 C6BUUCr2hCusfbvCA+/FnifWRtktcTeSUwwq36cmje4/jSjEoH/00yGdQiEBcfx6nU
	 idsT3wO45EPYSAdQHTbnGfZZZZN9t1qZgVKd+HeHg0Tp9z/Zf/K1ncaZzg8wi77H1Z
	 tjx/l26XynoqeF55LgrN1XaWmAFzW7b58j1vcibicNykS61iu47lyENBrg1fjbochR
	 0dcAPFLhcjPeD/v7WyzGA8CJUGNFNa/YyBOgNFdDU/HAIANmnr9QkJsTgW+mtJ1SvO
	 Diq5mc9O8hS/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1A82E58DF4;
	Thu, 31 Dec 2026 08:48:38 +0000 (UTC)
From: Long Zhao via B4 Relay <devnull+longzhao.ambarella.com@kernel.org>
Subject: [PATCH 0/3] pinctrl: ambarella: CV75 SDIO IOMUX support
Date: Thu, 31 Dec 2026 16:48:27 +0800
Message-Id: <20261231-b4-cv75-mmc-pinctrl-v1-0-0584847679f4@ambarella.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANwWNmsC/yXMQQqDMBBA0avIrDtgok1Jr1JcxHHUKZpKoiKId
 zfa5Vv8v0PkIBzhne0QeJUoP5+gHhlQ73zHKE0y6FwbpQuFdYm0vp44joSTeJrDgM6SNcZY2zq
 GVE6BW9nu66f6Oy71l2m+VnAcJ7HCfhF3AAAA
X-Change-ID: 20261231-b4-cv75-mmc-pinctrl-a9c966699fae
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev, 
 Long Zhao <longzhao@ambarella.com>, Long Zhao <zl020895@163.com>, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798706916; l=1548;
 i=longzhao@ambarella.com; s=20260730; h=from:subject:message-id;
 bh=s/Eoc4rJ9cFtLoJdaiZKmf0LpUy++3McYIe+Jco22Cw=;
 b=VIywYA2P7UuZULWMeeAhnZaD5M+yqdx/u9HK6W1gm+wz/fuQKhiB+XYrVf3QkwKYw0/9ceM5W
 wP5rZqy/yIIB0Av2J+Pbc94+Mf/7RXH6+seXi67krxeUh5brrzpwS1X
X-Developer-Key: i=longzhao@ambarella.com; a=ed25519;
 pk=/xGhPTOX0/eYsyTWzyjjgAIW1Z/YD+IlnOnvcdRozow=
X-Endpoint-Received: by B4 Relay for longzhao@ambarella.com/20260730 with
 auth_id=903
X-Original-From: Long Zhao <longzhao@ambarella.com>
Reply-To: longzhao@ambarella.com

The CV75 pin controller has a second IOMUX block at 0xe4011000 for the
SD/MMC pins. The block is write-only and only the SD pins are behind
it, so it is a second register window of the same pin controller
rather than a separate device.

Patch 1 extends the binding with the optional second window and names
both windows. Patch 2 teaches the driver to keep a shadow of the
write-only block and to route the SD pins there. Patch 3 describes the
window in cv75.dtsi.

The main IOMUX window stays the first entry, so a controller without
an SDIO IOMUX block keeps validating and working with a single
"iomux" window.

Verified with checkpatch, dt_binding_check, and a COMPILE_TEST arm64
build of drivers/pinctrl/.

Signed-off-by: Long Zhao <longzhao@ambarella.com>
---
Long Zhao (3):
      dt-bindings: pinctrl: ambarella: add CV75 SDIO IOMUX registers
      pinctrl: ambarella: add SDIO IOMUX support for CV75
      arm64: dts: ambarella: cv75: add the SDIO IOMUX window

 .../bindings/pinctrl/ambarella,cv75-pinctrl.yaml   | 17 ++++-
 arch/arm64/boot/dts/ambarella/cv75.dtsi            |  3 +-
 drivers/pinctrl/pinctrl-ambarella-cv75.c           |  6 ++
 drivers/pinctrl/pinctrl-ambarella.c                | 88 ++++++++++++++++++----
 drivers/pinctrl/pinctrl-ambarella.h                |  7 ++
 5 files changed, 103 insertions(+), 18 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261231-b4-cv75-mmc-pinctrl-a9c966699fae

Best regards,
--  
Long Zhao <longzhao@ambarella.com>


