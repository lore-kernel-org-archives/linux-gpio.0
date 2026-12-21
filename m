Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895064;
	b=IRD/Tn/We3wgQv7XvmqyOzcV7uVIH5Nkv+mZ06XS+TDXjX38oikEh9ye68rkLzUhrtie
	 oc7G3zG5LwDO8Y01/4oyjObtO0BuJcTnnYWTIs+9XutuT+SOM8pGRdZ9JxuGTi3QrzE3z
	 gvhR1ucJhRg08pl6wQzLoSUAsbHX/AKJUnTNLJgg61YgeVuiLRQNLZnOJUiSRsH8nUTZV
	 DsLIVvhlA4thTdBQAdnjIxcLHeCljE9buoS6ySpk7nxfiYUuIIk15d0d8Av1vxX4SnmVF
	 h+Nzibeo9wMeEJwCn3K+Dvr9FPdwrAhf/l3tjXZNnldxu/UzjDAqkI45ZUYIFIbH+gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=q5WGeIaA9lRm09+1DQ6njIBzgXG+GVaH+EkKDYDqkj0=;
	b=z11kN8MhkJ16R/uLbTEqX+bwnTnLJsKYe4owpSB+UckW9vbw6IyzvX/XxRyNPKSqJfCD
	 GA2o0sUvE0abGHcCNQ7FXgpxMjVtl0J/yQ3JHEEIqANE2EeOX061zfCRfETHWlSinrJGo
	 Z7UsqHBS44LOd0q07kNDLHQu8T6KYy/OyhWNA9qOn/+/IYsgsgTSArfDyI0nH7GpuFb+W
	 SVPFR2WnoM+Yz75Z28vz+csNdPBt6jctE8ZJ/jExPo7lAUzrkOxWIupNhQ9GZgpn5kSlI
	 PMvgNkAkvLIrqGSSsg5OXARZnhap6UxmTA+FIhy3m+3UtNONgn6WadAbewYgM1oVgtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z40WZLP4;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D8A0F606A31A
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 23:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8A0F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z40WZLP4
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so71557a91.0
        for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 15:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895063; x=1798499863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q5WGeIaA9lRm09+1DQ6njIBzgXG+GVaH+EkKDYDqkj0=;
        b=Z40WZLP4KZqf3/i8V1K0dvJZSfjWM0PF/HFZM3K7Q/NUgToEdY1+l+qAgPKyhp5XBc
         eJuDgi6OzUMhC5vreH7h63AQS8du8fJl482+Nnr3BypBp9hxasxeiydhqI+eQdX/wC4S
         F9s03Lz5Uga+5sOd57EkBCru0P/EGnfRYZ7wr4cviT5fY0ibwQWybg5ccBHzRCLw+7u1
         m80lXzpBxmr1di2DXwquev3oxaV+oIcf2zT42+imoCZpsNnZuDG6ttFnUzoMsLc/avSn
         xkYcNmg3rBsS6WV0DzD/jCeFS25qhwgC/06F2xLAXEAkKnaiPiHDDLNKLatoxsiaJ/7c
         k/0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895063; x=1798499863;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q5WGeIaA9lRm09+1DQ6njIBzgXG+GVaH+EkKDYDqkj0=;
        b=qUvvdizdChaOtMQ6lxxR1jQjiwcdZqjc5jwH9QV+Mk2o0t028M2J4v91lJl7JCkrQN
         7y6XK19z308Z8rWwFnM7nlowRgVbf8AgpNxgBH0ECkyf9GEBVKB/rEuKBRVeWkmXIvjc
         g/WO+iWHF7WeFLEnPww6RigTRGIfv7ZBT/dzUxHEihL4Zp97FkHsr641fpNKU0OlT40H
         Wza3L+EaF+Q8Ph+R0VJbi7n+Y2FAWXMLtQKIP4RV7HmPpubQLu9fGMHuD/HfcpTYAu75
         ZirDh8N1gRGfYU7pSatQN5ED2cTVHVmZumvL8HWGSoFYjBPztP5cRI0zrYAjrR2ClF7P
         fiqQ==
X-Gm-Message-State: AB4q+uHMBOZLSnyQea1jMLd3ove+TkUzznSQEpjY/YjSe5mqQNrAky+W
	076elFt85COZmxlJXMu0yMeHc1xOobFpKUVDkyfFCsbx+tRkvPKzh9Wv
X-Gm-Gg: AZFdTZduFbrYsK5bzNYI+OFGz1n9Dmj2I99sQxr/Vimx+JCltlY/HYNOO/xnZZzOaOM
	FnGK+5GRpsI3XevS0fkXGuKMY81BePGeqdaHsiZvJlFjekYfWmH0PXXgLR5iv5DkMdz9uy9Qlx5
	EUeXX6QOGaqPyiNyMB9Bq67ZfUjBEkVwUjdwkJmXP0R+p2GconZf2munIXqFZUNZxKEc3+1+2/M
	/IHX7V2dhKR7x0n1RlBouSsd7a5xyFdfd87OzYgUWxzK1IkBFCO2USW6RYR6LYf7GqJpVN+/7u6
	DK6g9mQiAVcUBtR21fHXCbHEWQiAROVpbtl96PbGDiRdV3XqofYUUGvZxhe39HlMJFmmdoCfmNs
	MLfrwHhXCljD/qR06CWXK3wF3shX5phx9O2yjksA6g1hBaN9ygowV68OCjGeSHUODo9RyKpVw8V
	3jQa9ED8milYRauP/151igJgcUQCPSzxHQZhjb4SxqkbwC3QIpu0mrA0/GlmU+X1TBwmy0QDDNI
	BiWkColD5cDAoa3yDEfKg5gtNFoUHDvt8q/mi8NaihY0XANG1/BcHdv0w69qts/Nttqu+in7mtO
	0H77JT4qKZJ7VL5l3rKGahEc6TN7hiM7IFFC2hsswN5IVoFOQY2WIqlrPtdAHVZGGtX9hghW4Uc
	togVCWO8omM43MdM0xH64Kgew/PlfvDxPMK/wWJ9UeewCsTKMaVAkVPiUzcGImUCLElDfF9pqjc
	kRhq/Vxe+stTCb99J2jL9I1QntlHLpSPHB6eppcAdYzCrEDbcp+uWu1Qr80qM=
