Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593615;
	b=f+GKv+rcU5V0Nns5r0cRF2Oay3AipK7TYfctLN2ih2B/BP7MYbUyIDZVM/eHGZc8ld3z
	 ToJ0ge6p7+qYyOvEd8kQdwJKl9klHYFGKKiBRveOBWhP54hGKdac2HWuUkE6c2OU9t1aM
	 XGVflEm72GprMzDp+2N/gz9vxd098ELxOtAm+Eh6fLUoIpjzLaiem7doONdFWgjCzZGRi
	 RnZ6U4hweM2MHZBhC3O5tK4QfT4yR2fWhmJ3hh+TSp374nsbDZD1ayRP92uLd1A0chPk4
	 JIN4jx5G0DnAqVWjflDqtPnNMk1BkleO6yJmPZ+kyechTU2+23Gr9Gpzys0rKoxOOzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UXxN/HszkbFhotOftOmSacMmz+l8w2x8nWFN4tIRl9A=;
	b=cBQyuc3rFGIvRVzOX1jTrMgzRwfOEnzEIFvyNpaj/zRdzx+nuBnP3EOZEKtvtCjut+LB
	 n01evyceCw19JUGGvXL/HiSsz8ccMZSPYUYXwargJD0kT5aKtibDPeJXOsPOZGN2r+3zo
	 44L6U82arGd8fPAhtDNe6HmGhyMZdfhC0uJJG12Mo4R2oZV0efAKB0g86yMtYcALOqEIJ
	 jrH4nozlPduXIfAs488K5WUFSLxvd6pwtN9FVIcIucCEyZtJbc2KF0FGOsDgi/A77ADuJ
	 xTnTv6kWtmoN0lpmZXkg7n42fVNAuIb4l1izw+xUmzbHjzuF+PPFD8ubEztU3LPH8hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WpiqYEGS;
	arc=none smtp.remote-ip=74.125.229.4
