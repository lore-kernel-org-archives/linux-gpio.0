Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.0
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593515;
	b=QNPjJRzqXbBFMGe20MK44erOQqKZXBnRZHfiZwnfkhhZlmCXPdve1Rp+skRLKeMxVsmv
	 IDawGkFls32XjeAh0M8rJgXdpQRdUYRoNbe1fdJ3OudB19A18E13pzMZYAeI3/eZnf76u
	 gI3omVZ8YOunz6BzCbv5PpLkm+cDUUpHZFCaEyimy5eLiyJLPC79utWElDWWKkIt6i1Qt
	 jLwAyv+nGor3twWYWqJwUw5aJjolpp8n/mHTKsW3I7AzPHB8Qq0qjOMPK9JH+ARgB98RM
	 +v3K+euT72yGPe/c9h9cqUBgdrznHLaT8sQsC4cD4upYYoQ9wnexZwduPP2d0lRL0VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IhoIkqZT76vDpGg0nGCus6SNLfkwxeoAWqShK0q9Bu0=;
	b=W9MMld8NH3WVGTOFlS3mTsygvE9WvXjv/aNP+pRyj56tb9wrr4p2TRvx9hSryFuWmjNK
	 pOtZTSsptiKVYT+JuC6AZgwRtbaBseP8h6pg+4TI1ENo5DYtTPGCdgFbxHm1JGO4kTn7Z
	 CawXyOUk1KnHqngx82cz4lbrKz2bh/NieNN5OhusG6YALkfkf+6WtA7b2opvFOr5r9AAu
	 iTCnouxGJCS5D+NW3b8XMwkOOjq8eUljyW0tszwEU+0NJEYz2QLj5ydNNCw67T+E4OK53
	 4ye8AvBDNkWNcQe5CGBIsB60KDnhlKk180oAXvhxbP0KLZwO/p/1MPHUyjlG1nwUKCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=grLKJYNb;
	arc=none smtp.remote-ip=74.125.229.0
Received: from mail-dy2-f0.google.com (mail-dy2-f0.google.com [74.125.229.0])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB296606A333
	for <linux-gpio@vger.kernel.org>; Sun,  6 Dec 2026 21:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB296606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=grLKJYNb
Received: by mail-dy2-f0.google.com with SMTP id 5a478bee46e88-3117f9b9e64so319583eec.0
        for <linux-gpio@vger.kernel.org>; Sun, 06 Dec 2026 13:45:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796593514; x=1797198314; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IhoIkqZT76vDpGg0nGCus6SNLfkwxeoAWqShK0q9Bu0=;
        b=grLKJYNbB7ZAyusIa1YeXGus7CuWxNVVgOCGpKOgQV6DuPUGLgXFsPm2xpZwTQw/uR
         C/rvbPBzTmVtRCE4ZeD9r3l8Y6hBr7WQaKLQNe2HgPqgO7Ih3SNj640+ch4GklfHU+Q3
         M/Skyvr6YvWLWz845vGCfcAgSpF6u/UlzDb7tM/LnzsmJ9lr8sm3cikHegBYTYmnLi4U
         deD5CA2ve5V4MAiE441RmOpVgnrjwQYtVGshM0T/ue7gFhfWjOQg365YjA5h7EmEbytF
         wCaHHvIkv7gaVFEwWHLkOmdW9lmbtGJs/nLU+cj8LqBhL9cOTLJGFlPR+RqCcDxbyHkR
         nBow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796593514; x=1797198314;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhoIkqZT76vDpGg0nGCus6SNLfkwxeoAWqShK0q9Bu0=;
        b=OLh5aEpUBjx+T+fRjza78WEznzy+OsLoNe469gnRXER+OypSvKnLOwA/Ewqsx5c+qa
         8PlJdCIlQuPOAWiEajjYtiJ8+I9JKIPP4afhXApVCxOQKzrWHqscx7js9thOW9WhdbLd
         ntXyY32SkRnSb10xTQkwXwiaewCYNX2nklYDf7luurswtLVcXfSnFzGrdScG5PddbG9i
         3QEPnPrdyW47H3S0ECMeh4skGj0NnciRIdeyIQYyL5o+7S9+bkybbkvJ3SBI5MhKzG3R
         sqF7/juXn3dctLlL9c3QKr1Vqgldn7LEt9fPoMDTDWwQIWRYRtcPgHVlK25nHIHqE8Os
         0Ovw==
