Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755458;
	b=q9v/uSddCdy3/CElQnxKPzazE3NKDtxUyr1iTREyREvIe12InFxelnUu95dc6V2HYtnH
	 LJ8D7bAINlYcYueChTiuPvtDHL9kc2VaR9nA2pC7lyYsyfq3p1YtWZvtbwWW+IKq8Ubm+
	 0xI7SYd4LefuzsBmhXLwIz8hWov+DFLqXAYhJM00yQiXaq89RysdT4EvTq4WqVSK33I+s
	 fmeaeqjIVUzo7kjlM19Dr2pJe2OeJq4QajE1QtTwYTbaCEO6e/8Ezpf3CJwZolilfP545
	 NrkqLPuTgO8tOWCe01vNFes/qHykrS5mACQ5O9yHetxIEXrSypKkErurOCbcHLmGSbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755458;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MyibIHVcY2vCcPXcDRHvSA8vK7HGnozC9eQzLNzPt5A=;
	b=YuZufLbgdxPKTz0D73On2gYqA6g8aZtK1IZuFidqKXudQ6q1dfAuSOoqFvu1tHS4eIwN
	 8Dvgs1Ji7WhCoNo0zCZiEEym4UWq291BDna84xLTtLpP30tORLzOACQLrcWgysGsSVD0k
	 yOQEnnNs+vCywGOshmjGavh4B7iWAHIOmOzFkKHoX82e10zUfJHAioX3Fo/Vz/dEzFvZr
	 vYoxa+G20qejIBpdPXSe1lYWOaIOQDVh4MaRNR22/AzQ2MHphk2kDniMVoGuy6W9DihQ7
	 l8wYIO6w4lrGrUDWbXLu1rq5nk/IqpgZZfWMdetfqvc09NV6EKSO4wTAen2GAqDLOlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pkf8+D9U;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99569606A334
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 18:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99569606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pkf8+D9U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796755457; x=1828291457;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=MyibIHVcY2vCcPXcDRHvSA8vK7HGnozC9eQzLNzPt5A=;
  b=Pkf8+D9UJu2STbSrYBw/jxTj6j/9yVlHIsb4I+Hkf1peNxIi1Am6CCm4
   oFFvcpxD1oOsgPn2W90MFLI0OHg9MVhH2IZE3e+jejR+sus6mwyWSxDJh
   mHHuKs2rPLWfx79DDZo7IystUYlI1cchdj1i4wCkF2dAJKkH0gUuId5rI
   zC2D7twfv/sT8VyuWZtAsiQUNmI3YjJXiCZz5oCWtpyp4vRzhW+C5HjiJ
   dWjgtdN8muxM5aOF1I+iijeVZqDBvVco+hkxvVO+xabrE2l1CZxhCm00c
   1C+lJks49faXMoqddCxwOp4U0cdcAPrjaXWCJnT86bHMNAdurli9BooC/
   w==;
X-CSE-ConnectionGUID: 862AxMxzS/G6M3+jUA5FdA==
X-CSE-MsgGUID: hRgLy5vISSOArx3xvicfhA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5719841"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5719841"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 10:44:17 -0800
X-CSE-ConnectionGUID: RPw0raHNTISVpOwPWf8MHg==
X-CSE-MsgGUID: 5sxrARAETg+hmQkQRELLUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15000540"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa006.jf.intel.com with ESMTP; 08 Dec 2026 10:44:15 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 9C61AA1; Tue, 08 Dec 2026 19:44:13 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: [PATCH v2 4/4] pinctrl: pistachio: Replace open coded fwnode_is_gpiochip()
Date: Tue,  8 Dec 2026 19:35:13 +0100
Message-ID: <20261208184412.470788-5-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
References: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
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

Since GPIOLIB provides a helper, no need to open code it, hence
replace that piece by fwnode_is_gpiochip().

Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/pinctrl/pinctrl-pistachio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/pinctrl-pistachio.c b/drivers/pinctrl/pinctrl-pistachio.c
index e2f30b48beb5..77d4aedc24c6 100644
--- a/drivers/pinctrl/pinctrl-pistachio.c
+++ b/drivers/pinctrl/pinctrl-pistachio.c
@@ -1383,7 +1383,7 @@ static int pistachio_gpio_register(struct pistachio_pinctrl *pctl)
 			goto err;
 		}
 
-		if (!fwnode_property_present(child, "gpio-controller")) {
+		if (!fwnode_is_gpiochip(child)) {
 			fwnode_handle_put(child);
 			dev_err(pctl->dev,
 				"No gpio-controller property for bank %u\n", i);
-- 
2.50.1

