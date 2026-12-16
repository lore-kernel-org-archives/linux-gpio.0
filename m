Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411918;
	b=nCJ7gvWrdhsbu730QKoXUj10TGYIXLqKbjNIliupwJ2fv5abHVAWFAolTLID3m7UWVi4
	 j7ZpkLMATTnC1g660hK0613I7hZ0sWRkhfFO5BWaVF9/9k3SE+9KEFscqRRt/V7NmieE8
	 lZEdXMLDg4nAy3EI0VjN65p/FRGViPktI0IZtL3Z+KdtOEY66WqHZbWfdh0FWnh4nIpEO
	 J091rV8LTq9C5vjb89PPnYdobIZEQ0bRyWHvrNk6aXeXI3BeNh0dTmhy1/+kAGT9zQptY
	 TxFboCLuecyCfacKm4D6jG6ALWh2gcEVb9ZS1Ef/qv9RhFKyfvFBE/1upxucx84Xg4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411918;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Organization;
	bh=HB78ILUkX/jar+6hy5qVw0047iKUe/2wN630nerWcbg=;
	b=1Mc6IVLqf3bUoJhwdJKb3baQCxMx6YO/gew/auDzHrLtfEqJwG9DAwoB5eVGtRLQT9p9
	 zfX9YKjVToMlgp7chhjahlQUydMzK+VyT2M/TlL3BirXkbGcwVVp4h+ri26mL68HPwFs7
	 z5NS7uk/7VMc6goq5TDVl371Mc0x7c9ZlBa+ldKkPo3cwuELFyuJ+Z3o8epYIEN3Jhxwe
	 w32vg9cu9eZ99SoMTteLjQaid+jzPwk1eBVnwb1ZIzVZ8MmOBmjwmL9nPnNSy+dpB22zP
	 tWRzP1EVW8P46t0L3ndhQX4Bqc/dZOAKjnd84g/U6zPQ0GTqWmYN1G225BNr3PYHs5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PpnCis7S;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 719A4606A320
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 09:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 719A4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PpnCis7S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797411918; x=1828947918;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=HB78ILUkX/jar+6hy5qVw0047iKUe/2wN630nerWcbg=;
  b=PpnCis7S6xuxGLeQaVlpC96blGY+Atx6nqobfEVid3d8lECbXSnPZzfJ
   3PsUaipnn4JzPiBJWPRS1SgDUrpy13ojKeTXl1o0b8jQIUMD6YItgU4R2
   iN9j2jiMw+aNxOi88oKIvBCi7TJmJ9vNShfqwlq/SC5jcDh2XBfoeTarY
   TFTXQUAehbEGr1hNVZ19rnvkT9WUxzLzJondsmAA6gS22VfVKxaNoGD9c
   NTvzTvvYP6csdEUxF321/TTBMnDRQjAJDAMFeHwjMEjBi755ekvO9JJUi
   OSFmFZVdhSpzuG7rKYJ2m7U6lPJhgn4kg1X4TEL2ioNbGjId2Mvgyb5me
   Q==;
X-CSE-ConnectionGUID: pa6dtE7wS0uqVIERWXjzgA==
X-CSE-MsgGUID: hIAkZdgITFSuKQ2nzycxfQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6621134"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6621134"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 01:05:17 -0800
X-CSE-ConnectionGUID: DkHszY1URtyAY+FfFHhwtw==
X-CSE-MsgGUID: Qjh52ptTQq2Bf+ozAXr6YQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17447771"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa001.jf.intel.com with ESMTP; 16 Dec 2026 01:05:16 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 3207F99; Wed, 16 Dec 2026 10:05:15 +0100 (CET)
Date: Wed, 16 Dec 2026 10:05:15 +0100
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Linux pin control <linux-gpio@vger.kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Andy Shevchenko <andy@kernel.org>
Subject: [GIT PULL] intel-pinctrl for 7.5-1 (take 2)
Message-ID: <ayJUS4GXFLCTinHc@black.igk.intel.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: Intel Finland Oy - BIC 0357606-4 - Westendinkatu 7, 02160 Espoo

Hi Linux pin control  maintainers,

A set of fixes, cleanups, and extensions for Intel pin control drivers.
The lot was at least a few days in Linux Next without reported regressions.
Please, pull for v7.5-rc1.

Thanks,

With Best Regards,
Andy Shevchenko

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/pinctrl/intel.git tags/intel-pinctrl-v7.5-1

for you to fetch changes up to 7f53e2ec00b6f0aa95a6771201b0884fbe84564d:

  pinctrl: intel: Restore HOSTSW_OWN of IRQ-locked GPIO lines on resume (2026-12-16 09:41:01 +0100)

----------------------------------------------------------------
intel-pinctrl for v7.5-1

* Update base clock for PWM feature
* Restore ownership of pads to keep touchpad working in some cases
* Prevent interrupt storms at boot time by clearing status earlier
* Add necessary pin groups to some drivers to support variety of UP boards
* Miscellaneous cleanups
* Update Intel pin control driver maintainers

----------------------------------------------------------------
Andy Shevchenko (3):
      pinctrl: intel: Refactor intel_gpio_add_pin_ranges() to make it shorter
      pinctrl: intel: define iterator variables inside for-loop
      pinctrl: intel: Update the base clock for PWM

Gary Wang (3):
      pinctrl: tigerlake: add ish_uart0 groups and functions for INTC1055
      pinctrl: meteorlake: add some groups and functions for INTC105E
      pinctrl: alderlake: add some groups and functions for INTC1057

Mateus Seiboth (1):
      pinctrl: intel: Restore HOSTSW_OWN of IRQ-locked GPIO lines on resume

Mika Westerberg (1):
      MAINTAINERS: Remove me as maintainer of Intel pinctrl drivers

Peng Fan (1):
      pinctrl: intel: Convert to subsys_platform_driver()

Timur Mirzoev (1):
      pinctrl: intel: Mask and clear interrupts before requesting the IRQ

 MAINTAINERS                                  |  1 -
 drivers/pinctrl/intel/pinctrl-alderlake.c    | 40 ++++++++++++++
 drivers/pinctrl/intel/pinctrl-broxton.c      | 13 +----
 drivers/pinctrl/intel/pinctrl-cedarfork.c    | 13 +----
 drivers/pinctrl/intel/pinctrl-cherryview.c   | 13 +----
 drivers/pinctrl/intel/pinctrl-denverton.c    | 13 +----
 drivers/pinctrl/intel/pinctrl-geminilake.c   | 13 +----
 drivers/pinctrl/intel/pinctrl-intel.c        | 83 +++++++++++++---------------
 drivers/pinctrl/intel/pinctrl-lynxpoint.c    | 13 +----
 drivers/pinctrl/intel/pinctrl-merrifield.c   | 13 +----
 drivers/pinctrl/intel/pinctrl-meteorlake.c   | 32 +++++++++++
 drivers/pinctrl/intel/pinctrl-moorefield.c   | 13 +----
 drivers/pinctrl/intel/pinctrl-sunrisepoint.c | 13 +----
 drivers/pinctrl/intel/pinctrl-tigerlake.c    |  4 ++
 14 files changed, 124 insertions(+), 153 deletions(-)

-- 
With Best Regards,
Andy Shevchenko


