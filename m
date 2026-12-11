Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010769;
	b=aQpiVZJ07RfRb6WiCEggsFsbDLhz6h6kPD/YNyYYDeuGNydeRWpgP4cii6j+KN14SICu
	 IJvxXsg2R6DIsuj5cnvVp+jJ+y2dg3iZUGuX9ExYyOdSMDZWBY1ydvfJUy9vfUIiRumbg
	 e+UGieY8kOg/EZcmNwLj2wsFhbcu26qbLLtJilQwfDpf4jaFjRHdH6zGrXVSezbJkXoNc
	 xUkyJoAjtXA5LG6ccqwYWTsTvu2S34njKRRDCkFMt0XInFmc5cGlPUVTNSKNkfhDBfAIX
	 qy+626nT+4O1DubuspKYaXaMK2vh3BgHhy9A6/hRP8DpsW/yvM8aKK0CmK0a9Hy68Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010769;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qFDahaihMxA85TCpm8HCAHP2ePuk75syfUsjrZb8+34=;
	b=JyYRUwJzN38hUqo06r4a4wg2BvijpRcdxME5lGITKpDh+rAAoiOCu4JlNN5Onri1engz
	 ZszAWAlx1PHvN+RQiT/0MPvG4HHAEBGMfVdNSRaKl5gQNfOBB9ELTfPGnXRfZK6CbABOR
	 YMNKlSfTLHQ44+hfG1sj2WpsjwPoFqXicgykzo4zP7zr6MAPhIoywxf12p07aHhpfR6pE
	 O4lJNKAijFgcCwl33BtL7qyb+y//DBFaOewfAn+N/F2YrCfi/tOFfRjcrvtN3ivY6LeBx
	 sWEROA4E/qj7ZsyTfIFYDzFgDo6ajHQSAUKeMbk0jzsGFqtd7GRmTlCOAc9vrllOBlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YlmHgNRI;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E51606A32F
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 17:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E51606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YlmHgNRI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797010770; x=1828546770;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=qFDahaihMxA85TCpm8HCAHP2ePuk75syfUsjrZb8+34=;
  b=YlmHgNRIhok49ei1oPw7Bjc5j3UpFM2bBa3Y66UkxQaMJlGr8lNMPlcA
   fk786VCl2IRziRZz7Ppff9k8Kmn8qLlMm2s6ZaLeh+AE+jgbQAwrc27gH
   alIpMad9EhMNZypkSfvakddwKpxR9GCIfkGzTeEziWy1Cw+LH0syJzU0p
   kCz1o5AwMRsMciodvfcye7gfkTSWPsgIweQtLLtBn984eOIChZH5hRCdH
   6QsbQEtvIa01ubdKxVQtXA/JJGhz957hQnnuysl4qGXe87r82C/R6FCAt
   xxh377cbXyljxH5dA/mAj+8ykZ3uzxj9I/MLiSsK0El8cjaQVEEalRv8s
   w==;
X-CSE-ConnectionGUID: 2mqxHkPMSwy0iWEZI4BLVw==
X-CSE-MsgGUID: wagAjq8JQKafOexjE8QRCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5943915"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5943915"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:39:28 -0800
X-CSE-ConnectionGUID: VeOkkymaRbeMaTNgOA4HRw==
X-CSE-MsgGUID: CcG4gEstQtOrBx74AYUaQg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15881760"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa006.jf.intel.com with ESMTP; 11 Dec 2026 09:39:26 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id A72B8A1; Fri, 11 Dec 2026 18:39:24 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: [PATCH v4 4/4] pinctrl: pistachio: Replace open coded fwnode_is_gpiochip()
Date: Fri, 11 Dec 2026 18:37:29 +0100
Message-ID: <20261211173923.1607892-5-andriy.shevchenko@linux.intel.com>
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

Since GPIOLIB provides a helper, no need to open code it, hence
replace that piece by fwnode_is_gpiochip().

Reviewed-by: Linus Walleij <linusw@kernel.org>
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