X-Gm-Message-State: APuU4Z/UQz5ZvPMxoO0lsJLbQAdHAiQGmlRNUpqCk4MnNm1IyfvHsFcX
	9KTW6V2H66wSfuUp00QauKnfUg1RA8CXfgmk/N3kLtguu0J/uA/XeX2QCSfNdR5+
X-Gm-Gg: AZFdTZfuvwWZQfklVJ2YyytzM48kcPlmkePCBpqxBKwHiSHdu8ziErw3XYwfI5HYJTy
	zLyZqkLQmLmsGFrD4/P1yXWYKlCfhyI3dOZqZIaShK09OoVIZQVwM3AW1uUWkDZ4PyXCtkwSnjP
	LaPH3Y5RZT0qiUzL9+pLD8uQcutPS92A0wI5Zo3AwTueZYSKo7GrKaNjJgALCmxaT8L1T1ZhFYR
	EHHh9p79mgrLPXpFOcusEOK+pBpb9gZFh0X0C9iLrT5sQMm26CmUm/JV/RSkfLCiaIMaGymam9I
	CsPfJUsMM6p8+949V7KY2QUUeJyjOyYK85Je+888cIuY6ix6NA8KxHRbWacEKly6ewMidQv/z/z
	NkQdQAbMBXPem3+9tOOx4FUOqtsrr03DX6Hjqmc7zqt6LRkmUQas8E1bUD+dAoeiNWMMZkmtZ6t
	LFBERAQx9lKMdsoy/+lr0bdQ2h2RcJGVuQ4cxkEaJRXAwZSrrp7C3yV16VW9zdvu5pCcmOg69VN
	77xsQ7SRGJe0TBjxzkClBjifQDEvL0ffLBf5bZ+ywD0EKTsc3kYihbG26jTOiUeFA23t6UoquAn
	dbi5gvOAYNBHkTgcPIU1SpVGCpBSxzRbTQOqFizsOYJ2ryx6OapLchChWRVHN1iI5O6MxBoPiJB
	ffxQCXg2XyT/Hrr0ZSE3A+S1qQqJsHSxhsYhMSU0MjSdc5l6+DoId2qdA82S4oX+TLyWiY9bfp6
	jB6sx22jjanK6kOaSSt+U=
X-Received: by 2002:a05:7301:9c90:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-387520914dfmr12409336eec.4.1796593513481;
        Sun, 06 Dec 2026 13:45:13 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm33048672eec.9.2026.12.06.13.45.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:45:13 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Subject: [PATCH] pinctrl: sunxi: replace GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 13:45:04 -0800
Message-ID: <20261206214510.210859-1-enelsonmoore@gmail.com>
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

