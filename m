Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895031;
	b=KsTM7vKTg70U3yykDfiTgH3HNODwBA/Ws/OSED1YdUEpPNTPhjNeWpP/UQ+gumYzMEpd
	 8c05T0lAr62m+tHQe7Y3d7KaIct5PYtzyz0M2Tk4kWSHc8P5Paqpn9GM9VNg0RIsvfqo1
	 EpJP78UXkDPVzwWE7/hdP9j7yBh/dVHKByfFStxZwyHhkT2CIRU4aPhZJAH5pFDqn0rlK
	 NTmau/iRomfqAwvOIw8FXMBnNY+2yZsuST5f/3bLzDzyHuBhNm6v77wxrpWZvlwPH0wNE
	 7qWv8giieg2nzwZPRB+vaZDk5J0szqppKz6/4UmQP3ox5Jn/KewarS2VHee5hIz7XRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895031;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uQdiaA/gTMx7aWboKbm3K0/RUjt2Dkdrnw/UxX9M9X4=;
	b=NJdhluqrYzOX360f2tb+pcSlH9dbOFRrFPoEUq8EKvsKMkqUNffWw+Jt++KU+w1NpklG
	 e9H9mpG7PmZq1dIolyK+V8LyVN1kgIfNaodo0jb3VkIVIGSwFHJ0CbN4kBzWfgYO2MPyj
	 sJlCnURxBXm8IpMMzUjS/hv63uFT8bL66HDWfJ6JP7LY/TXZVNPovya6qHMSkCzoi8zbS
	 N3xSX61mKQttkCdNVCHG1s43zOQqQkk5G8yOdrX+/kXaZTZaJbM5URZqyn4Sm5m6XIEj3
	 7bySy6IxxFKnxKyr3LxeRKJFz9nmG6wB7GpeX/P965fG1j16rteFUCBAzc3WsY6svYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PbwXVXem;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5747A606A323
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 09:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5747A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PbwXVXem
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796895031; x=1828431031;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=po/yGDgYJrRWWx/5EtyratZSH+QIhkjD+ogOKaYymQ8=;
  b=PbwXVXemYhH0O4+rRjqBw+mrtpCJIPtozzUndiXckfUZi4xJSpSG8yST
   xZhdUwiClzdObN59nfQVkOPJrgDOjqeWVfDz1oEHKjzeV+VNadyS/wkDx
   O9omRbEAs4LFoaSFC/P9Q3YQtlhKjCxqtLsoL9No/1ek375pDvPIsEkwx
   y8tTo5E5vZAPZRBTxw4CA6VA7kNeQy+MlXM366G5CmClr8+x0gwq44aIf
   QPyP+6WYq6Wj/SkVTHy1L9WTnkzkW8URYIoXD/fccHqxAFZWdd9nQ00Kf
   8cMRylgk4z0i/zE9E73YHAL8RpnrM0AClJrP2JcmBWUbh439xb+zlge7Y
   Q==;
X-CSE-ConnectionGUID: XOkueJmMTOGtP89xcTB5eA==
X-CSE-MsgGUID: f7Fa7B+kTGm4ZliRbjQIyw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="360699"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="360699"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:30:30 -0800
X-CSE-ConnectionGUID: SKiyXYefRguflBI2qzP8sg==
X-CSE-MsgGUID: 57DQvFRQSvuezmCzlEI/8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15652415"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa008.fm.intel.com with ESMTP; 10 Dec 2026 01:30:28 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 905719D; Thu, 10 Dec 2026 10:30:27 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: [PATCH v3 1/4] gpio: Split fwnode_is_gpiochip() helper
Date: Thu, 10 Dec 2026 10:06:08 +0100
Message-ID: <20261210093024.842770-2-andriy.shevchenko@linux.intel.com>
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

Many drivers repeat the same over and over. For clarity and robustness
split fwnode_is_gpiochip() helper.

Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 include/linux/gpio/driver.h | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/include/linux/gpio/driver.h b/include/linux/gpio/driver.h
index 37e552bab309..bea418d9144d 100644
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

