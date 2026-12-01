Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126120;
	b=A+EnLbuNo5OUwP2xedpIwW1QuQYREKUUVFHQG3ZEvAY3irj8MpzcbkCX3AFoG3PBnsJt
	 HnyrvtSa8TidTTNvG8dRXFRMf2OrMtwA9Uz1zxoddpBMrYK6yZAsbqYXTA6OoKe7REAzf
	 AbmIN4VQCKSv7xOmGukGnbYHirDnz8xbMouV7faYyh6MhHYzbKemkl6MjLB67UsrDeKnx
	 LOywxEyjxrDA/5mjskbFu7PU7v9tL5xkgjgSx61Y4iC7M7HIuyKy938BVQMKVvc2qhtJJ
	 J5h5l32QHltD23otwWY2XdCyEMNwlExzHxfInuBIi9i23DWQ2tDNa2p5XKfsLjtkAgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126120;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Ws+cwzom/XLbkX/KR4Wx1qRzs22mgUpRwwk+y3wmN3o=;
	b=5mclFgo7LLc9IIhJpi2+j/pBhIi8F7c1SEIdW9YTyNM7WjfkHj9pvj3iwYJGkgPIv8Gh
	 +uR77DEHVdN4tnjlX6Fo4lzyk6itBhAfwFmyrlCglBkCD39yo7lone5FyJbRuFuh+fMn+
	 +0tkPpnArlYNUZZW/0xRK6u/Z7StJIGnPAmVbV+mEUzf0d1Jrl0jfdfAPnlyZRfbVpgjh
	 fUFg8UwsZDBlVn1ttblWHyDqxGhs5HSKSsp6+odktyUtLXPI6UWAiR6DXbCcuGafHlUui
	 TiCxUiSJkxcVcN6RThPbyNazajqoXfxvQO64t8bu9UuYDUrXwZXPiC8kZiQqDJBWfgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eFIPK7hX;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D5D606A31A
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 11:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13D5D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eFIPK7hX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796126120; x=1827662120;
  h=date:from:to:cc:subject:message-id;
  bh=Ws+cwzom/XLbkX/KR4Wx1qRzs22mgUpRwwk+y3wmN3o=;
  b=eFIPK7hX0VhDWiUOKTVXTMwH2Sd73ABSVqjdftiBwXkpRQ3yvpUtANrK
   7TGILpvoZSztUNqbYoO3OqWTCc9/jiwMb7ViDKVhZ1dwHti0HQNRjm358
   Gky3OOeLRWbbI8jRT6PF1Aivr4iAiCvAuq6t5Ufk3+8pTFU7cBHizOjg1
   KW75HGf9oTuUenkmsQjdboXI6cWvP5AkA3WWxnVGIPqxEynGMbYqXK8qF
   M1L2WfgraBowwq9BZc/1TRqN4IbtR6nFoBmydUB1t8X1QcbL7/ruINZoy
   yBkBblkgVksroe91/gwoLA8md25evXs/rT3ELi+j5qgHM0yUxnyzzbiEM
   w==;
X-CSE-ConnectionGUID: RrOKvDGBSAWlRG2vJSUW8g==
X-CSE-MsgGUID: 7SPDTZHYSBSzg/44iGbiRw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4902596"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4902596"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 03:55:20 -0800
X-CSE-ConnectionGUID: 5nliN925R+aZOrssnFg3kQ==
X-CSE-MsgGUID: CbNEiu64RTi6i5vGPNgbow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13510462"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 01 Dec 2026 03:55:18 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYMS3-00000001co3-3HGM;
	Tue, 01 Dec 2026 11:55:15 +0000
Date: Tue, 01 Dec 2026 19:54:38 +0800
From: kernel test robot <lkp@intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org
Subject: [brgl:gpio:for-next] BUILD SUCCESS
 05eb687ea46672020daf27ca7894da46dc15184c
Message-ID: <20261201195438.VqXfIGp3-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git gpio/for-next
branch HEAD: 05eb687ea46672020daf27ca7894da46dc15184c  fsi: aspeed: drop GPIOD_FLAGS_BIT_NONEXCLUSIVE

elapsed time: 1489m

