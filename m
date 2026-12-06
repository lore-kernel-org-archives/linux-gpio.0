Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593792;
	b=sdqkcH98VLe44tlLt8hUGnSDuJL86ObSIACI/tzpFcpVkEaaWFgkBZ00hVLyoAU3dfLE
	 OmvCdPZArcD+J3bRT5s/Mg6MhrNtiPQx7AUZY+aR4ptZ/Ukvo3nx+5jS+HuZM80YtPS3+
	 /dJGKEGhl0WLp2tijVfn+YynVNoSTnmgfLBAfnnLBxVfBaRVl+4rywTuTpXfaDpSaGDR5
	 BSyGVSfeK2e5XH+u4zGe0iNPj5xZUsz6k1f6+wrdQS0T/UDbEQgcsdQo4aY+rf0QSIsOS
	 rR5P/kDE4rzZOSG+zTV740TXnEkK1aEQUDfOEnqED34/1YF4iv6aAgrb2TF9oRn6TAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pFioeMri1pSYlSWVif7xRE4StKFkhWhj9VfiQ0+s3Bc=;
	b=Q/IuuQq5agxUY4uJydsSis4frJqPv9ZUlC3IsSNNpEWN+FksOIdG1UtROnxVhN9ghZpt
	 xqsv/JSSEwhgo6EoPyCWfZcL94ZWeR5WCjV+BmsVs3gerMzcqz2p/jQTS5vmYtlIHuaMv
	 I8/1jrb2ObspyyUXn77fpb5FkCC0Ayf7WACPersddqXLm0zZSsKvx0uOH16OhJsvpzzTZ
	 24vC7FgZ3Hde9ABzPKyon+VkZEPG2+jdmzfSxuyWIF9KDIHBtQ1U/fZeFwe08zleKn/Tk
	 RaOAZsMvrmLJ9OSuXrqaxNIU0rktKoqbQe+gv8OkDRp2lD9/Hv77pV1a5O2cMtExIQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KyHfK+26;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A5C4606A321
	for <linux-gpio@vger.kernel.org>; Sun,  6 Dec 2026 21:49:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A5C4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KyHfK+26
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-386e226acaaso1229084eec.0
        for <linux-gpio@vger.kernel.org>; Sun, 06 Dec 2026 13:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796593791; x=1797198591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pFioeMri1pSYlSWVif7xRE4StKFkhWhj9VfiQ0+s3Bc=;
        b=KyHfK+26UnGNNh9iNYw6AqosjONTn+nxKsGuUpQEQsV+Fd8AZB9yLpYlWkDWunZ//M
         IRCyl9feoznFbXvG0oHnKoS/hkw1E7mWW9IYG8d3a4ahTkt/jD0SFke8fMTetXDUbqaB
         DkIWdzezbm2OUHLiVDCQalcNQ7mwHzXwy977EavgkryMx3LdZmex++ZYXiwIDMFKgFYm
         KG44xPU7J+Qb9/YmYLx3LHlQ18v6+N8Ds43hjjn2nte81g4pefadm6MLeUpT4bSDyY9b
         42IJeMn46eyuB2K3FtX8DoQXNS/7s+damYvuFUmcnxCEk8O4bq5kwOo8XNp2heOMpMv2
         JodQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796593791; x=1797198591;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pFioeMri1pSYlSWVif7xRE4StKFkhWhj9VfiQ0+s3Bc=;
        b=JejA3f5cDZW+uCaM++HnvvONWEo1tH4qPO4svYXqM057zUqBAMUXLAxXawPWv65jqW
         QfDlRSV/fOKSuet+4YnGoxGrN2ivVLTeh0L+wg88PKX+EJoh8UD/dSl/G6AVEewd44pF
         6Txi1c8/sIxZnGG3dH7fDwkOxQeEUdvs/s33t0H7lxl0STlKMuNHxD5m/kxzeJJsJYiO
         XdP0EuEk++tU4JgATGrFd/2D9lR/2Z3MUUyRG6fPqMRjWcJq6GBvKjNHne6MD17YI8b1
         ZRtXDJC9by0lpLOZD6ygJnU1/ScuL6ZBbPvt/syxKkadsHAH2xK+z6q2p0P9EAK5oZsx
         S7ZQ==
X-Forwarded-Encrypted: i=1; AL+hErEh5zRGP0tT8Kp4sPjtXgr5iR7DDQIlWABvgzGPc+eNwen3oeqe/OS2a7rR3k95WKsfCgXULHCAZZEz@vger.kernel.org
X-Gm-Message-State: APuU4Z/G6yL2a6LrYVxLgmDqIM+JDOPWNl076/ih29O1ZqbsQPnYv7Ad
	wQh2Cce5Nm3vw1R/Der69cc2pluJFaPxIZzy9unXf3sLIEwWWDDJZFXD
