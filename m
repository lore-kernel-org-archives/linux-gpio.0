Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075768;
	b=oj2WtbSV8GBag1qGYswLQqV8JdJWWhpHQaNC9sGgLgwE8iK0NaclMH0QfRy4pTI3Ve8T
	 3OJfcb2/paipA+N2vmMUwNkMZMpvMfsk42RpRx9kRIAY5Jdj2ZR/DhN7+SKSb7SLYQ1gt
	 tVzU9z5vJpkfCQcFIja7v38OPn7qUNAuj39Uwqsm3dPG8H9DM4WXAGa1DMJHyICOPt6uc
	 /CqcNB/ixLfya0+qtnv/FrFT81VNZkYn380Rfysgr5UhwYpe4kjz2FYKLPf9gTHnEhdr4
	 YHdWv8deY+A7WdhlCTxqWgYkFkrDStwDsOfcHV2sTTzydEAalYpRiEnBM95OfnPN8jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075768;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=6T5L2LYXAh7ZX+jIYcvy2w80tm1VklZ2oMAlOzE5JKE=;
	b=aBfjMMRj4w2zv2czDBbywgqACqu64lMaNdlg4xU2kTiUWQbGxL1GRRSohecx8AQFzs2m
	 bhN8cFKK6kePj1119kC3Z0SbzS/mqCnAnPLbs6KZREHyj1VIeJKTv3yE2c/XEcYuUBFGc
	 Hbyg2crbkEbIMARim7+SKvxVbu8tw2q78i01uzLjMcjNKTbBI2IuQVHuJ/iPFM16NPg01
	 5WR/zFthPLHgqZ5Mw+On8xZnqSQHgdknkl9/dlvBrz1n+DMajvYKHKQum4TAYfKkAQFad
	 HQ2Wt24MrCxMHWKYMd66BHPE8M9pCUqc3HbZNmfQMj9Y+8X4wRZcDCcTx/ZXf0NsqIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UgGZIy9P;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E785606A320;
	Mon, 30 Nov 2026 21:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E785606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UgGZIy9P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796075767; x=1827611767;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=6T5L2LYXAh7ZX+jIYcvy2w80tm1VklZ2oMAlOzE5JKE=;
  b=UgGZIy9P7i1obFQjyOUoU4LaVp0fXmaxL39NqOqfndDvpNH5I0vfV5Wo
   50jwEEtEWMILBTZ/F2fSoBypYfOnb9UfvgqLSPvtYQhrBoj5JM/wYNArV
   zP6Tra56u6TCYD4FjKPWjIM3P7oIMeTFikfdqpz5IwYtNoqJ3XEQFBk/R
   nO8pCfUZp0StYgPOauYkxAXditDmvfZ5JIK7/s2mNjkOCf3WuHEIpFYbG
   zxj9D/r1cv4mKu4ygT2y83eia8tCS7l1C1XW6FuWPGPz2mYTvuWKS/78G
   4E7FsGGt8BrBqHHSa9AzvePfUtbaI/oq/bc21vtkOe9vinuY9HLhm0MvG
   Q==;
X-CSE-ConnectionGUID: aubptvE4TKaPstkY6hA2Ww==
X-CSE-MsgGUID: mG9WMA2/RGiE5IYRbp/cvw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4992641"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4992641"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 13:56:07 -0800
X-CSE-ConnectionGUID: 8Jlv/kd0S4esclVcQLDTnw==
X-CSE-MsgGUID: VDyKwu9/S9eN+AxuHVbi2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13053429"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 30 Nov 2026 13:56:06 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY9Lv-00000001bc9-0bUt;
	Mon, 30 Nov 2026 21:56:03 +0000
Date: Tue, 1 Dec 2026 05:55:13 +0800
From: kernel test robot <lkp@intel.com>
To: Pengpeng Hou <hppiscas@163.com>, linusw@kernel.org
Cc: oe-kbuild-all@lists.linux.dev, andrea.porta@suse.com,
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: Re: [PATCH] pinctrl: rp1: select GPIO IRQ and MMIO regmap support
Message-ID: <20261201055259.DmcqG333-lkp@intel.com>
References: <20261130125741.77341-1-hppiscas@163.com>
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
In-Reply-To: <20261130125741.77341-1-hppiscas@163.com>

Hi Pengpeng,

kernel test robot noticed the following build errors:

[auto build test ERROR on fe6ff8d5d675c01793b9f051d16055dd4aa75244]

url:    https://github.com/intel-lab-lkp/linux/commits/Pengpeng-Hou/pinctrl-rp1-select-GPIO-IRQ-and-MMIO-regmap-support/20261130-205741
base:   fe6ff8d5d675c01793b9f051d16055dd4aa75244
patch link:    https://lore.kernel.org/r/20261130125741.77341-1-hppiscas%40163.com
patch subject: [PATCH] pinctrl: rp1: select GPIO IRQ and MMIO regmap support
config: x86_64-rhel-9.4 (attached as .config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201055259.DmcqG333-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201055259.DmcqG333-lkp@intel.com/

All errors (new ones prefixed by >>):

>> error: recursive dependency detected!
   symbol GPIOLIB is selected by PINCTRL_RP1
   symbol PINCTRL_RP1 depends on MISC_RP1
   symbol MISC_RP1 depends on OF_IRQ
   symbol OF_IRQ depends on IRQ_DOMAIN
   symbol IRQ_DOMAIN is selected by GENERIC_IRQ_CHIP
   symbol GENERIC_IRQ_CHIP is selected by GPIO_MVEBU
   symbol GPIO_MVEBU depends on GPIOLIB
   For a resolution refer to Documentation/kbuild/kconfig-language.rst
   subsection "Kconfig recursive dependency limitations"

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
