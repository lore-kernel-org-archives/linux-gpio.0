Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895031;
	b=w9DcVkKoVDFa+hLmiy9gIEjI0arjAZWc/LLgm4R/AZ+wdKgEZNiIRE67ycCQ0Wf65P1a
	 d1cYY14ChBEOTMFfJ/PHu1w/dpPBXXS80CwiwUyJsmdkwN4e/MNUvfSF2EMnZaO0YJsrv
	 dL80LEmxy2Igw/vXqQ+jZ2Od7orTMVn0KZkXCRwiLVsH28E0koAJeVtY96wDwT1ebc0h8
	 gN4TVOBf2UAJERCqFIcLqE65PHjse3lfmq1XaxjVFylUmUeTOrnyLwWjitIsrQYZE8btx
	 XTjBWinm63CGDIfPuxAneyEKtGwSYL0iAl+kJCLagNc9v18SwMzxfZjGG8Ho3p+CYuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895031;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tb+CjTRqWnaTsfFlgQGlHgjFI2cydf5mVYZeVLVsvH8=;
	b=ku72lYLarZYJxaew0iSi69FwqG8djnspQqJWHlQ5IU1TCjzpuPgsjO4QhcfBqFv/6PLW
	 ldSuxc+m+cwKKxMzXvrq7YSI8TeERQAWPjtDcQQZduWeOErh0XhDCN000oNTRR1M14rCo
	 RssJxQ2W//GZ/hxOozzgz6mz9ChOZTWKLNXsSm3qaIMYeaJA9bjwqUMHEseAgww1bUUIg
	 78fr/P3FYKCwQIn3O+ZBGSFOxignP97EkFzOAR+bT5cxd3k4Y9i2CVnUWv3iLWtqPZZpH
	 qK18o7w7Hp0HctphPX2cOkpi1ZfxbVrKkGYT5kBGOpGF7FOFKeCljcB2jNPOp1vHRMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WgEyETj6;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF64606A327
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 09:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FF64606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WgEyETj6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796895030; x=1828431030;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=o85+ANxnIStSV8dke64EVH08vm3QSkeSMLAYU+OXIu4=;
  b=WgEyETj6E9rGD2cpOFl8gP9pMOUYy14w3WzIkwTryJcZXhDHwO7UJ/7E
   oEbKdkiaWpz5gnsX/Y7QT0A/PSkDrBRHX/FqyKoHYwAB4TzKt2WVifO9k
   IkloIio1vAgVicHQPhc1cETQepyKxvnVrrTHgXdBtnwORrded1YaLdkSX
   jbMWIkOfUtb8jWdB6cUPrmTe6FajBLOhoojf71t12eZn2ZIKIzdsJ7mac
   IZx1b1MV+vppiGyl6Ru9Eu/fk9iY/hmOxXYR9xBAddbYRtmgMLgYcIrXG
   MD6oq2vsfihXSrImZxUB2BweLyA7fmvLQe8lW0Gkafe4m+kmJVD+xaBMT
   g==;
X-CSE-ConnectionGUID: 06xAmYRsTySrBW03WfidxQ==
X-CSE-MsgGUID: MCYi1UHKQ5i20tKFza3jlA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="360693"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="360693"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:30:29 -0800
X-CSE-ConnectionGUID: xb5vlAO6T6GLK0v8Hh3vwg==
X-CSE-MsgGUID: +KR5Kd5BTseTuBDZVT9s1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15652411"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa008.fm.intel.com with ESMTP; 10 Dec 2026 01:30:27 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id D45C89B; Thu, 10 Dec 2026 10:30:25 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: [PATCH v3 0/4] gpio: Unify the GPIO controller node check
Date: Thu, 10 Dec 2026 10:06:07 +0100
Message-ID: <20261210093024.842770-1-andriy.shevchenko@linux.intel.com>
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

There are handful of drivers perform the same check in different variations
over and over with a potential to make subtle mistakes. Unify the check by
providing a new helper and convert a few users as an example.

Changelog v3:
- resent to restart Sashiko (Roman, is there any way to do that via Web?)
- added --base

v2: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>

Changelog v2:
- fixed typo in a new helper (LKP)
- fixed OF node cleanup in gpiolib-shared
- collected Linus' tag
- based on previous patch against gpiolib-shared
https://lore.kernel.org/r/20261208171828.403210-1-andriy.shevchenko@linux.intel.com

v1: <20260824074427.3226457-1-andriy.shevchenko@linux.intel.com>

Cc: Roman Gushchin <roman.gushchin@linux.dev>

Andy Shevchenko (4):
  gpio: Split fwnode_is_gpiochip() helper
  gpio: shared: Replace open coded fwnode_is_gpiochip()
  pinctrl: ma35: Replace open coded fwnode_is_gpiochip()
  pinctrl: pistachio: Replace open coded fwnode_is_gpiochip()

 drivers/gpio/gpiolib-shared.c          | 9 +++------
 drivers/pinctrl/nuvoton/pinctrl-ma35.c | 4 ++--
 drivers/pinctrl/pinctrl-pistachio.c    | 2 +-
 include/linux/gpio/driver.h            | 7 ++++++-
 4 files changed, 12 insertions(+), 10 deletions(-)


base-commit: 7da9712c2b3ccf28eb0775bb21370fd9cee6d243
-- 
2.50.1

