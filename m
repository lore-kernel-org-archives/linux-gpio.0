Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755458;
	b=cZGrLUy/CCgw8Pkb2iV4IUaiLP+Y7SqWMCUmoUBFkITkTvChDizpkqTf2BgwKK/3QaWO
	 kGxODv82mefp70QrvUAUEHkm2pmShuhTcy0OG43pb8Rxqq/BZhiG0zEnI5Faz16EJv/X1
	 XBbcy0Ip5r+zyU+iX1rfDOza6xxFbjGSWwZh7OWi+3lFnT2qq4d5AVbqRT3eXsEgbXmBm
	 XSRnf2dj/EqETdyBuU5vycxi0FBg+sSnxjgHkSos2KQ0rm8qJmzIKC8BK3oVqQ6xsl72p
	 GxxucN/F6SZyIHMw7KsX+MUvLRGxnGBKVqDnUgDCw1KmVb7pjIdj3HICzQg+F8T/IDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755458;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vSIJDm5wwTGnZZswjxsH77gJeVOSSBimvkYJZMky540=;
	b=2ed+9iL1SNPIC14UcJHXkrih/0eWATnWcmIJFTtS8LIX0CC1NI3bZ+tZ46ZmEp8OAVVO
	 d0+Ok0ig7DXIFHEK4isAI7tZ7b/6Rk9iENQ0Gi8iyr5JIFsrLSH/Zs0TEIk1TybQ4MqsR
	 0FsIhIHsuiFqxPWPX1TxWWnseCgM6HKghmsPTeEBASLzA07r7qpmfjSaMMTzL4ggc+jQM
	 aiXf2UHPJeHwU6mhkl9qhXXjIQ46TVXS4QGDLv5TQ+s6lDHslmcnCOSCNQqiDWAGrc7I0
	 kZH4uVdxfOljejIiUKiSDlNo+T3Jo4eHwlPgwdpzu2Y3+zgbvYVWBhNSuPBtSmQNcDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RrR3lj7W;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E64606A336
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 18:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64E64606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RrR3lj7W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796755458; x=1828291458;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=vSIJDm5wwTGnZZswjxsH77gJeVOSSBimvkYJZMky540=;
  b=RrR3lj7WKZjfWkc6rpHsZTNhad2cpe8DnoFjpcgtGvSXtlU0iVJ0jf2X
   lxDH5FlES4dxmAmDojOHXuXB1MyfZGox8waFp5UdZEBtdVtgAQroKmzWN
   48dzxbMk7Ozg7LNhINgR7VMNbsamH13kUcGxuWYkqTt6Pq9OlHpPs0IXx
   CbGf4gz9h25iZTbAe67JpN9LQggWreDY/dLFSfdR+mnWZU8jdxUpIyzGa
   mLQoMUgFVYqMP/9vfTscW/4RqpkyY4oLdBy96K2iP1QVHmu/lqL9oEoAi
   836x3u/7HZKfVvfEG8Bd0xnKJKC9kACgbYaH8Ga/c4AAZEu+dnEcqq9TQ
   g==;
X-CSE-ConnectionGUID: vDGu+nLSTdyOq9H7Uk+y3g==
X-CSE-MsgGUID: C0dU6DRBTkG9F7lzUkunKw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5719846"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5719846"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 10:44:17 -0800
X-CSE-ConnectionGUID: PfNrm84GQSmYvZ8R8Axv8Q==
X-CSE-MsgGUID: ffkTNG+GSuqOZqCCsx72Ig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15000539"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa006.jf.intel.com with ESMTP; 08 Dec 2026 10:44:15 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 90A639B; Tue, 08 Dec 2026 19:44:13 +0100 (CET)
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
Subject: [PATCH v2 1/4] gpio: Split fwnode_is_gpiochip() helper
Date: Tue,  8 Dec 2026 19:35:10 +0100
Message-ID: <20261208184412.470788-2-andriy.shevchenko@linux.intel.com>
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

Many drivers repeat the same over and over. For clarity and robustness
split fwnode_is_gpiochip() helper.

Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 include/linux/gpio/driver.h | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/include/linux/gpio/driver.h b/include/linux/gpio/driver.h
index 92b8022cafff..e73705dc0ee3 100644
--- a/include/linux/gpio/driver.h
+++ b/include/linux/gpio/driver.h
@@ -890,9 +890,14 @@ static inline struct gpio_device *gpio_device_find_by_fwnode(const struct fwnode
 }
 #endif /* CONFIG_GPIOLIB */
 
+static inline bool fwnode_is_gpiochip(struct fwnode_handle *fwnode)
+{
+	return fwnode_property_present(fwnode, "gpio-controller");
+}
+
 #define for_each_gpiochip_node(dev, child)					\
 	device_for_each_child_node(dev, child)					\
-		for_each_if(fwnode_property_present(child, "gpio-controller"))
+		for_each_if(fwnode_is_gpiochip(child))
 
 static inline unsigned int gpiochip_node_count(struct device *dev)
 {
-- 
2.50.1

