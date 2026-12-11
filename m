Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010769;
	b=wMh/M+5e5GR37v9emvskGWD3xkWY83raMfJ4zOcoUkblOsNQFrMVS1qdmjDZnLID9C7L
	 FUj3Wz8tSthkfEv8cDbH8ZlvC3fVcLR+MuQoYYp5IjSbGzNNShHOSlZ7973rr1C4qfF+G
	 +61Eq66sROsUbsXh+e/jZztAKDw6G+UQD+xsxIzJR8QStoHN7vWeED9q4aU2+NlStegeV
	 bT89FGkLTFAuct9gd0sthFq2NGwWw+Ui6D1BFExH6epZyVJ8Fk1WR4P1SF1Sy3VZEpZsT
	 MNwrvrbGRPKJTWsTjc/dsgI0UFkVxc55+ap6ymY7Pzk+ei24SmHtWk6u8+OdDHnL85g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010769;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qmoOw7CLgvHOUNKxaAkL9B5TjPcJD+RStxfsCUtOhiw=;
	b=ELn/KuRVBYCieXj2DrBXbJ3FilwtT/MYYuXnQ+Ai/z+D7HaYm5BflnilYb7Ja7OUll5Z
	 50hbG+crZZbPZWhfO2MWnu+/pxGiH1nu1X1kYQjB+DsU6rG3gTJ+IxbWQGSgCYNyPYfFi
	 AHmjSe+qOtMeMCmUNxttv2f5Kzlkdmbbck/840rlVltMYrF567FkqDvOFH/kCVK3K0hQA
	 IGL9392eoFHWhvZjPfUMauRXUslhSAWvuaeW9G8/woHhYiQTOpIqbzKAiG/gZQz+oYoEx
	 r2JgLv4c+g/lUFVz6kD67H6E1FpLr5R26AS378fHGg3Tu6eR5uRO7/ZYWAeiugb+KwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cvjmUS+c;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369B9606A31D
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 17:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 369B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cvjmUS+c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797010768; x=1828546768;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=qmoOw7CLgvHOUNKxaAkL9B5TjPcJD+RStxfsCUtOhiw=;
  b=cvjmUS+cFI5vDgLcSTIlHP7Gi1GUBoHDDwn5+ENWFDaxaDegLNRtye3y
   z7yGj+StFOb4NBlLpundFwlz31Y+LtebghTeCrEqrUAJ3wA2yo3SHKpdW
   olSQ0rB6dphMLwkcjG+hotITz9QI0DSSiYZ4cDrWuHf5oe9XbyYFkwVgM
   9/K88B7L7NBd4v3Y7chYmmTE7apbMVZxmvpyDDp5yeGZxbR4BpbRgWv3s
   l5VSnTQ0Xppk7ZI9eNfDh1LXtbfoHzj71SvOI/Z5rl/PtG/1ITLbqtl5D
   Zh9/lyjj0CF/PUCIkrpuB4tuuDFjNxmX6eEinPgHHukCEpu85oMWTn8ca
   Q==;
X-CSE-ConnectionGUID: b2V82xWLSzOtTdjSiO/P3g==
X-CSE-MsgGUID: miTtP0CTTxOjEd5HjeJylg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5913670"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5913670"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:39:27 -0800
X-CSE-ConnectionGUID: k5FYvy4hQJqlNy/AOxzNng==
X-CSE-MsgGUID: ojgDcp6hRJqYoUzdFBqNlg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16122745"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa001.jf.intel.com with ESMTP; 11 Dec 2026 09:39:26 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 99BEC9B; Fri, 11 Dec 2026 18:39:24 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: [PATCH v4 1/4] gpio: Split fwnode_is_gpiochip() helper
Date: Fri, 11 Dec 2026 18:37:26 +0100
Message-ID: <20261211173923.1607892-2-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261211173923.1607892-1-andriy.shevchenko@linux.intel.com>
References: <20261211173923.1607892-1-andriy.shevchenko@linux.intel.com>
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

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 include/linux/gpio/driver.h | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/include/linux/gpio/driver.h b/include/linux/gpio/driver.h
index 37e552bab309..caea551802ad 100644
--- a/include/linux/gpio/driver.h
+++ b/include/linux/gpio/driver.h
@@ -890,9 +890,14 @@ static inline struct gpio_device *gpio_device_find_by_fwnode(const struct fwnode
 }
 #endif /* CONFIG_GPIOLIB */
 
+static inline bool fwnode_is_gpiochip(const struct fwnode_handle *fwnode)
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

