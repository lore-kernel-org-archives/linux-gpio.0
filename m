Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095067;
	b=EaTpywmOAEOLxDSHyvCR0/w7dBzL5h3zbUuY/WYbgN859Id9LhCR3ijEI3wfk8zFCGKu
	 l8wCRvgesqs+0Qi/rgAmgHWdvo47vAtnAfhh7SKa6ntrjcfaD3vTJQtQ6uRz3S8tH0fYb
	 30xyxKxb/vttrpD7wDc2t87a279XANdk5sQLvKVq/KKGgrxhcY0JKdL6SYlqsNKn0fxCH
	 GoQooESqqggQxpVIjnj3H+8JvayBT4lT0E/C4aLUpgsKRgOL8Vyi/R8TRIaeEnkZ2edg+
	 w4bdoSE63EM6HtsTuQFwtZ741rrEIQOO4abrQirl+FELtindXoIg4zH7vw2IytN4Xug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095067;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=VMaguHa4qPgI1cIcY3k0VHXUDo2m4JrOzUGFzLU0tTI=;
	b=f3VIToJyMxwZO+xhw5CwXbq2iIAXhpzxBBtWpVmyYCNXaBx7F4MfcHWn89NmRcPXUlmJ
	 t8PNDIvz0ylifEe/d8ROc+eZnYLpXk/yw9XiDfv/Rw9UpFPgjMDBRE4bWrBnBNphvm0wa
	 oJ2TTZkUV7eBK+26fN9uxCvPlrIavw7wWqf3TbC3197LbGVGilEutC7M75xe1vhcd2zPU
	 XVcwhugIa6+nsFn96wRqiWHuy4kRc4Qr9cdzktathX0k/P0dg+3mB+fqm2YX76BRVb9Oq
	 5pN2pPt25kP6rOzYFDPEenPNuqlpfjIgzr8hmTXq9viU79jjQa9Dum5Qpd54oQimdvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jmdu9NrH;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2533D606A32D
	for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 17:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2533D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jmdu9NrH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797095068; x=1828631068;
  h=date:from:to:cc:subject:message-id;
  bh=N4bNyYBKfo8IuV2IIjARrFqoWiOQhu6Za6VBP294ojw=;
  b=Jmdu9NrHgG9jiJigk9KTfEmwLDBLhmh4RZoB/Eynj5vS55v++E4+CuJk
   mSwx6ECp+TVjpq7GOrnWU3TwNQhadJb5vXfDqmCvdcF1Dc8i8vRMbQzZZ
   8jbtg75CcddhoSaxpAoN4ct05sWJiQjHSGqGhFXV7bbTBtl+52qyIw+Ph
   dMTFuZev53CvXLtwvVEHb8bpQwggFfUt/2nrrgM67ymIfMlOF/6+OEjKS
   c4XPzwNlmzP9a58CIevgjpS++wP5h1+psPyGIZRQG7n+Ibbnnp0Ab/ChN
   KEXX1H55kgaa3Vl3ClHTWrnjEdMzL8JxUO5v4Dq0FGY6SvT0Z4LfkbB3K
   A==;
X-CSE-ConnectionGUID: W03wF7VKSGWeW8EDGM/Geg==
X-CSE-MsgGUID: ceH0z0y2TRegBtV3ym7u3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="112419"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="112419"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 09:04:26 -0800
X-CSE-ConnectionGUID: 3mls5WVuQNq/MBkzIe2bjw==
X-CSE-MsgGUID: 5ih12CwZST6aLwFd7TRuaw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="18111976"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa013.fm.intel.com with ESMTP; 12 Dec 2026 09:04:24 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcQWD-00000000DIp-2xxG;
	Sat, 12 Dec 2026 17:04:21 +0000
Date: Sun, 13 Dec 2026 01:03:50 +0800
From: kernel test robot <lkp@intel.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-gpio@vger.kernel.org
Subject: [linusw-pinctrl:devel] BUILD SUCCESS
 c0bfcf2e2b6af52df7b28ad3ba5b63b42cddba7d
Message-ID: <20261213010350.ndwg1PBj-lkp@intel.com>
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
branch HEAD: c0bfcf2e2b6af52df7b28ad3ba5b63b42cddba7d  pinctrl: mcp23s08: Protect temporary masking from concurrent enable/disable

elapsed time: 1574m

