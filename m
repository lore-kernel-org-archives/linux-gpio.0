Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755458;
	b=hKXe9v5oNwjYdxhQWQEzVKBran8HKhYHUrJfWHW2JyvXWB6GMqy1QpEo8kyR8aRtyeUv
	 PRI8Hr1y1Y0ka50L/2KMUQAEcbik/qcrQlNGAJo46aGBAjb7r1enFaVl0nBgGeoqjVYF3
	 fwJjPNZAyIYYo42Ws0bBdA0rQhM9eI6eJEw3jytDlxxpLBcb3rdsRMdAGTfKlL+jf0uJn
	 3csGCpvwNjJWI3YJeXRSHM0SHggUqNTRmqmZW45muXpUCduxhhFYH6cg2LWYVS6NPb7Cy
	 sU0iQP4ISfSKu3p9R5wIrAsA0FpaJGDC7BLUqJRUPCi6Luu3LInzZqNLoSNPHRN0n2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755458;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XDv4s2fQ95+bfikHMkJRYkmyiZ8iPQo5RBMKOvFN/wk=;
	b=R39+ecLDeD+JebQQwxeeVjx6QtnAYNzrasHqAz8nLTVjPzO1Jy3zZAAIxchcD1hZDSmj
	 yNBFLEhtIaBjnr/gdaqcjg1VCNnASmo2p0ukhG1NCw/XWhl7ospuW2tVt1u5A/6iILHyj
	 ohWeyWjbDUkTZeVMNB4lB8Bzys5MRFuVBXBb8HLgc4+5SaG+m/C/0Lxa7wziWIFleF+fp
	 r/pcWQsB0tiCxfwM++zK3MiR4BPVhHr8RQchCXSTXB6qqz5aEyHidURNviT9eK2ygr7ga
	 PhqO66123RauueTl1REcQchenX2tApdvvGahWd30sBkdCEP8n2MUurgO+z7QVsjbGQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CkNvmeVZ;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 603EC606A335
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 18:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 603EC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CkNvmeVZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796755459; x=1828291459;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=XDv4s2fQ95+bfikHMkJRYkmyiZ8iPQo5RBMKOvFN/wk=;
  b=CkNvmeVZPG1vuKvCuTMWe8yUEuUIRAgJ6MrmFa9Ldu47PU/VOomn7cwx
   Gf/xZgHeHwDz9E9cPw7UwPYqMaGqGgmIpxcJ865+U6+VB+tDrf8c6rGot
   93+P0RzpJvW8XTok/ANxq3FcB96KGRq7/LYZ+R7iaINRHXPc/I4hJo2l1
   84Ml0vvLodAvTxbz+5bwDvFFT9KQHLbiB85cgfJWmNkTSnXtx6w/zSPEl
   GT/GkAgY+QlBvkqk3kjYexrwNsxjgf17KVHIp2zmWpxD1Ej/kmfryK5lV
   zjO3IJOwILiE8VjtzvYV5iLtNzVE7zmrGfmmxFbA5w40SM9G7AvMoAOzC
   A==;
X-CSE-ConnectionGUID: FYWvp9A1RuSgtqZ67OECyw==
X-CSE-MsgGUID: AlJ8pRalRumeeXCw9Fmg6A==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5617318"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5617318"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 10:44:17 -0800
X-CSE-ConnectionGUID: RBL5+17fSLWtG8BCL2qM4g==
X-CSE-MsgGUID: XbwgSXJFSn+J+ZDBMp7wow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15372663"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa007.fm.intel.com with ESMTP; 08 Dec 2026 10:44:14 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 8E0A799; Tue, 08 Dec 2026 19:44:13 +0100 (CET)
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
Subject: [PATCH v2 0/4] gpio: Unify the GPIO controller node check
Date: Tue,  8 Dec 2026 19:35:09 +0100
Message-ID: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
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

-- 
2.50.1

