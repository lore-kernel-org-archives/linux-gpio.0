Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791906;
	b=pMsaNA0g3pQAd0CSBJj6ZqTRRwgLlI/bUTMUDIMTIBv+X6hY5fkHUVUN7A39v9UiR9Ey
	 P6ZiNGIrGpYo5UmYZFamhRfcvh2CACOtAnF7oi8QmFcn28omjzQPyor6Q/2KEMifm0NzT
	 aewYMr/VzmLXKkGV9d4or9honAV8w5nFue2eHBoVwJxQT4JuNYlKSn36Jg7V/YcDvGzxp
	 3A3cGOh9WZVRV1g922YjmgCIob2z8UMOmqu/7B145JfLBaaeZ8o+CmqVH32CD9fH53WBZ
	 Tjo0ahAJa/wTQoWFG5BI/HzRuBnX+C+calPdveGiTj/RkotNykfE2lZtI+B1c1rFo8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791906;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=01a3l+a/pycLSqfvDDldqGPT31l9WdY3JekCeFum1SU=;
	b=PVyEE1HCyw9kx8219D21iDZqVsnTw2DHJ1wqMpGpViPtjX90QXVJR1XxM96nJpcbEAIr
	 oqJgAjEo80D1r/1kuTy+5LH3i3Bmba7RHj6wEI5QXwxAAd9+QW5rkGBrnwlJPJ+grBxLE
	 ySTMwXCVkCzzJY0pNOA8Tj3jh7NXcgVP68lgfdeTKn9ZJ4eS0qVTJsf0csGICyorsY8pq
	 p/YB92Lprr+BLhiLnPpnm0z/C/HJwxBiA8WbdmrQitBkHfzZsDN6BjbNjwedUf9WP2XQK
	 LFG24K4xEfe3U//JBEvNuekbSSJ4hIu2/ywIXyI9zYYD8W/OZw03/Z2Yccr81HZHY6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X1UBdUmG;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F2B606A32F
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 04:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69F2B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X1UBdUmG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796791907; x=1828327907;
  h=date:from:to:cc:subject:message-id;
  bh=01a3l+a/pycLSqfvDDldqGPT31l9WdY3JekCeFum1SU=;
  b=X1UBdUmGTdrpy9vS8jPW6Ydkv+ehMoWEyFQgWcDY+vymq4GURAsIyyuW
   AG/yU1ff7mSyOysr6Qy6UWdkQ8aVUcTqVURWlM4gS1WIkyvRTLfMm3ifl
   vtuJk9JWMo2bK4MZBZX4fS3oCkQijstI35hPPjz/EVg2vDDcCeOYFB0pi
   8z4CqVtdTA7dn2yboKni4CpVePnU72flVoeNa+rW1ArAiqeHdg5FNv/Pg
   7yTSaQ6kL0slxA3QHy2EzQ243PnL74CbPnX+G5eADJ+4PPDs7tnEgCB7+
   COAZdWbIRBi97yh7h+D4rCUVuQrbAEk3tIXWDC5pb1ybN5DMcy24RXVGu
   g==;
X-CSE-ConnectionGUID: tlUCo2PIQA6G2tawF5o3eA==
X-CSE-MsgGUID: fkR2q1oKQW2rc4E6bpgZsg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5756824"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5756824"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 20:51:46 -0800
X-CSE-ConnectionGUID: 1d8NpW+bQyamGxBRxqEoMQ==
X-CSE-MsgGUID: EeH7v5seT9+Rp5P7QrNGMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="6669712"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa010.jf.intel.com with ESMTP; 08 Dec 2026 20:51:43 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb9eW-000000001p9-3V1L;
	Wed, 09 Dec 2026 04:51:40 +0000
Date: Wed, 09 Dec 2026 12:51:12 +0800
From: kernel test robot <lkp@intel.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-gpio@vger.kernel.org
Subject: [linusw-pinctrl:devel] BUILD SUCCESS
 c99c719c0dd901ff67fe2518b884bd9ad38a4873
Message-ID: <20261209125112.H6nI6vzk-lkp@intel.com>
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
branch HEAD: c99c719c0dd901ff67fe2518b884bd9ad38a4873  Merge tag 'samsung-pinctrl-7.5' of https://git.kernel.org/pub/scm/linux/kernel/git/pinctrl/samsung into devel

elapsed time: 782m