configs tested: 542
configs skipped: 13

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                        allnoconfig    gcc-16.2.0
alpha                       allyesconfig    gcc-16.2.0
alpha                          defconfig    gcc-16.2.0
alpha           randconfig-2000-20261211    gcc-8.5.0
alpha           randconfig-2000-20261212    gcc-8.5.0
alpha           randconfig-2001-20261211    gcc-8.5.0
alpha           randconfig-2001-20261212    gcc-8.5.0
alpha           randconfig-2200-20261211    gcc-8.5.0  smatch
alpha           randconfig-2200-20261212    gcc-10.5.0 smatch
alpha          randconfig-r2104-20261211    gcc-12.5.0 cocci
alpha          randconfig-r2105-20261211    gcc-14.4.0 cocci
alpha          randconfig-r2301-20261211    clang-17   sparse
arc                          allnoconfig    gcc-16.2.0
arc                     axs101_defconfig    gcc-16.2.0
arc                            defconfig    gcc-16.2.0
arc                    haps_hs_defconfig    gcc-16.2.0
arc                   nsim_700_defconfig    clang-17
arc                nsimosci_hs_defconfig    gcc-16.2.0
arc             randconfig-2000-20261211    gcc-8.5.0
arc             randconfig-2000-20261212    gcc-14.4.0
arc             randconfig-2001-20261211    gcc-8.5.0
arc             randconfig-2001-20261212    gcc-14.4.0
arc             randconfig-2002-20261211    gcc-8.5.0
arc             randconfig-2002-20261212    gcc-14.4.0
arc             randconfig-2003-20261211    gcc-8.5.0
arc             randconfig-2003-20261212    gcc-14.4.0
arc             randconfig-2004-20261211    gcc-8.5.0
arc             randconfig-2004-20261212    gcc-14.4.0
arc             randconfig-2005-20261211    gcc-8.5.0
arc             randconfig-2005-20261212    gcc-14.4.0
arc             randconfig-2006-20261211    clang-19
arc             randconfig-2006-20261212    gcc-8.5.0
arc             randconfig-2007-20261211    clang-19
arc             randconfig-2007-20261212    gcc-8.5.0
arc             randconfig-2200-20261211    gcc-9.5.0  smatch
arc             randconfig-2200-20261212    gcc-8.5.0  smatch
arc            randconfig-r2103-20261211    gcc-14.4.0 cocci
arc            randconfig-r2104-20261211    gcc-14.4.0 cocci
arm                          allnoconfig    gcc-16.2.0
arm                    bcm2835_defconfig    clang-17
arm                davinci_all_defconfig    gcc-16.2.0
arm                            defconfig    gcc-16.2.0
arm                     ep93xx_defconfig    gcc-16.2.0
arm                 footbridge_defconfig    gcc-16.2.0
arm                   keystone_defconfig    gcc-16.2.0
arm                    mv78xx0_defconfig    gcc-16.2.0
arm             randconfig-2000-20261211    clang-21
arm             randconfig-2000-20261212    gcc-9.5.0
arm             randconfig-2001-20261211    clang-21
arm             randconfig-2001-20261212    gcc-9.5.0
arm             randconfig-2002-20261211    clang-21
arm             randconfig-2002-20261212    gcc-9.5.0
arm             randconfig-2003-20261211    clang-19
arm             randconfig-2003-20261212    gcc-8.5.0
arm             randconfig-2004-20261211    clang-19
arm             randconfig-2004-20261212    gcc-8.5.0
arm             randconfig-2005-20261211    clang-19
arm             randconfig-2005-20261212    gcc-8.5.0
arm             randconfig-2006-20261211    clang-19
arm             randconfig-2006-20261212    gcc-8.5.0
arm             randconfig-2200-20261211    gcc-8.5.0  smatch
arm             randconfig-2200-20261212    clang-17   smatch
arm            randconfig-r2111-20261211    gcc-11.5.0 cocci
arm            randconfig-r2303-20261211    clang-17   sparse
arm                        rpc_defconfig    gcc-16.2.0
arm                   vexpress_defconfig    gcc-16.2.0
arm               vt8500_v6_v7_defconfig    gcc-16.2.0
arm64                        allnoconfig    gcc-16.2.0
arm64                          defconfig    gcc-16.2.0
arm64           randconfig-2000-20261211    clang-21
arm64           randconfig-2000-20261212    gcc-9.5.0
arm64           randconfig-2001-20261211    clang-21
arm64           randconfig-2001-20261212    gcc-9.5.0
arm64           randconfig-2002-20261211    clang-21
arm64           randconfig-2002-20261212    gcc-9.5.0
arm64           randconfig-2003-20261211    gcc-9.5.0
arm64           randconfig-2003-20261212    gcc-14.4.0
arm64           randconfig-2004-20261211    gcc-9.5.0
arm64           randconfig-2004-20261212    gcc-14.4.0
arm64           randconfig-2005-20261211    gcc-9.5.0
arm64           randconfig-2005-20261212    gcc-14.4.0
arm64           randconfig-2006-20261211    gcc-9.5.0
arm64           randconfig-2006-20261212    gcc-14.4.0
arm64           randconfig-2200-20261212    gcc-8.5.0  smatch
arm64          randconfig-r2100-20261212    gcc-11.5.0 cocci
arm64          randconfig-r2102-20261212    gcc-11.5.0 cocci
csky                         allnoconfig    gcc-16.2.0
csky                           defconfig    gcc-16.2.0
csky            randconfig-2000-20261211    gcc-11.5.0
csky            randconfig-2000-20261212    gcc-16.2.0
csky            randconfig-2001-20261211    gcc-11.5.0
csky            randconfig-2001-20261212    gcc-16.2.0
csky            randconfig-2002-20261211    gcc-9.5.0
csky            randconfig-2002-20261212    gcc-14.4.0
csky            randconfig-2003-20261211    gcc-9.5.0
csky            randconfig-2003-20261212    gcc-14.4.0
csky            randconfig-2200-20261211    gcc-9.5.0  smatch
csky            randconfig-2200-20261212    gcc-10.5.0 smatch
csky           randconfig-r2102-20261211    gcc-14.4.0 cocci
csky           randconfig-r2103-20261211    gcc-12.5.0 cocci
csky           randconfig-r2105-20261211    gcc-12.5.0 cocci
csky           randconfig-r2305-20261212    gcc-11.5.0 sparse
hexagon                     allmodconfig    gcc-16.2.0
hexagon                      allnoconfig    gcc-16.2.0
hexagon                        defconfig    gcc-16.2.0
hexagon         randconfig-2000-20261211    gcc-11.5.0
hexagon         randconfig-2000-20261212    gcc-16.2.0
hexagon         randconfig-2001-20261211    gcc-11.5.0
hexagon         randconfig-2001-20261212    gcc-16.2.0
hexagon         randconfig-2002-20261211    clang-24
hexagon         randconfig-2002-20261212    clang-24
hexagon         randconfig-2003-20261211    clang-24
hexagon         randconfig-2003-20261212    clang-24
hexagon         randconfig-2200-20261211    clang-20   smatch
hexagon         randconfig-2200-20261212    clang-24   smatch
i386                         allnoconfig    gcc-16.2.0
i386                           defconfig    gcc-16.2.0
i386            randconfig-2000-20261211    clang-22
i386            randconfig-2000-20261212    clang-22
i386            randconfig-2001-20261211    clang-22
i386            randconfig-2001-20261212    clang-22
i386            randconfig-2002-20261211    clang-22
i386            randconfig-2002-20261212    clang-22
i386            randconfig-2003-20261211    clang-22
i386            randconfig-2003-20261212    clang-22
i386            randconfig-2004-20261211    clang-22
i386            randconfig-2004-20261212    clang-22
i386            randconfig-2005-20261211    clang-22
i386            randconfig-2005-20261212    clang-22
i386            randconfig-2006-20261211    gcc-14
i386            randconfig-2006-20261212    clang-22
i386            randconfig-2006-20261212    clang-23
i386            randconfig-2007-20261211    gcc-14
i386            randconfig-2007-20261212    clang-22
i386            randconfig-2007-20261212    clang-23
i386            randconfig-2008-20261211    gcc-14
i386            randconfig-2008-20261212    clang-22
i386            randconfig-2008-20261212    clang-23
i386            randconfig-2009-20261211    gcc-14
i386            randconfig-2009-20261212    clang-22
i386            randconfig-2009-20261212    clang-23
i386            randconfig-2010-20261211    gcc-14
i386            randconfig-2010-20261212    clang-22
i386            randconfig-2010-20261212    clang-23
i386            randconfig-2011-20261211    gcc-14
i386            randconfig-2011-20261212    clang-22
i386            randconfig-2011-20261212    clang-23
i386            randconfig-2012-20261211    gcc-14
i386            randconfig-2012-20261212    clang-22
i386            randconfig-2012-20261212    clang-23
i386            randconfig-2100-20261211    clang-22   cocci
i386            randconfig-2100-20261212    clang-22   cocci
i386            randconfig-2101-20261211    clang-22   cocci
i386            randconfig-2101-20261212    clang-22   cocci
i386            randconfig-2102-20261211    clang-22   cocci
i386            randconfig-2102-20261212    clang-22   cocci
i386            randconfig-2103-20261211    clang-22   cocci
i386            randconfig-2103-20261212    clang-22   cocci
i386            randconfig-2104-20261211    clang-22   cocci
i386            randconfig-2104-20261212    clang-22   cocci
i386            randconfig-2105-20261211    clang-22   cocci
i386            randconfig-2105-20261212    clang-22   cocci
i386            randconfig-2200-20261211    clang-22   smatch
i386            randconfig-2200-20261211    clang-23   smatch
i386            randconfig-2200-20261212    gcc-14     smatch
i386            randconfig-2300-20261211    gcc-14     sparse
i386            randconfig-2300-20261212    clang-22   sparse
i386            randconfig-2301-20261211    gcc-14     sparse
i386            randconfig-2301-20261212    clang-22   sparse
i386            randconfig-2302-20261211    gcc-14     sparse
i386            randconfig-2302-20261212    clang-22   sparse
i386           randconfig-r2103-20261212    gcc-11.5.0 cocci
i386           randconfig-r2105-20261212    gcc-11.5.0 cocci
loongarch                    allnoconfig    gcc-16.2.0
loongarch                      defconfig    clang-22
loongarch                      defconfig    clang-24
loongarch           loongson64_defconfig    gcc-16.2.0
loongarch       randconfig-2000-20261211    gcc-9.5.0
loongarch       randconfig-2000-20261212    gcc-10.5.0
loongarch       randconfig-2001-20261211    gcc-9.5.0
loongarch       randconfig-2001-20261212    gcc-10.5.0
loongarch       randconfig-2002-20261211    clang-24
loongarch       randconfig-2002-20261212    clang-24
loongarch       randconfig-2003-20261211    clang-24
loongarch       randconfig-2003-20261212    clang-24
loongarch       randconfig-2200-20261211    clang-21   smatch
loongarch       randconfig-2200-20261212    clang-24   smatch
loongarch      randconfig-r2106-20261211    gcc-11.5.0 cocci
loongarch      randconfig-r2108-20261211    gcc-11.5.0 cocci
loongarch      randconfig-r2109-20261211    gcc-16.2.0 cocci
loongarch      randconfig-r2302-20261211    clang-17   sparse
loongarch      randconfig-r2305-20261211    clang-17   sparse
m68k                         allnoconfig    gcc-16.2.0
m68k                    amcore_defconfig    gcc-16.2.0
m68k                           defconfig    clang-22
m68k                           defconfig    clang-24
m68k                     hp300_defconfig    gcc-16.2.0
m68k                  m5275evb_defconfig    gcc-16.2.0
m68k                  m5329evb_defconfig    clang-17
m68k            randconfig-2000-20261211    gcc-8.5.0
m68k            randconfig-2000-20261212    gcc-8.5.0
m68k            randconfig-2001-20261211    gcc-8.5.0
m68k            randconfig-2001-20261212    gcc-8.5.0
m68k            randconfig-2200-20261211    gcc-16.2.0 smatch
m68k            randconfig-2200-20261212    gcc-15.3.0 smatch
m68k           randconfig-r2101-20261212    gcc-11.5.0 cocci
m68k           randconfig-r2111-20261212    gcc-8.5.0  cocci
microblaze                   allnoconfig    gcc-16.2.0
microblaze                     defconfig    clang-22
microblaze                     defconfig    clang-24
microblaze      randconfig-2000-20261211    gcc-8.5.0
microblaze      randconfig-2000-20261212    gcc-8.5.0
microblaze      randconfig-2001-20261211    gcc-8.5.0
microblaze      randconfig-2001-20261212    gcc-8.5.0
microblaze      randconfig-2200-20261211    gcc-9.5.0  smatch
microblaze      randconfig-2200-20261212    gcc-8.5.0  smatch
microblaze     randconfig-r2100-20261211    gcc-12.5.0 cocci
microblaze     randconfig-r2107-20261211    gcc-11.5.0 cocci
microblaze     randconfig-r2300-20261211    clang-17   sparse
mips                         allnoconfig    gcc-16.2.0
mips                 maltaaprp_defconfig    clang-17
mips             maltasmvp_eva_defconfig    gcc-16.2.0
mips            randconfig-2000-20261211    gcc-15.3.0
mips            randconfig-2000-20261212    clang-22
mips            randconfig-2001-20261211    gcc-15.3.0
mips            randconfig-2001-20261212    clang-22
mips            randconfig-2002-20261211    gcc-15.3.0
mips            randconfig-2002-20261212    clang-22
mips            randconfig-2200-20261211    clang-24   smatch
mips            randconfig-2200-20261212    clang-20   smatch
mips           randconfig-r2107-20261212    clang-18   cocci
mips           randconfig-r2110-20261212    gcc-8.5.0  cocci
mips                    rt305x_defconfig    gcc-16.2.0
nios2                       allmodconfig    clang-20
nios2                       allmodconfig    clang-24
nios2                        allnoconfig    clang-24
nios2                          defconfig    clang-22
nios2                          defconfig    clang-24
nios2           randconfig-2000-20261211    gcc-9.5.0
nios2           randconfig-2000-20261212    gcc-10.5.0
nios2           randconfig-2001-20261211    gcc-9.5.0
nios2           randconfig-2001-20261212    gcc-10.5.0
nios2           randconfig-2002-20261211    clang-24
nios2           randconfig-2002-20261212    clang-24
nios2           randconfig-2003-20261211    clang-24
nios2           randconfig-2003-20261212    clang-24
nios2           randconfig-2200-20261211    gcc-8.5.0  smatch
nios2           randconfig-2200-20261212    gcc-10.5.0 smatch
nios2          randconfig-r2107-20261212    gcc-8.5.0  cocci
nios2          randconfig-r2108-20261211    gcc-16.2.0 cocci
openrisc                    allmodconfig    clang-20
openrisc                    allmodconfig    clang-24
openrisc                     allnoconfig    clang-24
openrisc              de0_nano_defconfig    gcc-16.2.0
openrisc    de0_nano_multicore_defconfig    gcc-16.2.0
openrisc                       defconfig    gcc-16.2.0
openrisc        randconfig-2000-20261211    gcc-15.3.0
openrisc        randconfig-2000-20261212    clang-22
openrisc        randconfig-2001-20261211    gcc-15.3.0
openrisc        randconfig-2001-20261212    clang-22
openrisc        randconfig-2002-20261211    gcc-15.3.0
openrisc        randconfig-2002-20261212    clang-22
openrisc        randconfig-2200-20261211    gcc-9.5.0  smatch
openrisc        randconfig-2200-20261212    gcc-14.4.0 smatch
openrisc       randconfig-r2106-20261212    clang-18   cocci
openrisc       randconfig-r2109-20261211    gcc-11.5.0 cocci
openrisc       randconfig-r2110-20261211    gcc-16.2.0 cocci
openrisc       randconfig-r2302-20261212    gcc-11.5.0 sparse
parisc                       allnoconfig    clang-24
parisc                      allyesconfig    clang-17
parisc                      allyesconfig    clang-24
parisc                         defconfig    gcc-16.2.0
parisc          randconfig-2000-20261211    gcc-9.5.0
parisc          randconfig-2000-20261212    gcc-10.5.0
parisc          randconfig-2001-20261211    gcc-9.5.0
parisc          randconfig-2001-20261212    gcc-10.5.0
parisc          randconfig-2002-20261211    gcc-10.5.0
parisc          randconfig-2002-20261212    clang-24
parisc          randconfig-2003-20261211    gcc-10.5.0
parisc          randconfig-2003-20261212    clang-24
parisc          randconfig-2200-20261211    gcc-15.3.0 smatch
parisc          randconfig-2200-20261212    gcc-12.5.0 smatch
parisc64                       defconfig    clang-22
parisc64                       defconfig    clang-24
powerpc                      allnoconfig    clang-24
powerpc            canyonlands_defconfig    gcc-16.2.0
powerpc                 ppc64e_defconfig    clang-17
powerpc         randconfig-2000-20261211    gcc-16.2.0
powerpc         randconfig-2000-20261212    gcc-8.5.0
powerpc         randconfig-2001-20261211    gcc-16.2.0
powerpc         randconfig-2001-20261212    gcc-8.5.0
powerpc         randconfig-2002-20261211    gcc-16.2.0
powerpc         randconfig-2002-20261212    gcc-8.5.0
powerpc         randconfig-2003-20261211    gcc-10.5.0
powerpc         randconfig-2003-20261212    clang-24
powerpc         randconfig-2004-20261211    gcc-10.5.0
powerpc         randconfig-2004-20261212    clang-24
powerpc         randconfig-2200-20261211    clang-17   smatch
powerpc        randconfig-r2108-20261212    gcc-8.5.0  cocci
powerpc        randconfig-r2110-20261211    gcc-11.5.0 cocci
powerpc                sequoia_defconfig    gcc-16.2.0
powerpc                tqm8555_defconfig    clang-17
powerpc                tqm8555_defconfig    gcc-16.2.0
powerpc                   warp_defconfig    clang-17
powerpc                   warp_defconfig    gcc-16.2.0
powerpc64       randconfig-2000-20261211    gcc-16.2.0
powerpc64       randconfig-2000-20261212    gcc-8.5.0
powerpc64       randconfig-2001-20261211    gcc-16.2.0
powerpc64       randconfig-2001-20261212    gcc-8.5.0
powerpc64       randconfig-2002-20261211    gcc-16.2.0
powerpc64       randconfig-2002-20261212    gcc-8.5.0
powerpc64       randconfig-2003-20261211    gcc-10.5.0
powerpc64       randconfig-2003-20261212    clang-24
powerpc64       randconfig-2004-20261211    gcc-10.5.0
powerpc64       randconfig-2004-20261212    clang-24
powerpc64       randconfig-2200-20261211    clang-24   smatch
powerpc64       randconfig-2200-20261212    gcc-8.5.0  smatch
powerpc64      randconfig-r2106-20261211    gcc-16.2.0 cocci
powerpc64      randconfig-r2106-20261212    gcc-8.5.0  cocci
powerpc64      randconfig-r2109-20261211    gcc-11.5.0 cocci
powerpc64      randconfig-r2109-20261212    clang-18   cocci
powerpc64      randconfig-r2111-20261212    clang-18   cocci
riscv                        allnoconfig    clang-24
riscv                          defconfig    gcc-16.2.0
riscv           randconfig-2000-20261211    clang-24
riscv           randconfig-2000-20261212    gcc-11.5.0
riscv           randconfig-2001-20261211    clang-24
riscv           randconfig-2001-20261212    gcc-11.5.0
riscv           randconfig-2002-20261211    clang-24
riscv           randconfig-2002-20261212    gcc-11.5.0
riscv           randconfig-2003-20261211    clang-24
riscv           randconfig-2003-20261212    gcc-11.5.0
riscv           randconfig-2004-20261211    clang-24
riscv           randconfig-2004-20261212    gcc-11.5.0
riscv           randconfig-2005-20261211    clang-24
riscv           randconfig-2005-20261212    gcc-11.5.0
riscv           randconfig-2006-20261211    clang-24
riscv           randconfig-2006-20261212    gcc-11.5.0
riscv           randconfig-2007-20261211    clang-24
riscv           randconfig-2007-20261212    gcc-11.5.0
riscv           randconfig-2200-20261211    gcc-12.5.0 smatch
riscv           randconfig-2200-20261212    gcc-15.3.0 smatch
riscv          randconfig-r2101-20261211    gcc-12.5.0 cocci
riscv          randconfig-r2104-20261212    gcc-11.5.0 cocci
riscv          randconfig-r2108-20261211    gcc-11.5.0 cocci
s390                        allmodconfig    clang-17
s390                        allmodconfig    clang-24
s390                         allnoconfig    clang-24
s390                     debug_defconfig    clang-17
s390                           defconfig    gcc-16.2.0
s390            randconfig-2000-20261211    gcc-14.4.0
s390            randconfig-2000-20261212    gcc-13.5.0
s390            randconfig-2001-20261211    gcc-14.4.0
s390            randconfig-2001-20261212    gcc-13.5.0
s390            randconfig-2002-20261211    gcc-14.4.0
s390            randconfig-2002-20261212    gcc-13.5.0
s390            randconfig-2003-20261211    gcc-14.4.0
s390            randconfig-2003-20261212    gcc-13.5.0
s390            randconfig-2004-20261211    gcc-14.4.0
s390            randconfig-2004-20261212    gcc-13.5.0
s390            randconfig-2005-20261211    gcc-14.4.0
s390            randconfig-2005-20261212    gcc-13.5.0
s390            randconfig-2006-20261211    clang-24
s390            randconfig-2006-20261212    gcc-11.5.0
s390            randconfig-2007-20261211    clang-24
s390            randconfig-2007-20261212    gcc-11.5.0
s390            randconfig-2200-20261211    gcc-8.5.0  smatch
s390            randconfig-2200-20261212    clang-19   smatch
s390           randconfig-r2100-20261211    gcc-14.4.0 cocci
s390           randconfig-r2107-20261211    gcc-11.5.0 cocci
sh                          allmodconfig    gcc-16.2.0
sh                           allnoconfig    clang-24
sh                          allyesconfig    clang-17
sh                          allyesconfig    clang-24
sh                             defconfig    gcc-14
sh                     r7785rp_defconfig    gcc-16.2.0
sh              randconfig-2000-20261211    gcc-16.2.0
sh              randconfig-2000-20261212    gcc-16.2.0
sh              randconfig-2001-20261211    gcc-16.2.0
sh              randconfig-2001-20261212    gcc-16.2.0
sh              randconfig-2002-20261211    gcc-16.2.0
sh              randconfig-2002-20261212    gcc-16.2.0
sh              randconfig-2003-20261211    gcc-16.2.0
sh              randconfig-2003-20261212    gcc-16.2.0
sh              randconfig-2004-20261211    gcc-16.2.0
sh              randconfig-2004-20261212    gcc-16.2.0
sh              randconfig-2005-20261211    gcc-16.2.0
sh              randconfig-2005-20261212    gcc-16.2.0
sh              randconfig-2006-20261211    clang-24
sh              randconfig-2006-20261212    gcc-11.5.0
sh              randconfig-2007-20261211    clang-24
sh              randconfig-2007-20261212    gcc-11.5.0
sh              randconfig-2200-20261211    gcc-13.5.0 smatch
sh              randconfig-2200-20261212    gcc-10.5.0 smatch
sh             randconfig-r2108-20261212    clang-18   cocci
sh                      se7619_defconfig    gcc-16.2.0
sh                      se7722_defconfig    gcc-16.2.0
sh             sh7785lcr_32bit_defconfig    gcc-16.2.0
sh                         ul2_defconfig    gcc-16.2.0
sparc                        allnoconfig    clang-24
sparc                          defconfig    gcc-16.2.0
sparc           randconfig-2000-20261211    clang-24
sparc           randconfig-2000-20261212    gcc-8.5.0
sparc           randconfig-2001-20261211    clang-24
sparc           randconfig-2001-20261212    gcc-8.5.0
sparc           randconfig-2002-20261211    clang-24
sparc           randconfig-2002-20261212    clang-24
sparc           randconfig-2003-20261211    clang-24
sparc           randconfig-2003-20261212    clang-24
sparc           randconfig-2200-20261211    gcc-13.5.0 smatch
sparc          randconfig-r2102-20261211    gcc-12.5.0 cocci
sparc          randconfig-r2110-20261212    clang-18   cocci
sparc                  sparc64_defconfig    gcc-16.2.0
sparc64                     allmodconfig    clang-20
sparc64                     allmodconfig    clang-24
sparc64                        defconfig    gcc-14
sparc64         randconfig-2000-20261211    clang-24
sparc64         randconfig-2000-20261212    gcc-8.5.0
sparc64         randconfig-2001-20261211    clang-24
sparc64         randconfig-2001-20261212    gcc-8.5.0
sparc64         randconfig-2002-20261211    clang-24
sparc64         randconfig-2002-20261212    clang-24
sparc64         randconfig-2003-20261211    clang-24
sparc64         randconfig-2003-20261212    clang-24
sparc64         randconfig-2200-20261211    gcc-16.2.0 smatch
sparc64         randconfig-2200-20261212    clang-20   smatch
sparc64         randconfig-2200-20261212    clang-24   smatch
sparc64        randconfig-r2106-20261211    gcc-11.5.0 cocci
sparc64        randconfig-r2107-20261211    gcc-16.2.0 cocci
sparc64        randconfig-r2111-20261211    gcc-16.2.0 cocci
sparc64        randconfig-r2300-20261212    gcc-11.5.0 sparse
sparc64        randconfig-r2303-20261212    gcc-11.5.0 sparse
sparc64        randconfig-r2305-20261211    clang-17   sparse
um                          allmodconfig    clang-17
um                          allmodconfig    clang-24
um                           allnoconfig    clang-24
um                          allyesconfig    gcc-16.2.0
um                             defconfig    gcc-14
um                        i386_defconfig    gcc-14
um              randconfig-2000-20261211    clang-24
um              randconfig-2000-20261212    gcc-8.5.0
um              randconfig-2001-20261211    clang-24
um              randconfig-2001-20261212    gcc-8.5.0
um              randconfig-2002-20261211    clang-24
um              randconfig-2002-20261212    clang-24
um              randconfig-2003-20261211    clang-24
um              randconfig-2003-20261212    clang-24
um              randconfig-2200-20261211    gcc-14     smatch
um              randconfig-2200-20261212    clang-24   smatch
um             randconfig-r2101-20261211    gcc-14.4.0 cocci
um             randconfig-r2300-20261211    clang-17   sparse
um             randconfig-r2301-20261211    clang-17   sparse
um             randconfig-r2304-20261211    clang-17   sparse
um             randconfig-r2304-20261212    gcc-11.5.0 sparse
um                      x86_64_defconfig    gcc-14
x86_64                       allnoconfig    clang-24
x86_64                         defconfig    gcc-14
x86_64                             kexec    clang-22
x86_64                             kexec    clang-23
x86_64          randconfig-2000-20261211    gcc-14
x86_64          randconfig-2000-20261212    clang-22
x86_64          randconfig-2001-20261211    gcc-14
x86_64          randconfig-2001-20261212    clang-22
x86_64          randconfig-2002-20261211    gcc-14
x86_64          randconfig-2002-20261212    clang-22
x86_64          randconfig-2003-20261211    gcc-14
x86_64          randconfig-2003-20261212    clang-22
x86_64          randconfig-2004-20261211    gcc-14
x86_64          randconfig-2004-20261212    clang-22
x86_64          randconfig-2005-20261211    gcc-14
x86_64          randconfig-2005-20261212    clang-22
x86_64          randconfig-2006-20261211    clang-22
x86_64          randconfig-2006-20261212    clang-22
x86_64          randconfig-2007-20261211    clang-22
x86_64          randconfig-2007-20261212    clang-22
x86_64          randconfig-2008-20261211    clang-22
x86_64          randconfig-2008-20261212    clang-22
x86_64          randconfig-2009-20261211    clang-22
x86_64          randconfig-2009-20261212    clang-22
x86_64          randconfig-2010-20261211    clang-22
x86_64          randconfig-2010-20261212    clang-22
x86_64          randconfig-2011-20261211    clang-22
x86_64          randconfig-2011-20261212    clang-22
x86_64          randconfig-2100-20261211    gcc-14     cocci
x86_64          randconfig-2100-20261212    clang-22   cocci
x86_64          randconfig-2100-20261212    clang-23   cocci
x86_64          randconfig-2101-20261211    gcc-14     cocci
x86_64          randconfig-2101-20261212    clang-22   cocci
x86_64          randconfig-2101-20261212    clang-23   cocci
x86_64          randconfig-2102-20261211    gcc-14     cocci
x86_64          randconfig-2102-20261212    clang-22   cocci
x86_64          randconfig-2102-20261212    clang-23   cocci
x86_64          randconfig-2103-20261211    gcc-14     cocci
x86_64          randconfig-2103-20261212    clang-22   cocci
x86_64          randconfig-2103-20261212    clang-23   cocci
x86_64          randconfig-2104-20261211    gcc-14     cocci
x86_64          randconfig-2104-20261212    clang-22   cocci
x86_64          randconfig-2104-20261212    clang-23   cocci
x86_64          randconfig-2105-20261211    gcc-14     cocci
x86_64          randconfig-2105-20261212    clang-22   cocci
x86_64          randconfig-2105-20261212    clang-23   cocci
x86_64          randconfig-2200-20261211    gcc-14     smatch
x86_64          randconfig-2200-20261212    clang-23   smatch
x86_64          randconfig-2300-20261211    gcc-14     sparse
x86_64          randconfig-2300-20261212    clang-22   sparse
x86_64          randconfig-2301-20261211    gcc-14     sparse
x86_64          randconfig-2301-20261212    clang-22   sparse
x86_64          randconfig-2302-20261211    gcc-14     sparse
x86_64          randconfig-2302-20261212    clang-22   sparse
x86_64         randconfig-r2109-20261212    gcc-8.5.0  cocci
x86_64         randconfig-r2303-20261211    clang-17   sparse
x86_64                          rhel-9.4    clang-22
x86_64                          rhel-9.4    clang-23
x86_64                      rhel-9.4-bpf    clang-22
x86_64                      rhel-9.4-bpf    gcc-14
x86_64                     rhel-9.4-func    clang-22
x86_64                     rhel-9.4-func    clang-23
x86_64               rhel-9.4-kselftests    clang-22
x86_64               rhel-9.4-kselftests    clang-23
x86_64                    rhel-9.4-kunit    clang-22
x86_64                    rhel-9.4-kunit    gcc-14
x86_64                      rhel-9.4-ltp    clang-22
x86_64                      rhel-9.4-ltp    gcc-14
x86_64                     rhel-9.4-rust    clang-22
xtensa                      alldefconfig    gcc-16.2.0
xtensa                       allnoconfig    clang-24
xtensa                      allyesconfig    clang-20
xtensa                      allyesconfig    clang-24
xtensa                  common_defconfig    gcc-16.2.0
xtensa          randconfig-2000-20261211    gcc-11.5.0
xtensa          randconfig-2000-20261212    gcc-16.2.0
xtensa          randconfig-2001-20261211    gcc-11.5.0
xtensa          randconfig-2001-20261212    gcc-16.2.0
xtensa          randconfig-2002-20261211    clang-24
xtensa          randconfig-2002-20261212    clang-24
xtensa          randconfig-2003-20261211    clang-24
xtensa          randconfig-2003-20261212    clang-24
xtensa          randconfig-2200-20261211    gcc-8.5.0  smatch
xtensa          randconfig-2200-20261212    gcc-8.5.0  smatch
xtensa         randconfig-r2111-20261211    gcc-11.5.0 cocci
xtensa         randconfig-r2301-20261212    gcc-11.5.0 sparse
xtensa         randconfig-r2304-20261211    clang-17   sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