X-Gm-Gg: AZFdTZf+zbsEseC1jcHvqsjh+FohNwvsgIfFg/YLp5y/uRr1M7N4O72kPcafc50EKcZ
	kjWUY7HarfxJSnVCS2+Pr88jWpUXrJ+N/ob1uO9KS0dWjinzCVsavLFIThb9hZPY91g4fk0DmYF
	5wQvj/UMzab2wXp95jYQR+CMwEYVDLStAUxE822ldWw/VFOh4BlJ5LiUa9RkDWf07wq9qI+xTPL
	IJWmbbt0Bm6ipA+dac2MAk6OMH5KjeDRpuV/kFP5rEeSy1/PROAZjvRpusVtxCzzyrRASTnSitw
	BdznUJwsSVZMuCso3ocPBdKT/ox520TThcxOA9lj1Y65vIDNAVdsQjLQLLcC50SdlPjsowqjGc6
	axa4ETpHrS5oZc5jSsNjoDt0FUh2rNdgT26Ik7pUtGj3LV5xpVdbhBGk4F7tMchHLg5LnT0aB/q
	kGBZY/LrE4348uCPar4h3gVSfSuqxBuFLjFpNCtUIBVCEm4kCqYW9EiTnBhcKsFC2l7Puyg1jSU
	arLz4P2JUjX4Cx8DB9uY9u0iKsu04W7TEvmg0qanmM90kwnLs/qLEi6IplZHYyUxq/QmV3rGo4V
	cIMhsoYg9E3Iget1nijsFZVilAGkgYuA3ZLlGVwkeTdAdL9iFEL4Xd6yY1sD4wza0PDAk8RaGVF
	lKWheT4tAiHeScbzMVn8hrzkWwSFdWOhz41nkVgG7Dd245vLn/pLkkBLF7Y+hIlU+JdMIyqnQyV
	NVwbM+9xJRiFAn62RpaKs=
X-Received: by 2002:a05:7022:5f14:b0:1b5:a243:198a with SMTP id a92af1059eb24-1b5e0bb9fd6mr5088341c88.18.1796593790928;
        Sun, 06 Dec 2026 13:49:50 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm32287642c88.0.2026.12.06.13.49.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:49:50 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Kees Cook <kees+treewide@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@axis.com,
	linux-omap@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Jesper Nilsson <jesper.nilsson@axis.com>,
	Lars Persson <lars.persson@axis.com>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Tony Lindgren <tony@atomide.com>,
	Haojian Zhuang <haojian.zhuang@linaro.org>
Subject: [PATCH] pinctrl: replace remaining GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 13:49:39 -0800
Message-ID: <20261206214944.225180-1-enelsonmoore@gmail.com>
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
Content-Transfer-Encoding: 8bit

A few remaining pinctrl drivers contain GPLv2 boilerplate text in
their header comments. Replace this text with SPDX-License-Identifier
comments.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 drivers/pinctrl/mvebu/pinctrl-armada-37xx.c | 5 +----
 drivers/pinctrl/pinctrl-artpec6.c           | 5 +----
 drivers/pinctrl/pinctrl-lpc18xx.c           | 5 +----
 drivers/pinctrl/pinctrl-single.c            | 5 +----
 drivers/pinctrl/ti/pinctrl-ti-iodelay.c     | 5 +----
 5 files changed, 5 insertions(+), 20 deletions(-)

diff --git a/drivers/pinctrl/mvebu/pinctrl-armada-37xx.c b/drivers/pinctrl/mvebu/pinctrl-armada-37xx.c
index 074b2c626f6f..95550361cfe8 100644
--- a/drivers/pinctrl/mvebu/pinctrl-armada-37xx.c
+++ b/drivers/pinctrl/mvebu/pinctrl-armada-37xx.c
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0+
 /*
  * Marvell 37xx SoC pinctrl driver
  *
  * Copyright (C) 2017 Marvell
  *
  * Gregory CLEMENT <gregory.clement@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2 or later. This program is licensed "as is"
- * without any warranty of any kind, whether express or implied.
  */
 
 #include <linux/gpio/driver.h>
diff --git a/drivers/pinctrl/pinctrl-artpec6.c b/drivers/pinctrl/pinctrl-artpec6.c
index 8c06dc73bd4f..10533340f136 100644
--- a/drivers/pinctrl/pinctrl-artpec6.c
+++ b/drivers/pinctrl/pinctrl-artpec6.c
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the Axis ARTPEC-6 pin controller
  *
  * Author: Chris Paterson <chris.paterson@linux.pieboy.co.uk>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/device.h>
diff --git a/drivers/pinctrl/pinctrl-lpc18xx.c b/drivers/pinctrl/pinctrl-lpc18xx.c
index b154cd22aaef..cc5a031eeaac 100644
--- a/drivers/pinctrl/pinctrl-lpc18xx.c
+++ b/drivers/pinctrl/pinctrl-lpc18xx.c
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Pinctrl driver for NXP LPC18xx/LPC43xx System Control Unit (SCU)
  *
  * Copyright (C) 2015 Joachim Eastwood <manabian@gmail.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/bitops.h>
diff --git a/drivers/pinctrl/pinctrl-single.c b/drivers/pinctrl/pinctrl-single.c
index 10f52a7a52c1..338e33da88ce 100644
--- a/drivers/pinctrl/pinctrl-single.c
+++ b/drivers/pinctrl/pinctrl-single.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Generic device tree based pinctrl driver for one register per pin
  * type pinmux controllers
  *
  * Copyright (C) 2012 Texas Instruments, Inc.
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/init.h>
diff --git a/drivers/pinctrl/ti/pinctrl-ti-iodelay.c b/drivers/pinctrl/ti/pinctrl-ti-iodelay.c
index 28c893bcad2b..40991a946be6 100644
--- a/drivers/pinctrl/ti/pinctrl-ti-iodelay.c
+++ b/drivers/pinctrl/ti/pinctrl-ti-iodelay.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Support for configuration of IO Delay module found on Texas Instruments SoCs
  * such as DRA7
  *
  * Copyright (C) 2015-2017 Texas Instruments Incorporated - https://www.ti.com/
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/err.h>
-- 
2.43.0