Many files in drivers/pinctrl/sunxi contain GPLv2 boilerplate text in
their header comments. Replace this text with SPDX-License-Identifier
comments.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 drivers/pinctrl/sunxi/pinctrl-sun4i-a10.c     | 5 +----
 drivers/pinctrl/sunxi/pinctrl-sun50i-a64-r.c  | 5 +----
 drivers/pinctrl/sunxi/pinctrl-sun50i-a64.c    | 5 +----
 drivers/pinctrl/sunxi/pinctrl-sun50i-h5.c     | 5 +----
 drivers/pinctrl/sunxi/pinctrl-sun5i.c         | 5 +----
 drivers/pinctrl/sunxi/pinctrl-sun6i-a31-r.c   | 5 +----
 drivers/pinctrl/sunxi/pinctrl-sun6i-a31.c     | 5 +----
 drivers/pinctrl/sunxi/pinctrl-sun8i-a23-r.c   | 5 +----
 drivers/pinctrl/sunxi/pinctrl-sun8i-a23.c     | 5 +----
 drivers/pinctrl/sunxi/pinctrl-sun8i-a33.c     | 5 +----
 drivers/pinctrl/sunxi/pinctrl-sun8i-a83t-r.c  | 5 +----
 drivers/pinctrl/sunxi/pinctrl-sun8i-a83t.c    | 5 +----
 drivers/pinctrl/sunxi/pinctrl-sun8i-h3-r.c    | 5 +----
 drivers/pinctrl/sunxi/pinctrl-sun8i-h3.c      | 5 +----
 drivers/pinctrl/sunxi/pinctrl-sun8i-v3s.c     | 5 +----
 drivers/pinctrl/sunxi/pinctrl-sun9i-a80-r.c   | 5 +----
 drivers/pinctrl/sunxi/pinctrl-sun9i-a80.c     | 5 +----
 drivers/pinctrl/sunxi/pinctrl-suniv-f1c100s.c | 5 +----
 drivers/pinctrl/sunxi/pinctrl-sunxi.c         | 5 +----
 drivers/pinctrl/sunxi/pinctrl-sunxi.h         | 5 +----
 20 files changed, 20 insertions(+), 80 deletions(-)

diff --git a/drivers/pinctrl/sunxi/pinctrl-sun4i-a10.c b/drivers/pinctrl/sunxi/pinctrl-sun4i-a10.c
index b2e82bf927b3..8114f44bb3e3 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun4i-a10.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun4i-a10.c
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Allwinner A10 SoCs pinctrl driver.
  *
  * Copyright (C) 2014 Maxime Ripard
  *
  * Maxime Ripard <maxime.ripard@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/init.h>
diff --git a/drivers/pinctrl/sunxi/pinctrl-sun50i-a64-r.c b/drivers/pinctrl/sunxi/pinctrl-sun50i-a64-r.c
index 8693cd4877e1..32848e533447 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun50i-a64-r.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun50i-a64-r.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Allwinner A64 SoCs special pins pinctrl driver.
  *
@@ -14,10 +15,6 @@
  *
  * Copyright (C) 2014 Maxime Ripard
  * Maxime Ripard <maxime.ripard@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/of.h>
diff --git a/drivers/pinctrl/sunxi/pinctrl-sun50i-a64.c b/drivers/pinctrl/sunxi/pinctrl-sun50i-a64.c
index 1c23ce9df52f..052f7036f9d2 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun50i-a64.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun50i-a64.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Allwinner A64 SoCs pinctrl driver.
  *
@@ -6,10 +7,6 @@
  *
  * Based on pinctrl-sun7i-a20.c, which is:
  * Copyright (C) 2014 Maxime Ripard <maxime.ripard@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/module.h>
diff --git a/drivers/pinctrl/sunxi/pinctrl-sun50i-h5.c b/drivers/pinctrl/sunxi/pinctrl-sun50i-h5.c
index 669793c6578e..fbf108657331 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun50i-h5.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun50i-h5.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Allwinner H5 SoC pinctrl driver.
  *
@@ -9,10 +10,6 @@
  * Based on pinctrl-sun8i-a23.c, which is:
  * Copyright (C) 2014 Chen-Yu Tsai <wens@csie.org>
  * Copyright (C) 2014 Maxime Ripard <maxime.ripard@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/module.h>
diff --git a/drivers/pinctrl/sunxi/pinctrl-sun5i.c b/drivers/pinctrl/sunxi/pinctrl-sun5i.c
index 6eef314c9377..beba9d589d3e 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun5i.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun5i.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Allwinner sun5i SoCs pinctrl driver.
  *
  * Copyright (C) 2014-2016 Maxime Ripard <maxime.ripard@free-electrons.com>
  * Copyright (C) 2016 Mylene Josserand <mylene.josserand@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/init.h>
