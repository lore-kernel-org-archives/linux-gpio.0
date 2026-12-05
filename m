Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796500239;
	b=QNp7fcrOJEEbzhqsdzpLs8VTHw6tfpxgKF/HrJyJSdEwX+oq3zfN5gPSY9FsAZFK73/o
	 ITKQrziOsDYNejpzpKx/ezxxICDoIDfLCT/hCyl7XbzpMPtlMQCqkTY/wATezuyh3Em16
	 wK74rai0PyVi5jKnQyQm++Qqyvcb35I2m8t/l21iJx+s6QQvcdiYK5arNbTSqwpY6/8CK
	 FzKe/HEHfmsRyZBh6OXZWK8TwRJstFj4r0P31muZsFxEwtKux/pLIi3zb/xWqbMf/yvZu
	 ynGvucB9UpieaLB9We1GYP72pcOHg3TYyWow6lFoGeKuXJM3RWGmNhuQ/MxEduRZA+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796500239;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=OtM8T5sx9iqhIQMP/sMRXQLD+sSJHvdAIvtM7zRodfo=;
	b=RF9XGNkF7lhtAzAilSfYp/7TvViOweuZgxhAYnf/d45x3qYEz+39nBbMekuFwZFxXtoX
	 79m8yxQAUc1KF1Rzr7/pIvGU53aeHWWFXTBKyhiA5JpLFtcRwEovo7JEO7ctqryQZjkkB
	 Q0lTKF+deYuauWj6vf3paV6tkqaT1PFXEA7+CbnHtu+ZTIfwlyTJZIvaNODivgfIadRjD
	 3OBbFc15/uYay/jKrxUiNg4PG9c9+sAXMRcI6HHxrOuDPc3Vo8/69/nKDSItXwGLn4fok
	 8blkUO9gQlXAVw9jCjvPiDaw8P0dCWlyBpZKVRrgTAB6X1Xenz2Q8AGveNk/iWjZnZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gHEBR36b;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF41606A322
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 19:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AF41606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gHEBR36b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796500239; x=1828036239;
  h=date:from:to:cc:subject:message-id;
  bh=OtM8T5sx9iqhIQMP/sMRXQLD+sSJHvdAIvtM7zRodfo=;
  b=gHEBR36biyJ2fr0b8CXA/5RsqxZEGxC/yPjR5dMEZVHSP8/80x5JdEoQ
   XVi8lkt+4F+16/GSVwZtuI8NuqRNYrBUBfotk//5VOXuWyTev5bioQFT1
   Lt6BVUsZ18HLhIk5W3GMqr2OwZwm1v8YEChrkWLBPPwo7RSY7lstddBdf
   4H7qFstoGQM0T1GBkprDIQtQs07qs6nodWvapqMaD5HfQqPvszceVdeaY
   CrWt9VK1t3P6CpPNyXNcEzYgBMLlR2LydV1HrzTlnBRs54wTz8wTJCtqx
   5lYAYIL08NPRCHW1E0UbMe+H2MZtv6zn8MSpLUN4LPkjKj5OeVQh5+AGh
   Q==;
X-CSE-ConnectionGUID: TSn+LgSoQWG1ivhBv+Bi7w==
X-CSE-MsgGUID: zcuqOTH8Q/ms1WZa7IOKbg==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5473091"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5473091"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:50:39 -0800
X-CSE-ConnectionGUID: OpByJoCAR6Kvz89QM5WYug==
X-CSE-MsgGUID: cgaO0oqzSUqCro+rxo0Bfg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5812407"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa010.jf.intel.com with ESMTP; 05 Dec 2026 11:50:37 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZvmF-00000001mrX-02lP;
	Sat, 05 Dec 2026 19:50:35 +0000
Date: Sun, 06 Dec 2026 03:49:39 +0800
From: kernel test robot <lkp@intel.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-gpio@vger.kernel.org
Subject: [linusw-pinctrl:devel] BUILD SUCCESS
 23e5f4afd3e5a2ad17f1f844eb4068bf1d0d138a
