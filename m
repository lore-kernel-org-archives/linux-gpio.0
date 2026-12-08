Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755459;
	b=nTYbn7YXqydUdvP7V5JIm0RH0vgAoDkrKyvTkzkpUz94REiLfXfQ2LRT82dRqf2A606e
	 XFNp346u+rmDOD5dXyN8b53mztQruPTA4+qj7uns7Pkp+xGJGxYMuvdFeJpznPqwshkMJ
	 hdT6PBhPuIaNbehw/B7Ux0nbOcu6ctyJbSUH4K4m2yhGa5QZEG1kBzIuN/DEHSEn/W1Mb
	 ra/lxKYnfL5ACPqhMixsecF3sLkZ1jH7K/pTBY9+dqyCLARO8fTORutMev14Sq/UmyN/g
	 i60cvXZDIl9lFsaQqvlU7Lb5oMfOh5QW+3tBgJ92Vg0evopuYh1KhDKzKieaOQGB3+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755459;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HqFD/oYwT39CgkFTi/7EX6EI/HRzntoN62+B9cXB/pI=;
	b=l3Ji2fHh2w3RHY1O1DXf0g0GWYjbMD96hYSp8BnUNrsGds1/DddUFW0Zlm0GSS05sN4g
	 6vskFzgifIXxf7qmHgIz8HP/c3hJT2ZWu7785V8CK7RpxU9tKjlF6Gs7eFcFFOSY0tpu4
	 c9ffIWRkTgQ5aGU3sDKaRfLgZZzgzL8en3xbs+KCrEY5oa+yiTEwS3sqPdE6L/u/u55wW
	 YU2C4OL1FtD100cBECG5kEapjGD+F/lJ5XJKOwzTgJ/IjkGV+j39wb0IXXPVDLAssFjPj
	 J77xfEIPzVE0vNySsEAMcMtUevF9aqIG7O0l4mPM4RHK1pvIjOZi3V7/1rDAG9vbkYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FYKHcHJA;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D98606A32F
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 18:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7D98606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FYKHcHJA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796755458; x=1828291458;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=HqFD/oYwT39CgkFTi/7EX6EI/HRzntoN62+B9cXB/pI=;
  b=FYKHcHJAhtgiPPoXZImYSM1ZHDeZZwlmo+qxnLVzAMOthAh21W0PksFi
   1bapxdj7ImHDnjqpfYYN+BQecnz0qeaCzUXRSqvCN0ay1MKP+Q7Ul47yj
   xgJ5qL9QcUlW3kjF2fh1U+v4Aae8kmE6De/qeFkm8cpUqCmyGfM7XIL7I
   nGlbvivOEQtFQ7kb1iDwWnyGj/4zQ99hU4tKtyBZV1LnqdLupc5FP/Vkf
   eghN1YjAfUuS4EyJ2lW8Gw/LhtacTC/0OBjCiWCf28m727hngPstLrvrE
   WrVHAQrkTNKwihO4RIc28ulRFen2ecGyYiLNjwj3u3OXhMygXzZFFb1uc
   w==;
X-CSE-ConnectionGUID: jJ5lxTB1R+qqCzA/3f0oaQ==
X-CSE-MsgGUID: zRnhnk1mQzmwJ+9xlt0Lkg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5719851"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5719851"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 10:44:17 -0800
X-CSE-ConnectionGUID: QHd57iajTGmQogvH/9CErw==
X-CSE-MsgGUID: H5xkGOs6QqqoHaFEcERVBQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15000541"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa006.jf.intel.com with ESMTP; 08 Dec 2026 10:44:15 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 98AA49E; Tue, 08 Dec 2026 19:44:13 +0100 (CET)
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
Subject: [PATCH v2 3/4] pinctrl: ma35: Replace open coded fwnode_is_gpiochip()
Date: Tue,  8 Dec 2026 19:35:12 +0100
Message-ID: <20261208184412.470788-4-andriy.shevchenko@linux.intel.com>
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

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/pinctrl/nuvoton/pinctrl-ma35.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/nuvoton/pinctrl-ma35.c b/drivers/pinctrl/nuvoton/pinctrl-ma35.c
index c20350bc1cdb..7fcdb54baaee 100644
--- a/drivers/pinctrl/nuvoton/pinctrl-ma35.c
+++ b/drivers/pinctrl/nuvoton/pinctrl-ma35.c
@@ -1130,7 +1130,7 @@ static int ma35_pinctrl_probe_dt(struct platform_device *pdev, struct ma35_pinct
 	int ret;
 
 	device_for_each_child_node(dev, child) {
-		if (fwnode_property_present(child, "gpio-controller"))
+		if (fwnode_is_gpiochip(child))
 			continue;
 
 		npctl->nfunctions++;
@@ -1151,7 +1151,7 @@ static int ma35_pinctrl_probe_dt(struct platform_device *pdev, struct ma35_pinct
 		return -ENOMEM;
 
 	device_for_each_child_node(dev, child) {
-		if (fwnode_property_present(child, "gpio-controller"))
+		if (fwnode_is_gpiochip(child))
 			continue;
 
 		ret = ma35_pinctrl_parse_functions(child, npctl, idx++);
-- 
2.50.1

