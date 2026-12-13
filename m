Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145175;
	b=nRP2guYRcTUTdx16VHVTM+MWQ7HA98a483RHuwUY7w/od6Th7ziw8UPYvlQk0gGbQAmP
	 NZGL8GTSaXsbH+8JpZAsfg1Q0eThrnNnf8b2ykkKLdRF+pQI1gyRtCjnmWiClpZhXeXOa
	 C/P6s7SeZkNW4y208tbz8Pmxbm/JO234T7XylJGcb1SFDWM7Qg45XRIDHZyu0g8va0VrG
	 KwCHMdD1SB6xDaVuvVvJ3OCiM29fI9NNztHiDe1MfUI75nytK39L5nPkT0GBbIW91zBkN
	 8fWPlimXTniW8n8d/ZELvDJCkFpVBMbHflo5Kqnh9Z00l0rTsWIZqEy6j1CM/KUSAYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=glbTc7M0g5yvPOuMuHhTy2BoItGhxdlAF3p7EvJZmgs=;
	b=bl0KNTNWxgBtubWHYhjJEjy5xOI53buR4mufqIP/gYNFFEUFZw4hmcQsh2e7fauT0FCA
	 7903S8h6I7Jloy2jKdVtrNu5rq0z7B9ZqH3VzxxTOn67crHF15At9Cx9Q0OjTvxnTlhcA
	 E36XReFZFWKZRht0w/w0/5B2+PfxRxtbiOPUHJ1UfeGrgqMQ9QLPbn/rexKsUKLiJHYwA
	 IYKZwzfsIKP+b+cFSbJztSmTKeqkjn+BD68Hj59G1lb7/ljtp3usQrINaXhg8EbSMgGKI
	 gZpdtXHQCuxrmDkX04oCW4kgo3HKXrkpQFM26zHfeynpRKqexRNy88VsLtWFwu4534g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dPeP58ss;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA546606A6B5
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 06:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA546606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dPeP58ss
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38692f62b22so3642256eec.0
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 22:59:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145174; x=1797749974; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=glbTc7M0g5yvPOuMuHhTy2BoItGhxdlAF3p7EvJZmgs=;
        b=dPeP58ss7Tzjs5DMiEX6JhqPlKF9sCwuLEwk969c7dvVseqF8iG+CBXAbacNw4Kig8
         Cj7SeW8LKkWqO/Q8ddUahb0q4Yqp7Orxjxw1U9HQU39x4IluiYrvKEHtWhML+A2uxFr5
         QetF7Dm5B5HtyIp+FlDcEPXCFAYBBU3c2xofKzYG+ZPDNz/HpgaKwsuFWTi8Ho/9G9Tx
         ZBfHI9ipfgNxUXfEWDB7/sXjG9o051ltOX54YSBVERTOIfZ7XWq9kESOtP+fKIMpO3vy
         Rdq/vEaTybmwU2l7duQ3WOchWrkMuu/TxMTikxUjGuVfkiwygv/bTiHn1p4fuafFLRU8
         851w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145174; x=1797749974;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=glbTc7M0g5yvPOuMuHhTy2BoItGhxdlAF3p7EvJZmgs=;
        b=xfvaAhXkeRxq3dWXjTEPYm93C8Ytli0ZDtHwyHuKm/cyBIGNHSocMu+Oyv2gn25P17
         VUatl8Oxwq6NSXRewF99Mnrv1biSFzD3vKnLnF+b8KJYExbycd1hq3iziW3RAgzN2exw
         KZ5vLsfOW3ZDuBqoS6uKiPsG6rtVggkHp7v93rRCNPCgURoVVoqOCQ5VE4yJuK1D04c1
         NAWIJkKWqeBuaaPPNDrb+kercBafBurpyXtJY/c203zyFdJHUsbBrRmRjtJ5dw24q9PK
         mGHT8xhT2eMmHl/Rx68U0MPpAJU6GEfd4jOVNmA6NQz35wqQIl1WP7OQY0M4riDXS5UG
         FkoA==
X-Forwarded-Encrypted: i=1; AL+hErFRMv8IUsI+dwAkgayN/sxp2SHfmdXhvIHdiQyehkGuUWw1MYFeIOgSu+e1YIdp1EyZuTUIMqvkyws2@vger.kernel.org
X-Gm-Message-State: AB4q+uFSLX0Vyz5jCri2V/460RIZMsIhDtJtBKnlXB+FepV+oRca9V0X
	D+2TuIchoJpKifnXe9xNqArq4xEUSdKy6PMfvSpElzg+koTJhWpLBOoi