X-Received: by 2002:a17:90a:ec8f:b0:3b9:b6cc:7f88 with SMTP id 98e67ed59e1d1-3bbbb6b7824mr272589a91.53.1797895063094;
        Mon, 21 Dec 2026 15:17:43 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm14406997a91.16.2026.12.21.15.17.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:17:41 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Uwe Kleine-König <u.kleine-koenig@pengutronix.de>
Cc: linux-gpio@vger.kernel.org
Subject: [PATCH v2 0/3] gpio: mvebu: fix IRQ teardown on unbind
Date: Mon, 21 Dec 2026 15:17:31 -0800
Message-ID: <20261221231734.26516-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The mvebu driver can be unbound through sysfs, but its interrupt
teardown only removes the generic chips and the IRQ domain. This
series fixes three problems with it.

Patch 1 removes the chained handlers of the bank interrupts. They were
never removed, so a bank interrupt after unbind ran the handler on the
freed mvebu_gpio_chip. It masks the GPIO interrupts first and waits
for handlers still running on other CPUs before anything is freed.

Patch 2 sets up the IRQ domain before the gpiochip is registered. That
closes the window at probe where ->to_irq() runs with no domain, and
makes unbind remove the gpiochip before the domain. Most of the diff
moves the IRQ setup into a helper.

Patch 3 disposes of the interrupt mappings before the domain is removed.
Otherwise their descriptors leak and keep pointing to the freed domain.

A follow-up for gpio/for-next converts the driver to the gpiolib
irqchip, which then handles this teardown itself.

Changes in v2 (from review of v1):
- Patch 1: mask the GPIO interrupts and remove the chained handlers
  before clearing their data, then wait for an RCU grace period, so a
  handler still running on another CPU neither sees NULL data and skips
  its EOI nor uses the freed mvebu_gpio_chip. The mask-and-clear
  sequence from probe moves into mvebu_gpio_mask_irqs() for this.
- Swap patches 2 and 3, so the mappings are only disposed of once the
  gpiochip is removed first, and bisection never frees descriptors
  under an active line interrupt.
- Patch 2: return the clock's -EPROBE_DEFER from probe before the IRQ
  domain is set up, rather than from mvebu_pwm_probe() after it. A
  deferral from the pinctrl gpio-ranges in gpiochip registration can
  still come after the domain is visible; the gpiolib irqchip
  conversion closes that, as gpiolib adds the irqchip after the pin
  ranges.
- Patch 1: keep a local domain variable in the devm action, and make
  the loop counter unsigned.
- Patch 2: in the new helper, use a local struct device pointer, a
  loop-local unsigned counter, the assignment next to its check, and
  fix the indentation and a missing period in the moved code.
- Say IRQ instead of irq in the commit messages.
- Link to v1: https://lore.kernel.org/linux-gpio/20261220223921.262587-1-rosenp@gmail.com

Tested on a Linksys WRT3200ACM (Armada 385) with the driver built as a
module against an OpenWrt 6.18 kernel, unbinding and rebinding the first
GPIO bank with gpio-keys rebound in between. Before the series, each
cycle leaked the two gpio-keys interrupt descriptors, and raising a bank
interrupt after unbind crashed the board, which then rebooted on panic.
With v2 the descriptor count stays flat over 10 cycles, the interrupt
raised after unbind is ignored, and interrupt delivery tests (all
trigger types, plus about 490k edges with disable/enable churn) pass
without loss. The race with a handler running on another CPU was not
reproduced; that part is from review.

Unbinding the bank while gpio-keys still holds its interrupts warns
from remove_proc_entry(), because patch 3 frees descriptors that still
have an action. gpiolib's own irqchip teardown does the same.

An AI coding assistant (Claude Code, Claude Opus 5.5) was used to
review the teardown path, write the patches and the test modules, run
the tests on the WRT3200ACM, and draft the commit messages and this
cover letter.

Rosen Penev (3):
  gpio: mvebu: remove the chained bank handlers on unbind
  gpio: mvebu: set up the IRQ domain before registering the gpiochip
  gpio: mvebu: dispose of the IRQ mappings before removing the domain

 drivers/gpio/gpio-mvebu.c | 265 +++++++++++++++++++++++---------------
 1 file changed, 161 insertions(+), 104 deletions(-)


base-commit: 27791b886049fc664dc2cb1cd517807f0895450b
-- 
2.56.1

