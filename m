Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750313;
	b=vzhqNdc28LK2jjUtnJw4vtBMQ+sNf14S/bXnTgJxt6lwuo7tdUeF1iom16bLcGIhn6OJ
	 YtzKUfHbb4pImOa9BP2GH9b+AQiK/V9RgvcZixLpcqnwb+j0HMCRE2wh5SwBIhUeZgJT2
	 WMizLz/VAgdDs53JBsH1eN+C6vvICWy4Z5wMh06i45xcLKT+tdidJQxA8NWI3yxAJdzQL
	 MzrMqa6/MHCTiP5iIIIPf4BEK30xRB+iQI/LBum+vEIj5D+4nCEJXmMn7pEZuyPjV0cWX
	 oSOfwdl+QQ61rmyBohN2h3HW6j4KdW8BrdhSuItIUXEO5EgaQuEp6S6R09pPcIeImGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750313;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nCtH6i4yxi4ot0dkwWqAeTD3+H27KtwtvrdxoI0XONo=;
	b=YGDvRPBXhwud5DAiSsn+HbZR2vOmlOIbJEPQahUs6eYWuSVeyOOOLc4SauhuyInz5Gfg
	 1BuGu36JxdqQ2eNTg6fi1/JcS3q1//pbCBhjbgOBtl1gVeRSDZuwTObxcOjlQU+VsT13K
	 wLvVcjMj0QlXMI4oiHqQ5Ke+UENFWss6IxPiICqC1NgF14VOLjZiTwdVjs1B39RZaLaOM
	 xno+pBxNGOpCSw/kkmz+28fOf9HvZCHCLO9IIdNdVk2SqCaANNb6HITLlgTX68rfNHovn
	 waK4Dhs4SfcR45rkNhjqCLCFUFkrrwBfCLp5sMzm/NHSfusJfTVvl6Yvt7KRlUMY0UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QyER5GSz;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACBB606A31D
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 17:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACBB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QyER5GSz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796750313; x=1828286313;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=nCtH6i4yxi4ot0dkwWqAeTD3+H27KtwtvrdxoI0XONo=;
  b=QyER5GSzSaPIrlvd4ANW6ejTEntyQqfODLs1v5VycA2mNRww8uKrlRln
   Mhb2/y24gBjkmwKUiPB5RcQRSQmSD2hy/msW6qGSyhXdsPjr3ggIg0K0D
   6ElRlo1kbJ8J4ROWBCE5xE8pr0dpPHoMrIOsPtbpepygCkAovW0KqJs0/
   d25edMPb+49UjIA1YHVMA4PYfbbPRCEGpmuAEUBGdarWQQcTcTOhDw8dD
   5L7ei2JFNixfYOFVkEf6kdBZdpvfloyAmJHXLtz3Yesa7923joCQxNxMh
   D1bV6fncQxAM99SYReMLX5jlHZIsHfhOryC+uVDcVhN6LYZdOEpmwJ+9T
   A==;
X-CSE-ConnectionGUID: ppBaLQsGQsiPuQu9WpiPYA==
X-CSE-MsgGUID: pEGpQWXHSS2ypXK9awm0mA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5746933"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5746933"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:18:33 -0800
X-CSE-ConnectionGUID: 6pLhgki2Q/6dPJIcduuioA==
X-CSE-MsgGUID: pTFdJDRCQ4K5gY+Gkr7Sbg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="6533912"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa010.jf.intel.com with ESMTP; 08 Dec 2026 09:18:32 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 44A0099; Tue, 08 Dec 2026 18:18:30 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: [PATCH v2 1/1] gpio: shared: Don't define variable in the middle of the code
Date: Tue,  8 Dec 2026 18:17:56 +0100
Message-ID: <20261208171828.403210-1-andriy.shevchenko@linux.intel.com>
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

While the C11 allows us to define variables in the code, we do not
do this style (see more at [1]). Move the declaration to the top of
the function.

Link: https://lore.kernel.org/lkml/58fd478f408a34b578ee8d949c5c4b4da4d4f41d.camel@HansenPartnership.com/ [1]
Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---

v2: rebased on top of gpio/for-next (Bart), fixed prefix (Bart)

 drivers/gpio/gpiolib-shared.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
index 7f8b31ce4b9e..73ffa4418396 100644
--- a/drivers/gpio/gpiolib-shared.c
+++ b/drivers/gpio/gpiolib-shared.c
@@ -191,6 +191,7 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 		for (i = 0; i < count; i++) {
 			struct device_node *np __free(device_node) = NULL;
 			char *con_id __free(kfree) = NULL;
+			struct fwnode_handle *curr_fwnode;
 
 			ret = of_parse_phandle_with_args(curr, prop->name,
 							 "#gpio-cells", i,
@@ -256,8 +257,7 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 				con_id[con_id_len - suffix_len] = '\0';
 			}
 
-			struct fwnode_handle *curr_fwnode =
-				fwnode_handle_get(of_fwnode_handle(curr));
+			curr_fwnode = fwnode_handle_get(of_fwnode_handle(curr));
 			ref = gpio_shared_make_ref(curr_fwnode, con_id, args.args[1]);
 			if (!ref) {
 				fwnode_handle_put(curr_fwnode);
-- 
2.50.1