diff --git a/drivers/pinctrl/sunxi/pinctrl-sun6i-a31-r.c b/drivers/pinctrl/sunxi/pinctrl-sun6i-a31-r.c
index c983243cd6fb..992c9139dbe5 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun6i-a31-r.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun6i-a31-r.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Allwinner A31 SoCs special pins pinctrl driver.
  *
@@ -6,10 +7,6 @@
  *
  * Copyright (C) 2014 Maxime Ripard
  * Maxime Ripard <maxime.ripard@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/init.h>
diff --git a/drivers/pinctrl/sunxi/pinctrl-sun6i-a31.c b/drivers/pinctrl/sunxi/pinctrl-sun6i-a31.c
index 8d8c92ce41cf..cf97ba8f054d 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun6i-a31.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun6i-a31.c
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Allwinner A31 SoCs pinctrl driver.
  *
  * Copyright (C) 2014 Maxime Ripard
  *
  * Maxime Ripard <maxime.ripard@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/init.h>
diff --git a/drivers/pinctrl/sunxi/pinctrl-sun8i-a23-r.c b/drivers/pinctrl/sunxi/pinctrl-sun8i-a23-r.c
index de00d3ef5e82..5c5a863c6a6f 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun8i-a23-r.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun8i-a23-r.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Allwinner A23 SoCs special pins pinctrl driver.
  *
@@ -9,10 +10,6 @@
  *
  * Copyright (C) 2014 Maxime Ripard
  * Maxime Ripard <maxime.ripard@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/init.h>
diff --git a/drivers/pinctrl/sunxi/pinctrl-sun8i-a23.c b/drivers/pinctrl/sunxi/pinctrl-sun8i-a23.c
index f6b01a8a8977..a40f1dc3fefa 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun8i-a23.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun8i-a23.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Allwinner A23 SoCs pinctrl driver.
  *
@@ -8,10 +9,6 @@
  * Copyright (C) 2014 Maxime Ripard
  *
  * Maxime Ripard <maxime.ripard@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/init.h>
diff --git a/drivers/pinctrl/sunxi/pinctrl-sun8i-a33.c b/drivers/pinctrl/sunxi/pinctrl-sun8i-a33.c
index f48f3e8cbe87..3f1abbb3b440 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun8i-a33.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun8i-a33.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Allwinner a33 SoCs pinctrl driver.
  *
@@ -6,10 +7,6 @@
  * Based on pinctrl-sun8i-a23.c, which is:
  * Copyright (C) 2014 Chen-Yu Tsai <wens@csie.org>
  * Copyright (C) 2014 Maxime Ripard <maxime.ripard@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/init.h>
diff --git a/drivers/pinctrl/sunxi/pinctrl-sun8i-a83t-r.c b/drivers/pinctrl/sunxi/pinctrl-sun8i-a83t-r.c
index c6a3ab3461ac..042dfc88b3a5 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun8i-a83t-r.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun8i-a83t-r.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Allwinner A83T SoCs special pins pinctrl driver.
  *
@@ -17,10 +18,6 @@
  *
  * Copyright (C) 2014 Maxime Ripard
  * Maxime Ripard <maxime.ripard@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/of.h>
diff --git a/drivers/pinctrl/sunxi/pinctrl-sun8i-a83t.c b/drivers/pinctrl/sunxi/pinctrl-sun8i-a83t.c
index fd1c65c0180c..c847683fd4a6 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun8i-a83t.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun8i-a83t.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Allwinner a83t SoCs pinctrl driver.
  *
@@ -6,10 +7,6 @@
  * Based on pinctrl-sun8i-a23.c, which is:
  * Copyright (C) 2014 Chen-Yu Tsai <wens@csie.org>
  * Copyright (C) 2014 Maxime Ripard <maxime.ripard@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/init.h>
