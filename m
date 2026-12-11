Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010769;
	b=u08xLwmnROQfRxtC99HJQXsg5Uqj5j3g713CvkBZDWj27TEvs7nupGU7szs9P6D1u3lG
	 FpQqQQKuycXeso7sjl4x57Pad2g1JXFqSLOPdiK8WWt8/3TL8rELK9Yor+QbxKdBHUcx+
	 II6t+yJxRLlddL1op2RqAJbce/yW8SAOBjuRYuppmXAEo/lKnTphV9OfQOrzcctKbFopx
	 aMHKQu63PkcKIzz6urXLz+7iHowDVkXO1yXNeYxzzFEzgCORD0cZ1+tHpTs11fp1OfSHd
	 XuYL8QXpckJ3Mzln0V/R21LGVpk4MVGDYKGxdcDw8XDJu3/i/jC6iPuGyqApArh5VRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010769;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ScSOW96WF6xZTRvuXk2ht+BnCvlkHVHwh9YVvpp1JeE=;
	b=pNCu9nV7OVg38qNAQd6HSClkmsR7IkczrRfw6lIcb8dvuwwpFI3tGb6H0mTLP1pbHuuN
	 Uk2Npr1tO8qJDdGkvkeJffmDji7E9g1a1Zkp+XJqetPPcOnW52Jl75piY9GqcoQwiOjf4
	 cPW8S66gZNf7DCpcXDVq9nxtPYB5+y3QFRw2pEmeayQdjagjPQHbGZKbfFBJ6jxtNb0aE
	 p01Gbdiv3/33Rdl9CVGQe4kVcq9UH3tBKJUIP3PZO+tRd40TZfUrAvpeH5/r5lyY6cf6L
	 qk5VY2pn+smayhTsEJyIENPZ15l9wHIGnwpW1ZjTYMukOrI6OyBRz0VuK2kf198FsmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="FkVj/1us";
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E556606A327
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 17:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E556606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FkVj/1us
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797010769; x=1828546769;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ScSOW96WF6xZTRvuXk2ht+BnCvlkHVHwh9YVvpp1JeE=;
  b=FkVj/1usBjGuzyMHg13eeaCl1yW0Zzo2R4vVmpLA1INIJx+7uNsqke9J
   IBYqBLlhNs97K2frfV1HjGWPsu3+YLTLB45wiE/JCaUK1hD1hLAZuX84E
   3E4+GQsoeb2OMYpWrGw3Ym5yQev9Q0alUyT3luXARPBQuq9BpbP8OfEd8
   gTNsPOaHNL5/Rxz+IxUD7y00mAd8XkvAcM7PR6vd4NoadXddEKFWZDq73
   2yjSkNiXFpKdZia4rSy/AbDoRUuGLU9jBMWT47O5TGrmQWYBkaL6XAhDh
   vgDeTHyaq4MHJPVUuxlSdBygspLI2KSZzBq5XB3s7VfbFLtW45FvhXP44
   g==;
X-CSE-ConnectionGUID: krJpJohdR6Svf80wCWp/Dw==
X-CSE-MsgGUID: OCW8qPaCRFimnI6MYU1QJA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5913675"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5913675"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:39:27 -0800
X-CSE-ConnectionGUID: P8qBdEwGQ6iL7bV6kpe8Og==
X-CSE-MsgGUID: aDd8cEDmQSStQwdGWmO/aA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16122746"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa001.jf.intel.com with ESMTP; 11 Dec 2026 09:39:26 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id A2E399E; Fri, 11 Dec 2026 18:39:24 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: [PATCH v4 3/4] pinctrl: ma35: Replace open coded fwnode_is_gpiochip()
Date: Fri, 11 Dec 2026 18:37:28 +0100
Message-ID: <20261211173923.1607892-4-andriy.shevchenko@linux.intel.com>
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

