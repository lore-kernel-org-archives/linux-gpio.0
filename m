Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383325;
	b=CiAG+i85TAGiIkUgvNJ0hRfXLC3y9xuZDyJXbSq7QYogt40aefZNPXgXUoL2iRHUezw7
	 TFkwyzDT4qgY5CETNuzMWtBJQ2/WQHXTy1vRLwAW9hyz4O+WL6ohR5hWV1Q5WIIIh6isn
	 ObQFs03cKLqJcaLKKEh/xzxc2SuxVHpyit02xQ8yqL3YOicYugHGxRemIYcv8OGucjl/Q
	 Zd7WYQrx5gnQ3PH5L3ms6HU2cigwwb96G24AjogYtaSNKGKRhm+qngow5jY5T1KaUaEIF
	 SH2Ja1x7Ug22M85/E0ecpNHI7lR7WT1zYhnzFToyQHh4neKdxzfIglDpep/OATNyAog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383325;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=+zLsntaM3cyrAyjX2foLlDMO5C12ofMKCT0VKctZ270=;
	b=3S2L/56DFhfwI+pXwL4lFnTpjfvKhrHpxrcldOJRifnIbr+poIw7emG60yKGcr8Yd1UA
	 JSObnxOrHXrv8GFHBBiaEqa0Ar7n+Ko5CnQiRpNoA5fnUMO2AATv27fnXUU0M+vDvDI5N
	 utSK+oiTHz0S7dOnlVK4Zm5cYMUpHt0VRQT0hAy5RdVXcGVZLo4jQntfnEaPDOkHDARkN
	 8R4Lds9vuIL6Kzfh0xDtWNUCGWSy7nMJznz+yO5RndAl8k1SAHsckCOEnarup6be+vI++
	 U6blnYMXfF6MwF/MhAjRPoF7IXTQxdybleLtdJXQ6okM49cF7v+7+NXRfIkNPWgtG5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nDNS2MgK;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3367D606A322
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 01:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3367D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nDNS2MgK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797383324; x=1828919324;
  h=date:from:to:cc:subject:message-id;
  bh=+uTETnVIwVhDVzJ/pP5Ej4I/5hio2tUGI03KVTZ8jvM=;
  b=nDNS2MgKY3EV0HT/LE4NrCMCWggdDYl+ioURQih36MHDEtjeXrnNkE5R
   rHj5ADWy+muumQl1uJ7KjzyONdgv3WP/NgthS3tL1Og01I6OXN80Cd4Zo
   3rB0KuTO1PiKi6aN6jAEFfnPkOsQ2gInK+U3br4UmnrJ7be0daeDgFFmD
   tSQgdtsr8D44akFgc+Wco/enBKXiS7eNcYauJHwLKgrtDYlAblwLeH/9m
   s8/bvmwora4Pzw3cGElqcQ7Tw+kNggMCdZ681/m8wtj4E57tf36NGQ40Q
   W/jWSu023/OWbRFd+/4BF63MutnENznLkQB8ITs5u6WYDE2+mcZs6fVC/
   A==;
X-CSE-ConnectionGUID: hqE3zOY9RcaAgtu+Jijonw==
X-CSE-MsgGUID: xDqe7fPNQNS2R46kP8O1TA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="1222608"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="1222608"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:08:42 -0800
X-CSE-ConnectionGUID: VKeU07XVSy64b9p0dE6/tA==
X-CSE-MsgGUID: Z9doj1cHSPSxAbycSOnSBA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17089610"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 17:08:40 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xddVW-00000000K9d-36Ll;
	Wed, 16 Dec 2026 01:08:38 +0000
Date: Wed, 16 Dec 2026 09:07:52 +0800
From: kernel test robot <lkp@intel.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-gpio@vger.kernel.org
Subject: [linusw-pinctrl:devel] BUILD SUCCESS
 1762b328e8cc2d7a5cebb3162b47ebddb6ceada4
Message-ID: <20261216090752.coAfZNph-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git devel
branch HEAD: 1762b328e8cc2d7a5cebb3162b47ebddb6ceada4  pinctrl: upboard: add device id INTC1055 & INTC1057 & INTC105E based UP boards support

elapsed time: 1617m

