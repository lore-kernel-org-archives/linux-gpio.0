Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895032;
	b=RZlDpO89mJ0Fh8f6+pMnWKmaQi7bdzj/3Rg7qwIlJp/PdCj+VvUe1MJ0aP+HWnn+N1Bw
	 TFYeWlyF9aw1hB+re6FM9XRY9Rl36+l6/4bdJ2p/mvrIMzKP0pcgAA4D+OndEn26E2KfS
	 4+yqsFqU3pG8VLYtFXwqadUwUHX1fxNrmzhXbrqS33ptxAm6l/NWV/CoEXBYdko6g3cO2
	 M+o6hC6ShKjtjwFkWBTP4D0WYtiuqVNqwUNDMpupjwPiPVANszKLkMsXaiG3MNZ0KrlEP
	 KJE8OpUHkEt4s5lwA5AKWo5cBg2hVrkyaefJhcvKZqha5GIzVmCQihQfQNKGE35+OtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895032;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MyibIHVcY2vCcPXcDRHvSA8vK7HGnozC9eQzLNzPt5A=;
	b=pzb9sDShblHhrpGkGcZUVxvV1uWmmg9n8oPvTN+d1LJMZc5/EzNnjrcelVYZHYxdAAFi
	 q4voIwOHOURDlR+TRyzSdHK8ptl8qQ/pwPU1qBjtxRoCEHgArPrEWbqpsPNL7+sJFBkzW
	 f8r4EPOMkFupUUE1mRRRUGXYeJPtBZUa6Qn2N8BvSdcZdzGhWvWly/PVq/wbFkkp88UMq
	 gHjZ4Q7Z4SELATh0ooC+rqzEWrJBu9suBbj4jIhMqvkfJg52OnrUtRe3wwZfcSqBVaU4J
	 1aXqqKGl3FKl2PZeG9iDVdcxTqO6Hbk8B5mhxV4hcKSs56AhnSJaBBn0Dk2pEmbIYDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JhZ4c5t3;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C74606A330
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 09:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43C74606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JhZ4c5t3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796895033; x=1828431033;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=RYvD7vdPjb7lTlyY8/z8zQYsdgBuKJpHXcGcjLkq5oE=;
  b=JhZ4c5t3rkli1v/Y8VJwvbFvvz2hQ9dmbzLaZ5H0w3kNQpsfQS2jtq9A
   oQUhja7F/k1TFeLPWHN02ZuGwYwadXXxgyUIzJTzDjasZLMswmureFVmS
   9URw7MpKIXxzv9MC+X9hwegey2SGdjy90U8pc3p9pgc2wtDVuAjNsdG/D
   ypEa77M+rCpqj9hFe1sK4Divg+RO6pqJQ/n6nX8lN+JYhoeUK74zCB6CW
   JRRUYMqnVvqqY9AFKtmbVsDq6Hn1oYFVUjqGARcX/etqP7pMFsdXxOOnm
   NVpvQ/DWbsT6ux4k9UaA3aazFGjujCr6xvJA4GHQRnwlpTSOabJgWl3t6
   A==;
X-CSE-ConnectionGUID: rxKeEJVxSl+DdG0sddzj7A==
X-CSE-MsgGUID: vMsk3+ETS8GFcZ1AI+ZacQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="360708"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="360708"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:30:32 -0800
X-CSE-ConnectionGUID: hAKWQThTSpKDgPvDeXB+NA==
X-CSE-MsgGUID: TK+V4KEYTYuH1nsk2UIX0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15652420"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa008.fm.intel.com with ESMTP; 10 Dec 2026 01:30:30 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 5FDC8A1; Thu, 10 Dec 2026 10:30:29 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: [PATCH v3 4/4] pinctrl: pistachio: Replace open coded fwnode_is_gpiochip()
Date: Thu, 10 Dec 2026 10:06:11 +0100
Message-ID: <20261210093024.842770-5-andriy.shevchenko@linux.intel.com>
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

