Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360439;
	b=bP/GEeqmqTsntzFrpTtXb4fHbZRB1/3rwt2wD2ne0lNrwP6Jw6ALaXV7yVTNmVDgJqi9
	 0FpTiv/jp2Y9MFecSYmVdeiCvAU4FftiaETt4TlKQnVUufX1wecuOPepG+PmrwBH8hWng
	 laWBM3+bk2I+41CrvYCsU8lZVZpNSvPEZbr9Mb56qoh4dt2jPpaxlA28Hf5Rhq+DemXW2
	 UGbMepd/COcjdGrTnFulNxz4vI9ampNxO7RUlSt2An5ikwwhbN5sWD56q1mUJwWFTIA+6
	 pENcAK7c0VvafCg7Q5K3lmoThD5MqWwJ6NUV+LrCUZZ0s6GKX/FA+myIHDY0DeCH01g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360439;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=GxvnSerxa3vvACJ1YFrLkE51XEi3fGbpZbHhXoUwuDk=;
	b=k78exXJ53/zI9jB3fwg6KZBfPXdDT12y0zyPzaWgQkhl3ZwrvB6+ZDMPGaM4xEum+pho
	 CGN6utEM7e18Nht+tpYQHd0MbvK34GJR+cItTprT32TL1FQH4n3cnOT+fiM5awsBIUXEY
	 jcgVE+IYkrWn6n7tLr9538dBT6SNt/gjVm6csK4Xe//uXCclB96CDeVnTJrYcF+5UCWU4
	 Y/z2cWibWLe/4N/8Xkay38bGYcKcun9xKt33Ehseu2gYTleALuHfZgwJEYl0TWdaOQ2po
	 WQrf8Nc8r/kzHetlVwiyYbqPvGqGXbFgVom8Q0+l1bDeRaoYcURZWHa3B8rLbtD3M0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ilbTIhPX;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A484560A2616
	for <linux-gpio@vger.kernel.org>; Fri,  4 Dec 2026 05:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A484560A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ilbTIhPX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796360439; x=1827896439;
  h=date:from:to:cc:subject:message-id;
  bh=GxvnSerxa3vvACJ1YFrLkE51XEi3fGbpZbHhXoUwuDk=;
  b=ilbTIhPXvrZ2KmyV8ZTHcw+EcnEuGtJBpCoZsAOsM4lM0GmN5xOcJIfs
   iOWQlvuszDsQdhBUP97AFC61D00t//5w7xnEKQIwCNkkAvcHhPPnC3imd
   nbUw21pCFGsp0ZSbCIzI814QV6NoRVZmcTBf+NszvBAN9X6l1m/BLfaNx
   DHCygC6YfMgxr4kyJawUxXTdvhpYBsXioN7OArVk2u0rOQ2NdDD+yc8sm
   xnwbRam20VkSy0UgyFA24m7BJAPFPqToml5OcSDM7Sev/aCMKLnds4d1r
   Us9QPSp8EbQsj+C/8Zj1frqxZTUvh2sCiTjJMxlx8vHpIZq6t/ItdQjjn
   Q==;
X-CSE-ConnectionGUID: iEP3VyPKTEGqTxmuIQzcMQ==
X-CSE-MsgGUID: MjXEu6OxSPSrjh1uK6baXg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5355192"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5355192"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:00:38 -0800
X-CSE-ConnectionGUID: 5GGc6KXBR7CuRWrt/y4row==
X-CSE-MsgGUID: brHdjjdDTmiHLGcCMDh7kw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13988417"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa002.jf.intel.com with ESMTP; 03 Dec 2026 21:00:36 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZLPN-00000001jAp-411B;
	Fri, 04 Dec 2026 05:00:33 +0000
Date: Fri, 04 Dec 2026 12:59:48 +0800
From: kernel test robot <lkp@intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org
Subject: [brgl:gpio:for-current] BUILD SUCCESS
 f4379936003e4a233ed8d7b8ab299630bae85fec
Message-ID: <20261204125948.h0bt9D1H-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git gpio/for-current
branch HEAD: f4379936003e4a233ed8d7b8ab299630bae85fec  gpio: pxa: Publish the legacy IRQ domain after GPIO setup succeeds

elapsed time: 964m