Message-ID: <20261206034939.BIJLxIRQ-lkp@intel.com>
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
branch HEAD: 23e5f4afd3e5a2ad17f1f844eb4068bf1d0d138a  pinctrl: cs42l43: Add GPIO controlled mic/spk mute LEDs

elapsed time: 796m

configs tested: 518
configs skipped: 16

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261205    gcc-16.2.0
alpha                 randconfig-2001-20261205    gcc-16.2.0
alpha                 randconfig-2200-20261205    gcc-12.5.0 smatch
alpha                randconfig-r2100-20261205    clang-22   cocci
alpha                randconfig-r2104-20261205    gcc-8.5.0  cocci
alpha                randconfig-r2111-20261205    gcc-13.5.0 cocci
alpha                randconfig-r2300-20261205    gcc-10.5.0 sparse
alpha                randconfig-r2302-20261205    gcc-8.5.0  sparse
alpha                randconfig-r2304-20261205    clang-22   sparse
alpha                randconfig-r2307-20261205    clang-17   sparse
alpha                randconfig-r2307-20261205    clang-24   sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                      nsimosci_hs_defconfig    gcc-16.2.0
arc                   randconfig-1000-20261205    gcc-15.3.0
arc                   randconfig-1000-20261206    gcc-8.5.0
arc                   randconfig-1001-20261205    gcc-15.3.0
arc                   randconfig-1001-20261206    gcc-8.5.0
arc                   randconfig-2000-20261205    gcc-14.4.0
arc                   randconfig-2001-20261205    gcc-14.4.0
arc                   randconfig-2002-20261205    gcc-14.4.0
arc                   randconfig-2003-20261205    gcc-14.4.0
arc                   randconfig-2004-20261205    gcc-14.4.0
arc                   randconfig-2005-20261205    gcc-14.4.0
arc                   randconfig-2200-20261205    gcc-12.5.0 smatch
arc                  randconfig-r2100-20261205    gcc-8.5.0  cocci
arc                  randconfig-r2102-20261205    gcc-14     cocci
arc                  randconfig-r2105-20261205    clang-22   cocci
arc                  randconfig-r2106-20261205    gcc-8.5.0  cocci
arc                  randconfig-r2109-20261205    gcc-16.2.0 cocci
arc                  randconfig-r2110-20261205    gcc-16.2.0 cocci
arc                  randconfig-r2300-20261205    gcc-8.5.0  sparse
arc                  randconfig-r2302-20261205    gcc-11.5.0 sparse
arc                  randconfig-r2306-20261205    gcc-11.5.0 sparse
arc                  randconfig-r2307-20261205    gcc-9.5.0  sparse
arc                     vdk_hs38_smp_defconfig    clang-24
arm                               alldefconfig    gcc-16.2.0
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                         clps711x_defconfig    gcc-16.2.0
arm                      davinci_all_defconfig    clang-24
arm                      davinci_all_defconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                       integrator_defconfig    gcc-16.2.0
arm                           ixp4xx_defconfig    gcc-16.2.0
arm                        omap2plus_defconfig    gcc-16.2.0
arm                           pxa168_defconfig    gcc-16.2.0
arm                           pxa910_defconfig    gcc-16.2.0
arm                             qcom_defconfig    clang-24
arm                   randconfig-1000-20261205    gcc-15.3.0
arm                   randconfig-1000-20261206    gcc-8.5.0
arm                   randconfig-1001-20261205    gcc-15.3.0
arm                   randconfig-1001-20261206    gcc-8.5.0
arm                   randconfig-1002-20261205    gcc-15.3.0
arm                   randconfig-1002-20261206    gcc-8.5.0
arm                   randconfig-1003-20261205    gcc-15.3.0
arm                   randconfig-1003-20261206    gcc-8.5.0
arm                   randconfig-2000-20261205    clang-18
arm                   randconfig-2001-20261205    clang-18
arm                   randconfig-2002-20261205    clang-18
arm                   randconfig-2200-20261205    gcc-8.5.0  smatch
arm                  randconfig-r2100-20261205    clang-22   cocci
arm                  randconfig-r2100-20261205    gcc-14     cocci
arm                  randconfig-r2303-20261205    clang-17   sparse
arm                  randconfig-r2303-20261205    gcc-8.5.0  sparse
arm                  randconfig-r2306-20261205    gcc-16.2.0 sparse
arm                  randconfig-r2308-20261205    gcc-11.5.0 sparse
arm                  randconfig-r2310-20261205    gcc-16.2.0 sparse
arm                  randconfig-r2311-20261205    gcc-11.5.0 sparse
arm                          wpcm450_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261205    clang-17
arm64                 randconfig-1001-20261205    clang-17
arm64                 randconfig-1002-20261205    clang-17
arm64                 randconfig-1003-20261205    clang-17
arm64                 randconfig-2000-20261205    clang-18
arm64                 randconfig-2001-20261205    clang-18
arm64                 randconfig-2002-20261205    clang-18
arm64                 randconfig-2200-20261205    clang-24   smatch
arm64                randconfig-r2100-20261205    clang-22   cocci
arm64                randconfig-r2100-20261205    gcc-9.5.0  cocci
arm64                randconfig-r2101-20261205    gcc-9.5.0  cocci
arm64                randconfig-r2102-20261205    clang-21   cocci
arm64                randconfig-r2103-20261205    gcc-8.5.0  cocci
arm64                randconfig-r2105-20261205    clang-21   cocci
arm64                randconfig-r2107-20261205    gcc-11.5.0 cocci
arm64                randconfig-r2300-20261205    clang-20   sparse
arm64                randconfig-r2300-20261205    clang-22   sparse
arm64                randconfig-r2301-20261205    clang-17   sparse
arm64                randconfig-r2303-20261205    clang-22   sparse
arm64                randconfig-r2303-20261205    gcc-10.5.0 sparse
arm64                randconfig-r2305-20261205    gcc-8.5.0  sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261205    clang-17
csky                  randconfig-1001-20261205    clang-17
csky                  randconfig-2000-20261205    clang-17
csky                  randconfig-2001-20261205    clang-17
csky                  randconfig-2200-20261205    gcc-16.2.0 smatch
csky                 randconfig-r2102-20261205    gcc-9.5.0  cocci
csky                 randconfig-r2103-20261205    clang-22   cocci
csky                 randconfig-r2103-20261205    gcc-9.5.0  cocci
csky                 randconfig-r2108-20261205    gcc-13.5.0 cocci
csky                 randconfig-r2108-20261205    gcc-8.5.0  cocci
csky                 randconfig-r2111-20261205    gcc-11.5.0 cocci
csky                 randconfig-r2305-20261205    gcc-10.5.0 sparse
csky                 randconfig-r2311-20261205    gcc-16.2.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261205    gcc-8.5.0
hexagon               randconfig-1000-20261206    gcc-10.5.0
hexagon               randconfig-1001-20261205    gcc-8.5.0
hexagon               randconfig-1001-20261206    gcc-10.5.0
hexagon               randconfig-2000-20261205    clang-17
hexagon               randconfig-2001-20261205    clang-17
hexagon               randconfig-2200-20261205    clang-20   smatch
hexagon              randconfig-r2102-20261205    clang-22   cocci
hexagon              randconfig-r2107-20261205    clang-22   cocci
hexagon              randconfig-r2109-20261205    clang-22   cocci
hexagon              randconfig-r2304-20261205    clang-17   sparse
hexagon              randconfig-r2309-20261205    gcc-11.5.0 sparse
hexagon              randconfig-r2310-20261205    clang-24   sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261205    gcc-14
i386                  randconfig-1000-20261206    gcc-12
i386                  randconfig-1001-20261205    gcc-14
i386                  randconfig-1001-20261206    gcc-12
i386                  randconfig-1002-20261205    gcc-14
i386                  randconfig-1002-20261206    gcc-12
i386                  randconfig-1003-20261205    gcc-14
i386                  randconfig-1003-20261206    gcc-12
i386                  randconfig-1004-20261205    gcc-14
i386                  randconfig-1004-20261206    gcc-12
i386                  randconfig-1005-20261205    gcc-14
i386                  randconfig-1005-20261206    gcc-12
i386                  randconfig-1006-20261205    gcc-14
i386                  randconfig-1006-20261206    gcc-12
i386                  randconfig-2000-20261205    gcc-14
i386                  randconfig-2001-20261205    gcc-14
i386                  randconfig-2002-20261205    gcc-14
i386                  randconfig-2003-20261205    gcc-14
i386                  randconfig-2004-20261205    gcc-14
i386                  randconfig-2005-20261205    gcc-14
i386                  randconfig-2100-20261205    gcc-14     cocci
i386                  randconfig-2101-20261205    gcc-14     cocci
i386                  randconfig-2102-20261205    gcc-14     cocci
i386                  randconfig-2103-20261205    gcc-14     cocci
i386                  randconfig-2104-20261205    gcc-14     cocci
i386                  randconfig-2105-20261205    gcc-14     cocci
i386                  randconfig-2200-20261205    clang-22   smatch
i386                  randconfig-2300-20261205    gcc-14     sparse
i386                  randconfig-2302-20261205    gcc-14     sparse
i386                 randconfig-r2101-20261205    clang-22   cocci
i386                 randconfig-r2102-20261205    gcc-9.5.0  cocci
i386                 randconfig-r2103-20261205    clang-22   cocci
i386                 randconfig-r2105-20261205    gcc-8.5.0  cocci
i386                 randconfig-r2108-20261205    gcc-11.5.0 cocci
i386                 randconfig-r2305-20261205    clang-22   sparse
i386                 randconfig-r2306-20261205    clang-17   sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261205    gcc-8.5.0
loongarch             randconfig-1000-20261206    gcc-10.5.0
loongarch             randconfig-1001-20261205    gcc-8.5.0
loongarch             randconfig-1001-20261206    gcc-10.5.0
loongarch             randconfig-2000-20261205    gcc-16.2.0
loongarch             randconfig-2001-20261205    gcc-16.2.0
loongarch             randconfig-2200-20261205    gcc-15.3.0 smatch
loongarch            randconfig-r2108-20261205    gcc-16.2.0 cocci
loongarch            randconfig-r2109-20261205    gcc-10.5.0 cocci
loongarch            randconfig-r2301-20261205    clang-22   sparse
loongarch            randconfig-r2308-20261205    gcc-11.5.0 sparse
loongarch            randconfig-r2309-20261205    gcc-16.2.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                          amcore_defconfig    clang-24
m68k                                 defconfig    clang-24
m68k                        m5208evb_defconfig    gcc-11.5.0
m68k                        m5235evb_defconfig    gcc-16.2.0
m68k                        m5275evb_defconfig    gcc-11.5.0
m68k                        m5275evb_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261205    gcc-16.2.0
m68k                  randconfig-2001-20261205    gcc-16.2.0
m68k                  randconfig-2200-20261205    gcc-9.5.0  smatch
m68k                 randconfig-r2101-20261205    clang-22   cocci
m68k                 randconfig-r2101-20261205    gcc-9.5.0  cocci
m68k                 randconfig-r2102-20261205    clang-22   cocci
m68k                 randconfig-r2104-20261205    clang-22   cocci
m68k                 randconfig-r2106-20261205    gcc-10.5.0 cocci
m68k                 randconfig-r2108-20261205    gcc-10.5.0 cocci
m68k                 randconfig-r2110-20261205    gcc-8.5.0  cocci
m68k                 randconfig-r2302-20261205    clang-17   sparse
m68k                 randconfig-r2305-20261205    gcc-11.5.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261205    gcc-16.2.0
microblaze            randconfig-2001-20261205    gcc-16.2.0
microblaze           randconfig-r2110-20261205    clang-22   cocci
microblaze           randconfig-r2301-20261205    gcc-10.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                           ath25_defconfig    gcc-16.2.0
mips                   cavium_octeon_defconfig    gcc-16.2.0
mips                          cobalt_defconfig    gcc-16.2.0
mips                      decstation_defconfig    gcc-11.5.0
mips                            ip22_defconfig    gcc-16.2.0
mips                       maltaaprp_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261205    gcc-16.2.0
mips                  randconfig-2001-20261205    gcc-16.2.0
mips                  randconfig-2002-20261205    gcc-16.2.0
mips                  randconfig-2200-20261205    clang-17   smatch
mips                 randconfig-r2101-20261205    gcc-8.5.0  cocci
mips                 randconfig-r2110-20261205    gcc-10.5.0 cocci
mips                 randconfig-r2111-20261205    gcc-10.5.0 cocci
mips                 randconfig-r2300-20261205    gcc-11.5.0 sparse
mips                 randconfig-r2300-20261205    gcc-8.5.0  sparse
mips                 randconfig-r2302-20261205    gcc-8.5.0  sparse
mips                 randconfig-r2304-20261205    gcc-10.5.0 sparse
mips                 randconfig-r2306-20261205    gcc-9.5.0  sparse
mips                 randconfig-r2308-20261205    gcc-9.5.0  sparse
nios2                             alldefconfig    gcc-11.5.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261205    gcc-8.5.0
nios2                 randconfig-1000-20261206    gcc-10.5.0
nios2                 randconfig-1001-20261205    gcc-8.5.0
nios2                 randconfig-1001-20261206    gcc-10.5.0
nios2                 randconfig-2000-20261205    gcc-16.2.0
nios2                 randconfig-2001-20261205    gcc-16.2.0
nios2                 randconfig-2200-20261205    gcc-8.5.0  smatch
nios2                randconfig-r2107-20261205    gcc-8.5.0  cocci
nios2                randconfig-r2108-20261205    gcc-8.5.0  cocci
nios2                randconfig-r2109-20261205    gcc-11.5.0 cocci
nios2                randconfig-r2308-20261205    clang-24   sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261205    gcc-16.2.0
openrisc              randconfig-2001-20261205    gcc-16.2.0
openrisc              randconfig-2002-20261205    gcc-16.2.0
openrisc              randconfig-2200-20261205    gcc-16.2.0 smatch
openrisc             randconfig-r2104-20261205    gcc-9.5.0  cocci
openrisc             randconfig-r2106-20261205    gcc-13.5.0 cocci
openrisc             randconfig-r2107-20261205    gcc-16.2.0 cocci
openrisc             randconfig-r2302-20261205    clang-22   sparse
openrisc             randconfig-r2307-20261205    gcc-9.5.0  sparse
openrisc             randconfig-r2310-20261205    gcc-11.5.0 sparse
openrisc             randconfig-r2311-20261205    clang-24   sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261205    gcc-16.2.0
parisc                randconfig-1001-20261205    gcc-16.2.0
parisc                randconfig-2000-20261205    gcc-16.2.0
parisc                randconfig-2001-20261205    gcc-16.2.0
parisc                randconfig-2200-20261205    gcc-14.4.0 smatch
parisc               randconfig-r2100-20261205    clang-21   cocci
parisc               randconfig-r2105-20261205    gcc-9.5.0  cocci
parisc               randconfig-r2106-20261205    gcc-16.2.0 cocci
parisc               randconfig-r2107-20261205    gcc-10.5.0 cocci
parisc               randconfig-r2110-20261205    gcc-8.5.0  cocci
parisc               randconfig-r2111-20261205    gcc-16.2.0 cocci
parisc               randconfig-r2304-20261205    gcc-11.5.0 sparse
parisc               randconfig-r2305-20261205    clang-17   sparse
parisc               randconfig-r2307-20261205    gcc-11.5.0 sparse
parisc               randconfig-r2309-20261205    clang-17   sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                     amigaone_defconfig    gcc-16.2.0
powerpc                  canyonlands_defconfig    gcc-16.2.0
powerpc                    currituck_defconfig    gcc-11.5.0
powerpc                        eiger_defconfig    gcc-11.5.0
powerpc                      ep8248e_defconfig    clang-24
powerpc                      ep8248e_defconfig    gcc-16.2.0
powerpc                      powernv_defconfig    gcc-16.2.0
powerpc                      ppa8548_defconfig    clang-24
powerpc               randconfig-1000-20261205    gcc-16.2.0
powerpc               randconfig-1001-20261205    gcc-16.2.0
powerpc               randconfig-2000-20261205    gcc-10.5.0
powerpc               randconfig-2001-20261205    gcc-10.5.0
powerpc               randconfig-2002-20261205    gcc-10.5.0
powerpc               randconfig-2200-20261205    clang-17   smatch
powerpc              randconfig-r2102-20261205    clang-22   cocci
powerpc              randconfig-r2104-20261205    gcc-9.5.0  cocci
powerpc              randconfig-r2108-20261205    clang-22   cocci
powerpc              randconfig-r2111-20261205    clang-22   cocci
powerpc              randconfig-r2301-20261205    gcc-11.5.0 sparse
powerpc              randconfig-r2304-20261205    gcc-8.5.0  sparse
powerpc                     socrates_defconfig    gcc-16.2.0
powerpc                      tqm8540_defconfig    gcc-16.2.0
powerpc                      tqm8548_defconfig    gcc-16.2.0
powerpc64             randconfig-1000-20261205    gcc-16.2.0
powerpc64             randconfig-1001-20261205    gcc-16.2.0
powerpc64             randconfig-2000-20261205    gcc-10.5.0
powerpc64             randconfig-2001-20261205    gcc-10.5.0
powerpc64             randconfig-2002-20261205    gcc-10.5.0
powerpc64             randconfig-2200-20261205    clang-24   smatch
powerpc64            randconfig-r2107-20261205    gcc-8.5.0  cocci
powerpc64            randconfig-r2109-20261205    gcc-10.5.0 cocci
powerpc64            randconfig-r2306-20261205    clang-24   sparse
powerpc64            randconfig-r2310-20261205    gcc-9.5.0  sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261205    gcc-15.3.0
riscv                 randconfig-1000-20261206    gcc-16.2.0
riscv                 randconfig-1001-20261205    gcc-15.3.0
riscv                 randconfig-1001-20261206    gcc-16.2.0
riscv                 randconfig-2000-20261205    gcc-11.5.0
riscv                 randconfig-2001-20261205    gcc-11.5.0
riscv                 randconfig-2002-20261205    gcc-11.5.0
riscv                 randconfig-2003-20261205    gcc-11.5.0
riscv                 randconfig-2004-20261205    gcc-11.5.0
riscv                 randconfig-2005-20261205    gcc-11.5.0
riscv                 randconfig-2200-20261205    clang-24   smatch
riscv                randconfig-r2100-20261205    gcc-9.5.0  cocci
riscv                randconfig-r2101-20261205    clang-21   cocci
riscv                randconfig-r2102-20261205    gcc-8.5.0  cocci
riscv                randconfig-r2111-20261205    gcc-8.5.0  cocci
riscv                randconfig-r2303-20261205    clang-20   sparse
riscv                randconfig-r2307-20261205    gcc-16.2.0 sparse
riscv                randconfig-r2308-20261205    gcc-9.5.0  sparse
riscv                randconfig-r2310-20261205    clang-17   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261205    gcc-15.3.0
s390                  randconfig-1000-20261206    gcc-16.2.0
s390                  randconfig-1001-20261205    gcc-15.3.0
s390                  randconfig-1001-20261206    gcc-16.2.0
s390                  randconfig-2000-20261205    gcc-9.5.0
s390                  randconfig-2001-20261205    gcc-9.5.0
s390                  randconfig-2002-20261205    gcc-9.5.0
s390                  randconfig-2003-20261205    gcc-9.5.0
s390                  randconfig-2004-20261205    gcc-9.5.0
s390                  randconfig-2005-20261205    gcc-9.5.0
s390                  randconfig-2200-20261205    clang-17   smatch
s390                 randconfig-r2101-20261205    gcc-14     cocci
s390                 randconfig-r2103-20261205    clang-22   cocci
s390                 randconfig-r2110-20261205    gcc-11.5.0 cocci
s390                 randconfig-r2301-20261205    gcc-8.5.0  sparse
s390                 randconfig-r2309-20261205    clang-24   sparse
s390                 randconfig-r2310-20261205    gcc-11.5.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                          apsh4a3a_defconfig    gcc-16.2.0
sh                                   defconfig    gcc-14
sh                             hp6xx_defconfig    gcc-16.2.0
sh                           lboxre2_defconfig    gcc-16.2.0
sh                           r7780mp_defconfig    gcc-16.2.0
sh                           r7785rp_defconfig    clang-24
sh                    randconfig-1000-20261205    gcc-15.3.0
sh                    randconfig-1000-20261206    gcc-16.2.0
sh                    randconfig-1001-20261205    gcc-15.3.0
sh                    randconfig-1001-20261206    gcc-16.2.0
sh                    randconfig-2000-20261205    gcc-10.5.0
sh                    randconfig-2001-20261205    gcc-10.5.0
sh                    randconfig-2002-20261205    gcc-10.5.0
sh                    randconfig-2003-20261205    gcc-10.5.0
sh                    randconfig-2004-20261205    gcc-10.5.0
sh                    randconfig-2005-20261205    gcc-10.5.0
sh                    randconfig-2200-20261205    gcc-16.2.0 smatch
sh                   randconfig-r2103-20261205    clang-21   cocci
sh                   randconfig-r2104-20261205    clang-21   cocci
sh                   randconfig-r2106-20261205    gcc-11.5.0 cocci
sh                   randconfig-r2301-20261205    gcc-8.5.0  sparse
sh                   randconfig-r2302-20261205    gcc-10.5.0 sparse
sh                   randconfig-r2305-20261205    clang-20   sparse
sh                   randconfig-r2307-20261205    gcc-11.5.0 sparse
sh                            se7206_defconfig    gcc-11.5.0
sh                            se7343_defconfig    gcc-16.2.0
sh                            se7750_defconfig    clang-24
sh                    secureedge5410_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261205    clang-24
sparc                 randconfig-1000-20261206    clang-17
sparc                 randconfig-1001-20261205    clang-24
sparc                 randconfig-1001-20261206    clang-17
sparc                 randconfig-2000-20261205    clang-22
sparc                 randconfig-2001-20261205    clang-22
sparc                 randconfig-2200-20261205    gcc-16.2.0 smatch
sparc                randconfig-r2105-20261205    clang-22   cocci
sparc                randconfig-r2108-20261205    gcc-10.5.0 cocci
sparc                randconfig-r2109-20261205    gcc-8.5.0  cocci
sparc                randconfig-r2110-20261205    gcc-10.5.0 cocci
sparc                randconfig-r2110-20261205    gcc-13.5.0 cocci
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261205    clang-24
sparc64               randconfig-1000-20261206    clang-17
sparc64               randconfig-1001-20261205    clang-24
sparc64               randconfig-1001-20261206    clang-17
sparc64               randconfig-2000-20261205    clang-22
sparc64               randconfig-2001-20261205    clang-22
sparc64               randconfig-2200-20261205    clang-20   smatch
sparc64              randconfig-r2103-20261205    gcc-9.5.0  cocci
sparc64              randconfig-r2105-20261205    gcc-9.5.0  cocci
sparc64              randconfig-r2106-20261205    gcc-10.5.0 cocci
sparc64              randconfig-r2304-20261205    clang-20   sparse
sparc64              randconfig-r2311-20261205    clang-17   sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261205    clang-24
um                    randconfig-1000-20261206    clang-17
um                    randconfig-1001-20261205    clang-24
um                    randconfig-1001-20261206    clang-17
um                    randconfig-2000-20261205    clang-22
um                    randconfig-2001-20261205    clang-22
um                    randconfig-2200-20261205    gcc-14     smatch
um                   randconfig-r2103-20261205    gcc-14     cocci
um                   randconfig-r2104-20261205    clang-22   cocci
um                   randconfig-r2104-20261205    gcc-14     cocci
um                   randconfig-r2106-20261205    gcc-8.5.0  cocci
um                   randconfig-r2107-20261205    gcc-13.5.0 cocci
um                   randconfig-r2109-20261205    gcc-8.5.0  cocci
um                   randconfig-r2302-20261205    clang-20   sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261205    gcc-14
x86_64      buildonly-randconfig-1001-20261205    gcc-14
x86_64      buildonly-randconfig-1002-20261205    gcc-14
x86_64      buildonly-randconfig-1003-20261205    gcc-14
x86_64      buildonly-randconfig-1004-20261205    gcc-14
x86_64      buildonly-randconfig-1005-20261205    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261205    gcc-14
x86_64                randconfig-1000-20261206    gcc-14
x86_64                randconfig-1001-20261205    gcc-14
x86_64                randconfig-1001-20261206    gcc-14
x86_64                randconfig-1002-20261205    gcc-14
x86_64                randconfig-1002-20261206    gcc-14
x86_64                randconfig-1003-20261205    gcc-14
x86_64                randconfig-1003-20261206    gcc-14
x86_64                randconfig-1004-20261205    gcc-14
x86_64                randconfig-1004-20261206    gcc-14
x86_64                randconfig-1005-20261205    gcc-14
x86_64                randconfig-1005-20261206    gcc-14
x86_64                randconfig-2000-20261205    gcc-14
x86_64                randconfig-2001-20261205    gcc-14
x86_64                randconfig-2002-20261205    gcc-14
x86_64                randconfig-2003-20261205    gcc-14
x86_64                randconfig-2004-20261205    gcc-14
x86_64                randconfig-2005-20261205    gcc-14
x86_64                randconfig-2100-20261205    clang-22   cocci
x86_64                randconfig-2101-20261205    clang-22   cocci
x86_64                randconfig-2102-20261205    clang-22   cocci
x86_64                randconfig-2103-20261205    clang-22   cocci
x86_64                randconfig-2104-20261205    clang-22   cocci
x86_64                randconfig-2105-20261205    clang-22   cocci
x86_64                randconfig-2200-20261205    clang-22   smatch
x86_64                randconfig-2300-20261205    gcc-14     sparse
x86_64                randconfig-2301-20261205    gcc-14     sparse
x86_64                randconfig-2302-20261205    gcc-14     sparse
x86_64               randconfig-r2104-20261205    clang-22   cocci
x86_64               randconfig-r2105-20261205    gcc-14     cocci
x86_64               randconfig-r2106-20261205    clang-22   cocci
x86_64               randconfig-r2300-20261205    clang-17   sparse
x86_64               randconfig-r2301-20261205    clang-20   sparse
x86_64               randconfig-r2303-20261205    gcc-8.5.0  sparse
x86_64               randconfig-r2306-20261205    gcc-9.5.0  sparse
x86_64               randconfig-r2308-20261205    clang-17   sparse
x86_64               randconfig-r2309-20261205    gcc-9.5.0  sparse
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
xtensa                           iss_defconfig    gcc-16.2.0
xtensa                randconfig-1000-20261205    clang-24
xtensa                randconfig-1000-20261206    clang-17
xtensa                randconfig-1001-20261205    clang-24
xtensa                randconfig-1001-20261206    clang-17
xtensa                randconfig-2000-20261205    clang-17
xtensa                randconfig-2001-20261205    clang-17
xtensa                randconfig-2200-20261205    gcc-14.4.0 smatch
xtensa               randconfig-r2109-20261205    gcc-13.5.0 cocci
xtensa               randconfig-r2111-20261205    gcc-10.5.0 cocci
xtensa               randconfig-r2111-20261205    gcc-8.5.0  cocci
xtensa               randconfig-r2304-20261205    gcc-8.5.0  sparse
xtensa               randconfig-r2306-20261205    gcc-11.5.0 sparse
xtensa                          virt_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
