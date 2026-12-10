Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895032;
	b=N80eo/p4WIXJ1ZIEVzDReefK8oheuqIDndzLdftuc1A3bjhNVkd4dYt9IsiMhVbxD8Sz
	 jrzGtFQoGDTCAyIH3OgOmzo8Bg+QsvfQHRiETQMzjU9IHf1ufeXS6vhoHvKfrz2NtwTIM
	 JTSShlzDihq3tXUVeR2sACpORY6iVtkmThk5RD2hAW9EMK+v43he1do/An3lyc8GLUedd
	 OwX4BAel7KXdm4ZUnf9nBRX4y8fN4uEgOL8CkS+nU3vWAaa8sibeOpYEnrlXwuVWBH/pT
	 bU52oBQKe5iib5ttmPIVI2MFsEQkR1UAAQNGE4JpookWtE9YE3eF7T6edhtoi69S5zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895032;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ScSOW96WF6xZTRvuXk2ht+BnCvlkHVHwh9YVvpp1JeE=;
	b=iCRjBJLi4C4o2xK6zpABUP1POSYS8GALa1Nn8nhDqlv+a1VVKJlQuw12zr+tegDuFleA
	 Pz5s07174exJXi/AhMhOpkmiNhSW4JXFgnI+MR4YYMDBZ2Xcy27lIPbd+uKiPsxa290Bd
	 dg8Sq/iq67Eq4+pth0SVUC3zoBuGaUEii7MbsOAXmibJNxtqop24xWrgmc15VY98eKfpo
	 9RcjUBPruT5axJ+9PYo9YTNwLSCdnilhFLUBSC0F+e1rhQT6di9K8JKDueb72v9BE4kZj
	 WXmMIW8RVLoiPyUvQXEnxWfJsiBHtveEW7D6iDydws9fKhSTh/3d17yimEJPlMRmuyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n9zfBDRD;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA3E2606A32D
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 09:30:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA3E2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n9zfBDRD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796895032; x=1828431032;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ScSOW96WF6xZTRvuXk2ht+BnCvlkHVHwh9YVvpp1JeE=;
  b=n9zfBDRDrVBlRiQOcFQJIFQUvSUS4riYAl5din66cd5KGqtjjXADatLD
   pbhroV6OzVNE5CIRSP/XP+tGMxMYjJM6CrDsmJeLNTRGFKzlmiqHkUpog
   a1pqk5wVsMvsDJqopMUVDB4oij5serH+q+Ooqxt/0LEdNwUJJrYm+XlEO
   4ELBTlqt9EOYi7vH7ji4qeNqaMLBR9kOWoUygH8a3+G19yRDECDmp9Cr2
   12wL8uT7/BM8t8BMNS0izlMURwKXZwmIv48edIwiemfAe4/lKEFOy+XjO
   YA7PT+CKbzbQWaKz8dgUXB4MLiua/Ok8VQSYtgOqqhs8OFZD4eM7i+3oV
   A==;
X-CSE-ConnectionGUID: 6SB3whfGR9qPBrZioRF4wA==
X-CSE-MsgGUID: RrBw4Q0/SwS3dL5esLzS1w==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5900113"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5900113"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:30:31 -0800
X-CSE-ConnectionGUID: 1Wqf5+asR7OFqCX+o0a2rQ==
X-CSE-MsgGUID: EtK2feWsQvCTlccC4C7ePA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15650906"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 01:30:29 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id C117A9B; Thu, 10 Dec 2026 10:30:28 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: [PATCH v3 3/4] pinctrl: ma35: Replace open coded fwnode_is_gpiochip()
Date: Thu, 10 Dec 2026 10:06:10 +0100
Message-ID: <20261210093024.842770-4-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210093024.842770-1-andriy.shevchenko@linux.intel.com>
References: <20261210093024.842770-1-andriy.shevchenko@linux.intel.com>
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

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/pinctrl/nuvoton/pinctrl-ma35.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/nuvoton/pinctrl-ma35.c b/drivers/pinctrl/nuvoton/pinctrl-ma35.c
index 564ec0aa4287..8f157c2050e0 100644
--- a/drivers/pinctrl/nuvoton/pinctrl-ma35.c
+++ b/drivers/pinctrl/nuvoton/pinctrl-ma35.c
@@ -1082,7 +1082,7 @@ static int ma35_pinctrl_probe_dt(struct platform_device *pdev, struct ma35_pinct
 	int ret;
 
 	device_for_each_child_node(dev, child) {
-		if (fwnode_property_present(child, "gpio-controller"))
+		if (fwnode_is_gpiochip(child))
 			continue;
 
 		npctl->nfunctions++;
@@ -1103,7 +1103,7 @@ static int ma35_pinctrl_probe_dt(struct platform_device *pdev, struct ma35_pinct
 		return -ENOMEM;
 
 	device_for_each_child_node(dev, child) {
-		if (fwnode_property_present(child, "gpio-controller"))
+		if (fwnode_is_gpiochip(child))
 			continue;
 
 		ret = ma35_pinctrl_parse_functions(child, npctl, idx++);
-- 
2.50.1