configs tested: 541
configs skipped: 19

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261203    gcc-8.5.0
alpha                 randconfig-2001-20261203    gcc-8.5.0
alpha                 randconfig-2200-20261203    gcc-8.5.0  smatch
alpha                randconfig-r2105-20261203    gcc-14.4.0 cocci
alpha                randconfig-r2311-20261203    clang-20   sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-2000-20261203    gcc-12.5.0
arc                   randconfig-2001-20261203    gcc-12.5.0
arc                   randconfig-2002-20261203    gcc-12.5.0
arc                   randconfig-2003-20261203    gcc-12.5.0
arc                   randconfig-2004-20261203    gcc-12.5.0
arc                   randconfig-2005-20261203    gcc-12.5.0
arc                   randconfig-2200-20261203    gcc-8.5.0  smatch
arc                  randconfig-r2100-20261203    gcc-12.5.0 cocci
arc                  randconfig-r2100-20261203    gcc-14.4.0 cocci
arc                  randconfig-r2103-20261203    gcc-8.5.0  cocci
arc                  randconfig-r2107-20261203    gcc-8.5.0  cocci
arc                  randconfig-r2301-20261203    gcc-11.5.0 sparse
arc                  randconfig-r2304-20261203    clang-22   sparse
arc                  randconfig-r2306-20261203    gcc-8.5.0  sparse
arm                                allnoconfig    gcc-16.2.0
arm                         clps711x_defconfig    clang-19
arm                                  defconfig    gcc-16.2.0
arm                        imx_v6_v7_defconfig    clang-24
arm                        imx_v6_v7_defconfig    gcc-16.2.0
arm                       jornada720_defconfig    clang-24
arm                        multi_v4t_defconfig    clang-19
arm                        multi_v4t_defconfig    clang-24
arm                         multi_v5_defconfig    clang-19
arm                          mv78xx0_defconfig    clang-24
arm                   randconfig-2000-20261203    clang-24
arm                   randconfig-2000-20261204    gcc-15.3.0
arm                   randconfig-2001-20261203    clang-24
arm                   randconfig-2001-20261204    gcc-15.3.0
arm                   randconfig-2002-20261203    clang-24
arm                   randconfig-2002-20261204    gcc-15.3.0
arm                   randconfig-2200-20261203    clang-24   smatch
arm                  randconfig-r2102-20261203    clang-17   cocci
arm                  randconfig-r2102-20261203    gcc-15.3.0 cocci
arm                  randconfig-r2104-20261203    clang-17   cocci
arm                  randconfig-r2104-20261203    gcc-13.5.0 cocci
arm                  randconfig-r2105-20261203    gcc-12.5.0 cocci
arm                  randconfig-r2108-20261203    gcc-13.5.0 cocci
arm                  randconfig-r2303-20261203    gcc-16.2.0 sparse
arm                  randconfig-r2311-20261203    gcc-8.5.0  sparse
arm                         vexpress_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261204    clang-20
arm64                 randconfig-1001-20261204    clang-20
arm64                 randconfig-1002-20261204    clang-20
arm64                 randconfig-1003-20261204    clang-20
arm64                 randconfig-2000-20261203    clang-24
arm64                 randconfig-2000-20261204    gcc-15.3.0
arm64                 randconfig-2001-20261203    clang-24
arm64                 randconfig-2001-20261204    gcc-15.3.0
arm64                 randconfig-2002-20261203    clang-24
arm64                 randconfig-2002-20261204    gcc-15.3.0
arm64                 randconfig-2200-20261203    clang-21   smatch
arm64                 randconfig-2200-20261204    gcc-14.4.0 smatch
arm64                randconfig-r2101-20261203    clang-22   cocci
arm64                randconfig-r2105-20261203    gcc-15.3.0 cocci
arm64                randconfig-r2109-20261203    gcc-8.5.0  cocci
arm64                randconfig-r2110-20261203    gcc-13.5.0 cocci
arm64                randconfig-r2111-20261203    gcc-13.5.0 cocci
arm64                randconfig-r2305-20261203    gcc-9.5.0  sparse
arm64                randconfig-r2306-20261203    clang-19   sparse
csky                              alldefconfig    gcc-16.2.0
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261204    clang-20
csky                  randconfig-1001-20261204    clang-20
csky                  randconfig-2000-20261203    clang-24
csky                  randconfig-2000-20261204    clang-24
csky                  randconfig-2001-20261203    clang-24
csky                  randconfig-2001-20261204    clang-24
csky                  randconfig-2200-20261203    gcc-10.5.0 smatch
csky                 randconfig-r2102-20261203    gcc-14.4.0 cocci
csky                 randconfig-r2106-20261203    gcc-13.5.0 cocci
csky                 randconfig-r2107-20261203    gcc-14.4.0 cocci
csky                 randconfig-r2109-20261203    gcc-11.5.0 cocci
csky                 randconfig-r2305-20261203    gcc-16.2.0 sparse
csky                 randconfig-r2311-20261203    gcc-14     sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261204    gcc-11.5.0
hexagon               randconfig-1001-20261204    gcc-11.5.0
hexagon               randconfig-2000-20261203    clang-24
hexagon               randconfig-2000-20261204    clang-24
hexagon               randconfig-2001-20261203    clang-24
hexagon               randconfig-2001-20261204    clang-24
hexagon               randconfig-2200-20261203    clang-17   smatch
hexagon              randconfig-r2102-20261203    clang-22   cocci
hexagon              randconfig-r2103-20261203    gcc-12.5.0 cocci
hexagon              randconfig-r2104-20261203    gcc-14.4.0 cocci
hexagon              randconfig-r2105-20261203    gcc-13.5.0 cocci
hexagon              randconfig-r2302-20261203    clang-22   sparse
hexagon              randconfig-r2302-20261203    gcc-11.5.0 sparse
hexagon              randconfig-r2307-20261203    gcc-8.5.0  sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261204    gcc-14
i386        buildonly-randconfig-1001-20261204    gcc-14
i386        buildonly-randconfig-1002-20261204    gcc-14
i386        buildonly-randconfig-1003-20261204    gcc-14
i386        buildonly-randconfig-1004-20261204    gcc-14
i386        buildonly-randconfig-1005-20261204    gcc-14
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261204    gcc-14
i386                  randconfig-1001-20261204    gcc-14
i386                  randconfig-1002-20261204    gcc-14
i386                  randconfig-1003-20261204    gcc-14
i386                  randconfig-1004-20261204    gcc-14
i386                  randconfig-1005-20261204    gcc-14
i386                  randconfig-1006-20261204    gcc-14
i386                  randconfig-2000-20261203    gcc-14
i386                  randconfig-2000-20261204    gcc-14
i386                  randconfig-2001-20261203    gcc-14
i386                  randconfig-2001-20261204    gcc-14
i386                  randconfig-2002-20261203    gcc-14
i386                  randconfig-2002-20261204    gcc-14
i386                  randconfig-2003-20261203    gcc-14
i386                  randconfig-2003-20261204    gcc-14
i386                  randconfig-2004-20261203    gcc-14
i386                  randconfig-2004-20261204    gcc-14
i386                  randconfig-2005-20261203    gcc-14
i386                  randconfig-2005-20261204    gcc-14
i386                  randconfig-2100-20261203    gcc-14     cocci
i386                  randconfig-2101-20261203    gcc-14     cocci
i386                  randconfig-2102-20261203    gcc-14     cocci
i386                  randconfig-2103-20261203    gcc-14     cocci
i386                  randconfig-2104-20261203    gcc-14     cocci
i386                  randconfig-2105-20261203    gcc-14     cocci
i386                  randconfig-2200-20261203    gcc-14     smatch
i386                  randconfig-2200-20261204    gcc-14     smatch
i386                  randconfig-2300-20261203    gcc-14     sparse
i386                  randconfig-2301-20261203    gcc-14     sparse
i386                  randconfig-2302-20261203    gcc-14     sparse
i386                 randconfig-r2100-20261203    gcc-8.5.0  cocci
i386                 randconfig-r2107-20261203    gcc-16.2.0 cocci
i386                 randconfig-r2300-20261203    clang-17   sparse
i386                 randconfig-r2300-20261203    gcc-15.3.0 sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch             randconfig-1000-20261204    gcc-11.5.0
loongarch             randconfig-1001-20261204    gcc-11.5.0
loongarch             randconfig-2000-20261203    gcc-16.2.0
loongarch             randconfig-2000-20261204    clang-24
loongarch             randconfig-2001-20261203    gcc-16.2.0
loongarch             randconfig-2001-20261204    clang-24
loongarch             randconfig-2200-20261203    clang-24   smatch
loongarch            randconfig-r2101-20261203    clang-17   cocci
loongarch            randconfig-r2103-20261203    gcc-13.5.0 cocci
loongarch            randconfig-r2103-20261203    gcc-8.5.0  cocci
loongarch            randconfig-r2105-20261203    clang-24   cocci
loongarch            randconfig-r2106-20261203    gcc-8.5.0  cocci
loongarch            randconfig-r2107-20261203    gcc-16.2.0 cocci
loongarch            randconfig-r2109-20261203    gcc-16.2.0 cocci
loongarch            randconfig-r2111-20261203    clang-22   cocci
loongarch            randconfig-r2308-20261203    gcc-14     sparse
loongarch            randconfig-r2308-20261203    gcc-16.2.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                         m5307c3_defconfig    clang-24
m68k                             mac_defconfig    gcc-16.2.0
m68k                           multi_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261203    gcc-8.5.0
m68k                  randconfig-2001-20261203    gcc-8.5.0
m68k                  randconfig-2200-20261203    gcc-11.5.0 smatch
m68k                 randconfig-r2101-20261203    gcc-14.4.0 cocci
m68k                 randconfig-r2102-20261203    gcc-12.5.0 cocci
m68k                 randconfig-r2103-20261203    gcc-14.4.0 cocci
m68k                 randconfig-r2106-20261203    gcc-16.2.0 cocci
m68k                 randconfig-r2108-20261204    gcc-8.5.0  cocci
m68k                 randconfig-r2300-20261203    gcc-11.5.0 sparse
m68k                 randconfig-r2302-20261203    gcc-16.2.0 sparse
m68k                 randconfig-r2304-20261203    gcc-8.5.0  sparse
m68k                 randconfig-r2308-20261203    clang-20   sparse
m68k                 randconfig-r2311-20261203    gcc-16.2.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze            randconfig-2000-20261203    gcc-8.5.0
microblaze            randconfig-2001-20261203    gcc-8.5.0
microblaze            randconfig-2200-20261203    gcc-8.5.0  smatch
microblaze           randconfig-r2102-20261203    gcc-15.3.0 cocci
microblaze           randconfig-r2103-20261203    gcc-14.4.0 cocci
microblaze           randconfig-r2109-20261203    clang-22   cocci
microblaze           randconfig-r2110-20261203    gcc-8.5.0  cocci
microblaze           randconfig-r2303-20261203    gcc-16.2.0 sparse
microblaze           randconfig-r2304-20261203    gcc-16.2.0 sparse
microblaze           randconfig-r2306-20261203    gcc-16.2.0 sparse
microblaze           randconfig-r2307-20261203    gcc-14     sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                           malta_defconfig    gcc-16.2.0
mips                       malta_kvm_defconfig    clang-19
mips                       pic32mzda_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261203    gcc-16.2.0
mips                  randconfig-2001-20261203    gcc-16.2.0
mips                  randconfig-2002-20261203    gcc-16.2.0
mips                  randconfig-2200-20261203    clang-17   smatch
mips                 randconfig-r2100-20261203    gcc-8.5.0  cocci
mips                 randconfig-r2102-20261203    clang-24   cocci
mips                 randconfig-r2102-20261203    gcc-13.5.0 cocci
mips                 randconfig-r2104-20261203    gcc-8.5.0  cocci
mips                 randconfig-r2105-20261203    clang-17   cocci
mips                 randconfig-r2106-20261203    gcc-8.5.0  cocci
mips                 randconfig-r2110-20261203    gcc-8.5.0  cocci
mips                 randconfig-r2111-20261203    gcc-8.5.0  cocci
mips                 randconfig-r2300-20261203    clang-22   sparse
mips                 randconfig-r2306-20261203    gcc-11.5.0 sparse
mips                 randconfig-r2307-20261203    clang-19   sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                 randconfig-1000-20261204    gcc-11.5.0
nios2                 randconfig-1001-20261204    gcc-11.5.0
nios2                 randconfig-2000-20261203    gcc-16.2.0
nios2                 randconfig-2000-20261204    clang-24
nios2                 randconfig-2001-20261203    gcc-16.2.0
nios2                 randconfig-2001-20261204    clang-24
nios2                 randconfig-2200-20261203    gcc-10.5.0 smatch
nios2                randconfig-r2101-20261203    clang-24   cocci
nios2                randconfig-r2101-20261203    gcc-12.5.0 cocci
nios2                randconfig-r2102-20261203    gcc-8.5.0  cocci
nios2                randconfig-r2103-20261203    gcc-15.3.0 cocci
nios2                randconfig-r2108-20261203    gcc-14.4.0 cocci
nios2                randconfig-r2109-20261203    gcc-13.5.0 cocci
nios2                randconfig-r2110-20261204    gcc-8.5.0  cocci
nios2                randconfig-r2111-20261204    gcc-8.5.0  cocci
nios2                randconfig-r2302-20261203    gcc-9.5.0  sparse
nios2                randconfig-r2303-20261203    gcc-8.5.0  sparse
nios2                randconfig-r2310-20261203    gcc-11.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261203    gcc-16.2.0
openrisc              randconfig-2001-20261203    gcc-16.2.0
openrisc              randconfig-2002-20261203    gcc-16.2.0
openrisc              randconfig-2200-20261203    gcc-16.2.0 smatch
openrisc             randconfig-r2100-20261203    gcc-15.3.0 cocci
openrisc             randconfig-r2103-20261203    clang-24   cocci
openrisc             randconfig-r2108-20261203    gcc-8.5.0  cocci
openrisc             randconfig-r2110-20261203    clang-22   cocci
openrisc             randconfig-r2111-20261203    gcc-14.4.0 cocci
openrisc             randconfig-r2305-20261203    gcc-11.5.0 sparse
openrisc             randconfig-r2308-20261203    clang-19   sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261203    gcc-8.5.0
parisc                randconfig-1000-20261204    gcc-9.5.0
parisc                randconfig-1001-20261203    gcc-8.5.0
parisc                randconfig-1001-20261204    gcc-9.5.0
parisc                randconfig-2000-20261203    gcc-16.2.0
parisc                randconfig-2000-20261204    clang-24
parisc                randconfig-2001-20261203    gcc-16.2.0
parisc                randconfig-2001-20261204    clang-24
parisc                randconfig-2200-20261203    gcc-16.2.0 smatch
parisc                randconfig-2200-20261204    gcc-11.5.0 smatch
parisc               randconfig-r2104-20261203    clang-22   cocci
parisc               randconfig-r2104-20261203    gcc-14.4.0 cocci
parisc               randconfig-r2106-20261203    gcc-14.4.0 cocci
parisc               randconfig-r2107-20261203    gcc-13.5.0 cocci
parisc               randconfig-r2109-20261203    gcc-16.2.0 cocci
parisc               randconfig-r2109-20261203    gcc-8.5.0  cocci
parisc               randconfig-r2109-20261204    gcc-8.5.0  cocci
parisc               randconfig-r2111-20261203    gcc-16.2.0 cocci
parisc               randconfig-r2301-20261203    gcc-8.5.0  sparse
parisc               randconfig-r2311-20261203    clang-19   sparse
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                       arches_defconfig    gcc-16.2.0
powerpc                      ep8248e_defconfig    gcc-16.2.0
powerpc                      kmeter1_defconfig    clang-19
powerpc                     mvme5100_defconfig    gcc-16.2.0
powerpc               randconfig-1000-20261203    gcc-8.5.0
powerpc               randconfig-1000-20261204    gcc-9.5.0
powerpc               randconfig-1001-20261203    gcc-8.5.0
powerpc               randconfig-1001-20261204    gcc-9.5.0
powerpc               randconfig-2000-20261203    gcc-8.5.0
powerpc               randconfig-2000-20261204    clang-17
powerpc               randconfig-2001-20261203    gcc-8.5.0
powerpc               randconfig-2001-20261204    clang-17
powerpc               randconfig-2002-20261203    gcc-8.5.0
powerpc               randconfig-2002-20261204    clang-17
powerpc               randconfig-2200-20261203    gcc-15.3.0 smatch
powerpc              randconfig-r2100-20261203    gcc-14.4.0 cocci
powerpc              randconfig-r2101-20261203    gcc-8.5.0  cocci
powerpc              randconfig-r2102-20261203    gcc-8.5.0  cocci
powerpc              randconfig-r2105-20261203    gcc-8.5.0  cocci
powerpc              randconfig-r2106-20261203    gcc-16.2.0 cocci
powerpc              randconfig-r2106-20261203    gcc-8.5.0  cocci
powerpc              randconfig-r2106-20261204    gcc-8.5.0  cocci
powerpc              randconfig-r2109-20261203    gcc-8.5.0  cocci
powerpc              randconfig-r2304-20261203    gcc-16.2.0 sparse
powerpc              randconfig-r2305-20261203    clang-17   sparse
powerpc              randconfig-r2305-20261203    clang-22   sparse
powerpc              randconfig-r2305-20261203    gcc-8.5.0  sparse
powerpc              randconfig-r2310-20261203    clang-19   sparse
powerpc                      redwood_defconfig    gcc-16.2.0
powerpc                      sequoia_defconfig    gcc-16.2.0
powerpc                   storcenter_defconfig    clang-19
powerpc                      tqm8540_defconfig    clang-24
powerpc                  xes_mpc85xx_defconfig    clang-19
powerpc64             randconfig-1000-20261203    gcc-8.5.0
powerpc64             randconfig-1000-20261204    gcc-9.5.0
powerpc64             randconfig-1001-20261203    gcc-8.5.0
powerpc64             randconfig-1001-20261204    gcc-9.5.0
powerpc64             randconfig-2000-20261203    gcc-8.5.0
powerpc64             randconfig-2000-20261204    clang-17
powerpc64             randconfig-2001-20261203    gcc-8.5.0
powerpc64             randconfig-2001-20261204    clang-17
powerpc64             randconfig-2002-20261203    gcc-8.5.0
powerpc64             randconfig-2002-20261204    clang-17
powerpc64             randconfig-2200-20261203    gcc-8.5.0  smatch
powerpc64             randconfig-2200-20261204    gcc-10.5.0 smatch
powerpc64            randconfig-r2100-20261203    gcc-13.5.0 cocci
powerpc64            randconfig-r2104-20261203    clang-24   cocci
powerpc64            randconfig-r2106-20261203    gcc-8.5.0  cocci
powerpc64            randconfig-r2110-20261203    gcc-11.5.0 cocci
powerpc64            randconfig-r2110-20261203    gcc-14.4.0 cocci
powerpc64            randconfig-r2308-20261203    gcc-11.5.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                     nommu_virt_defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261203    clang-22
riscv                 randconfig-2001-20261203    clang-22
riscv                 randconfig-2002-20261203    clang-22
riscv                 randconfig-2003-20261203    clang-22
riscv                 randconfig-2004-20261203    clang-22
riscv                 randconfig-2005-20261203    clang-22
riscv                 randconfig-2200-20261203    gcc-8.5.0  smatch
riscv                randconfig-r2100-20261203    clang-17   cocci
riscv                randconfig-r2101-20261203    gcc-15.3.0 cocci
riscv                randconfig-r2103-20261203    clang-17   cocci
riscv                randconfig-r2108-20261203    gcc-11.5.0 cocci
riscv                randconfig-r2110-20261203    gcc-16.2.0 cocci
riscv                randconfig-r2111-20261203    gcc-11.5.0 cocci
riscv                randconfig-r2304-20261203    gcc-11.5.0 sparse
riscv                randconfig-r2310-20261203    clang-20   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261203    gcc-11.5.0
s390                  randconfig-2001-20261203    gcc-11.5.0
s390                  randconfig-2002-20261203    gcc-11.5.0
s390                  randconfig-2003-20261203    gcc-11.5.0
s390                  randconfig-2004-20261203    gcc-11.5.0
s390                  randconfig-2005-20261203    gcc-11.5.0
s390                  randconfig-2200-20261203    clang-17   smatch
s390                 randconfig-r2100-20261203    clang-24   cocci
s390                 randconfig-r2101-20261203    clang-22   cocci
s390                 randconfig-r2101-20261203    gcc-13.5.0 cocci
s390                 randconfig-r2101-20261203    gcc-8.5.0  cocci
s390                 randconfig-r2103-20261203    clang-22   cocci
s390                 randconfig-r2105-20261203    gcc-8.5.0  cocci
s390                 randconfig-r2107-20261203    clang-22   cocci
s390                 randconfig-r2107-20261203    gcc-8.5.0  cocci
s390                 randconfig-r2108-20261203    gcc-16.2.0 cocci
s390                 randconfig-r2307-20261203    clang-20   sparse
s390                 randconfig-r2307-20261203    gcc-11.5.0 sparse
s390                 randconfig-r2309-20261203    gcc-11.5.0 sparse
s390                 randconfig-r2309-20261203    gcc-14     sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                         edosk7760_defconfig    gcc-16.2.0
sh                              espt_defconfig    clang-19
sh                    randconfig-2000-20261203    gcc-12.5.0
sh                    randconfig-2001-20261203    gcc-12.5.0
sh                    randconfig-2002-20261203    gcc-12.5.0
sh                    randconfig-2003-20261203    gcc-12.5.0
sh                    randconfig-2004-20261203    gcc-12.5.0
sh                    randconfig-2005-20261203    gcc-12.5.0
sh                    randconfig-2200-20261203    gcc-10.5.0 smatch
sh                   randconfig-r2101-20261203    gcc-14.4.0 cocci
sh                   randconfig-r2106-20261203    gcc-11.5.0 cocci
sh                   randconfig-r2108-20261203    gcc-8.5.0  cocci
sh                   randconfig-r2110-20261203    gcc-8.5.0  cocci
sh                   randconfig-r2111-20261203    gcc-16.2.0 cocci
sh                   randconfig-r2310-20261203    gcc-8.5.0  sparse
sh                           rsk7201_defconfig    gcc-16.2.0
sh                              sh03_defconfig    clang-24
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261204    clang-24
sparc                 randconfig-1001-20261204    clang-24
sparc                 randconfig-2000-20261203    clang-24
sparc                 randconfig-2000-20261204    gcc-14
sparc                 randconfig-2001-20261203    clang-24
sparc                 randconfig-2001-20261204    gcc-14
sparc                 randconfig-2200-20261203    gcc-14.4.0 smatch
sparc                randconfig-r2100-20261203    clang-22   cocci
sparc                randconfig-r2104-20261203    gcc-15.3.0 cocci
sparc                randconfig-r2300-20261203    gcc-16.2.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261204    clang-24
sparc64               randconfig-1001-20261204    clang-24
sparc64               randconfig-2000-20261203    clang-24
sparc64               randconfig-2000-20261204    gcc-14
sparc64               randconfig-2001-20261203    clang-24
sparc64               randconfig-2001-20261204    gcc-14
sparc64               randconfig-2200-20261203    clang-24   smatch
sparc64              randconfig-r2100-20261203    clang-22   cocci
sparc64              randconfig-r2104-20261203    clang-22   cocci
sparc64              randconfig-r2104-20261203    gcc-12.5.0 cocci
sparc64              randconfig-r2105-20261203    gcc-15.3.0 cocci
sparc64              randconfig-r2108-20261203    clang-22   cocci
sparc64              randconfig-r2108-20261203    gcc-16.2.0 cocci
sparc64              randconfig-r2109-20261203    gcc-14.4.0 cocci
sparc64              randconfig-r2110-20261203    gcc-8.5.0  cocci
sparc64              randconfig-r2111-20261203    gcc-11.5.0 cocci
sparc64              randconfig-r2111-20261203    gcc-8.5.0  cocci
sparc64              randconfig-r2302-20261203    clang-17   sparse
sparc64              randconfig-r2302-20261203    gcc-16.2.0 sparse
sparc64              randconfig-r2304-20261203    gcc-15.3.0 sparse
sparc64              randconfig-r2308-20261203    gcc-8.5.0  sparse
sparc64              randconfig-r2309-20261203    gcc-8.5.0  sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261204    clang-24
um                    randconfig-1001-20261204    clang-24
um                    randconfig-2000-20261203    clang-24
um                    randconfig-2000-20261204    gcc-14
um                    randconfig-2001-20261203    clang-24
um                    randconfig-2001-20261204    gcc-14
um                    randconfig-2200-20261203    clang-18   smatch
um                   randconfig-r2101-20261203    gcc-15.3.0 cocci
um                   randconfig-r2103-20261203    clang-22   cocci
um                   randconfig-r2106-20261203    gcc-11.5.0 cocci
um                   randconfig-r2107-20261203    gcc-8.5.0  cocci
um                   randconfig-r2110-20261203    gcc-11.5.0 cocci
um                   randconfig-r2110-20261203    gcc-16.2.0 cocci
um                   randconfig-r2303-20261203    clang-17   sparse
um                   randconfig-r2303-20261203    clang-22   sparse
um                   randconfig-r2309-20261203    clang-19   sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261203    gcc-13
x86_64      buildonly-randconfig-1001-20261203    gcc-13
x86_64      buildonly-randconfig-1002-20261203    gcc-13
x86_64      buildonly-randconfig-1003-20261203    gcc-13
x86_64      buildonly-randconfig-1004-20261203    gcc-13
x86_64      buildonly-randconfig-1005-20261203    gcc-13
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261204    clang-22
x86_64                randconfig-1001-20261204    clang-22
x86_64                randconfig-1002-20261204    clang-22
x86_64                randconfig-1003-20261204    clang-22
x86_64                randconfig-1004-20261204    clang-22
x86_64                randconfig-1005-20261204    clang-22
x86_64                randconfig-2000-20261203    gcc-14
x86_64                randconfig-2001-20261203    gcc-14
x86_64                randconfig-2002-20261203    gcc-14
x86_64                randconfig-2003-20261203    gcc-14
x86_64                randconfig-2004-20261203    gcc-14
x86_64                randconfig-2005-20261203    gcc-14
x86_64                randconfig-2100-20261203    clang-22   cocci
x86_64                randconfig-2101-20261203    clang-22   cocci
x86_64                randconfig-2102-20261203    clang-22   cocci
x86_64                randconfig-2103-20261203    clang-22   cocci
x86_64                randconfig-2104-20261203    clang-22   cocci
x86_64                randconfig-2105-20261203    clang-22   cocci
x86_64                randconfig-2200-20261203    gcc-14     smatch
x86_64                randconfig-2300-20261203    gcc-14     sparse
x86_64                randconfig-2301-20261203    gcc-14     sparse
x86_64                randconfig-2302-20261203    gcc-14     sparse
x86_64               randconfig-r2104-20261203    gcc-15.3.0 cocci
x86_64               randconfig-r2105-20261203    clang-22   cocci
x86_64               randconfig-r2106-20261203    clang-22   cocci
x86_64               randconfig-r2107-20261204    gcc-8.5.0  cocci
x86_64               randconfig-r2108-20261203    gcc-8.5.0  cocci
x86_64               randconfig-r2111-20261203    gcc-8.5.0  cocci
x86_64               randconfig-r2300-20261203    gcc-8.5.0  sparse
x86_64               randconfig-r2300-20261203    gcc-9.5.0  sparse
x86_64               randconfig-r2301-20261203    clang-22   sparse
x86_64               randconfig-r2303-20261203    gcc-9.5.0  sparse
x86_64               randconfig-r2304-20261203    clang-17   sparse
x86_64               randconfig-r2306-20261203    gcc-14     sparse
x86_64               randconfig-r2310-20261203    gcc-14     sparse
x86_64               randconfig-r2311-20261203    gcc-11.5.0 sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                        common_defconfig    clang-24
xtensa                   nommu_kc705_defconfig    gcc-16.2.0
xtensa                randconfig-1000-20261204    clang-24
xtensa                randconfig-1001-20261204    clang-24
xtensa                randconfig-2000-20261203    clang-24
xtensa                randconfig-2000-20261204    clang-24
xtensa                randconfig-2001-20261203    clang-24
xtensa                randconfig-2001-20261204    clang-24
xtensa                randconfig-2200-20261203    gcc-12.5.0 smatch
xtensa               randconfig-r2102-20261203    clang-22   cocci
xtensa               randconfig-r2102-20261203    gcc-14.4.0 cocci
xtensa               randconfig-r2103-20261203    gcc-15.3.0 cocci
xtensa               randconfig-r2104-20261203    gcc-8.5.0  cocci
xtensa               randconfig-r2105-20261203    gcc-14.4.0 cocci
xtensa               randconfig-r2107-20261203    gcc-11.5.0 cocci
xtensa               randconfig-r2107-20261203    gcc-8.5.0  cocci
xtensa               randconfig-r2108-20261203    gcc-8.5.0  cocci
xtensa               randconfig-r2109-20261203    gcc-8.5.0  cocci
xtensa               randconfig-r2301-20261203    gcc-16.2.0 sparse
xtensa               randconfig-r2301-20261203    gcc-9.5.0  sparse
xtensa               randconfig-r2302-20261203    gcc-8.5.0  sparse
xtensa               randconfig-r2304-20261203    gcc-9.5.0  sparse
xtensa               randconfig-r2305-20261203    gcc-15.3.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