X-Gm-Gg: AZFdTZfGc/PJaWZk0EccHK4U+JlLzrTSvmniYxrLTF9Bh7QZIBYPe58C2zk16+e3+Gm
	F65jEwqtDe532W22iA4AeCvgKPK1HIhLQDpp2+MJZ9478YHu6Krr7OgwBTaIH0YDM4Sc/DuOwtI
	OTSHGm09SrfZEE6FbR0OkMI6NzzPVozSHPhQXcLdCj+uAGa0wTPcL97nENbxeIHbAsZNQ/JyVp6
	DxrYPoG1dAi1lkJagww15e+zGgkXhk2GrTcwl7weSxOL54Ss4kONpZQGvaIye7AdAngf4ERqnO+
	b5VezUyaYRN3PdJXXnusbdsgAhgWviIn7b++m4iJXOaCxsKgBCvXMbz8TtcrQf56A1/kC8cfGYL
	zNK4IjLyIhKfoEE87AUd+ME8dTXkNdKVQyE+XGwfxFoAZezUod1TNVmK8V04VbiaBw7Cej5cWIs
	7RHl8Qw29YGYvDNUxYHblsAIjvLUN0brAa67y4RVAxGbpXykT67I42FK6It0OOpwVnwsA4iwhyE
	bJaJddFukOl41Frrap6P6a+LyEQ8RZvUROdUO173ObIPCDarT55BsuR84QvkAdM3vRyrY4vBrWz
	eU+pMWprnjKu8HMfaq7FJ4ygCtLO9wVQ8SibrzzqTQgZQyTBUJiEI9ia3XnrQf+djXWFaswC+IO
	caDxKJdw9aDtOYS6oGQ==
X-Received: by 2002:a05:7301:5f09:b0:386:c850:1f25 with SMTP id 5a478bee46e88-389f638465fmr4933941eec.21.1797145173766;
        Sat, 12 Dec 2026 22:59:33 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm16782333eec.26.2026.12.12.22.59.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:59:33 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:59:14 -0800
Subject: [PATCH v3 8/9] pinctrl: max7360: Pass parent fwnode via
 pinctrl_desc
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
Message-Id: <20261212-pinctrl-fwnode-fix-v3-8-17b2f02d030a@gmail.com>
References: <20261212-pinctrl-fwnode-fix-v3-0-17b2f02d030a@gmail.com>
In-Reply-To: <20261212-pinctrl-fwnode-fix-v3-0-17b2f02d030a@gmail.com>
To: Support Opensource <support.opensource@diasemi.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Laxman Dewangan <ldewangan@nvidia.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>, 
 Joseph Chen <chenjh@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Christophe Leroy <chleroy@kernel.org>, 
 David Rhodes <david.rhodes@cirrus.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>
Cc: Bartosz Golaszewski <brgl@kernel.org>, 
 Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org, 
 linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

max7360_pinctrl_probe() calls device_set_of_node_from_dev() to copy the
parent MFD device's OF node onto the child platform device. That
mutates a live registered platform device during probe and leaves
dev->of_node and dev->fwnode out of sync, which leaked the OF node
reference on kernels between commit 7b5b51b2b05c ("driver core:
platform: count references to all kinds of firmware nodes") and
commit ff4e64e69415 ("software node: ignore primary nodes in
device_remove_software_node()"), and underflows any secondary software
node attached to the parent OF node during platform_device_release().

Drop device_set_of_node_from_dev() and pass the parent device's firmware
node directly via pinctrl_desc.fwnode.

Fixes: b4b993c0e394 ("pinctrl: Add MAX7360 pinctrl driver")
Reviewed-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-max7360.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-max7360.c b/drivers/pinctrl/pinctrl-max7360.c
index abfaff468bad..9532d4612cdf 100644
--- a/drivers/pinctrl/pinctrl-max7360.c
+++ b/drivers/pinctrl/pinctrl-max7360.c
@@ -14,6 +14,7 @@
 #include <linux/mfd/max7360.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/stddef.h>
 
@@ -190,10 +191,10 @@ static int max7360_pinctrl_probe(struct platform_device *pdev)
 	 * This MFD sub-device does not have any associated device tree node:
 	 * properties are stored in the device node of the parent (MFD) device
 	 * and this same node is used in phandles of client devices.
-	 * Reuse this device tree node here, as otherwise the pinctrl subsystem
-	 * would be confused by this topology.
+	 * Pass this firmware node to the pinctrl core, as otherwise the
+	 * pinctrl subsystem would be confused by this topology.
 	 */
-	device_set_of_node_from_dev(dev, dev->parent);
+	pd->fwnode = dev_fwnode(dev->parent);
 
 	chip->pctldev = devm_pinctrl_register(dev, pd, chip);
 	if (IS_ERR(chip->pctldev))

-- 
2.56.1.987.g2ec0ab4260-goog

