Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010769;
	b=KwqUeGrAB6iCn0UYfE57StbT7N6KispUOMe8Cz7yJk38yS9lpGo1U3+/riWIe3IIYJuw
	 znCrLKe33WDEda9mS9hLo2VdwMFKlEBLMvgEgAodPNh+O7pKxW8m4MZvQ7x3l9DzbF3yl
	 bjFb8nGSjk/D8CBXy9CoEXej9221qdot161PVRqJLlP0I0nYE+dBthRwhrMshfzaHqVrx
	 pwhFx6NvDuHu56eHUJaLWY0LGdtv2s1C05yUaRPCWEaY4KIDkdfDwJtO5O+8DSiGyXNTG
	 JUpcMC/9LPJv1bAEXkwXzeeBkYkdaYdAaYRKNwnlY+N/FK9NJLRJBCjNez1skm1DlNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010769;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MngFOE09pQTx95vcsxU71mSH35h+tMJXa9YK0TCvsxo=;
	b=L3cMI0AnRRJ3OnVLUuixSl8EAgSzX12Eu/lGuJ74uplkQVqcPWrIECq2iJOjutpeiYAp
	 pnak3fhQZzxIU6mTRYtYk7PCgDpDfTb8VH18MSzT0pPvrx39/xFEH4vH75uOKSF9s1Ozo
	 hstxviqBMDiqMZ8hiyxw9a0Vrze7RKB0fRHzWCxGgEGHQQ0SNdxagh0aeC++W9TmhJZD+
	 BcsZfj9o6jwkSu8ZrOtQhN4u+jpu1TZXZJUKe5Lc07UNJQ/KlL14a4m+OKEl2fEOJJVB7
	 +aKN+YfCzZCG8jkVdSYtjLuulcaKYFySntpgzS69ZqRDQdkcu7JAwsFBvS773UKi9Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NHXdK85R;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F1E606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 17:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35F1E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NHXdK85R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797010768; x=1828546768;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=MngFOE09pQTx95vcsxU71mSH35h+tMJXa9YK0TCvsxo=;
  b=NHXdK85R3pdOWBIuLhHQ4vAS1sTJDIMpVhREwQYmuq072nhc4ieKGOLB
   8LV5qdg4rZ8YnsVtXWiBjvNc15tZ/HWJpn8VxNV+2kCFmyak2WifV0qqD
   QTrr791xPkkxPuKce9pguTjLyB6iTWVPBY84PIOsR6FcRrewfGJpcpQxk
   2J+brTVgXN7NSX8RTiL0AgkAKE89Pu9qGCteuD4vvUbVCCBpTlYuyNr5A
   mcdAhCvNBF9b1d/aEqPFMTGX/2KYovxcujXZlXNRZ+JrqoXBM0zFEuNqx
   b/stmLGjDRVvNsMmSJBdqCQkt6JHvuLA2wsOGUt+1oOlYV5zgpFoX9oMC
   w==;
X-CSE-ConnectionGUID: OUe7NJ9EQSu2wsubiCdu/A==
X-CSE-MsgGUID: Pd+s6dI5SpC89iNk6ycMDA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5943910"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5943910"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:39:28 -0800
X-CSE-ConnectionGUID: chWq/+6HRCyZRBVz4G1xcg==
X-CSE-MsgGUID: /nmgpqNuR0K2ZHr4NH9cRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15881759"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa006.jf.intel.com with ESMTP; 11 Dec 2026 09:39:26 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 9E3219D; Fri, 11 Dec 2026 18:39:24 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: [PATCH v4 2/4] gpio: shared: Replace open coded fwnode_is_gpiochip()
Date: Fri, 11 Dec 2026 18:37:27 +0100
Message-ID: <20261211173923.1607892-3-andriy.shevchenko@linux.intel.com>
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
 drivers/gpio/gpiolib-shared.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
index 7625f0ba1683..8736045ef551 100644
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
@@ -187,7 +186,6 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 			continue;
 
 		for (i = 0; i < count; i++) {
-			struct device_node *np __free(device_node) = NULL;
 			char *con_id __free(kfree) = NULL;
 			struct fwnode_handle *curr_fwnode;
 
@@ -197,9 +195,9 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 			if (ret)
 				continue;
 
-			np = args.np;
-
-			if (!of_property_present(np, "gpio-controller"))
+			struct fwnode_handle __free(fwnode_handle) *fwnode =
+				of_fwnode_handle(args.np);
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