configs tested: 634
configs skipped: 5

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                         defconfig    gcc-16.2.0
alpha          randconfig-2000-20261214    gcc-13.5.0
alpha          randconfig-2000-20261215    gcc-13.5.0
alpha          randconfig-2001-20261214    gcc-13.5.0
alpha          randconfig-2001-20261215    gcc-13.5.0
alpha          randconfig-2200-20261215    gcc-13.5.0 smatch
alpha         randconfig-r2100-20261215    gcc-9.5.0  cocci
alpha         randconfig-r2101-20261215    gcc-8.5.0  cocci
alpha         randconfig-r2103-20261215    gcc-8.5.0  cocci
alpha         randconfig-r2103-20261215    gcc-9.5.0  cocci
alpha         randconfig-r2105-20261215    gcc-9.5.0  cocci
alpha         randconfig-r2106-20261215    gcc-13.5.0 cocci
alpha         randconfig-r2108-20261215    gcc-8.5.0  cocci
alpha         randconfig-r2109-20261215    gcc-14     cocci
alpha         randconfig-r2110-20261214    gcc-11.5.0 cocci
alpha         randconfig-r2300-20261215    clang-23   sparse
alpha         randconfig-r2301-20261215    clang-21   sparse
alpha         randconfig-r2307-20261214    gcc-8.5.0  sparse
alpha         randconfig-r2307-20261215    gcc-11.5.0 sparse
alpha         randconfig-r2307-20261215    gcc-16.2.0 sparse
arc                    axs101_defconfig    gcc-16.2.0
arc                           defconfig    gcc-16.2.0
arc                   haps_hs_defconfig    gcc-16.2.0
arc                      hsdk_defconfig    gcc-16.2.0
arc                  nsim_700_defconfig    gcc-16.2.0
arc            randconfig-2000-20261214    gcc-8.5.0
arc            randconfig-2000-20261215    gcc-13.5.0
arc            randconfig-2001-20261214    gcc-8.5.0
arc            randconfig-2001-20261215    gcc-13.5.0
arc            randconfig-2002-20261214    gcc-8.5.0
arc            randconfig-2002-20261215    gcc-13.5.0
arc            randconfig-2003-20261214    gcc-8.5.0
arc            randconfig-2003-20261215    gcc-13.5.0
arc            randconfig-2004-20261214    gcc-8.5.0
arc            randconfig-2004-20261215    gcc-13.5.0
arc            randconfig-2005-20261214    gcc-8.5.0
arc            randconfig-2005-20261215    gcc-13.5.0
arc            randconfig-2006-20261214    gcc-8.5.0
arc            randconfig-2006-20261215    clang-17
arc            randconfig-2007-20261214    gcc-8.5.0
arc            randconfig-2007-20261215    clang-17
arc            randconfig-2200-20261215    gcc-9.5.0  smatch
arc           randconfig-r2102-20261215    gcc-8.5.0  cocci
arc           randconfig-r2103-20261215    clang-24   cocci
arc           randconfig-r2105-20261215    gcc-8.5.0  cocci
arc           randconfig-r2106-20261215    gcc-14.4.0 cocci
arc           randconfig-r2107-20261215    gcc-14.4.0 cocci
arc           randconfig-r2109-20261215    gcc-14.4.0 cocci
arc           randconfig-r2301-20261215    clang-24   sparse
arc           randconfig-r2302-20261215    gcc-8.5.0  sparse
arc           randconfig-r2308-20261215    clang-17   sparse
arc           randconfig-r2310-20261215    clang-17   sparse
arc           randconfig-r2310-20261215    gcc-10.5.0 sparse
arm                   axm55xx_defconfig    clang-24
arm                  clps711x_defconfig    gcc-16.2.0
arm                           defconfig    gcc-16.2.0
arm                    exynos_defconfig    gcc-16.2.0
arm                integrator_defconfig    gcc-16.2.0
arm                    pxa168_defconfig    clang-24
arm                    pxa168_defconfig    gcc-16.2.0
arm                    pxa3xx_defconfig    gcc-16.2.0
arm            randconfig-2000-20261214    gcc-11.5.0
arm            randconfig-2000-20261215    clang-24
arm            randconfig-2001-20261214    gcc-11.5.0
arm            randconfig-2001-20261215    clang-24
arm            randconfig-2002-20261214    gcc-11.5.0
arm            randconfig-2002-20261215    clang-24
arm            randconfig-2003-20261214    gcc-8.5.0
arm            randconfig-2003-20261215    clang-17
arm            randconfig-2004-20261214    gcc-8.5.0
arm            randconfig-2004-20261215    clang-17
arm            randconfig-2005-20261214    gcc-8.5.0
arm            randconfig-2005-20261215    clang-17
arm            randconfig-2006-20261214    gcc-8.5.0
arm            randconfig-2006-20261215    clang-17
arm            randconfig-2200-20261215    clang-17   smatch
arm           randconfig-r2105-20261215    gcc-11.5.0 cocci
arm           randconfig-r2106-20261215    gcc-14.4.0 cocci
arm           randconfig-r2108-20261215    clang-17   cocci
arm           randconfig-r2109-20261214    gcc-11.5.0 cocci
arm           randconfig-r2111-20261215    gcc-8.5.0  cocci
arm           randconfig-r2300-20261215    clang-21   sparse
arm           randconfig-r2301-20261215    gcc-8.5.0  sparse
arm           randconfig-r2308-20261215    gcc-9.5.0  sparse
arm           randconfig-r2309-20261215    gcc-10.5.0 sparse
arm           randconfig-r2310-20261215    gcc-9.5.0  sparse
arm                       rpc_defconfig    gcc-16.2.0
arm                     stm32_defconfig    gcc-16.2.0
arm                     sunxi_defconfig    clang-21
arm                     u8500_defconfig    gcc-16.2.0
arm                   wpcm450_defconfig    gcc-16.2.0
arm64                         defconfig    gcc-16.2.0
arm64          randconfig-2000-20261214    gcc-11.5.0
arm64          randconfig-2000-20261215    clang-24
arm64          randconfig-2001-20261214    gcc-11.5.0
arm64          randconfig-2001-20261215    clang-24
arm64          randconfig-2002-20261214    gcc-11.5.0
arm64          randconfig-2002-20261215    clang-24
arm64          randconfig-2003-20261214    gcc-16.2.0
arm64          randconfig-2003-20261215    gcc-16.2.0
arm64          randconfig-2004-20261214    gcc-16.2.0
arm64          randconfig-2004-20261215    gcc-16.2.0
arm64          randconfig-2005-20261214    gcc-16.2.0
arm64          randconfig-2005-20261215    gcc-16.2.0
arm64          randconfig-2006-20261214    gcc-16.2.0
arm64          randconfig-2006-20261215    gcc-16.2.0
arm64          randconfig-2200-20261215    clang-21   smatch
arm64         randconfig-r2100-20261215    clang-24   cocci
arm64         randconfig-r2105-20261215    gcc-10.5.0 cocci
arm64         randconfig-r2105-20261215    gcc-8.5.0  cocci
arm64         randconfig-r2108-20261215    gcc-16.2.0 cocci
arm64         randconfig-r2111-20261215    gcc-9.5.0  cocci
arm64         randconfig-r2300-20261214    gcc-12     sparse
arm64         randconfig-r2303-20261215    gcc-8.5.0  sparse
arm64         randconfig-r2304-20261215    clang-23   sparse
arm64         randconfig-r2304-20261215    gcc-8.5.0  sparse
arm64         randconfig-r2305-20261215    clang-17   sparse
arm64         randconfig-r2306-20261215    gcc-9.5.0  sparse
csky                          defconfig    gcc-16.2.0
csky           randconfig-2000-20261215    gcc-15.3.0
csky           randconfig-2001-20261215    gcc-15.3.0
csky           randconfig-2002-20261214    gcc-16.2.0
csky           randconfig-2002-20261215    gcc-16.2.0
csky           randconfig-2003-20261214    gcc-16.2.0
csky           randconfig-2003-20261215    gcc-16.2.0
csky           randconfig-2200-20261214    gcc-12.5.0 smatch
csky           randconfig-2200-20261215    gcc-9.5.0  smatch
csky          randconfig-r2100-20261215    gcc-9.5.0  cocci
csky          randconfig-r2102-20261215    clang-24   cocci
csky          randconfig-r2104-20261215    clang-24   cocci
csky          randconfig-r2107-20261214    gcc-11.5.0 cocci
csky          randconfig-r2110-20261215    gcc-14.4.0 cocci
csky          randconfig-r2302-20261215    gcc-12.5.0 sparse
csky          randconfig-r2302-20261215    gcc-8.5.0  sparse
csky          randconfig-r2304-20261215    clang-17   sparse
csky          randconfig-r2306-20261215    gcc-14.4.0 sparse
csky          randconfig-r2307-20261215    gcc-9.5.0  sparse
csky          randconfig-r2309-20261215    gcc-9.5.0  sparse
csky          randconfig-r2311-20261215    gcc-10.5.0 sparse
hexagon                       defconfig    gcc-16.2.0
hexagon        randconfig-2000-20261215    gcc-15.3.0
hexagon        randconfig-2001-20261215    gcc-15.3.0
hexagon        randconfig-2002-20261214    clang-18
hexagon        randconfig-2002-20261215    clang-17
hexagon        randconfig-2003-20261214    clang-18
hexagon        randconfig-2003-20261215    clang-17
hexagon        randconfig-2200-20261214    clang-24   smatch
hexagon        randconfig-2200-20261215    clang-24   smatch
hexagon       randconfig-r2105-20261215    gcc-16.2.0 cocci
hexagon       randconfig-r2106-20261214    gcc-11.5.0 cocci
hexagon       randconfig-r2108-20261214    gcc-11.5.0 cocci
hexagon       randconfig-r2111-20261215    gcc-14     cocci
hexagon       randconfig-r2300-20261215    clang-24   sparse
hexagon       randconfig-r2303-20261215    clang-23   sparse
hexagon       randconfig-r2303-20261215    clang-24   sparse
hexagon       randconfig-r2303-20261215    gcc-12.5.0 sparse
hexagon       randconfig-r2307-20261215    clang-24   sparse
hexagon       randconfig-r2308-20261215    clang-24   sparse
i386                          defconfig    gcc-16.2.0
i386           randconfig-2000-20261214    gcc-14
i386           randconfig-2000-20261215    clang-23
i386           randconfig-2001-20261214    gcc-14
i386           randconfig-2001-20261215    clang-23
i386           randconfig-2002-20261214    gcc-14
i386           randconfig-2002-20261215    clang-23
i386           randconfig-2003-20261214    gcc-14
i386           randconfig-2003-20261215    clang-23
i386           randconfig-2004-20261214    gcc-14
i386           randconfig-2004-20261215    clang-23
i386           randconfig-2005-20261214    gcc-14
i386           randconfig-2005-20261215    clang-23
i386           randconfig-2006-20261214    gcc-14
i386           randconfig-2006-20261215    clang-23
i386           randconfig-2007-20261214    gcc-14
i386           randconfig-2007-20261215    clang-23
i386           randconfig-2008-20261214    gcc-14
i386           randconfig-2008-20261215    clang-23
i386           randconfig-2009-20261214    gcc-14
i386           randconfig-2009-20261215    clang-23
i386           randconfig-2010-20261214    gcc-14
i386           randconfig-2010-20261215    clang-23
i386           randconfig-2011-20261214    gcc-14
i386           randconfig-2011-20261215    clang-23
i386           randconfig-2012-20261214    gcc-14
i386           randconfig-2012-20261215    clang-23
i386           randconfig-2100-20261214    clang-23   cocci
i386           randconfig-2100-20261215    clang-23   cocci
i386           randconfig-2101-20261214    clang-23   cocci
i386           randconfig-2101-20261215    clang-23   cocci
i386           randconfig-2102-20261214    clang-23   cocci
i386           randconfig-2102-20261215    clang-23   cocci
i386           randconfig-2103-20261214    clang-23   cocci
i386           randconfig-2103-20261215    clang-23   cocci
i386           randconfig-2104-20261214    clang-23   cocci
i386           randconfig-2104-20261215    clang-23   cocci
i386           randconfig-2105-20261214    clang-23   cocci
i386           randconfig-2105-20261215    clang-23   cocci
i386           randconfig-2200-20261215    gcc-14     smatch
i386           randconfig-2300-20261214    clang-23   sparse
i386           randconfig-2300-20261215    clang-23   sparse
i386           randconfig-2301-20261214    clang-23   sparse
i386           randconfig-2301-20261215    clang-23   sparse
i386           randconfig-2302-20261214    clang-23   sparse
i386           randconfig-2302-20261215    clang-23   sparse
i386          randconfig-r2104-20261215    clang-24   cocci
i386          randconfig-r2107-20261215    gcc-14     cocci
i386          randconfig-r2110-20261215    gcc-14     cocci
i386          randconfig-r2111-20261215    gcc-14.4.0 cocci
i386          randconfig-r2301-20261215    clang-17   sparse
i386          randconfig-r2303-20261215    clang-17   sparse
i386          randconfig-r2303-20261215    gcc-14     sparse
i386          randconfig-r2304-20261214    gcc-12     sparse
i386          randconfig-r2304-20261215    gcc-14     sparse
i386          randconfig-r2307-20261215    gcc-8.5.0  sparse
loongarch                  alldefconfig    clang-17
loongarch                     defconfig    clang-22
loongarch      randconfig-2000-20261215    gcc-9.5.0
loongarch      randconfig-2001-20261215    gcc-9.5.0
loongarch      randconfig-2002-20261214    clang-18
loongarch      randconfig-2002-20261215    clang-17
loongarch      randconfig-2003-20261214    clang-18
loongarch      randconfig-2003-20261215    clang-17
loongarch      randconfig-2200-20261215    clang-18   smatch
loongarch     randconfig-r2100-20261215    gcc-8.5.0  cocci
loongarch     randconfig-r2101-20261215    clang-24   cocci
loongarch     randconfig-r2103-20261215    gcc-11.5.0 cocci
loongarch     randconfig-r2104-20261215    gcc-9.5.0  cocci
loongarch     randconfig-r2105-20261215    clang-24   cocci
loongarch     randconfig-r2111-20261215    gcc-14.4.0 cocci
loongarch     randconfig-r2300-20261215    gcc-14     sparse
loongarch     randconfig-r2300-20261215    gcc-8.5.0  sparse
loongarch     randconfig-r2301-20261215    gcc-12.5.0 sparse
loongarch     randconfig-r2309-20261215    clang-17   sparse
loongarch     randconfig-r2310-20261215    gcc-9.5.0  sparse
m68k                          defconfig    clang-22
m68k                 m5208evb_defconfig    gcc-16.2.0
m68k                 m5235evb_defconfig    gcc-16.2.0
m68k                 m5329evb_defconfig    gcc-16.2.0
m68k                  mvme147_defconfig    gcc-16.2.0
m68k           randconfig-2000-20261214    gcc-13.5.0
m68k           randconfig-2000-20261215    gcc-13.5.0
m68k           randconfig-2001-20261214    gcc-13.5.0
m68k           randconfig-2001-20261215    gcc-13.5.0
m68k           randconfig-2200-20261214    gcc-13.5.0 smatch
m68k           randconfig-2200-20261215    gcc-12.5.0 smatch
m68k          randconfig-r2101-20261215    gcc-9.5.0  cocci
m68k          randconfig-r2103-20261215    gcc-10.5.0 cocci
m68k          randconfig-r2108-20261215    gcc-14     cocci
m68k          randconfig-r2110-20261215    clang-17   cocci
m68k          randconfig-r2110-20261215    gcc-16.2.0 cocci
m68k          randconfig-r2110-20261215    gcc-9.5.0  cocci
m68k          randconfig-r2111-20261215    gcc-13.5.0 cocci
m68k          randconfig-r2302-20261214    gcc-12     sparse
m68k          randconfig-r2305-20261215    gcc-14.4.0 sparse
m68k          randconfig-r2310-20261215    clang-24   sparse
microblaze                    defconfig    clang-22
microblaze     randconfig-2000-20261214    gcc-13.5.0
microblaze     randconfig-2000-20261215    gcc-13.5.0
microblaze     randconfig-2001-20261215    gcc-13.5.0
microblaze     randconfig-2200-20261214    gcc-12.5.0 smatch
microblaze     randconfig-2200-20261215    gcc-8.5.0  smatch
microblaze    randconfig-r2102-20261215    clang-24   cocci
microblaze    randconfig-r2104-20261214    gcc-14.4.0 cocci
microblaze    randconfig-r2109-20261215    gcc-9.5.0  cocci
microblaze    randconfig-r2308-20261215    gcc-11.5.0 sparse
microblaze    randconfig-r2309-20261215    clang-24   sparse
microblaze    randconfig-r2309-20261215    gcc-9.5.0  sparse
microblaze    randconfig-r2310-20261215    gcc-11.5.0 sparse
mips                    ath79_defconfig    clang-17
mips                  bcm47xx_defconfig    clang-17
mips                   bigsur_defconfig    clang-21
mips            cavium_octeon_defconfig    gcc-16.2.0
mips               decstation_defconfig    gcc-16.2.0
mips                    eyeq5_defconfig    gcc-16.2.0
mips                     ip30_defconfig    gcc-16.2.0
mips                maltaaprp_defconfig    clang-24
mips            maltasmvp_eva_defconfig    gcc-16.2.0
mips              maltaup_xpa_defconfig    clang-24
mips                pic32mzda_defconfig    clang-17
mips           randconfig-2000-20261215    gcc-8.5.0
mips           randconfig-2001-20261215    gcc-8.5.0
mips           randconfig-2002-20261215    gcc-8.5.0
mips           randconfig-2200-20261215    clang-17   smatch
mips          randconfig-r2101-20261215    gcc-16.2.0 cocci
mips          randconfig-r2104-20261215    gcc-10.5.0 cocci
mips          randconfig-r2105-20261215    gcc-9.5.0  cocci
mips          randconfig-r2106-20261215    gcc-14     cocci
mips          randconfig-r2301-20261214    gcc-12     sparse
mips          randconfig-r2301-20261215    gcc-14     sparse
mips          randconfig-r2306-20261215    clang-17   sparse
mips          randconfig-r2308-20261214    gcc-8.5.0  sparse
mips          randconfig-r2309-20261214    gcc-8.5.0  sparse
mips          randconfig-r2311-20261215    clang-17   sparse
mips          randconfig-r2311-20261215    clang-24   sparse
mips                    rb532_defconfig    clang-21
mips                 rbtx49xx_defconfig    gcc-16.2.0
nios2                         defconfig    clang-22
nios2          randconfig-2000-20261215    gcc-9.5.0
nios2          randconfig-2001-20261215    gcc-9.5.0
nios2          randconfig-2002-20261214    clang-18
nios2          randconfig-2002-20261215    clang-17
nios2          randconfig-2003-20261214    clang-18
nios2          randconfig-2003-20261215    clang-17
nios2          randconfig-2200-20261215    gcc-9.5.0  smatch
nios2         randconfig-r2100-20261215    gcc-10.5.0 cocci
nios2         randconfig-r2106-20261215    gcc-16.2.0 cocci
nios2         randconfig-r2303-20261215    gcc-8.5.0  sparse
nios2         randconfig-r2304-20261215    clang-24   sparse
nios2         randconfig-r2305-20261214    gcc-12     sparse
nios2         randconfig-r2305-20261215    gcc-14     sparse
nios2         randconfig-r2308-20261215    gcc-8.5.0  sparse
nios2         randconfig-r2310-20261214    gcc-8.5.0  sparse
nios2         randconfig-r2311-20261215    gcc-9.5.0  sparse
openrisc             de0_nano_defconfig    gcc-16.2.0
openrisc                      defconfig    gcc-16.2.0
openrisc       randconfig-2000-20261215    gcc-8.5.0
openrisc       randconfig-2001-20261215    gcc-8.5.0
openrisc       randconfig-2002-20261215    gcc-8.5.0
openrisc       randconfig-2200-20261214    gcc-16.2.0 smatch
openrisc       randconfig-2200-20261215    gcc-9.5.0  smatch
openrisc      randconfig-r2100-20261215    clang-24   cocci
openrisc      randconfig-r2100-20261215    gcc-16.2.0 cocci
openrisc      randconfig-r2101-20261215    clang-24   cocci
openrisc      randconfig-r2102-20261215    gcc-9.5.0  cocci
openrisc      randconfig-r2104-20261215    gcc-11.5.0 cocci
openrisc      randconfig-r2105-20261215    gcc-9.5.0  cocci
openrisc      randconfig-r2109-20261215    gcc-8.5.0  cocci
openrisc      randconfig-r2111-20261215    clang-17   cocci
openrisc      randconfig-r2300-20261215    gcc-14.4.0 sparse
openrisc      randconfig-r2301-20261215    gcc-8.5.0  sparse
openrisc      randconfig-r2306-20261214    gcc-8.5.0  sparse
openrisc      randconfig-r2307-20261215    gcc-9.5.0  sparse
openrisc      randconfig-r2309-20261215    gcc-16.2.0 sparse
parisc                        defconfig    gcc-16.2.0
parisc          generic-32bit_defconfig    gcc-16.2.0
parisc         randconfig-2000-20261215    gcc-9.5.0
parisc         randconfig-2001-20261215    gcc-9.5.0
parisc         randconfig-2002-20261214    gcc-8.5.0
parisc         randconfig-2002-20261215    gcc-10.5.0
parisc         randconfig-2003-20261214    gcc-8.5.0
parisc         randconfig-2003-20261215    gcc-10.5.0
parisc         randconfig-2200-20261214    gcc-10.5.0 smatch
parisc         randconfig-2200-20261215    gcc-11.5.0 smatch
parisc        randconfig-r2100-20261215    gcc-8.5.0  cocci
parisc        randconfig-r2109-20261215    gcc-13.5.0 cocci
parisc        randconfig-r2109-20261215    gcc-14.4.0 cocci
parisc        randconfig-r2110-20261215    gcc-13.5.0 cocci
parisc        randconfig-r2111-20261215    gcc-16.2.0 cocci
parisc        randconfig-r2301-20261215    clang-23   sparse
parisc        randconfig-r2304-20261215    clang-21   sparse
parisc        randconfig-r2304-20261215    gcc-12.5.0 sparse
parisc        randconfig-r2306-20261215    clang-24   sparse
parisc        randconfig-r2306-20261215    gcc-8.5.0  sparse
parisc        randconfig-r2309-20261215    gcc-14.4.0 sparse
parisc64                      defconfig    clang-22
powerpc              adder875_defconfig    gcc-16.2.0
powerpc             bluestone_defconfig    clang-21
powerpc              gamecube_defconfig    clang-21
powerpc           linkstation_defconfig    clang-17
powerpc           mpc8315_rdb_defconfig    gcc-16.2.0
powerpc               powernv_defconfig    gcc-16.2.0
powerpc               rainier_defconfig    clang-21
powerpc               rainier_defconfig    gcc-16.2.0
powerpc        randconfig-2000-20261214    gcc-8.5.0
powerpc        randconfig-2000-20261215    clang-23
powerpc        randconfig-2001-20261214    gcc-8.5.0
powerpc        randconfig-2001-20261215    clang-23
powerpc        randconfig-2002-20261214    gcc-8.5.0
powerpc        randconfig-2002-20261215    clang-23
powerpc        randconfig-2003-20261214    gcc-8.5.0
powerpc        randconfig-2003-20261215    gcc-10.5.0
powerpc        randconfig-2004-20261214    gcc-8.5.0
powerpc        randconfig-2004-20261215    gcc-10.5.0
powerpc        randconfig-2200-20261215    gcc-12.5.0 smatch
powerpc       randconfig-r2101-20261215    gcc-11.5.0 cocci
powerpc       randconfig-r2107-20261215    gcc-14.4.0 cocci
powerpc       randconfig-r2302-20261215    clang-17   sparse
powerpc       randconfig-r2305-20261215    clang-23   sparse
powerpc       randconfig-r2306-20261215    gcc-10.5.0 sparse
powerpc       randconfig-r2308-20261215    gcc-10.5.0 sparse
powerpc       randconfig-r2308-20261215    gcc-14.4.0 sparse
powerpc       randconfig-r2311-20261215    gcc-11.5.0 sparse
powerpc              sam440ep_defconfig    clang-24
powerpc              socrates_defconfig    gcc-16.2.0
powerpc               stx_gp3_defconfig    gcc-16.2.0
powerpc               tqm8540_defconfig    gcc-16.2.0
powerpc               tqm8548_defconfig    gcc-16.2.0
powerpc64      randconfig-2000-20261214    gcc-8.5.0
powerpc64      randconfig-2000-20261215    clang-23
powerpc64      randconfig-2001-20261214    gcc-8.5.0
powerpc64      randconfig-2001-20261215    clang-23
powerpc64      randconfig-2002-20261214    gcc-8.5.0
powerpc64      randconfig-2002-20261215    clang-23
powerpc64      randconfig-2003-20261214    gcc-8.5.0
powerpc64      randconfig-2003-20261215    gcc-10.5.0
powerpc64      randconfig-2004-20261214    gcc-8.5.0
powerpc64      randconfig-2004-20261215    gcc-10.5.0
powerpc64      randconfig-2200-20261215    clang-17   smatch
powerpc64     randconfig-r2103-20261215    gcc-8.5.0  cocci
powerpc64     randconfig-r2104-20261215    gcc-8.5.0  cocci
powerpc64     randconfig-r2104-20261215    gcc-9.5.0  cocci
powerpc64     randconfig-r2107-20261215    clang-17   cocci
powerpc64     randconfig-r2108-20261215    gcc-9.5.0  cocci
powerpc64     randconfig-r2109-20261215    clang-17   cocci
powerpc64     randconfig-r2303-20261215    clang-21   sparse
powerpc64     randconfig-r2306-20261215    gcc-16.2.0 sparse
powerpc64     randconfig-r2306-20261215    gcc-9.5.0  sparse
powerpc64     randconfig-r2307-20261215    clang-17   sparse
powerpc64     randconfig-r2307-20261215    gcc-14.4.0 sparse
powerpc64     randconfig-r2309-20261215    gcc-9.5.0  sparse
powerpc64     randconfig-r2310-20261215    gcc-9.5.0  sparse
riscv                         defconfig    gcc-16.2.0
riscv          randconfig-2000-20261214    clang-20
riscv          randconfig-2000-20261215    clang-24
riscv          randconfig-2001-20261214    clang-20
riscv          randconfig-2001-20261215    clang-24
riscv          randconfig-2002-20261214    clang-20
riscv          randconfig-2002-20261215    clang-24
riscv          randconfig-2003-20261214    clang-20
riscv          randconfig-2003-20261215    clang-24
riscv          randconfig-2004-20261214    clang-20
riscv          randconfig-2004-20261215    clang-24
riscv          randconfig-2005-20261214    clang-20
riscv          randconfig-2005-20261215    clang-24
riscv          randconfig-2006-20261215    gcc-8.5.0
riscv          randconfig-2007-20261215    gcc-8.5.0
riscv          randconfig-2200-20261214    gcc-8.5.0  smatch
riscv          randconfig-2200-20261215    gcc-12.5.0 smatch
riscv         randconfig-r2100-20261215    gcc-9.5.0  cocci
riscv         randconfig-r2103-20261214    gcc-14.4.0 cocci
riscv         randconfig-r2103-20261215    gcc-9.5.0  cocci
riscv         randconfig-r2106-20261215    gcc-8.5.0  cocci
riscv         randconfig-r2107-20261215    gcc-9.5.0  cocci
riscv         randconfig-r2108-20261215    gcc-13.5.0 cocci
riscv         randconfig-r2108-20261215    gcc-14.4.0 cocci
riscv         randconfig-r2311-20261215    gcc-8.5.0  sparse
s390                    debug_defconfig    clang-17
s390                          defconfig    gcc-16.2.0
s390           randconfig-2000-20261214    clang-24
s390           randconfig-2000-20261215    gcc-10.5.0
s390           randconfig-2001-20261214    clang-24
s390           randconfig-2001-20261215    gcc-10.5.0
s390           randconfig-2002-20261214    clang-24
s390           randconfig-2002-20261215    gcc-10.5.0
s390           randconfig-2003-20261214    clang-24
s390           randconfig-2003-20261215    gcc-10.5.0
s390           randconfig-2004-20261214    clang-24
s390           randconfig-2004-20261215    gcc-10.5.0
s390           randconfig-2005-20261214    clang-24
s390           randconfig-2005-20261215    gcc-10.5.0
s390           randconfig-2006-20261215    gcc-8.5.0
s390           randconfig-2007-20261215    gcc-8.5.0
s390           randconfig-2200-20261215    gcc-8.5.0  smatch
s390          randconfig-r2101-20261215    gcc-10.5.0 cocci
s390          randconfig-r2101-20261215    gcc-9.5.0  cocci
s390          randconfig-r2105-20261215    clang-24   cocci
s390          randconfig-r2107-20261215    gcc-8.5.0  cocci
s390          randconfig-r2109-20261215    gcc-16.2.0 cocci
s390          randconfig-r2110-20261215    gcc-14.4.0 cocci
s390          randconfig-r2302-20261215    clang-21   sparse
s390          randconfig-r2304-20261215    gcc-8.5.0  sparse
s390          randconfig-r2305-20261215    gcc-12.5.0 sparse
s390          randconfig-r2306-20261215    gcc-11.5.0 sparse
s390          randconfig-r2309-20261215    gcc-8.5.0  sparse
s390          randconfig-r2311-20261215    gcc-9.5.0  sparse
s390                 zfcpdump_defconfig    gcc-16.2.0
sh                            defconfig    gcc-14
sh                  dreamcast_defconfig    gcc-16.2.0
sh          ecovec24-romimage_defconfig    gcc-16.2.0
sh                       espt_defconfig    clang-24
sh                      hp6xx_defconfig    gcc-16.2.0
sh                      migor_defconfig    gcc-16.2.0
sh                    r7785rp_defconfig    clang-21
sh                    r7785rp_defconfig    clang-24
sh             randconfig-2000-20261214    gcc-10.5.0
sh             randconfig-2000-20261215    gcc-15.3.0
sh             randconfig-2001-20261214    gcc-10.5.0
sh             randconfig-2001-20261215    gcc-15.3.0
sh             randconfig-2002-20261214    gcc-10.5.0
sh             randconfig-2002-20261215    gcc-15.3.0
sh             randconfig-2003-20261214    gcc-10.5.0
sh             randconfig-2003-20261215    gcc-15.3.0
sh             randconfig-2004-20261214    gcc-10.5.0
sh             randconfig-2004-20261215    gcc-15.3.0
sh             randconfig-2005-20261214    gcc-10.5.0
sh             randconfig-2005-20261215    gcc-15.3.0
sh             randconfig-2006-20261215    gcc-8.5.0
sh             randconfig-2007-20261215    gcc-8.5.0
sh             randconfig-2200-20261215    gcc-13.5.0 smatch
sh            randconfig-r2101-20261215    gcc-8.5.0  cocci
sh            randconfig-r2101-20261215    gcc-9.5.0  cocci
sh            randconfig-r2102-20261215    gcc-11.5.0 cocci
sh            randconfig-r2102-20261215    gcc-8.5.0  cocci
sh            randconfig-r2300-20261215    clang-17   sparse
sh            randconfig-r2300-20261215    gcc-12.5.0 sparse
sh            randconfig-r2305-20261215    clang-24   sparse
sh            randconfig-r2307-20261215    gcc-9.5.0  sparse
sh            randconfig-r2308-20261215    gcc-9.5.0  sparse
sh            randconfig-r2310-20261215    gcc-16.2.0 sparse
sh                     se7206_defconfig    clang-17
sh                      shmin_defconfig    gcc-16.2.0
sh                       shx3_defconfig    clang-17
sparc                      alldefconfig    gcc-16.2.0
sparc                         defconfig    gcc-16.2.0
sparc          randconfig-2000-20261215    clang-21
sparc          randconfig-2001-20261215    clang-21
sparc          randconfig-2002-20261214    gcc-14
sparc          randconfig-2002-20261215    gcc-14
sparc          randconfig-2003-20261214    gcc-14
sparc          randconfig-2003-20261215    gcc-14
sparc          randconfig-2200-20261214    gcc-12.5.0 smatch
sparc          randconfig-2200-20261215    gcc-8.5.0  smatch
sparc         randconfig-r2104-20261215    gcc-8.5.0  cocci
sparc         randconfig-r2110-20261215    gcc-8.5.0  cocci
sparc         randconfig-r2300-20261215    gcc-8.5.0  sparse
sparc         randconfig-r2302-20261215    clang-23   sparse
sparc         randconfig-r2303-20261214    gcc-12     sparse
sparc         randconfig-r2304-20261215    gcc-14.4.0 sparse
sparc         randconfig-r2308-20261215    gcc-16.2.0 sparse
sparc         randconfig-r2309-20261215    gcc-11.5.0 sparse
sparc64                       defconfig    gcc-14
sparc64        randconfig-2000-20261215    clang-21
sparc64        randconfig-2001-20261215    clang-21
sparc64        randconfig-2002-20261214    gcc-14
sparc64        randconfig-2002-20261215    gcc-14
sparc64        randconfig-2003-20261214    gcc-14
sparc64        randconfig-2003-20261215    gcc-14
sparc64        randconfig-2200-20261214    gcc-8.5.0  smatch
sparc64        randconfig-2200-20261215    gcc-16.2.0 smatch
sparc64       randconfig-r2102-20261215    gcc-9.5.0  cocci
sparc64       randconfig-r2103-20261215    clang-24   cocci
sparc64       randconfig-r2107-20261215    gcc-16.2.0 cocci
sparc64       randconfig-r2111-20261214    gcc-11.5.0 cocci
sparc64       randconfig-r2305-20261215    gcc-8.5.0  sparse
sparc64       randconfig-r2307-20261215    gcc-10.5.0 sparse
sparc64       randconfig-r2311-20261215    gcc-14.4.0 sparse
um                            defconfig    gcc-14
um                       i386_defconfig    clang-21
um                       i386_defconfig    gcc-14
um             randconfig-2000-20261215    clang-21
um             randconfig-2001-20261215    clang-21
um             randconfig-2002-20261214    gcc-14
um             randconfig-2002-20261215    gcc-14
um             randconfig-2003-20261214    gcc-14
um             randconfig-2003-20261215    gcc-14
um             randconfig-2200-20261215    gcc-14     smatch
um            randconfig-r2102-20261214    gcc-14.4.0 cocci
um            randconfig-r2106-20261215    clang-17   cocci
um            randconfig-r2106-20261215    gcc-9.5.0  cocci
um            randconfig-r2302-20261215    clang-24   sparse
um            randconfig-r2302-20261215    gcc-14.4.0 sparse
um            randconfig-r2303-20261215    gcc-14.4.0 sparse
um            randconfig-r2305-20261215    clang-21   sparse
um            randconfig-r2306-20261215    gcc-9.5.0  sparse
um            randconfig-r2308-20261215    gcc-9.5.0  sparse
um            randconfig-r2311-20261215    gcc-16.2.0 sparse
um                     x86_64_defconfig    gcc-14
x86_64                        defconfig    gcc-14
x86_64                            kexec    clang-23
x86_64         randconfig-2000-20261214    gcc-14
x86_64         randconfig-2000-20261215    gcc-14
x86_64         randconfig-2001-20261214    gcc-14
x86_64         randconfig-2001-20261215    gcc-14
x86_64         randconfig-2002-20261214    gcc-14
x86_64         randconfig-2002-20261215    gcc-14
x86_64         randconfig-2003-20261214    gcc-14
x86_64         randconfig-2003-20261215    gcc-14
x86_64         randconfig-2004-20261214    gcc-14
x86_64         randconfig-2004-20261215    gcc-14
x86_64         randconfig-2005-20261214    gcc-14
x86_64         randconfig-2005-20261215    gcc-14
x86_64         randconfig-2006-20261214    gcc-14
x86_64         randconfig-2006-20261215    gcc-14
x86_64         randconfig-2007-20261214    gcc-14
x86_64         randconfig-2007-20261215    gcc-14
x86_64         randconfig-2008-20261214    gcc-14
x86_64         randconfig-2008-20261215    gcc-14
x86_64         randconfig-2009-20261214    gcc-14
x86_64         randconfig-2009-20261215    gcc-14
x86_64         randconfig-2010-20261214    gcc-14
x86_64         randconfig-2010-20261215    gcc-14
x86_64         randconfig-2011-20261214    gcc-14
x86_64         randconfig-2011-20261215    gcc-14
x86_64         randconfig-2100-20261214    clang-23   cocci
x86_64         randconfig-2100-20261215    gcc-14     cocci
x86_64         randconfig-2101-20261214    clang-23   cocci
x86_64         randconfig-2101-20261215    gcc-14     cocci
x86_64         randconfig-2102-20261214    clang-23   cocci
x86_64         randconfig-2102-20261215    gcc-14     cocci
x86_64         randconfig-2103-20261214    clang-23   cocci
x86_64         randconfig-2103-20261215    gcc-14     cocci
x86_64         randconfig-2104-20261214    clang-23   cocci
x86_64         randconfig-2104-20261215    gcc-14     cocci
x86_64         randconfig-2105-20261214    clang-23   cocci
x86_64         randconfig-2105-20261215    gcc-14     cocci
x86_64         randconfig-2200-20261214    gcc-14     smatch
x86_64         randconfig-2200-20261215    clang-23   smatch
x86_64         randconfig-2300-20261214    clang-23   sparse
x86_64         randconfig-2300-20261215    clang-23   sparse
x86_64         randconfig-2301-20261214    clang-23   sparse
x86_64         randconfig-2301-20261215    clang-23   sparse
x86_64         randconfig-2302-20261214    clang-23   sparse
x86_64         randconfig-2302-20261215    clang-23   sparse
x86_64        randconfig-r2101-20261214    gcc-14.4.0 cocci
x86_64        randconfig-r2102-20261215    gcc-10.5.0 cocci
x86_64        randconfig-r2105-20261214    gcc-14.4.0 cocci
x86_64        randconfig-r2107-20261215    gcc-13.5.0 cocci
x86_64        randconfig-r2301-20261215    gcc-14.4.0 sparse
x86_64        randconfig-r2305-20261215    gcc-8.5.0  sparse
x86_64        randconfig-r2310-20261215    gcc-14.4.0 sparse
x86_64        randconfig-r2311-20261214    gcc-8.5.0  sparse
x86_64                         rhel-9.4    clang-23
x86_64                     rhel-9.4-bpf    clang-23
x86_64                    rhel-9.4-func    clang-23
x86_64              rhel-9.4-kselftests    clang-23
x86_64                   rhel-9.4-kunit    clang-23
x86_64                     rhel-9.4-ltp    clang-23
x86_64                    rhel-9.4-rust    clang-23
xtensa            cadence_csp_defconfig    clang-24
xtensa         randconfig-2000-20261215    gcc-15.3.0
xtensa         randconfig-2001-20261215    gcc-15.3.0
xtensa         randconfig-2002-20261214    gcc-14
xtensa         randconfig-2002-20261215    gcc-14
xtensa         randconfig-2003-20261214    gcc-14
xtensa         randconfig-2003-20261215    gcc-14
xtensa         randconfig-2200-20261215    gcc-11.5.0 smatch
xtensa        randconfig-r2100-20261214    gcc-14.4.0 cocci
xtensa        randconfig-r2100-20261215    gcc-11.5.0 cocci
xtensa        randconfig-r2102-20261215    gcc-16.2.0 cocci
xtensa        randconfig-r2103-20261215    gcc-16.2.0 cocci
xtensa        randconfig-r2104-20261215    gcc-16.2.0 cocci
xtensa        randconfig-r2108-20261215    gcc-14.4.0 cocci
xtensa        randconfig-r2302-20261215    gcc-14     sparse
xtensa        randconfig-r2310-20261215    gcc-8.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
