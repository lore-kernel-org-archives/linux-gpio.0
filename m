Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075708;
	b=NIaciScvwOgG+Yrt7nmoHc2WmG1BNhn5UTmqmtV/nBGtcrox3ouqYpXADXioWsDvxPEV
	 v4zj8uFiv+jxLKff66yDQOcLGvsnZiC6igFrr7WdkAv1wX+ensq3flQWMjYFbLpsd8Q3r
	 x+QeRhzvcHU81bDdRVQq5iw4hgO8b+SkVij3ehztLcgSaVapjkqNnQlkhZ+IyRpA3MsuH
	 Cp5lAwUjDrWKWt6ycPVTorDyWzqgFLloZiVosnKxyC1Q3Fw7YF7nNBRBDU4QalNo6CEbZ
	 t/qu0w8QBicmr3D+yvAyHLOYOkvR9wxKGyipRtk4N9O8DtxbHRcFBrYH62GFqzzFHAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075708;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=svbHurS4obsD26p7LW8Dk1l6iidCE6vzWNXm62v/qIU=;
	b=iWnO6FErIcEvgxpo2xPPg5YTSTn4kWaKOe8n2wgarvZ2aPTiqtMsl1SWCt47jwwwlUML
	 NRFfyI4iEib+5RDQoFO0A6mRc7JGVqmgd30u4qPs5qB1yI3zzWFFoLGEO/IW6TzLooc31
	 +AlnRcn8rI/gwlUpi70Ws3jYRDoOlqiVRu1BxETayraJfXiIMWNdIQwo5HmebLorvdwEU
	 oQcxbmZLw09e7PEEQiRSZQjmniV0dhvHzeBmsqMUBkAJVKgfBcLLuup5Rhd5Dj22XVdgi
	 k+eOVf9LQi4dNNbwfSdOLxMPqU7aTplsAdh1qsBvzZF09P919WHczLkfJMOONodWEcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cUHFFpbT;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE7F606A32D;
	Mon, 30 Nov 2026 21:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EE7F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cUHFFpbT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796075708; x=1827611708;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=svbHurS4obsD26p7LW8Dk1l6iidCE6vzWNXm62v/qIU=;
  b=cUHFFpbTWlNZFfMOCNkYnUNWxbk0OYiW3pNctLYdvIJmJRG6tAWp+14x
   2v8+/JtdZzgL52MeoP2YfAJcOmpTrvNB8Ws8a8jMWTQ1vpH1Pg9g5ov9Q
   2N2Ptt+JaGOsMmW1Agib0uVLzcTbBO7E+jx8fgqX7UC0MN8UzZWTtapfi
   PsYzysBLNLDbOMeKsCuSA5gYA8BELwrOz3oiz2sPVi+6TDPHqwQV5WmYB
   k90+AB8ThyAb1meoVn1bwuVQ6ByzPDS1r3ONqAyQ+2MVoDB8uNgas+zNG
   tsBtGVu/oVQfTpfup6MpuA4X0dTC2CLJ0tPNpKsLlyT6SU8P/gszjQkA9
   A==;
X-CSE-ConnectionGUID: XB88rrKnRQCfrqFXHm5Pew==
X-CSE-MsgGUID: mWhElo6OSkSH9sZ/i/0YAw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4833870"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4833870"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 13:55:07 -0800
X-CSE-ConnectionGUID: REtcRksXRwCTqE2ZDlbEkg==
X-CSE-MsgGUID: UkCpGL1SRb+cQBgVl1g1IQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13416896"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa009.jf.intel.com with ESMTP; 30 Nov 2026 13:55:05 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY9Kx-00000001bc5-0WF9;
	Mon, 30 Nov 2026 21:55:03 +0000
Date: Tue, 1 Dec 2026 05:54:26 +0800
From: kernel test robot <lkp@intel.com>
To: Pengpeng Hou <hppiscas@163.com>, linusw@kernel.org
Cc: oe-kbuild-all@lists.linux.dev, andrea.porta@suse.com,
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: Re: [PATCH] pinctrl: rp1: select GPIO IRQ and MMIO regmap support
Message-ID: <20261201052231.klYZZ3QS-lkp@intel.com>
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
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201052231.klYZZ3QS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201052231.klYZZ3QS-lkp@intel.com/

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