configs tested: 320
configs skipped: 5

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                 randconfig-2000-20261130    gcc-16.2.0
alpha                 randconfig-2000-20261130    gcc-8.5.0
alpha                 randconfig-2001-20261130    gcc-8.5.0
alpha                 randconfig-2200-20261130    gcc-14.4.0 smatch
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    gcc-16.2.0
arc                      nsimosci_hs_defconfig    gcc-16.2.0
arc                   randconfig-1000-20261130    gcc-8.5.0
arc                   randconfig-1001-20261130    gcc-8.5.0
arc                   randconfig-2000-20261130    gcc-16.2.0
arc                   randconfig-2000-20261130    gcc-8.5.0
arc                   randconfig-2001-20261130    gcc-14.4.0
arc                   randconfig-2001-20261130    gcc-8.5.0
arc                   randconfig-2002-20261130    gcc-8.5.0
arc                   randconfig-2003-20261130    gcc-8.5.0
arc                   randconfig-2004-20261130    gcc-8.5.0
arc                   randconfig-2005-20261130    gcc-10.5.0
arc                   randconfig-2005-20261130    gcc-8.5.0
arc                   randconfig-2200-20261130    gcc-14.4.0 smatch
arc                  randconfig-r2107-20261130    gcc-9.5.0  cocci
arc                  randconfig-r2111-20261130    gcc-14.4.0 cocci
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                   randconfig-1000-20261130    gcc-8.5.0
arm                   randconfig-1001-20261130    gcc-8.5.0
arm                   randconfig-1002-20261130    gcc-8.5.0
arm                   randconfig-1003-20261130    gcc-8.5.0
arm                   randconfig-2000-20261130    gcc-14.4.0
arm                   randconfig-2000-20261130    gcc-8.5.0
arm                   randconfig-2001-20261130    gcc-8.5.0
arm                   randconfig-2002-20261130    gcc-8.5.0
arm                   randconfig-2200-20261130    gcc-8.5.0  smatch
arm                  randconfig-r2306-20261130    gcc-11.5.0 sparse
arm                          wpcm450_defconfig    gcc-16.2.0
arm64                              allnoconfig    gcc-16.2.0
arm64                 randconfig-2000-20261130    gcc-8.5.0
arm64                 randconfig-2001-20261130    gcc-8.5.0
arm64                 randconfig-2002-20261130    gcc-8.5.0
arm64                 randconfig-2200-20261130    gcc-13.5.0 smatch
arm64                randconfig-r2110-20261130    gcc-14.4.0 cocci
arm64                randconfig-r2310-20261130    gcc-11.5.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                  randconfig-2000-20261130    gcc-12.5.0
csky                  randconfig-2000-20261130    gcc-8.5.0
csky                  randconfig-2001-20261130    gcc-14.4.0
csky                  randconfig-2001-20261130    gcc-8.5.0
csky                  randconfig-2200-20261130    gcc-16.2.0 smatch
csky                 randconfig-r2108-20261130    gcc-14.4.0 cocci
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon               randconfig-2000-20261130    clang-24
hexagon               randconfig-2000-20261130    gcc-8.5.0
hexagon               randconfig-2001-20261130    clang-17
hexagon               randconfig-2001-20261130    gcc-8.5.0
hexagon               randconfig-2200-20261130    clang-19   smatch
hexagon              randconfig-r2308-20261130    clang-17   sparse
i386                               allnoconfig    gcc-16.2.0
i386        buildonly-randconfig-1000-20261130    gcc-14
i386        buildonly-randconfig-1001-20261130    gcc-14
i386        buildonly-randconfig-1002-20261130    gcc-14
i386        buildonly-randconfig-1003-20261130    gcc-14
i386        buildonly-randconfig-1004-20261130    gcc-14
i386        buildonly-randconfig-1005-20261130    gcc-14
i386                  randconfig-2000-20261130    gcc-14
i386                  randconfig-2001-20261130    gcc-14
i386                  randconfig-2002-20261130    clang-22
i386                  randconfig-2002-20261130    gcc-14
i386                  randconfig-2003-20261130    clang-22
i386                  randconfig-2003-20261130    gcc-14
i386                  randconfig-2004-20261130    gcc-14
i386                  randconfig-2005-20261130    gcc-14
i386                  randconfig-2100-20261130    clang-22   cocci
i386                  randconfig-2101-20261130    clang-22   cocci
i386                  randconfig-2101-20261130    gcc-14     cocci
i386                  randconfig-2102-20261130    clang-22   cocci
i386                  randconfig-2102-20261130    gcc-14     cocci
i386                  randconfig-2103-20261130    clang-22   cocci
i386                  randconfig-2104-20261130    clang-22   cocci
i386                  randconfig-2105-20261130    clang-22   cocci
i386                  randconfig-2105-20261130    gcc-14     cocci
i386                  randconfig-2300-20261130    clang-22   sparse
i386                  randconfig-2301-20261130    clang-22   sparse
i386                  randconfig-2301-20261130    gcc-14     sparse
i386                  randconfig-2302-20261130    clang-22   sparse
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261130    clang-18
loongarch             randconfig-2000-20261201    gcc-16.2.0
loongarch             randconfig-2001-20261130    gcc-13.5.0
loongarch             randconfig-2001-20261201    gcc-16.2.0
loongarch             randconfig-2200-20261130    gcc-16.2.0 smatch
loongarch            randconfig-r2106-20261130    gcc-14.4.0 cocci
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261130    gcc-13.5.0
m68k                  randconfig-2000-20261130    gcc-8.5.0
m68k                  randconfig-2001-20261130    gcc-15.3.0
m68k                  randconfig-2001-20261130    gcc-8.5.0
m68k                  randconfig-2200-20261130    gcc-11.5.0 smatch
m68k                 randconfig-r2109-20261130    gcc-14.4.0 cocci
m68k                 randconfig-r2304-20261130    gcc-8.5.0  sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261130    gcc-16.2.0
microblaze            randconfig-2000-20261130    gcc-8.5.0
microblaze            randconfig-2001-20261130    gcc-8.5.0
microblaze            randconfig-2200-20261130    gcc-14.4.0 smatch
microblaze           randconfig-r2104-20261130    gcc-11.5.0 cocci
microblaze           randconfig-r2106-20261130    gcc-8.5.0  cocci
microblaze           randconfig-r2109-20261130    gcc-10.5.0 cocci
microblaze           randconfig-r2301-20261130    gcc-8.5.0  sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                  randconfig-2000-20261130    clang-24
mips                  randconfig-2000-20261201    gcc-16.2.0
mips                  randconfig-2001-20261130    clang-24
mips                  randconfig-2001-20261201    gcc-16.2.0
mips                  randconfig-2002-20261130    gcc-8.5.0
mips                  randconfig-2002-20261201    gcc-16.2.0
mips                  randconfig-2200-20261130    clang-20   smatch
mips                 randconfig-r2301-20261130    gcc-15.3.0 sparse
mips                 randconfig-r2305-20261130    gcc-8.5.0  sparse
mips                 randconfig-r2308-20261130    gcc-11.5.0 sparse
mips                          rt305x_defconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261130    gcc-8.5.0
nios2                 randconfig-2000-20261201    gcc-16.2.0
nios2                 randconfig-2001-20261130    gcc-8.5.0
nios2                 randconfig-2001-20261201    gcc-16.2.0
nios2                 randconfig-2200-20261130    gcc-11.5.0 smatch
nios2                 randconfig-2200-20261201    gcc-8.5.0  smatch
nios2                randconfig-r2303-20261130    gcc-8.5.0  sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc              randconfig-2000-20261130    gcc-16.2.0
openrisc              randconfig-2000-20261201    gcc-16.2.0
openrisc              randconfig-2001-20261130    gcc-16.2.0
openrisc              randconfig-2001-20261201    gcc-16.2.0
openrisc              randconfig-2002-20261130    gcc-12.5.0
openrisc              randconfig-2002-20261201    gcc-16.2.0
openrisc              randconfig-2200-20261130    gcc-16.2.0 smatch
openrisc             randconfig-r2108-20261130    gcc-15.3.0 cocci
openrisc             randconfig-r2110-20261130    gcc-12.5.0 cocci
openrisc             randconfig-r2111-20261130    gcc-16.2.0 cocci
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                randconfig-2000-20261130    gcc-10.5.0
parisc                randconfig-2000-20261201    gcc-16.2.0
parisc                randconfig-2001-20261130    gcc-8.5.0
parisc                randconfig-2001-20261201    gcc-16.2.0
parisc                randconfig-2200-20261130    gcc-12.5.0 smatch
parisc               randconfig-r2104-20261130    gcc-9.5.0  cocci
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                      kmeter1_defconfig    gcc-16.2.0
powerpc                          ps3_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261130    clang-24
powerpc               randconfig-2000-20261130    gcc-11.5.0
powerpc               randconfig-2001-20261130    gcc-11.5.0
powerpc               randconfig-2002-20261130    gcc-11.5.0
powerpc               randconfig-2002-20261130    gcc-9.5.0
powerpc               randconfig-2200-20261130    clang-24   smatch
powerpc              randconfig-r2103-20261130    clang-17   cocci
powerpc              randconfig-r2310-20261130    clang-24   sparse
powerpc64             randconfig-2000-20261130    clang-24
powerpc64             randconfig-2000-20261130    gcc-11.5.0
powerpc64             randconfig-2001-20261130    clang-21
powerpc64             randconfig-2001-20261130    gcc-11.5.0
powerpc64             randconfig-2002-20261130    gcc-11.5.0
powerpc64             randconfig-2200-20261130    gcc-10.5.0 smatch
powerpc64            randconfig-r2100-20261130    gcc-11.5.0 cocci
powerpc64            randconfig-r2103-20261130    gcc-11.5.0 cocci
powerpc64            randconfig-r2300-20261130    gcc-8.5.0  sparse
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                 randconfig-1000-20261201    gcc-16.2.0
riscv                 randconfig-1001-20261201    gcc-16.2.0
riscv                 randconfig-2000-20261130    gcc-15.3.0
riscv                 randconfig-2000-20261130    gcc-9.5.0
riscv                 randconfig-2001-20261130    clang-22
riscv                 randconfig-2001-20261130    gcc-15.3.0
riscv                 randconfig-2002-20261130    gcc-13.5.0
riscv                 randconfig-2002-20261130    gcc-15.3.0
riscv                 randconfig-2003-20261130    clang-24
riscv                 randconfig-2003-20261130    gcc-15.3.0
riscv                 randconfig-2004-20261130    gcc-13.5.0
riscv                 randconfig-2004-20261130    gcc-15.3.0
riscv                 randconfig-2005-20261130    gcc-15.3.0
riscv                 randconfig-2200-20261130    gcc-8.5.0  smatch
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                  randconfig-1000-20261201    gcc-16.2.0
s390                  randconfig-1001-20261201    gcc-16.2.0
s390                  randconfig-2000-20261130    clang-17
s390                  randconfig-2000-20261201    clang-24
s390                  randconfig-2001-20261130    gcc-8.5.0
s390                  randconfig-2001-20261201    clang-24
s390                  randconfig-2002-20261130    clang-24
s390                  randconfig-2002-20261201    clang-24
s390                  randconfig-2003-20261130    clang-24
s390                  randconfig-2003-20261201    clang-24
s390                  randconfig-2004-20261130    gcc-13.5.0
s390                  randconfig-2004-20261201    clang-24
s390                  randconfig-2005-20261130    gcc-8.5.0
s390                  randconfig-2005-20261201    clang-24
s390                  randconfig-2200-20261130    gcc-11.5.0 smatch
s390                 randconfig-r2107-20261130    gcc-14.4.0 cocci
s390                 randconfig-r2307-20261130    gcc-8.5.0  sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                             hp6xx_defconfig    gcc-16.2.0
sh                    randconfig-1000-20261201    gcc-16.2.0
sh                    randconfig-1001-20261201    gcc-16.2.0
sh                    randconfig-2000-20261130    gcc-16.2.0
sh                    randconfig-2001-20261130    gcc-16.2.0
sh                    randconfig-2002-20261130    gcc-16.2.0
sh                    randconfig-2003-20261130    gcc-16.2.0
sh                    randconfig-2004-20261130    gcc-16.2.0
sh                    randconfig-2005-20261130    gcc-16.2.0
sh                    randconfig-2200-20261130    gcc-16.2.0 smatch
sh                   randconfig-r2302-20261130    gcc-14.4.0 sparse
sh                   randconfig-r2305-20261130    gcc-16.2.0 sparse
sh                   randconfig-r2307-20261130    gcc-11.5.0 sparse
sh                   randconfig-r2309-20261130    gcc-16.2.0 sparse
sh                            se7721_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                 randconfig-1000-20261130    gcc-8.5.0
sparc                 randconfig-1001-20261130    gcc-8.5.0
sparc                 randconfig-2000-20261130    clang-22
sparc                 randconfig-2000-20261130    gcc-16.2.0
sparc                 randconfig-2001-20261130    clang-22
sparc                 randconfig-2001-20261130    gcc-14.4.0
sparc                 randconfig-2200-20261130    gcc-14.4.0 smatch
sparc                randconfig-r2302-20261130    gcc-8.5.0  sparse
sparc                randconfig-r2311-20261130    gcc-15.3.0 sparse
sparc64                           allmodconfig    clang-20
sparc64               randconfig-1000-20261130    gcc-8.5.0
sparc64               randconfig-1001-20261130    gcc-8.5.0
sparc64               randconfig-2000-20261130    clang-22
sparc64               randconfig-2000-20261130    gcc-13.5.0
sparc64               randconfig-2001-20261130    clang-22
sparc64               randconfig-2001-20261130    gcc-8.5.0
sparc64               randconfig-2200-20261130    clang-24   smatch
sparc64              randconfig-r2100-20261130    gcc-8.5.0  cocci
sparc64              randconfig-r2101-20261130    clang-20   cocci
sparc64              randconfig-r2105-20261130    gcc-11.5.0 cocci
sparc64              randconfig-r2303-20261130    gcc-8.5.0  sparse
um                                alldefconfig    gcc-16.2.0
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                    randconfig-1000-20261130    gcc-8.5.0
um                    randconfig-1001-20261130    gcc-8.5.0
um                    randconfig-2000-20261130    clang-17
um                    randconfig-2000-20261130    clang-22
um                    randconfig-2001-20261130    clang-22
um                    randconfig-2200-20261130    clang-17   smatch
um                   randconfig-r2101-20261130    gcc-11.5.0 cocci
um                   randconfig-r2311-20261130    gcc-11.5.0 sparse
x86_64                             allnoconfig    clang-24
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261130    gcc-12
x86_64                randconfig-2000-20261130    gcc-14
x86_64                randconfig-2001-20261130    clang-22
x86_64                randconfig-2001-20261130    gcc-14
x86_64                randconfig-2002-20261130    gcc-12
x86_64                randconfig-2002-20261130    gcc-14
x86_64                randconfig-2003-20261130    clang-22
x86_64                randconfig-2003-20261130    gcc-14
x86_64                randconfig-2004-20261130    gcc-14
x86_64                randconfig-2005-20261130    clang-22
x86_64                randconfig-2005-20261130    gcc-14
x86_64                randconfig-2100-20261130    clang-22   cocci
x86_64                randconfig-2101-20261130    clang-22   cocci
x86_64                randconfig-2102-20261130    clang-22   cocci
x86_64                randconfig-2103-20261130    clang-22   cocci
x86_64                randconfig-2104-20261130    clang-22   cocci
x86_64                randconfig-2105-20261130    clang-22   cocci
x86_64                randconfig-2200-20261130    gcc-14     smatch
x86_64                randconfig-2300-20261130    clang-22   sparse
x86_64                randconfig-2301-20261130    clang-22   sparse
x86_64                randconfig-2302-20261130    clang-22   sparse
x86_64               randconfig-r2102-20261130    gcc-14     cocci
x86_64               randconfig-r2300-20261130    gcc-8.5.0  sparse
x86_64               randconfig-r2304-20261130    gcc-14     sparse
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
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-1000-20261130    gcc-8.5.0
xtensa                randconfig-1001-20261130    gcc-8.5.0
xtensa                randconfig-2000-20261130    gcc-8.5.0
xtensa                randconfig-2001-20261130    gcc-12.5.0
xtensa                randconfig-2001-20261130    gcc-8.5.0
xtensa                randconfig-2200-20261130    gcc-8.5.0  smatch
xtensa               randconfig-r2102-20261130    gcc-11.5.0 cocci
xtensa               randconfig-r2306-20261130    gcc-13.5.0 sparse
xtensa               randconfig-r2309-20261130    gcc-11.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
