Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750192;
	b=XzoskdNI4z/byPheyAqP1WN3HcENgfO41FQTfYbUaNWrD6BQ2fbBD2z7eID9YF907mFZ
	 yKrhghBymtbXqIrvpfp5ft5LhNRkckXufYeJcVSgGXGm9TY63xIS5M2Rmu8ngU8qrnMo/
	 m5ULUouJG8Lk/2gLt+/Zfh1cwPSKzMY+tLGFtQYd9e7KlV5r+EtJC+4os2li+mLZv5yA1
	 us5Lk0iB8qDGbpeOqCGyFiQc+LtzvpKxzaZSVSx+6i8MVuFP0zZx21f2C6pTWIgnKfk/8
	 gEWvB/VmJRH5zemktaN0YYoQsRbWpDXWxS2vgXHL19z8EmApMj5ggBs+6smukHO0qzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750192;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m4VoOoTU1qU8kYxhCz3eyVN3PZDS4mvy0Rw2qXJEQFw=;
	b=uLZkDpwVfKk/gwAhf1WJfRyD3u4mx6198CVhjXV6lEqbe+jlzTXxG61TaxO0UlGM0Rzz
	 qjf2cyafJMDiQb4lZLZi+YJ/4krvp7aP6DQyGZVX63UGnZrGD2rfhN4FxYZ9+gwxYLcHp
	 Ghg2POIqy+dTswArVPfHK6Mwvm9ame6RUBrXLhfZhUGZH9xgbIOh5xdlaFhReqjvNH66H
	 yLKLoWT9TaZlAx/NNbtPnKV8YSXFtgoqmA4OEpTlqDauIfkuQac3q4I4JwsodBN1ktQHD
	 GtCLCG+yQ0/MKiKXhhUK2/rFi1Zpf3Bu1YpkyN2VaIMU8y0lG60ie1TmbfDIUkC73GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GuAMfz3h;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45564606A31D
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 17:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45564606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GuAMfz3h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796750192; x=1828286192;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=m4VoOoTU1qU8kYxhCz3eyVN3PZDS4mvy0Rw2qXJEQFw=;
  b=GuAMfz3hH9LpPuHQ01Kui1362XWnqj8KYo6Trzemu3MRrwtgNtJTJeLJ
   HOMnDnCjXv9nMTBvzslj1VqRnlXTBkSo3vf0nf/Crh1yk1EEdriHki/C4
   QhwadUh5TDm4ShOyXJ23Nz8CK0sP4qCaOcGja45i0kX+b7tsx4fXo6C6b
   Qa4xhqX7kdBnzLe5lczy5k2AYcWJvEFmeKLLRw8ZEOT1gqYmtJUrkiEj1
   2TRsqI6tbexEWVHjlpBNyI4/Y4ehKm1IXgSRPlX2Hz4Qb1eILg9Vn6Gz8
   HwOBTwmLky13QOq8q+hPSt8DqZXBfhtdUHQ+9Nls20Tohsi1UQtYpwHPb
   g==;
X-CSE-ConnectionGUID: 7ylvXsCsT4KeArAlC7YIWQ==
X-CSE-MsgGUID: kle6OTQTRKeyEr3oEw3a7A==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5627431"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5627431"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:16:32 -0800
X-CSE-ConnectionGUID: W5e2NSBZQGu4tXmJCMdDEQ==
X-CSE-MsgGUID: QgOkMsENQF6CtFBNiHkVow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15168206"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa009.fm.intel.com with ESMTP; 08 Dec 2026 09:16:31 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 6ADB299; Tue, 08 Dec 2026 18:16:29 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-gpio@vger.kernel.org
Cc: Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v2 1/1] gpiolib: Put stubs in order in linux/gpio/driver.h
Date: Tue,  8 Dec 2026 18:16:09 +0100
Message-ID: <20261208171628.402662-1-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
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

The stubs in linux/gpio/driver.h go in a slightly different order
than declarations. Put stubs in the same order.

Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---

v2: rebased on top of gpio/for-next (Bart)

 include/linux/gpio/driver.h | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/include/linux/gpio/driver.h b/include/linux/gpio/driver.h
index 4077dc678cae..37e552bab309 100644
--- a/include/linux/gpio/driver.h
+++ b/include/linux/gpio/driver.h
@@ -841,6 +841,17 @@ struct gpio_device *gpio_device_find_by_fwnode(const struct fwnode_handle *fwnod
 
 #include <asm/bug.h>
 
+static inline int gpiochip_lock_as_irq(struct gpio_chip *gc, unsigned int offset)
+{
+	WARN_ON(1);
+	return -EINVAL;
+}
+
+static inline void gpiochip_unlock_as_irq(struct gpio_chip *gc, unsigned int offset)
+{
+	WARN_ON(1);
+}
+
 static inline struct gpio_chip *gpiod_to_chip(const struct gpio_desc *desc)
 {
 	/* GPIO can never have been requested */
@@ -877,19 +888,6 @@ static inline struct gpio_device *gpio_device_find_by_fwnode(const struct fwnode
 	WARN_ON(1);
 	return NULL;
 }
-
-static inline int gpiochip_lock_as_irq(struct gpio_chip *gc,
-				       unsigned int offset)
-{
-	WARN_ON(1);
-	return -EINVAL;
-}
-
-static inline void gpiochip_unlock_as_irq(struct gpio_chip *gc,
-					  unsigned int offset)
-{
-	WARN_ON(1);
-}
 #endif /* CONFIG_GPIOLIB */
 
 #define for_each_gpiochip_node(dev, child)					\
-- 
2.50.1