configs tested: 574
configs skipped: 16

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261208    gcc-8.5.0
alpha                 randconfig-2001-20261208    gcc-8.5.0
alpha                 randconfig-2200-20261208    gcc-9.5.0  smatch
alpha                randconfig-r2100-20261208    gcc-12.5.0 cocci
alpha                randconfig-r2102-20261208    clang-24   cocci
alpha                randconfig-r2103-20261208    gcc-12.5.0 cocci
alpha                randconfig-r2107-20261208    gcc-8.5.0  cocci
alpha                randconfig-r2107-20261208    gcc-9.5.0  cocci
alpha                randconfig-r2108-20261208    gcc-16.2.0 cocci
alpha                randconfig-r2109-20261208    clang-22   cocci
alpha                randconfig-r2110-20261208    gcc-16.2.0 cocci
alpha                randconfig-r2301-20261208    gcc-14     sparse
alpha                randconfig-r2304-20261208    gcc-14     sparse
alpha                randconfig-r2306-20261208    gcc-14.4.0 sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                          haps_hs_defconfig    gcc-16.2.0
arc                      haps_hs_smp_defconfig    gcc-16.2.0
arc                         nsim_700_defconfig    clang-24
arc                   randconfig-2000-20261208    gcc-8.5.0
arc                   randconfig-2001-20261208    gcc-8.5.0
arc                   randconfig-2002-20261208    gcc-8.5.0
arc                   randconfig-2003-20261208    gcc-8.5.0
arc                   randconfig-2004-20261208    gcc-8.5.0
arc                   randconfig-2005-20261208    gcc-8.5.0
arc                   randconfig-2006-20261208    gcc-15.3.0
arc                   randconfig-2007-20261208    gcc-15.3.0
arc                   randconfig-2200-20261208    gcc-9.5.0  smatch
arc                  randconfig-r2101-20261208    gcc-16.2.0 cocci
arc                  randconfig-r2102-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2103-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2109-20261208    gcc-12.5.0 cocci
arc                  randconfig-r2110-20261208    gcc-16.2.0 cocci
arc                  randconfig-r2111-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2302-20261208    gcc-8.5.0  sparse
arc                  randconfig-r2303-20261208    gcc-12.5.0 sparse
arc                  randconfig-r2305-20261208    gcc-8.5.0  sparse
arc                            tb10x_defconfig    clang-19
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                         keystone_defconfig    gcc-16.2.0
arm                             mmp2_defconfig    clang-19
arm                           moxart_defconfig    clang-19
arm                           moxart_defconfig    clang-24
arm                        multi_v4t_defconfig    clang-19
arm                         multi_v7_defconfig    clang-17
arm                          mv78xx0_defconfig    gcc-16.2.0
arm                         mvebu_v7_defconfig    gcc-16.2.0
arm                          orion5x_defconfig    clang-21
arm                           pxa3xx_defconfig    clang-24
arm                           pxa910_defconfig    clang-24
arm                              pxa_defconfig    clang-17
arm                              pxa_defconfig    clang-24
arm                   randconfig-2000-20261208    gcc-15.3.0
arm                   randconfig-2001-20261208    gcc-15.3.0
arm                   randconfig-2002-20261208    gcc-15.3.0
arm                   randconfig-2003-20261208    gcc-15.3.0
arm                   randconfig-2004-20261208    gcc-15.3.0
arm                   randconfig-2005-20261208    gcc-15.3.0
arm                   randconfig-2006-20261208    gcc-15.3.0
arm                   randconfig-2200-20261208    gcc-8.5.0  smatch
arm                  randconfig-r2102-20261208    gcc-12.5.0 cocci
arm                  randconfig-r2104-20261208    gcc-16.2.0 cocci
arm                  randconfig-r2105-20261208    clang-17   cocci
arm                  randconfig-r2105-20261208    gcc-16.2.0 cocci
arm                  randconfig-r2107-20261208    clang-18   cocci
arm                  randconfig-r2110-20261208    clang-22   cocci
arm                  randconfig-r2111-20261208    gcc-11.5.0 cocci
arm                  randconfig-r2111-20261208    gcc-12.5.0 cocci
arm                  randconfig-r2111-20261208    gcc-8.5.0  cocci
arm                  randconfig-r2300-20261208    clang-24   sparse
arm                  randconfig-r2303-20261208    gcc-8.5.0  sparse
arm                  randconfig-r2307-20261208    clang-24   sparse
arm                  randconfig-r2308-20261208    clang-24   sparse
arm                          s5pv210_defconfig    clang-17
arm                        spear13xx_defconfig    clang-17
arm                         spear3xx_defconfig    gcc-16.2.0
arm                         vexpress_defconfig    clang-24
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261208    gcc-15.3.0
arm64                 randconfig-2001-20261208    gcc-15.3.0
arm64                 randconfig-2002-20261208    gcc-15.3.0
arm64                 randconfig-2003-20261208    gcc-10.5.0
arm64                 randconfig-2004-20261208    gcc-10.5.0
arm64                 randconfig-2005-20261208    gcc-10.5.0
arm64                 randconfig-2006-20261208    gcc-10.5.0
arm64                 randconfig-2200-20261208    gcc-10.5.0 smatch
arm64                randconfig-r2103-20261208    clang-17   cocci
arm64                randconfig-r2106-20261208    clang-22   cocci
arm64                randconfig-r2108-20261208    gcc-8.5.0  cocci
arm64                randconfig-r2109-20261208    gcc-8.5.0  cocci
arm64                randconfig-r2300-20261208    gcc-8.5.0  sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261208    clang-24
csky                  randconfig-2001-20261208    clang-24
csky                  randconfig-2002-20261208    gcc-10.5.0
csky                  randconfig-2003-20261208    gcc-10.5.0
csky                  randconfig-2200-20261208    gcc-13.5.0 smatch
csky                 randconfig-r2100-20261208    gcc-16.2.0 cocci
csky                 randconfig-r2102-20261208    clang-17   cocci
csky                 randconfig-r2102-20261208    gcc-12.5.0 cocci
csky                 randconfig-r2103-20261208    gcc-14     cocci
csky                 randconfig-r2105-20261208    gcc-12.5.0 cocci
csky                 randconfig-r2106-20261208    gcc-10.5.0 cocci
csky                 randconfig-r2106-20261208    gcc-9.5.0  cocci
csky                 randconfig-r2107-20261208    gcc-8.5.0  cocci
csky                 randconfig-r2108-20261208    clang-22   cocci
csky                 randconfig-r2108-20261208    gcc-12.5.0 cocci
csky                 randconfig-r2109-20261208    gcc-16.2.0 cocci
csky                 randconfig-r2302-20261208    gcc-8.5.0  sparse
csky                 randconfig-r2303-20261208    gcc-8.5.0  sparse
csky                 randconfig-r2308-20261208    gcc-16.2.0 sparse
csky                 randconfig-r2311-20261208    gcc-13.5.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261208    clang-24
hexagon               randconfig-2001-20261208    clang-24
hexagon               randconfig-2002-20261208    gcc-9.5.0
hexagon               randconfig-2003-20261208    gcc-9.5.0
hexagon               randconfig-2200-20261208    clang-24   smatch
hexagon              randconfig-r2101-20261208    clang-24   cocci
hexagon              randconfig-r2103-20261208    clang-24   cocci
hexagon              randconfig-r2103-20261208    gcc-12.5.0 cocci
hexagon              randconfig-r2106-20261208    gcc-11.5.0 cocci
hexagon              randconfig-r2108-20261208    gcc-9.5.0  cocci
hexagon              randconfig-r2111-20261208    clang-22   cocci
hexagon              randconfig-r2300-20261208    gcc-8.5.0  sparse
hexagon              randconfig-r2301-20261208    gcc-11.5.0 sparse
hexagon              randconfig-r2306-20261208    clang-24   sparse
hexagon              randconfig-r2307-20261208    gcc-14.4.0 sparse
i386                              alldefconfig    gcc-16.2.0
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261209    clang-22
i386        buildonly-randconfig-1001-20261209    clang-22
i386        buildonly-randconfig-1002-20261209    clang-22
i386        buildonly-randconfig-1003-20261209    clang-22
i386        buildonly-randconfig-1004-20261209    clang-22
i386        buildonly-randconfig-1005-20261209    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261208    gcc-14
i386                  randconfig-2001-20261208    gcc-14
i386                  randconfig-2002-20261208    gcc-14
i386                  randconfig-2003-20261208    gcc-14
i386                  randconfig-2004-20261208    gcc-14
i386                  randconfig-2005-20261208    gcc-14
i386                  randconfig-2006-20261208    gcc-14
i386                  randconfig-2007-20261208    gcc-14
i386                  randconfig-2008-20261208    gcc-14
i386                  randconfig-2009-20261208    gcc-14
i386                  randconfig-2010-20261208    gcc-14
i386                  randconfig-2011-20261208    gcc-14
i386                  randconfig-2012-20261208    gcc-14
i386                  randconfig-2100-20261208    clang-22   cocci
i386                  randconfig-2101-20261208    clang-22   cocci
i386                  randconfig-2102-20261208    clang-22   cocci
i386                  randconfig-2103-20261208    clang-22   cocci
i386                  randconfig-2104-20261208    clang-22   cocci
i386                  randconfig-2105-20261208    clang-22   cocci
i386                  randconfig-2200-20261208    clang-22   smatch
i386                  randconfig-2300-20261208    clang-22   sparse
i386                  randconfig-2301-20261208    clang-22   sparse
i386                  randconfig-2302-20261208    clang-22   sparse
i386                 randconfig-r2101-20261208    gcc-12.5.0 cocci
i386                 randconfig-r2104-20261208    clang-17   cocci
i386                 randconfig-r2300-20261208    gcc-14     sparse
i386                 randconfig-r2301-20261208    clang-24   sparse
i386                 randconfig-r2303-20261208    gcc-11.5.0 sparse
i386                 randconfig-r2305-20261208    gcc-8.5.0  sparse
i386                 randconfig-r2311-20261208    clang-24   sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-22
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261208    gcc-16.2.0
loongarch             randconfig-2001-20261208    gcc-16.2.0
loongarch             randconfig-2002-20261208    gcc-9.5.0
loongarch             randconfig-2003-20261208    gcc-9.5.0
loongarch             randconfig-2200-20261208    clang-18   smatch
loongarch             randconfig-2200-20261208    clang-21   smatch
loongarch            randconfig-r2104-20261208    gcc-12.5.0 cocci
loongarch            randconfig-r2107-20261208    gcc-16.2.0 cocci
loongarch            randconfig-r2108-20261208    gcc-11.5.0 cocci
loongarch            randconfig-r2109-20261208    clang-18   cocci
loongarch            randconfig-r2110-20261208    gcc-8.5.0  cocci
loongarch            randconfig-r2302-20261208    gcc-11.5.0 sparse
loongarch            randconfig-r2305-20261208    gcc-11.5.0 sparse
loongarch            randconfig-r2306-20261208    gcc-12.5.0 sparse
loongarch            randconfig-r2307-20261208    clang-24   sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                           amiga_defconfig    gcc-16.2.0
m68k                          apollo_defconfig    clang-19
m68k                          apollo_defconfig    clang-24
m68k                                 defconfig    clang-22
m68k                                 defconfig    clang-24
m68k                         m5272c3_defconfig    clang-19
m68k                         m5272c3_defconfig    gcc-16.2.0
m68k                       m54418evb_defconfig    clang-17
m68k                         mvme147_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261208    gcc-8.5.0
m68k                  randconfig-2001-20261208    gcc-8.5.0
m68k                  randconfig-2200-20261208    gcc-8.5.0  smatch
m68k                 randconfig-r2100-20261208    clang-24   cocci
m68k                 randconfig-r2100-20261208    gcc-12.5.0 cocci
m68k                 randconfig-r2101-20261208    gcc-13.5.0 cocci
m68k                 randconfig-r2105-20261208    clang-24   cocci
m68k                 randconfig-r2106-20261208    gcc-8.5.0  cocci
m68k                 randconfig-r2107-20261208    gcc-8.5.0  cocci
m68k                 randconfig-r2108-20261208    clang-18   cocci
m68k                 randconfig-r2109-20261208    gcc-9.5.0  cocci
m68k                 randconfig-r2301-20261208    gcc-8.5.0  sparse
m68k                 randconfig-r2304-20261208    gcc-12.5.0 sparse
m68k                 randconfig-r2308-20261208    gcc-12.5.0 sparse
m68k                 randconfig-r2308-20261208    gcc-13.5.0 sparse
m68k                 randconfig-r2308-20261208    gcc-9.5.0  sparse
m68k                           sun3x_defconfig    gcc-16.2.0
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-22
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261208    gcc-8.5.0
microblaze            randconfig-2001-20261208    gcc-8.5.0
microblaze            randconfig-2200-20261208    gcc-9.5.0  smatch
microblaze           randconfig-r2108-20261208    gcc-10.5.0 cocci
microblaze           randconfig-r2109-20261208    gcc-10.5.0 cocci
microblaze           randconfig-r2303-20261208    gcc-14     sparse
microblaze           randconfig-r2305-20261208    gcc-14     sparse
microblaze           randconfig-r2306-20261208    gcc-9.5.0  sparse
microblaze           randconfig-r2307-20261208    clang-24   sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                         bcm63xx_defconfig    gcc-16.2.0
mips                      cu1830-neo_defconfig    gcc-16.2.0
mips                      decstation_defconfig    gcc-16.2.0
mips                           eyeq6_defconfig    clang-21
mips                      loongson2k_defconfig    clang-19
mips                       maltaaprp_defconfig    clang-17
mips                         maltaup_defconfig    clang-21
mips                  randconfig-2000-20261208    gcc-15.3.0
mips                  randconfig-2001-20261208    gcc-15.3.0
mips                  randconfig-2002-20261208    gcc-15.3.0
mips                  randconfig-2200-20261208    clang-17   smatch
mips                 randconfig-r2101-20261208    gcc-12.5.0 cocci
mips                 randconfig-r2102-20261208    gcc-16.2.0 cocci
mips                 randconfig-r2111-20261208    gcc-9.5.0  cocci
mips                 randconfig-r2300-20261208    gcc-12.5.0 sparse
mips                 randconfig-r2307-20261208    gcc-12.5.0 sparse
mips                           rm200_defconfig    clang-24
mips                           rm200_defconfig    gcc-16.2.0
mips                    sb1250_swarm_defconfig    gcc-16.2.0
nios2                             alldefconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-22
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261208    gcc-16.2.0
nios2                 randconfig-2001-20261208    gcc-16.2.0
nios2                 randconfig-2002-20261208    gcc-9.5.0
nios2                 randconfig-2003-20261208    gcc-9.5.0
nios2                 randconfig-2200-20261208    gcc-11.5.0 smatch
nios2                randconfig-r2101-20261208    clang-17   cocci
nios2                randconfig-r2101-20261208    gcc-12.5.0 cocci
nios2                randconfig-r2104-20261208    gcc-12.5.0 cocci
nios2                randconfig-r2107-20261208    gcc-10.5.0 cocci
nios2                randconfig-r2108-20261208    gcc-16.2.0 cocci
nios2                randconfig-r2110-20261208    gcc-11.5.0 cocci
nios2                randconfig-r2110-20261208    gcc-9.5.0  cocci
nios2                randconfig-r2302-20261208    gcc-11.5.0 sparse
nios2                randconfig-r2304-20261208    gcc-11.5.0 sparse
nios2                randconfig-r2305-20261208    clang-24   sparse
nios2                randconfig-r2306-20261208    clang-24   sparse
nios2                randconfig-r2309-20261208    clang-24   sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc          de0_nano_multicore_defconfig    gcc-16.2.0
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261208    gcc-15.3.0
openrisc              randconfig-2001-20261208    gcc-15.3.0
openrisc              randconfig-2002-20261208    gcc-15.3.0
openrisc              randconfig-2200-20261208    gcc-13.5.0 smatch
openrisc             randconfig-r2103-20261208    gcc-12.5.0 cocci
openrisc             randconfig-r2106-20261208    gcc-12.5.0 cocci
openrisc             randconfig-r2301-20261208    gcc-12.5.0 sparse
openrisc             randconfig-r2310-20261208    gcc-9.5.0  sparse
openrisc                  simple_smp_defconfig    clang-17
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261208    gcc-16.2.0
parisc                randconfig-2001-20261208    gcc-16.2.0
parisc                randconfig-2002-20261208    gcc-13.5.0
parisc                randconfig-2003-20261208    gcc-13.5.0
parisc                randconfig-2200-20261208    gcc-8.5.0  smatch
parisc               randconfig-r2101-20261208    gcc-12.5.0 cocci
parisc               randconfig-r2102-20261208    gcc-13.5.0 cocci
parisc               randconfig-r2105-20261208    gcc-12.5.0 cocci
parisc               randconfig-r2106-20261208    gcc-16.2.0 cocci
parisc               randconfig-r2106-20261208    gcc-8.5.0  cocci
parisc               randconfig-r2108-20261208    gcc-8.5.0  cocci
parisc               randconfig-r2109-20261208    gcc-8.5.0  cocci
parisc               randconfig-r2302-20261208    gcc-12.5.0 sparse
parisc               randconfig-r2304-20261208    gcc-11.5.0 sparse
parisc               randconfig-r2306-20261208    clang-24   sparse
parisc               randconfig-r2306-20261208    gcc-16.2.0 sparse
parisc               randconfig-r2310-20261208    clang-24   sparse
parisc               randconfig-r2310-20261208    gcc-12.5.0 sparse
parisc64                             defconfig    clang-22
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                     amigaone_defconfig    clang-24
powerpc                      mpc5200_defconfig    clang-24
powerpc                  mpc8313_rdb_defconfig    clang-17
powerpc                  mpc832x_rdb_defconfig    gcc-16.2.0
powerpc                  mpc834x_itx_defconfig    gcc-16.2.0
powerpc                   mpc885_ads_defconfig    gcc-16.2.0
powerpc                       pcm030_defconfig    clang-21
powerpc                       pcm030_defconfig    gcc-16.2.0
powerpc                      ppa8548_defconfig    gcc-16.2.0
powerpc                        ppc64_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261208    clang-24
powerpc               randconfig-2001-20261208    clang-24
powerpc               randconfig-2002-20261208    clang-24
powerpc               randconfig-2003-20261208    gcc-13.5.0
powerpc               randconfig-2004-20261208    gcc-13.5.0
powerpc               randconfig-2200-20261208    gcc-12.5.0 smatch
powerpc              randconfig-r2100-20261208    gcc-12.5.0 cocci
powerpc              randconfig-r2104-20261208    clang-24   cocci
powerpc              randconfig-r2109-20261208    gcc-8.5.0  cocci
powerpc              randconfig-r2110-20261208    gcc-8.5.0  cocci
powerpc              randconfig-r2302-20261208    gcc-14     sparse
powerpc              randconfig-r2304-20261208    clang-24   sparse
powerpc              randconfig-r2304-20261208    gcc-8.5.0  sparse
powerpc              randconfig-r2305-20261208    gcc-14     sparse
powerpc              randconfig-r2311-20261208    gcc-9.5.0  sparse
powerpc                      taishan_defconfig    clang-19
powerpc                      tqm8541_defconfig    gcc-16.2.0
powerpc                      tqm8555_defconfig    gcc-16.2.0
powerpc64             randconfig-2000-20261208    clang-24
powerpc64             randconfig-2001-20261208    clang-24
powerpc64             randconfig-2002-20261208    clang-24
powerpc64             randconfig-2003-20261208    gcc-13.5.0
powerpc64             randconfig-2004-20261208    gcc-13.5.0
powerpc64             randconfig-2200-20261208    gcc-10.5.0 smatch
powerpc64            randconfig-r2101-20261208    gcc-14     cocci
powerpc64            randconfig-r2103-20261208    gcc-13.5.0 cocci
powerpc64            randconfig-r2110-20261208    gcc-8.5.0  cocci
powerpc64            randconfig-r2301-20261208    gcc-11.5.0 sparse
powerpc64            randconfig-r2301-20261208    gcc-14     sparse
powerpc64            randconfig-r2301-20261208    gcc-8.5.0  sparse
powerpc64            randconfig-r2304-20261208    gcc-14     sparse
powerpc64            randconfig-r2309-20261208    clang-24   sparse
powerpc64            randconfig-r2309-20261208    gcc-13.5.0 sparse
powerpc64            randconfig-r2309-20261208    gcc-9.5.0  sparse
powerpc64            randconfig-r2310-20261208    clang-24   sparse
powerpc64            randconfig-r2310-20261208    gcc-14.4.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261208    clang-17
riscv                 randconfig-2000-20261208    clang-24
riscv                 randconfig-2001-20261208    clang-17
riscv                 randconfig-2001-20261208    clang-24
riscv                 randconfig-2002-20261208    clang-17
riscv                 randconfig-2002-20261208    clang-24
riscv                 randconfig-2003-20261208    clang-17
riscv                 randconfig-2003-20261208    clang-24
riscv                 randconfig-2004-20261208    clang-17
riscv                 randconfig-2004-20261208    clang-24
riscv                 randconfig-2005-20261208    clang-17
riscv                 randconfig-2005-20261208    clang-24
riscv                 randconfig-2006-20261208    gcc-11.5.0
riscv                 randconfig-2007-20261208    gcc-11.5.0
riscv                 randconfig-2200-20261208    gcc-12.5.0 smatch
riscv                randconfig-r2100-20261208    gcc-8.5.0  cocci
riscv                randconfig-r2109-20261208    gcc-11.5.0 cocci
riscv                randconfig-r2110-20261208    gcc-12.5.0 cocci
riscv                randconfig-r2302-20261208    clang-24   sparse
riscv                randconfig-r2308-20261208    gcc-14.4.0 sparse
riscv                randconfig-r2310-20261208    gcc-13.5.0 sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    clang-21
s390                                 defconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261208    clang-17
s390                  randconfig-2001-20261208    clang-17
s390                  randconfig-2002-20261208    clang-17
s390                  randconfig-2003-20261208    clang-17
s390                  randconfig-2004-20261208    clang-17
s390                  randconfig-2005-20261208    clang-17
s390                  randconfig-2006-20261208    gcc-11.5.0
s390                  randconfig-2007-20261208    gcc-11.5.0
s390                  randconfig-2200-20261208    clang-24   smatch
s390                 randconfig-r2100-20261208    clang-17   cocci
s390                 randconfig-r2105-20261208    gcc-12.5.0 cocci
s390                 randconfig-r2107-20261208    gcc-11.5.0 cocci
s390                 randconfig-r2109-20261208    gcc-16.2.0 cocci
s390                 randconfig-r2303-20261208    gcc-11.5.0 sparse
s390                 randconfig-r2308-20261208    clang-24   sparse
s390                 randconfig-r2309-20261208    clang-24   sparse
s390                 randconfig-r2309-20261208    gcc-14.4.0 sparse
sh                                alldefconfig    gcc-16.2.0
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                          ecovec24_defconfig    gcc-16.2.0
sh                           lboxre2_defconfig    gcc-16.2.0
sh                      magicpanelr2_defconfig    gcc-16.2.0
sh                           r7785rp_defconfig    gcc-16.2.0
sh                    randconfig-2000-20261208    gcc-11.5.0
sh                    randconfig-2001-20261208    gcc-11.5.0
sh                    randconfig-2002-20261208    gcc-11.5.0
sh                    randconfig-2003-20261208    gcc-11.5.0
sh                    randconfig-2004-20261208    gcc-11.5.0
sh                    randconfig-2005-20261208    gcc-11.5.0
sh                    randconfig-2006-20261208    gcc-11.5.0
sh                    randconfig-2007-20261208    gcc-11.5.0
sh                    randconfig-2200-20261208    gcc-13.5.0 smatch
sh                   randconfig-r2102-20261208    gcc-14     cocci
sh                   randconfig-r2104-20261208    gcc-13.5.0 cocci
sh                   randconfig-r2105-20261208    gcc-13.5.0 cocci
sh                   randconfig-r2106-20261208    clang-18   cocci
sh                   randconfig-r2107-20261208    gcc-12.5.0 cocci
sh                   randconfig-r2111-20261208    gcc-16.2.0 cocci
sh                   randconfig-r2302-20261208    gcc-14     sparse
sh                   randconfig-r2305-20261208    gcc-12.5.0 sparse
sh                   randconfig-r2306-20261208    gcc-13.5.0 sparse
sh                           rsk7201_defconfig    gcc-16.2.0
sh                           rsk7203_defconfig    clang-21
sh                    rts7751r2dplus_defconfig    gcc-16.2.0
sh                            se7206_defconfig    gcc-16.2.0
sh                            se7724_defconfig    gcc-16.2.0
sh                            se7780_defconfig    clang-21
sh                    secureedge5410_defconfig    clang-24
sh                   sh7785lcr_32bit_defconfig    clang-21
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261208    clang-20
sparc                 randconfig-2001-20261208    clang-20
sparc                 randconfig-2002-20261208    gcc-11.5.0
sparc                 randconfig-2003-20261208    gcc-11.5.0
sparc                 randconfig-2200-20261208    gcc-16.2.0 smatch
sparc                randconfig-r2100-20261208    gcc-13.5.0 cocci
sparc                randconfig-r2103-20261208    gcc-16.2.0 cocci
sparc                randconfig-r2104-20261208    gcc-14     cocci
sparc                randconfig-r2105-20261208    gcc-12.5.0 cocci
sparc                randconfig-r2110-20261208    clang-18   cocci
sparc                randconfig-r2303-20261208    clang-24   sparse
sparc                randconfig-r2309-20261208    gcc-16.2.0 sparse
sparc                randconfig-r2311-20261208    gcc-12.5.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261208    clang-20
sparc64               randconfig-2001-20261208    clang-20
sparc64               randconfig-2002-20261208    gcc-11.5.0
sparc64               randconfig-2003-20261208    gcc-11.5.0
sparc64               randconfig-2200-20261208    clang-24   smatch
sparc64              randconfig-r2101-20261208    gcc-8.5.0  cocci
sparc64              randconfig-r2103-20261208    gcc-12.5.0 cocci
sparc64              randconfig-r2104-20261208    gcc-12.5.0 cocci
sparc64              randconfig-r2104-20261208    gcc-8.5.0  cocci
sparc64              randconfig-r2111-20261208    gcc-10.5.0 cocci
sparc64              randconfig-r2111-20261208    gcc-16.2.0 cocci
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261208    clang-20
um                    randconfig-2001-20261208    clang-20
um                    randconfig-2002-20261208    gcc-11.5.0
um                    randconfig-2003-20261208    gcc-11.5.0
um                    randconfig-2200-20261208    gcc-14     smatch
um                   randconfig-r2100-20261208    gcc-12.5.0 cocci
um                   randconfig-r2100-20261208    gcc-14     cocci
um                   randconfig-r2104-20261208    gcc-12.5.0 cocci
um                   randconfig-r2105-20261208    gcc-8.5.0  cocci
um                   randconfig-r2106-20261208    gcc-8.5.0  cocci
um                   randconfig-r2107-20261208    gcc-16.2.0 cocci
um                   randconfig-r2300-20261208    gcc-14     sparse
um                   randconfig-r2305-20261208    gcc-11.5.0 sparse
um                   randconfig-r2309-20261208    gcc-12.5.0 sparse
um                   randconfig-r2310-20261208    clang-24   sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261209    clang-22
x86_64      buildonly-randconfig-1001-20261209    clang-22
x86_64      buildonly-randconfig-1002-20261209    clang-22
x86_64      buildonly-randconfig-1003-20261209    clang-22
x86_64      buildonly-randconfig-1004-20261209    clang-22
x86_64      buildonly-randconfig-1005-20261209    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261208    clang-22
x86_64                randconfig-2000-20261208    clang-23
x86_64                randconfig-2001-20261208    clang-22
x86_64                randconfig-2001-20261208    clang-23
x86_64                randconfig-2002-20261208    clang-22
x86_64                randconfig-2002-20261208    clang-23
x86_64                randconfig-2003-20261208    clang-22
x86_64                randconfig-2003-20261208    clang-23
x86_64                randconfig-2004-20261208    clang-22
x86_64                randconfig-2004-20261208    clang-23
x86_64                randconfig-2005-20261208    clang-22
x86_64                randconfig-2005-20261208    clang-23
x86_64                randconfig-2006-20261208    clang-22
x86_64                randconfig-2007-20261208    clang-22
x86_64                randconfig-2008-20261208    clang-22
x86_64                randconfig-2009-20261208    clang-22
x86_64                randconfig-2010-20261208    clang-22
x86_64                randconfig-2011-20261208    clang-22
x86_64                randconfig-2100-20261208    gcc-14     cocci
x86_64                randconfig-2101-20261208    gcc-14     cocci
x86_64                randconfig-2102-20261208    gcc-14     cocci
x86_64                randconfig-2103-20261208    gcc-14     cocci
x86_64                randconfig-2104-20261208    gcc-14     cocci
x86_64                randconfig-2105-20261208    gcc-14     cocci
x86_64                randconfig-2200-20261208    gcc-14     smatch
x86_64                randconfig-2300-20261208    clang-22   sparse
x86_64                randconfig-2301-20261208    clang-22   sparse
x86_64                randconfig-2302-20261208    clang-22   sparse
x86_64               randconfig-r2105-20261208    gcc-14     cocci
x86_64               randconfig-r2106-20261208    gcc-16.2.0 cocci
x86_64               randconfig-r2107-20261208    clang-22   cocci
x86_64               randconfig-r2111-20261208    clang-18   cocci
x86_64               randconfig-r2300-20261208    gcc-11.5.0 sparse
x86_64               randconfig-r2311-20261208    gcc-14.4.0 sparse
x86_64               randconfig-r2311-20261208    gcc-16.2.0 sparse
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
xtensa                randconfig-2000-20261208    clang-24
xtensa                randconfig-2001-20261208    clang-24
xtensa                randconfig-2002-20261208    gcc-11.5.0
xtensa                randconfig-2003-20261208    gcc-11.5.0
xtensa                randconfig-2200-20261208    gcc-11.5.0 smatch
xtensa               randconfig-r2102-20261208    gcc-12.5.0 cocci
xtensa               randconfig-r2108-20261208    gcc-8.5.0  cocci
xtensa               randconfig-r2110-20261208    gcc-10.5.0 cocci
xtensa               randconfig-r2111-20261208    gcc-8.5.0  cocci
xtensa               randconfig-r2304-20261208    gcc-8.5.0  sparse
xtensa               randconfig-r2307-20261208    gcc-13.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
