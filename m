Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895031;
	b=XrIYjkiAAsgttzPPadp0HlYxTvNbAlqK3dW5BYZEuJSJ4wQF1sxdMcZ1pQYZbmE+odz3
	 ncQbs4t+KZogYIoFt37KUMiH9op8L9QhWJx2sC6LA4FLDM2pukNLXIOGVD8cfjAgLhS99
	 tZavTPkyYRgnrphW4oyW+9z42Hjjtu7lqB/Gzizy7twsasGAZmKWL0QAb/xGqTqjYNvlS
	 LVa1y+9A5VvTdxfsO5PDk+nHFVlkaKQJ6DDxO9xhfizToEJE2keA3G0JOsWBZ8IPZac+s
	 7cpAVnS897Vj5MvaakreIlfb7S6ufz/mXG8ks6aUjpfQcw+BlpY2qywP/AdnD/OlYhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895031;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5GIShz3nZGQL/PN2kPRxAK0q6xoHYrZ7WuYLiK1Idoo=;
	b=uj5VLNRsM+K8/7e56T3+klQbY1TnIYwvDeerSOMMaZs52LajzYm7Ojfy1VZAPDy+TCfO
	 54/38fCpFg7UewW2wCHIzmJLJFJlG81AkgRjq0diLnV94yH0w3/YGOwyBbNJtk+MJsb51
	 S7t7yOsIucV/kprjfVyTYvg2xACnCSs9mWRLn4TdfhzPxKAB6jU8UJRT3d5RRR10n4Bds
	 8wTW8f+MOvrOL3H9NyW2MQiOHZDSiUu6bPpb6rWjnnDYGrwgIULusNUoLKfl9cTnsAHQe
	 0bFHGwzq1LGomr2rH7AUaJiGZ2mNECVkAtNLkRfGfG7XMQRUlNB7EwFkOP2HKsKU3+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RvilQxeR;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34232606A331
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 09:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34232606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RvilQxeR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796895031; x=1828431031;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=5GIShz3nZGQL/PN2kPRxAK0q6xoHYrZ7WuYLiK1Idoo=;
  b=RvilQxeR+WTtSlsqd4s3zOSn3Tk1ZEhSejfXlpTkSsPokHLOvzbDvRYz
   h0a1tULkPuRUJ3kCFozjg4VhmTWu6UM6bHzs1qYT2crbF/+WefciChOft
   qn6QnQ8keLy9ZEhJXTMXkHa/6f6Iill+CDfX5wFmhqtMBcLRJtFU1aGpM
   rravRdgrMLHNDRDlVeYGYiDgWQtRNbhfI9aNuE1U8LfRmX3H+nonGKwlb
   m7XqluwW53FrjaHKJiOnnR+gapfhgNHN+yPDMjDQGkTk11wCggpumDtRJ
   BYB+wmTmyf9//vK9KK+8Q59aO8M254DmwEPKiBp/KEYqE58NiTpi2V+MV
   g==;
X-CSE-ConnectionGUID: ON4b9l0JS4u11JcXn0/ZDQ==
X-CSE-MsgGUID: dgVeaAYCSaay6EEqRfpj6A==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5900107"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5900107"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:30:31 -0800
X-CSE-ConnectionGUID: SkKv27bPRGWthTRJzF1KZQ==
X-CSE-MsgGUID: d/A8rMi2RreiJIH9uY5qdw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15650905"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 01:30:29 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 2E5929E; Thu, 10 Dec 2026 10:30:28 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: [PATCH v3 2/4] gpio: shared: Replace open coded fwnode_is_gpiochip()
Date: Thu, 10 Dec 2026 10:06:09 +0100
Message-ID: <20261210093024.842770-3-andriy.shevchenko@linux.intel.com>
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

Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/gpio/gpiolib-shared.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
index 7625f0ba1683..2d61cf21ab52 100644
--- a/drivers/gpio/gpiolib-shared.c
+++ b/drivers/gpio/gpiolib-shared.c
@@ -153,7 +153,6 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 {
 	struct gpio_shared_entry *entry;
 	size_t con_id_len, suffix_len;
-	struct fwnode_handle *fwnode;
 	struct of_phandle_args args;
 	struct gpio_shared_ref *ref;
 	struct property *prop;
@@ -187,7 +186,7 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 			continue;
 
 		for (i = 0; i < count; i++) {
-			struct device_node *np __free(device_node) = NULL;
+			struct fwnode_handle __free(fwnode_handle) *fwnode = NULL;
 			char *con_id __free(kfree) = NULL;
 			struct fwnode_handle *curr_fwnode;
 
@@ -197,9 +196,8 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 			if (ret)
 				continue;
 
-			np = args.np;
-
-			if (!of_property_present(np, "gpio-controller"))
+			fwnode = of_fwnode_handle(args.np);
+			if (!fwnode_is_gpiochip(fwnode))
 				continue;
 
 			/*
@@ -216,7 +214,6 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 			if (args.args_count != 2)
 				continue;
 
-			fwnode = of_fwnode_handle(args.np);
 			offset = args.args[0];
 
 			entry = gpio_shared_find_entry(fwnode, offset);
-- 
2.50.1

