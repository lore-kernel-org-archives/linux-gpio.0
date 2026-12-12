Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072246;
	b=ISkOV1aELBe/qzQohwlG4LckxKx4VXiJP4LmG2H+VHp0CaW5w84uvS3Lpg7KpisnA99h
	 rlo71TO8B0pwEm6W4mjgZzgGXKhBhl/5r3zdi3CeDQHMxNG7H0aXiBx9rgCM+8cmF2qk6
	 /M2LwtSnzwI130grQ4MIjuggJMm7jr4d6XLDVODdyu/N+zyAsL0Pn+GZPAbi81B+eQXDn
	 DsiRhjBkWx5dXlgOcnrfuIjI1XDiCxEu+JMVKxLRtIL8QNYJ6UDNciOPcv7pQUWWh2g8N
	 c1rUFSzikOqvIihJI1pwgH+uXhe3Iw9S/qgaMGTj43yU+z72Ih3X1elAbmOLfUFQZfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hv9vA5noHrGABPdUPxv0eIYI95mctthMOdOe7uwN244=;
	b=XW6MMadLULPwrv1nLxHny8E2qJN5fO0ZPGVLEA7LvZupUJ6MzELn+W3jhqm3ZoIk9yKd
	 ybsYtSFkP73jLosdDfWco24z+pe+EaVyzlz0orCXewPkBCmotY04HLfFviuKukmHdNW6k
	 3HAiH14xwr9ONWCqNKHHoqlpo+oRriBibxS/l8nEUHNRgpZSUDUJ4Wt9fn5+X+Dzgfm3w
	 9P39vHAeYamppFSwA2BcrDiiiiXj2Jlzo58nGI7MS69xuSZWSiP5/LLmls2leAE6PnUZR
	 vxUZjbCTjYWe1cHSOh+rRYCO41BWDPCcs437wF8PyAzHBn6BUcjDM4u4MEVX+WBzejA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k+TZ0slu;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C06E606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 10:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C06E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k+TZ0slu
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso1287838e87.0
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 02:44:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797072244; x=1797677044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hv9vA5noHrGABPdUPxv0eIYI95mctthMOdOe7uwN244=;
        b=k+TZ0sluf/mgkvyrYJv3yiGEjtM3C5p9VJSpGR/A1eSIApycYbFjA/ihRwhC+y4bYb
         Bd/hz8QOpY43fB8LY0FC7t3ZqWrzA8VkGVAzj8fvqY9IIYN4GZLTNb5Z/grKvr9IOsIY
         rtAvj9ST382e25oTBW947A+n2SiTNxNttjvr59O52K8RmRFxf1SuCXQ8Qti4CEX++4ys
         +7n2EB7sCTzQaetwGBYFnNVmpUsbTHj99VxpogiqhIsIJGl/Cy7+Gz3vsijYYK4yD/tc
         u1eeFy2OFvqxUhuiVjxQsSpWBASV3SxCTcF5VSlcUtIGnyhum8DFJpsdWGwN30LW9PVg
         v1KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797072244; x=1797677044;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hv9vA5noHrGABPdUPxv0eIYI95mctthMOdOe7uwN244=;
        b=yZoLfCZpGTgzDDEWhqhOWk7i1O9ms5tzIYEpBydekEj/aWAfgxQg77fnZTkt/p23vI
         uo3zqeLbIUhw90TnQH1sfkMnCQNlUi2ER5tbm1MQMbMRqjf+H5Gy4i258dEr+7c1kAj8
         4ffJbgf7c2mKiuIJh7mdfODNaGSvfl2wmwFH5NKez851sV2u2dliuvJa8mdk+O4E4Uv1
         SBS+FEyBnFeGWMugNlBwqMilr2ITX/mT1H0nzBXIrfas4g3y53poiYFjmc3E3aFPx7hJ
         /n1CJl3IOwV2TAQRtoc4su+gE/zmuGxnDfoFnfr6vwz91LiOL8vUPtsQbZsIcoyJanPw
         FgMA==
X-Forwarded-Encrypted: i=1; AL+hErFG9xCQHXDBHID7/8HB0jXdtabDDDZSGwp/SW+Sxa7YJ3t4SB/tqfxyEB2nIZ8lD+luqC4/UksS4uys@vger.kernel.org
X-Gm-Message-State: AB4q+uE4yG1N5YWKcbb6juH3TIE6Tc+PBT642zaTBgAGxrTp3Du/9AsP
	PGbYnvAQhd+jvRN3MNMR1FathFKaxmD2s/M0yS3fHebw6gPtO5DzU5++