Received: from mail-dy2-f4.google.com (mail-dy2-f4.google.com [74.125.229.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6E3606A31F
	for <linux-gpio@vger.kernel.org>; Sun,  6 Dec 2026 21:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B6E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WpiqYEGS
Received: by mail-dy2-f4.google.com with SMTP id 5a478bee46e88-387362aa672so1127726eec.0
        for <linux-gpio@vger.kernel.org>; Sun, 06 Dec 2026 13:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796593614; x=1797198414; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UXxN/HszkbFhotOftOmSacMmz+l8w2x8nWFN4tIRl9A=;
        b=WpiqYEGSKn0K8Oit9KF0AMvax6riW/lNGgQ9Fil4Gq+UcFXQxnfP8IUA+HTQZmxUHJ
         oX2vs5Vs2QOQjNK8Sp8MkzUeUJiXKe0LH4gLTfC5bOKnmpsy+LdLBuf94NeDLVcnD5uV
         j4hiDaxS8UcVRmgVMTpIUZCJ7XefUhj4ZXK8Jz+OMUEMaIZyodXsz2O8lo93VszJQFTM
         iNGYMz567IMo8pJE1xvJb6EZgI9FAKOICyomSccBjIxzT1mGRdLJG1oF3lxnovJzNfEd
         wTLcc+0duolK9eP1K0j//99iV34HhmWFKapGehIpDt+rw7IRTybcvJr4hivrBBPB2gbo
         c6oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796593614; x=1797198414;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UXxN/HszkbFhotOftOmSacMmz+l8w2x8nWFN4tIRl9A=;
        b=dp6cSQ0rbRG7OtsmuNY9YMMQ1jRxxeg1xK2FsBRXwIF/5KycinAgW4myCcSJ56KkeX
         wah9FmBQGg/q82Sq+9+AGh0Rn5bFf5mM801tf8xHwV3U1PUEGwpFYyBYpS1PYWFFuBVy
         OjVPYsSOxqGmkmWCqYHieQ9MgQPxVRZhtAYix/dXoYvZ8jNU3N0fzSFluPnQmMcphcJ0
         EiyuC4xMyTLxJJPuXK5Iw5mKvXkICCTAFNegsfoGx0F9QYM++8TnZtiYSXLzGap4+VCx
         UbD6d/E/gWLbR8iP61tnzN/UaDWKgoYIntvPBP3zoUtHsT5v8B0X/J2larbDUotP6kQP
         T3yA==
X-Forwarded-Encrypted: i=1; AL+hErEpOKw2oo0aqpKI2HU97NcegJZbG+bLHB4ZDn+gByqvDvd/HF1yDxipCX5/+eRk7grcq8E/vSTX2NlT@vger.kernel.org
X-Gm-Message-State: AB4q+uFzLUt6uMG7a+ZQsyP+uJnKDixpTACrsM+eY66MFf8M59lABq9L
	FNDggm1LcoS4PFiJSOxn2qbh8/fUqNNQKl+zk/iH0uXGELNmXzdriQ/s
X-Gm-Gg: AZFdTZdRoowm8Y8STHzfH/07/A3I9CK6/1xau1Wl4jwB1m66P7+9hu8Kawuc0ksA3Fm
	QmMW7AVaLlnbj+073eZwEiEalG6dMP8iDOLEgD57EfCtToMEAVpqpNcpcYpZbN/Jq5H+5DIaGRH
	n58BU8HsK9gaFAEzhJLNtXt7jGjQ40qJvDz5OpmKroWqujzXyb7wUcjCKOoWARY8Sg0mhXKxDpB
	AU09F03kl0GlcUPRD/yH+cBt/D5DeqYd06efxO9nlybhe2KcQZEEA600H1Zfj7Mm0rWKUDH8npd
	2LkVf1VZdygt3MZ4Pe+Jis3YGhziZNymMezvfvf5eDR3zh102oWs8nzFbzLYPl1ccxbhi+q/GJE
	Mwd8bycARKT2E+wJBJapx/j7hMHBKunFNeYSvYX2EQ2yhhOo+i2WT39zFW+n5MODT9H05Nzfrtr
	t2Prn/JgGldRNiYOOWUGj98KKy2UOHo1kLw+xm/pgxmou3AjhEBUAvy46YxSrRMbXeku9J7bqFl
	PtZp/c+EqAAyKAz9pHmalTyHLhrYui0GCtQrqR04+fK2pPOGvRu+yVC/6JkXjuJxIXCtruAUNex
	ha9yXva0Ubp1Rdn+D0tABoROqbgsJX7V80dPUpwchdqITcUo7rBorSgq5QXNAuJSsY8Os6hbgxD
	52OFebQKMBUybcB5LwNkGbo9KjQrkT55XTgpi0x4Vd1qBar5UmzYx/E3CZD/B7TgTYT0HGxWLGm
	g4ikjUIqPkGxUFekWdKs4CdPl9EyZHGi+N4XdEgbm/
X-Received: by 2002:a05:7300:104:b0:385:3595:5e87 with SMTP id 5a478bee46e88-38752154100mr8705940eec.16.1796593614160;
        Sun, 06 Dec 2026 13:46:54 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm35597431eec.8.2026.12.06.13.46.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:46:53 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	soc@lists.linux.dev,
	linux-gpio@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Viresh Kumar <vireshk@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Subject: [PATCH] pinctrl: spear: replace GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 13:46:46 -0800
Message-ID: <20261206214649.216303-1-enelsonmoore@gmail.com>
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

Many files in drivers/pinctrl/spear contain GPLv2 boilerplate text in
their header comments. Replace this text with SPDX-License-Identifier
comments.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 drivers/pinctrl/spear/pinctrl-plgpio.c    | 5 +----
 drivers/pinctrl/spear/pinctrl-spear.c     | 5 +----
 drivers/pinctrl/spear/pinctrl-spear.h     | 5 +----
 drivers/pinctrl/spear/pinctrl-spear1310.c | 5 +----
 drivers/pinctrl/spear/pinctrl-spear1340.c | 5 +----
 drivers/pinctrl/spear/pinctrl-spear300.c  | 5 +----
 drivers/pinctrl/spear/pinctrl-spear310.c  | 5 +----
 drivers/pinctrl/spear/pinctrl-spear320.c  | 5 +----
 drivers/pinctrl/spear/pinctrl-spear3xx.c  | 5 +----
 drivers/pinctrl/spear/pinctrl-spear3xx.h  | 5 +----
 10 files changed, 10 insertions(+), 40 deletions(-)

diff --git a/drivers/pinctrl/spear/pinctrl-plgpio.c b/drivers/pinctrl/spear/pinctrl-plgpio.c
index b5fc76e114be..a83e2afc5702 100644
--- a/drivers/pinctrl/spear/pinctrl-plgpio.c
+++ b/drivers/pinctrl/spear/pinctrl-plgpio.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * SPEAr platform PLGPIO driver
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <viresh.kumar@linaro.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/clk.h>
diff --git a/drivers/pinctrl/spear/pinctrl-spear.c b/drivers/pinctrl/spear/pinctrl-spear.c
index b1c3080de75f..6a7eed65c49e 100644
--- a/drivers/pinctrl/spear/pinctrl-spear.c
+++ b/drivers/pinctrl/spear/pinctrl-spear.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the ST Microelectronics SPEAr pinmux
  *
@@ -7,10 +8,6 @@
  * Inspired from:
  * - U300 Pinctl drivers
  * - Tegra Pinctl drivers
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/err.h>
diff --git a/drivers/pinctrl/spear/pinctrl-spear.h b/drivers/pinctrl/spear/pinctrl-spear.h
index 63a0b5ea56ef..51aa11965981 100644
--- a/drivers/pinctrl/spear/pinctrl-spear.h
+++ b/drivers/pinctrl/spear/pinctrl-spear.h
@@ -1,12 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * Driver header file for the ST Microelectronics SPEAr pinmux
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #ifndef __PINMUX_SPEAR_H__
diff --git a/drivers/pinctrl/spear/pinctrl-spear1310.c b/drivers/pinctrl/spear/pinctrl-spear1310.c
index 4885648050bf..161c12aecc95 100644
--- a/drivers/pinctrl/spear/pinctrl-spear1310.c
+++ b/drivers/pinctrl/spear/pinctrl-spear1310.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the ST Microelectronics SPEAr1310 pinmux
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/err.h>
diff --git a/drivers/pinctrl/spear/pinctrl-spear1340.c b/drivers/pinctrl/spear/pinctrl-spear1340.c
index f6b681cfe9e8..246a467696aa 100644
--- a/drivers/pinctrl/spear/pinctrl-spear1340.c
+++ b/drivers/pinctrl/spear/pinctrl-spear1340.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the ST Microelectronics SPEAr1340 pinmux
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/err.h>
diff --git a/drivers/pinctrl/spear/pinctrl-spear300.c b/drivers/pinctrl/spear/pinctrl-spear300.c
index 4391185d1e46..8288bad1f3dd 100644
--- a/drivers/pinctrl/spear/pinctrl-spear300.c
+++ b/drivers/pinctrl/spear/pinctrl-spear300.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the ST Microelectronics SPEAr300 pinmux
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/err.h>
diff --git a/drivers/pinctrl/spear/pinctrl-spear310.c b/drivers/pinctrl/spear/pinctrl-spear310.c
index 6418bb666bfb..8d119e9f4c78 100644
--- a/drivers/pinctrl/spear/pinctrl-spear310.c
+++ b/drivers/pinctrl/spear/pinctrl-spear310.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the ST Microelectronics SPEAr310 pinmux
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/err.h>
diff --git a/drivers/pinctrl/spear/pinctrl-spear320.c b/drivers/pinctrl/spear/pinctrl-spear320.c
index 73a208977600..f9f592fc4ab3 100644
--- a/drivers/pinctrl/spear/pinctrl-spear320.c
+++ b/drivers/pinctrl/spear/pinctrl-spear320.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the ST Microelectronics SPEAr320 pinmux
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/err.h>
diff --git a/drivers/pinctrl/spear/pinctrl-spear3xx.c b/drivers/pinctrl/spear/pinctrl-spear3xx.c
index d3119aafe709..29bdca528056 100644
--- a/drivers/pinctrl/spear/pinctrl-spear3xx.c
+++ b/drivers/pinctrl/spear/pinctrl-spear3xx.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the ST Microelectronics SPEAr3xx pinmux
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/pinctrl/pinctrl.h>
diff --git a/drivers/pinctrl/spear/pinctrl-spear3xx.h b/drivers/pinctrl/spear/pinctrl-spear3xx.h
index ce19dcf8f08b..c4437a7ed6a4 100644
--- a/drivers/pinctrl/spear/pinctrl-spear3xx.h
+++ b/drivers/pinctrl/spear/pinctrl-spear3xx.h
@@ -1,12 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * Header file for the ST Microelectronics SPEAr3xx pinmux
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #ifndef __PINMUX_SPEAR3XX_H__
-- 
2.43.0

