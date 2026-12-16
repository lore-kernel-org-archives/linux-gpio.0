Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451835;
	b=opuMNo4Xy4cWZ4pduSRV/yMVA9QvikHziTqIxIAPHDcBOSvDYwVFth9dTU5IL2tJfkvG
	 XexqA4F8998RdrrJ2n9GsYBQ7B1oEZP0LNoVV6mHIpnm7hyT4mQUdDj1vJ6+ktVFpmMwH
	 VoMsXsVfxe4t3JagrL0b/ISmU5UrJoH24xI8dbFZc5qTSTPYpVSTezqgOdpLKDkky1DBc
	 rTyXjbIhLRDbru4/dC5o9TKcUd6b2hrOFeokcw79GuQvurc2iISEWXL4D5YaWhfzXHuJB
	 zrWlAh8ptjSl9MtTfPjCGUU56MnKVeYL4e/bP/tygGqE/CsvMsBIo+6FZSmzETpi9Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451835;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bq5bGs7XkAFA1uITLM44PbQ58U+Figj0mGNfB6Xgq/0=;
	b=gPcEVX+AfaBBkESaM7hoRGfQ/cktjaFx9y30M0PPU5yDr1S4ftyqj9QLBT0FqM32G6ox
	 bP5hl5DSqe+jfXQOUU2idVnfvUCbDBMCy73ZRoBe8RsLTv0QKeGxAZi1UgdbN5DU7sZCh
	 1srQib2Ryn/ARASMpqsa1haNZgIHgKSHP8EzMwxd0AW5zp+ry53F4uzIkkVBJfu68P9Nc
	 W28PQMrkN54NvzgtQgDfnek143exsoNG4ZfR+HJp7mr6GekiKu9p3qtOy6vTyPMrSgYp/
	 jzSFf5LezlIZrKwdVinAm1U9vFIgYYmboSzFwfi4WSfacZ7bYTwA/yPWnd/h3l3Gcvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d/rPwsCj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962A0606A68D;
	Wed, 16 Dec 2026 20:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/rPwsCj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6210A1F0156A;
	Wed, 16 Dec 2026 20:10:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451835;
	bh=bq5bGs7XkAFA1uITLM44PbQ58U+Figj0mGNfB6Xgq/0=;
	h=From:To:Cc:Subject:Date;
	b=d/rPwsCjDbOxpLF+GMmUZvKUvYWD5iGpyxP0kDPv+HbMF2CnQtacPTK5btHhdiel6
	 zLpeGUXJhHwWH46GAz/pq0P3rhXFFQUdxAh9IQyafRuVzcjTNpYDzbqoER+RF1MP3P
	 MDRJt8cr9YhyCoA6x6kKEaNdYLgzvlvwnH5dmQ0JW0LiUN7op5jjKlB0kMU6ST4DjH
	 zbk16Ks4Su73GcTRG1R5QAgYTqu+np2SN5G6fC/OM3g+NfvcnGLJrZ98aiiWSWXtaS
	 zoCUU9QHmh16T78Nnfcga1jhjPf6TSQyUlW9V8tO4YHb+2ZIL/Yp3MOLsHoDSAfsGD
	 JGD0fScHSUasg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	Alex Marginean <alexandru.marginean@nxp.com>,
	Asmaa Mnebhi <asmaa@nvidia.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Laurentiu Tudor <Laurentiu.Tudor@nxp.com>,
	Linus Walleij <linusw@kernel.org>,
	linux-gpio@vger.kernel.org,
	Peter Korsgaard <jacmet@sunsite.dk>,
	Song Hui <hui.song_1@nxp.com>
Subject: [PATCH v4 0/2] gpio: Fix remaining mlxbf2 and mpc8xxx bugs
Date: Wed, 16 Dec 2026 20:10:18 +0000
Message-ID: <20261216201030.3124056-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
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

These issues were reported by Sashiko.

This two-patch v4 follow-up covers the remaining two patches from the
earlier nine-patch GPIO series (v3 patches 6 and 7) after six were
queued by Bartosz Golaszewski.  The mvebu patch (v3 patch 3) has been
dropped because neither driver-local chained-IRQ detachment (genirq
chained_irq_exit() race) nor suppress_bind_attrs (bypassed when a
fw_devlink supplier such as mvebu-icu-subset is unbound) can fix it
cleanly inside gpio-mvebu alone.

v3 => v4:
 - Rebase onto latest linux-next, drop the six already-queued patches,
   and drop mvebu (v3 patch 3)
 - mlxbf2 (patch 1): unchanged; fold Asmaa Mnebhi's Reviewed-by
   alongside Linus Walleij's (Sashiko's YU_ARM_GPIO_LOCK note is a
   pre-existing issue from bc0ae0e737f5 outside this NULL-deref fix)
 - mpc8xxx (patch 2): add a GPIO_IER readback before unlocking in
   mpc8xxx_irq_mask_all() to flush posted MMIO writes

v2 => v3:
 - Rebase onto latest linux-next
 - Fold Reviewed-by tags from Linus Walleij on rockchip, mlxbf2, and mpsse
 - gpiolib: extract the five fastpath checks into a shared
   gpio_array_fastpath_valid() helper per Bartosz Golaszewski

v1 => v2:
 - Rebase onto next-20261207
 - Drop gpio-regmap patch (duplicate of Michael Walle's earlier submission)
 - Rework gpiolib-acpi, mvebu, and mpc8xxx (add devm teardown action to
   set irq_teardown, mask GPIO_IMR, and guard mpc8xxx_irq_unmask()
   before free_irq())
 - Collect Acked-by tag from William Breathitt Gray

Cc: Alex Marginean <alexandru.marginean@nxp.com>
Cc: Asmaa Mnebhi <asmaa@nvidia.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>
Cc: Laurentiu Tudor <Laurentiu.Tudor@nxp.com>
Cc: Linus Walleij <linusw@kernel.org>
Cc: linux-gpio@vger.kernel.org
Cc: Peter Korsgaard <jacmet@sunsite.dk>
Cc: Song Hui <hui.song_1@nxp.com>

Lee Jones (2):
  gpio: mlxbf2: Embed context save registers to prevent suspend NULL
    dereference
  gpio: mpc8xxx: Drop stale remove callback and mask IRQs before
    free_irq()

 drivers/gpio/gpio-mlxbf2.c  | 14 ++++------
 drivers/gpio/gpio-mpc8xxx.c | 56 ++++++++++++++++++++++++-------------
 2 files changed, 41 insertions(+), 29 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