diff --git a/drivers/pinctrl/sunxi/pinctrl-sun8i-h3-r.c b/drivers/pinctrl/sunxi/pinctrl-sun8i-h3-r.c
index 45e1531697fb..59a5c2828972 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun8i-h3-r.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun8i-h3-r.c
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Allwinner H3 SoCs pinctrl driver.
  *
  * Copyright (C) 2016 Krzysztof Adamski <k@japko.eu>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/module.h>
diff --git a/drivers/pinctrl/sunxi/pinctrl-sun8i-h3.c b/drivers/pinctrl/sunxi/pinctrl-sun8i-h3.c
index 1c0823d50250..491ad81af787 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun8i-h3.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun8i-h3.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Allwinner H3 SoCs pinctrl driver.
  *
@@ -6,10 +7,6 @@
  * Based on pinctrl-sun8i-a23.c, which is:
  * Copyright (C) 2014 Chen-Yu Tsai <wens@csie.org>
  * Copyright (C) 2014 Maxime Ripard <maxime.ripard@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/module.h>
diff --git a/drivers/pinctrl/sunxi/pinctrl-sun8i-v3s.c b/drivers/pinctrl/sunxi/pinctrl-sun8i-v3s.c
index 2e3bd36a4410..f7fd9ad08590 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun8i-v3s.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun8i-v3s.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Allwinner V3/V3s SoCs pinctrl driver.
  *
@@ -9,10 +10,6 @@
  * Based on pinctrl-sun8i-a23.c, which is:
  * Copyright (C) 2014 Chen-Yu Tsai <wens@csie.org>
  * Copyright (C) 2014 Maxime Ripard <maxime.ripard@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/module.h>
diff --git a/drivers/pinctrl/sunxi/pinctrl-sun9i-a80-r.c b/drivers/pinctrl/sunxi/pinctrl-sun9i-a80-r.c
index 5b4822f77d2a..b071e88d6f89 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun9i-a80-r.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun9i-a80-r.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Allwinner A80 SoCs special pins pinctrl driver.
  *
  * Copyright (C) 2014 Maxime Ripard
  * Maxime Ripard <maxime.ripard@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/init.h>
diff --git a/drivers/pinctrl/sunxi/pinctrl-sun9i-a80.c b/drivers/pinctrl/sunxi/pinctrl-sun9i-a80.c
index 61137c7f09b6..9a18556ef268 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun9i-a80.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun9i-a80.c
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Allwinner A80 SoCs pinctrl driver.
  *
  * Copyright (C) 2014 Maxime Ripard
  *
  * Maxime Ripard <maxime.ripard@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/init.h>
diff --git a/drivers/pinctrl/sunxi/pinctrl-suniv-f1c100s.c b/drivers/pinctrl/sunxi/pinctrl-suniv-f1c100s.c
index bfc39cc3b3e3..16b6d8a107c9 100644
--- a/drivers/pinctrl/sunxi/pinctrl-suniv-f1c100s.c
+++ b/drivers/pinctrl/sunxi/pinctrl-suniv-f1c100s.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Allwinner new F-series F1C100s SoC (suniv) pinctrl driver.
  *
@@ -16,10 +17,6 @@
  * Copyright (C) 2014 Maxime Ripard
  *
  * Maxime Ripard <maxime.ripard@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/module.h>
diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.c b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
index bf4ec4665e2b..e88ef1a18ba0 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sunxi.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Allwinner A1X SoCs pinctrl driver.
  *
  * Copyright (C) 2012 Maxime Ripard
  *
  * Maxime Ripard <maxime.ripard@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/clk.h>
diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.h b/drivers/pinctrl/sunxi/pinctrl-sunxi.h
index 7c2f29e75519..1bacad8e7d98 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sunxi.h
+++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.h
@@ -1,13 +1,10 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * Allwinner A1X SoCs pinctrl driver.
  *
  * Copyright (C) 2012 Maxime Ripard
  *
  * Maxime Ripard <maxime.ripard@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #ifndef __PINCTRL_SUNXI_H
-- 
2.43.0

