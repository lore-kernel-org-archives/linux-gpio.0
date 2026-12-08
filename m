Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755458;
	b=lFNYdwfcoL0E4LrwtnJnCBSpYar7gUqXlKfrBO0SIAXi9LT9usGEoDKDsrK2f/9BwHzC
	 AK7ule4EC/srMEpf7PxyWNP94iNP12lj9iVYrDv0aPg9X2kND53MJPFBuAGzP9nMhHr15
	 KXQA4O/qTDz0a5s4f8GXq7KKsXF87cOCKXazvXL/VAz92AQttdxY3MBKOutVvWkqy1RyW
	 XNiR47Pu8kERXeIk7yGjhOudOQRGDSvFwB7SHaaYRMqR6syiotlf65zv6K2bJDym6n6ik
	 KJtnaWD5EdXGi2LTrZjDd4uQcUblPRtBdcik7NI3oxO+jJ46q9FrIvHhfzyeqAkvefg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755458;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0mgBwVnAAGR1sKvhuDhSH7NK1XjxhsZ5mt1V3+7BAik=;
	b=HbPpWr4vMTNlUCSbHaRAIo7VoZXz2menemFILSTxkYVRFghS1HhTAutIpjs60xb3x4Ix
	 4bIdwkBVh51JPqQBoTPYr7qFF+DD1MszRc0w68uiHN46r+Zr3CFWduCdyF3IBs0I/d1W8
	 PNGnlRNYBz/r5rRWD01q87icH2pYG6MeUtWEo+Cj0GMKRteWR/14lhRC2Peug82AvTElC
	 F1TTIxiMvnr6czXX8zXpvIE8pc5Z1ctbSkP7shsjdWBwRn8sP48mT4UoJlaKsHTaJwDSR
	 kGxwMQw0S4RzXPPA+3wuEn+hubIqpTiDzUZQMZxKB81ufekkZZ1CDox9jXYFc3P3U9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KAeXI3Gg;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28976606A32F
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 18:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28976606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KAeXI3Gg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796755457; x=1828291457;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=0mgBwVnAAGR1sKvhuDhSH7NK1XjxhsZ5mt1V3+7BAik=;
  b=KAeXI3GgGMHUB71+Drm5Hn3ZgxW7YN5X61hhfQcBLX6M1jqREYqjeMs1
   BPZcYmR/SiK7p0VBVPiyvkYxhDH7rxVfdtulZrBPOsotKgXJbifhCwkwH
   u/hNmtAUazP0hEjTkeco2y6F7GIne/sdT+kedBNes+GMO2wFaFXLjWJjE
   zUTY59CBuxQ9XLlFENOm1iFne52dRxEo2GM7h3tHOZR9D46EPBssQ6SLQ
   t8V9Qny9rFBkhRWyqCvg6jOfmKpjsHNMe/ie9vaJtcIMGwQ81BhJ0fMrI
   p65ZXv41IU+Ar1ECFErDk0mI2HLlHAa+vWXMxQLs+Vv4Mg0Sov5qh241T
   Q==;
X-CSE-ConnectionGUID: lr5cARV/SVa9ndUrc6prlQ==
X-CSE-MsgGUID: y+8lqqFRSCmTuF2xt5kSUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5617313"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5617313"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 10:44:17 -0800
X-CSE-ConnectionGUID: YtDP3UZhS9+FFarfvExcVA==
X-CSE-MsgGUID: Coj753slQnaUQ3PQn6tMAA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15372662"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa007.fm.intel.com with ESMTP; 08 Dec 2026 10:44:14 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 948659D; Tue, 08 Dec 2026 19:44:13 +0100 (CET)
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
Subject: [PATCH v2 2/4] gpio: shared: Replace open coded fwnode_is_gpiochip()
Date: Tue,  8 Dec 2026 19:35:11 +0100
Message-ID: <20261208184412.470788-3-andriy.shevchenko@linux.intel.com>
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
 drivers/gpio/gpiolib-shared.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
index 73ffa4418396..9c970e4d308f 100644
--- a/drivers/gpio/gpiolib-shared.c
+++ b/drivers/gpio/gpiolib-shared.c
@@ -155,7 +155,6 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 {
 	struct gpio_shared_entry *entry;
 	size_t con_id_len, suffix_len;
-	struct fwnode_handle *fwnode;
 	struct of_phandle_args args;
 	struct gpio_shared_ref *ref;
 	struct property *prop;
@@ -189,7 +188,7 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 			continue;
 
 		for (i = 0; i < count; i++) {
-			struct device_node *np __free(device_node) = NULL;
+			struct fwnode_handle __free(fwnode_handle) *fwnode = NULL;
 			char *con_id __free(kfree) = NULL;
 			struct fwnode_handle *curr_fwnode;
 
@@ -199,9 +198,8 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 			if (ret)
 				continue;
 
-			np = args.np;
-
-			if (!of_property_present(np, "gpio-controller"))
+			fwnode = of_fwnode_handle(args.np);
+			if (!fwnode_is_gpiochip(fwnode))
 				continue;
 
 			/*
@@ -218,7 +216,6 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 			if (args.args_count != 2)
 				continue;
 
-			fwnode = of_fwnode_handle(args.np);
 			offset = args.args[0];
 
 			entry = gpio_shared_find_entry(fwnode, offset);
-- 
2.50.1