X-Gm-Gg: AZFdTZfqSO+WfmPoCKsWGrimg55DkHDce0G1vmrrpoabT/RetNI4q2MhVJrZUTIDp5V
	cxwjOx4O1ETlKYZ2+sgzJ7MBs58R6iiy12kP55pHmVRoTCNBNn2CTG4gbG8XTYCQaGw3a0EdShH
	B0+9yyox6IMmiA/iSxF4zCE7zcqGuehX55iuas0Rb3UbgfnEGhVSY3iGHSqI+TyNzjtGDjGpZLd
	6wf+RDVOL0kmPycicAHLW6tQQ/7kPcYt+qVOsi1IQV21TKdqJj+b+qsErTvFB3T0uLwl0AH/O1N
	Ifnu+wKvSMzZFEv5Ss3uMA42HalcZmNQyVxoAYcnc8Mdc63n8zLJYZwgaHDeqe4qvRmSEgEnxKf
	bkh7fVkxP+SYbPYliCjBKXJMSuM5KLKxW4YdoO4PJ6a/rJfhHcOcEz8z6Vy2NQ1JMliUy+rLKgr
	tT6yJJ5Tg88KD2Z4MIcOEzXzXKn6G+JXMbnKYigLI+7D+4AKxKyccgobXtTdIoDKKy3ptVPZXW1
	qkYS0NrVmTR0UFqPJuh1/6RvbgsRJccDpcbXjXAdBJ+ZgQB3L4APQKSnE2w0tAwmJt++ekoFsSe
	uE/CSQKq7byldEZoIUS8YPszT0WufWvGgGYTguvkdFPvdKSzP0cSlk0pwsHV5+rgWAOsnaIh6yl
	0Eg==
X-Received: by 2002:a05:6512:6d5:b0:5c3:a0de:5326 with SMTP id 2adb3069b0e04-5c515f63738mr245635e87.44.1797072243880;
        Sat, 12 Dec 2026 02:44:03 -0800 (PST)
Received: from Thor.lan (nb6bp2luucgh1ubvhqb-1.v6.elisa-laajakaista.fi. [2001:99a:a58:9b00:9119:221d:45f0:de83])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51ae13cbdsm30558e87.12.2026.12.12.02.44.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:44:02 -0800 (PST)
From: "Maxin B. John" <maxin.john@gmail.com>
To: Dvorkin Dmitry <dvorkin@tibbo.com>
Cc: Wells Lu <wellslutw@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH] pinctrl: sunplus: use for_each_hwgpio()
Date: Sat, 12 Dec 2026 12:44:01 +0200
Message-ID: <20261212104401.284051-1-maxin.john@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Replace the hand-rolled loop in sppctl_gpio_dbg_show() with
for_each_hwgpio(), which handles duplicating and freeing line labels
across iterations. Drop the now-unused <linux/cleanup.h> include.

This relies on commit 78fe71a32cce ("gpiolib: fix kfree() of an error
pointer in for_each_hwgpio_in_range()") to avoid freeing an error
pointer on error paths.

Signed-off-by: Maxin B. John <maxin.john@gmail.com>
---
 drivers/pinctrl/sunplus/sppctl.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/pinctrl/sunplus/sppctl.c b/drivers/pinctrl/sunplus/sppctl.c
index 68ff6d8451bb..ccd32865040e 100644
--- a/drivers/pinctrl/sunplus/sppctl.c
+++ b/drivers/pinctrl/sunplus/sppctl.c
@@ -4,7 +4,6 @@
  * Copyright (C) Sunplus Tech / Tibbo Tech.
  */
 
-#include <linux/cleanup.h>
 #include <linux/bitfield.h>
 #include <linux/device.h>
 #include <linux/err.h>
@@ -516,12 +515,9 @@ static int sppctl_gpio_set_config(struct gpio_chip *chip, unsigned int offset,
 static void sppctl_gpio_dbg_show(struct seq_file *s, struct gpio_chip *chip)
 {
 	int i;
+	const char *label;
 
-	for (i = 0; i < chip->ngpio; i++) {
-		char *label __free(kfree) = gpiochip_dup_line_label(chip, i);
-		if (IS_ERR(label))
-			continue;
-
+	for_each_hwgpio(chip, i, label) {
 		seq_printf(s, " gpio-%03d (%-16.16s | %-16.16s)", i + chip->base,
 			   chip->names[i], label ?: "");
 		seq_printf(s, " %c", sppctl_gpio_get_direction(chip, i) ? 'I' : 'O');
-- 
2.47.3

