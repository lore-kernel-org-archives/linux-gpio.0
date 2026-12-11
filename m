Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010769;
	b=dUN1jzJNEIYoBbXXuPrfUAQmdXkQYi7Z+MQXfGBq7/VjUecgB6LRvKsZyo2baVsvRwlg
	 Ovy/FEqxIJtHYTYf1xOmvSJTvAVIaH2JPqXzn2oAa7Kfl3e7ltJN5Dgbj/GbC8CCs23Ep
	 SkfR+R7VVcYCLy/EiEIxSUGranBwNVGWH9pagf0uwR5Rjli4dL5pHYwyGQLrAZTTycBbL
	 4CU6KYQdJuNQEa892uAcvL1XtqA2B4N3g7UHdGqva1S7U6/Gi5NxnhSZnItQPnAubhHAT
	 8Jv6EEkzEDKukLFRqxB3B5CjxfbS/9XzmpdNCqkyagrLEvowIHjGYwg7a1wnOxbJFnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010769;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0xxRbkhARZkTSC5X1q7EFo83JQPKEC3xGg1TVNXT9hc=;
	b=szCeF2zxC8FmtstsfVlS18pTf+JcDrybUiGd3CoBmLYhoz954CKP01I85aTsgxzPZ7Pu
	 VGgYw5kORHDmI1ztjIgeEq9wqfJgYzAtjS03UbtEJPO8PshlB8tPbjq7rYDDcP6wq/mZZ
	 SpNm7+FkvI1reW9Y8tZvIl7TPKUsFnamM2KTIMcH2RZcm9sPOXpoymqR2z8nKnSmNDLzt
	 dzvEtx64u5T2PCaIIfutOoWTUAOFcZqSBycujd/Twy8XQRm98ry5BnJ4XZLtb8+sSK1BT
	 FpdvPYtKHXzq9KvgFrsmODQbrdh88NupqWbWTcRqvaNkEs0l/ITgENfODVz9bfIADfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PDL+WwRb;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626E5606A32E
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 17:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 626E5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PDL+WwRb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797010770; x=1828546770;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=0xxRbkhARZkTSC5X1q7EFo83JQPKEC3xGg1TVNXT9hc=;
  b=PDL+WwRbm+c/Mvc2eHnKvKLqB05SamXIBhUgfvkODN3Fg+H2+cdONEfz
   Jc9KL3uGsB3YgrCD53NvYK7qudmQnZN2fT5f2DhvXA7pLzsphVBOwdQb7
   nXk3db91SHJogyx+PB/13Abk8xMWs5d5TFX49WwrEuylnIJfConDKZRT/
   Fm1Hf/mhOsex/u8UjTHroU9xtxuEwyt+e5nwr3HHfb2iEOw8OueY2te9L
   FceMUE2WkykoXgjGTBnhhpTWKFF/op0zOudRv1H3HAYz2X6HYmAC7d5mw
   J+GLs1PWn1K3vsP7zyfIZ/ggRSJ6x0khPuJ/8oAWRGXXGhV1q23oGi9tI
   g==;
X-CSE-ConnectionGUID: 8Eut4VAoSqiGnq2Ed/bLLg==
X-CSE-MsgGUID: A9J2k2rUQTq8z7vnZkpLxA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5943906"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5943906"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:39:28 -0800
X-CSE-ConnectionGUID: umysFSjSQayhbil20udlig==
X-CSE-MsgGUID: nKqIfnBoTDaNGpXJOYF6sg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15881758"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa006.jf.intel.com with ESMTP; 11 Dec 2026 09:39:26 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 96D5099; Fri, 11 Dec 2026 18:39:24 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: [PATCH v4 0/4] gpio: Unify the GPIO controller node check
Date: Fri, 11 Dec 2026 18:37:25 +0100
Message-ID: <20261211173923.1607892-1-andriy.shevchenko@linux.intel.com>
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

Changelog v4:
- made parameter const (Sashiko)
- followed cleanup.h recommendations (Jonathan, Sashiko)

v3: <20261210093024.842770-1-andriy.shevchenko@linux.intel.com>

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

