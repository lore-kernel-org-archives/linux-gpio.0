Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383808;
	b=BH0SAKVh4lxc9uR+QAy1jeTDY3xKd5zgXrGXjQAnM+P9xen0dsl760eaRo2brGV0M36D
	 iiv7jo+W0egqRLM36LHUv7VaQ2F5V8lz0ubIcYjofwCbw5tt7TOwYJXi/ShjN7t4rnIKP
	 pvV5+mFrnYxmTOf/m5EhT+p8e8K+DiBmoaKar7C3SWHUUj5uldRACXi+/mBXBC7FURC7Y
	 AR1B0ZlfdnubFKWPEuFHSxB1mIIW4kpgrPAC+Q49Sx1tHhA+lelcdb8ujlbeIlRHPsObr
	 cdfT1/MXTYtBIFy5AbUhat65Q63hphsAFKQGwGov/rlgoXuWNJgEu1/3hzOub2q2Tsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383808;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Organization;
	bh=r/ebsfQFj3U5pGFjuPQp5nTOqioZlu4RwH3qWCudlg8=;
	b=cEnGObTzg0gF+pUqonR2bCE4fhWOPYtMty5emGJt6O3b5X8gM7CHEpQ2o41ITB2tUt9N
	 8LHIvrOnjff94cY1AIYmHFi2bPdSFtyxwBrIdkKG6II0hGfVbr7oVtsJUuX5o8/z2r8F4
	 yzfDh+Wjss/RnfgHoNQU/B5DTo6Nf+bK4T7Ldmr9oWWUB4ZGJ2nQXDBY9qKutxDfpPLLu
	 3sWZZUvXro/t+FBgERnzgPl98PcXmyZRco4f60oDcSaAaBMcCNrXa2wKpFkdpnHvUNKDw
	 u5Wvr+2He/RhcmRXZdDG7RM9ypHy014Or4vO8RGj2MsExr6IsecYLQmKmgzpghgzQ+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Su1+URNq;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80338606A31D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 01:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80338606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Su1+URNq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797383808; x=1828919808;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=r/ebsfQFj3U5pGFjuPQp5nTOqioZlu4RwH3qWCudlg8=;
  b=Su1+URNqWsPrfUIt0SAXF6Dp6XehsbtmwO3FMKL26XpQMM4+Gxwvvbna
   U8sd+tPG4lxbiLvx08zaoCdyrMj2iXU3loVI/I36hr1Erh8qjaaswkdiz
   kp3WGTz8j8EHadlEtYveQAO08gpQQongEx4OPv+OJlnisvlxESpgkC/VR
   Jj/rEcnZKYevf4Jk3f++k/FuRD2vwiE04DArsqlHW3aYe34/IBHnmBnzO
   q7n2oFCvDj+qeKNVzUC9U5J3V2grUoke3yqWbtskZc8CHaU2E+kYAmFmY
   57UG6RW6la4SC2xNrDDoG/un12l/gCFXmQGFPnU6Q+bGHOx7j1/R4WRvK
   w==;
X-CSE-ConnectionGUID: GcDFqM/RQJy3HCLDWYosjQ==
X-CSE-MsgGUID: yo3SazOHTWyJlLOwGcoqbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6320511"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6320511"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:16:32 -0800
X-CSE-ConnectionGUID: hb2uu1b7TKSTYpNNvsIelw==
X-CSE-MsgGUID: NUEliipQSPaN7qieYuozgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17391267"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa007.fm.intel.com with ESMTP; 15 Dec 2026 17:16:30 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id D6B8E99; Wed, 16 Dec 2026 02:16:29 +0100 (CET)
Date: Wed, 16 Dec 2026 02:16:29 +0100
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Linux pin control <linux-gpio@vger.kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Andy Shevchenko <andy@kernel.org>
Subject: [GIT PULL] intel-pinctrl for 7.5-1
Message-ID: <ayHmbdQaROHmxDx2@black.igk.intel.com>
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

for you to fetch changes up to 94849e2fd360d626f7f95358cbc062bbc59ce321:

  pinctrl: intel: Restore HOSTSW_OWN of IRQ-locked GPIO lines on resume (2026-12-15 13:30:13 +0100)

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
 drivers/pinctrl/intel/pinctrl-alderlake.c    | 40 +++++++++++++
 drivers/pinctrl/intel/pinctrl-broxton.c      | 13 +----
 drivers/pinctrl/intel/pinctrl-cedarfork.c    | 13 +----
 drivers/pinctrl/intel/pinctrl-cherryview.c   | 13 +----
 drivers/pinctrl/intel/pinctrl-denverton.c    | 13 +----
 drivers/pinctrl/intel/pinctrl-geminilake.c   | 13 +----
 drivers/pinctrl/intel/pinctrl-intel.c        | 84 +++++++++++++---------------
 drivers/pinctrl/intel/pinctrl-lynxpoint.c    | 13 +----
 drivers/pinctrl/intel/pinctrl-merrifield.c   | 13 +----
 drivers/pinctrl/intel/pinctrl-meteorlake.c   | 32 +++++++++++
 drivers/pinctrl/intel/pinctrl-moorefield.c   | 13 +----
 drivers/pinctrl/intel/pinctrl-sunrisepoint.c | 13 +----
 drivers/pinctrl/intel/pinctrl-tigerlake.c    |  4 ++
 14 files changed, 124 insertions(+), 154 deletions(-)

-- 
With Best Regards,
Andy Shevchenko


