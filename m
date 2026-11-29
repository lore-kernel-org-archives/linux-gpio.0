Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996090;
	b=oTOycFIw56DkCDu45btdORuMx2aHXuwhrBrJjM+H/J6jfSWMNXRS/pY03wMZP+RaAHsa
	 V4UZVhe3t81uRAxFovnqAW76b4ya39ZhfLZLz0fMteU/k5GqrunbdlKVxyZPXVJeHyvFm
	 24qnlU/qYT7kcUd0kXHAR4LfDEFaTN6/ldn8pISqkz94q/ejGVVgzHqU14R6Pe3oYmUGq
	 PFRQFHET+aguwIsgr+h3Rf/U8GChrWGRlN6uewd9Kb11w/SX012kdaKp4SEIjq6lfqs+j
	 vwWyeFNRASks5jM9LqmaTh5TNeQkXHPeC/M0IPDYPPY27EZr8liOmHE/vKi3SwiRERQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996090;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=4BWiGdV1e33aNLWNzj72hmt34YZCcvYdp/rLpvbvwu0=;
	b=yiOC+wCLk3Xv739CiJo6gJ6ejIFNMLl0eKFE590HuDPgPGoamGBz/6LvbjETU6hlYgmj
	 P7FoCUubOm3d2Plif4qpAjNPwrOv7B2OqZW1COTKCOGLjVE4tkZ03O1YOVeAS8xC0WyyV
	 jgkEv5XIXupdkQpO5Ny44+FoubxOj8EzmCx0zK9hYwhahZXQyH54BggkFYB9BndAmGeQn
	 p650ynsqLkbWdBXhkcTeCnScg9m6AIOHyCPx2dfr4e2xkWaQRWtRbNyMhub58CfGDULbB
	 tAkDawfjEsX2VoPXBRc37aZVUBeSeITn4+QB0Er3xqfV/JFoKWWKAx9On7HaIoxEEkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TlhMPcHc;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59759606A329
	for <linux-gpio@vger.kernel.org>; Sun, 29 Nov 2026 23:48:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59759606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TlhMPcHc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795996091; x=1827532091;
  h=date:from:to:cc:subject:message-id;
  bh=6d0Mcy9LcIrCSZrxezb5dH24GbU5s+PgBTnmPKN7UC8=;
  b=TlhMPcHc4w3QY9aLzkb6uOxYrClL7NfccYmsiZZ4IZnoHAqB2fP9HKCL
   /7eY3KdVhhyzAHKEytBsHRHs2AEzKzCrQn5BrEpGA5x2tBApRZZqvttV6
   ehEO5JMRX1eBF1tDhvmcdMjBUXjirpHz0kY0fn3NbFNajW7a4/5EOtqGN
   HkanhIYUqm7CgtSHyPS5n99P+PXS7qPA7/yOSTtjIMvbZGS4j+CMXOYH1
   2lWcvYYUr+Yxayy+0UEaQE+UUkgcPQOlvFV79ji3QGjczCq63/zGUDZQu
   OvlQ1CcIzlrCSd7GlCOPEDnKAG7I9QYtph1Vh+Qo178KSMbSEE9lp18yQ
   A==;
X-CSE-ConnectionGUID: lBPABTy6RfOdwATQXXw4gA==
X-CSE-MsgGUID: lA3j0YidTaG+Q9MaXMArGw==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4826289"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4826289"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 15:48:09 -0800
X-CSE-ConnectionGUID: 3CWlXIlhRvik9sUd/x3rfQ==
X-CSE-MsgGUID: 56cp2M7qQZKbu5tOcI9l+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="13180779"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa009.jf.intel.com with ESMTP; 29 Nov 2026 15:48:07 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXocm-00000001ZhR-3Imr;
	Sun, 29 Nov 2026 23:48:04 +0000
Date: Mon, 30 Nov 2026 07:47:07 +0800
From: kernel test robot <lkp@intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org
Subject: [brgl:gpio:for-next] BUILD SUCCESS
 838e2af4fde3f180abdd0e4755be078be7e132a1
Message-ID: <20261130074707.rrfzwdFj-lkp@intel.com>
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
branch HEAD: 838e2af4fde3f180abdd0e4755be078be7e132a1  gpio: shared: restore the atomic set_bit() lost in a merge

elapsed time: 1052m

configs tested: 396
configs skipped: 5

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261127    gcc-16.2.0
alpha                 randconfig-2001-20261127    gcc-16.2.0
alpha                 randconfig-2200-20261127    gcc-12.5.0 smatch
alpha                randconfig-r2104-20261127    gcc-14.4.0 cocci
alpha                randconfig-r2106-20261127    clang-24   cocci
alpha                randconfig-r2108-20261127    gcc-14.4.0 cocci
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261129    gcc-11.5.0
arc                   randconfig-1001-20261129    gcc-11.5.0
arc                   randconfig-2000-20261127    gcc-16.2.0
arc                   randconfig-2001-20261127    gcc-16.2.0
arc                   randconfig-2002-20261127    gcc-16.2.0
arc                   randconfig-2003-20261127    gcc-16.2.0
arc                   randconfig-2004-20261127    gcc-16.2.0
arc                   randconfig-2005-20261127    gcc-16.2.0
arc                   randconfig-2200-20261127    gcc-16.2.0 smatch
arc                  randconfig-r2110-20261127    gcc-14.4.0 cocci
arc                  randconfig-r2303-20261127    clang-17   sparse
arc                     vdk_hs38_smp_defconfig    gcc-16.2.0
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                        imx_v6_v7_defconfig    gcc-16.2.0
arm                         multi_v5_defconfig    gcc-16.2.0
arm                   randconfig-1000-20261129    gcc-11.5.0
arm                   randconfig-1001-20261129    gcc-11.5.0
arm                   randconfig-1002-20261129    gcc-11.5.0
arm                   randconfig-1003-20261129    gcc-11.5.0
arm                   randconfig-2000-20261127    gcc-10.5.0
arm                   randconfig-2001-20261127    gcc-10.5.0
arm                   randconfig-2002-20261127    gcc-10.5.0
arm                   randconfig-2200-20261127    gcc-10.5.0 smatch
arm                  randconfig-r2103-20261127    gcc-15.3.0 cocci
arm                  randconfig-r2111-20261127    clang-24   cocci
arm                            u8500_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261129    clang-20
arm64                 randconfig-1001-20261129    clang-20
arm64                 randconfig-1002-20261129    clang-20
arm64                 randconfig-1003-20261129    clang-20
arm64                 randconfig-2000-20261127    gcc-10.5.0
arm64                 randconfig-2001-20261127    gcc-10.5.0
arm64                 randconfig-2002-20261127    gcc-10.5.0
arm64                 randconfig-2200-20261127    clang-24   smatch
arm64                randconfig-r2100-20261127    gcc-15.3.0 cocci
arm64                randconfig-r2105-20261127    gcc-15.3.0 cocci
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261129    clang-20
csky                  randconfig-1001-20261129    clang-20
csky                  randconfig-2000-20261127    gcc-12.5.0
csky                  randconfig-2000-20261128    gcc-16.2.0
csky                  randconfig-2001-20261127    gcc-12.5.0
csky                  randconfig-2001-20261128    gcc-16.2.0
csky                  randconfig-2200-20261127    gcc-16.2.0 smatch
csky                 randconfig-r2102-20261127    gcc-13.5.0 cocci
csky                 randconfig-r2107-20261127    gcc-14.4.0 cocci
csky                 randconfig-r2110-20261127    clang-24   cocci
csky                 randconfig-r2111-20261127    clang-24   cocci
csky                 randconfig-r2311-20261127    gcc-11.5.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261129    gcc-8.5.0
hexagon               randconfig-1000-20261130    clang-17
hexagon               randconfig-1001-20261129    gcc-8.5.0
hexagon               randconfig-1001-20261130    clang-17
hexagon               randconfig-2000-20261127    gcc-12.5.0
hexagon               randconfig-2000-20261128    gcc-16.2.0
hexagon               randconfig-2001-20261127    gcc-12.5.0
hexagon               randconfig-2001-20261128    gcc-16.2.0
hexagon               randconfig-2200-20261127    clang-24   smatch
hexagon              randconfig-r2101-20261127    gcc-13.5.0 cocci
hexagon              randconfig-r2111-20261127    gcc-13.5.0 cocci
hexagon              randconfig-r2304-20261127    gcc-12.5.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261129    clang-22
i386        buildonly-randconfig-1000-20261130    gcc-14
i386        buildonly-randconfig-1001-20261129    clang-22
i386        buildonly-randconfig-1001-20261130    gcc-14
i386        buildonly-randconfig-1002-20261129    clang-22
i386        buildonly-randconfig-1002-20261130    gcc-14
i386        buildonly-randconfig-1003-20261129    clang-22
i386        buildonly-randconfig-1003-20261130    gcc-14
i386        buildonly-randconfig-1004-20261129    clang-22
i386        buildonly-randconfig-1004-20261130    gcc-14
i386        buildonly-randconfig-1005-20261129    clang-22
i386        buildonly-randconfig-1005-20261130    gcc-14
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261129    clang-22
i386                  randconfig-1001-20261129    clang-22
i386                  randconfig-1002-20261129    clang-22
i386                  randconfig-1003-20261129    clang-22
i386                  randconfig-1004-20261129    clang-22
i386                  randconfig-1005-20261129    clang-22
i386                  randconfig-1006-20261129    clang-22
i386                  randconfig-2000-20261127    gcc-14
i386                  randconfig-2001-20261127    gcc-14
i386                  randconfig-2002-20261127    gcc-14
i386                  randconfig-2003-20261127    gcc-14
i386                  randconfig-2004-20261127    gcc-14
i386                  randconfig-2005-20261127    gcc-14
i386                  randconfig-2100-20261127    clang-22   cocci
i386                  randconfig-2101-20261127    clang-22   cocci
i386                  randconfig-2102-20261127    clang-22   cocci
i386                  randconfig-2103-20261127    clang-22   cocci
i386                  randconfig-2104-20261127    clang-22   cocci
i386                  randconfig-2105-20261127    clang-22   cocci
i386                  randconfig-2200-20261127    gcc-14     smatch
i386                  randconfig-2300-20261127    gcc-13     sparse
i386                  randconfig-2301-20261127    gcc-13     sparse
i386                  randconfig-2302-20261127    gcc-13     sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261129    gcc-8.5.0
loongarch             randconfig-1000-20261130    clang-17
loongarch             randconfig-1001-20261129    gcc-8.5.0
loongarch             randconfig-1001-20261130    clang-17
loongarch             randconfig-2000-20261127    clang-24
loongarch             randconfig-2001-20261127    clang-24
loongarch             randconfig-2200-20261127    clang-18   smatch
loongarch            randconfig-r2100-20261127    gcc-14.4.0 cocci
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261127    gcc-16.2.0
m68k                  randconfig-2001-20261127    gcc-16.2.0
m68k                  randconfig-2200-20261127    gcc-9.5.0  smatch
m68k                 randconfig-r2102-20261127    gcc-14.4.0 cocci
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261127    gcc-16.2.0
microblaze            randconfig-2001-20261127    gcc-16.2.0
microblaze            randconfig-2200-20261127    gcc-16.2.0 smatch
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                  randconfig-2000-20261127    gcc-14.4.0
mips                  randconfig-2001-20261127    gcc-14.4.0
mips                  randconfig-2002-20261127    gcc-14.4.0
mips                  randconfig-2200-20261127    clang-24   smatch
mips                 randconfig-r2103-20261127    gcc-13.5.0 cocci
mips                 randconfig-r2103-20261127    gcc-15.3.0 cocci
mips                 randconfig-r2107-20261127    gcc-13.5.0 cocci
mips                 randconfig-r2108-20261127    clang-24   cocci
mips                 randconfig-r2109-20261127    clang-24   cocci
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261129    gcc-8.5.0
nios2                 randconfig-1000-20261130    clang-17
nios2                 randconfig-1001-20261129    gcc-8.5.0
nios2                 randconfig-1001-20261130    clang-17
nios2                 randconfig-2000-20261127    clang-24
nios2                 randconfig-2001-20261127    clang-24
nios2                 randconfig-2200-20261127    gcc-8.5.0  smatch
nios2                randconfig-r2106-20261127    gcc-14.4.0 cocci
nios2                randconfig-r2307-20261127    gcc-11.5.0 sparse
nios2                randconfig-r2309-20261127    gcc-11.5.0 sparse
nios2                randconfig-r2310-20261127    gcc-11.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261127    gcc-14.4.0
openrisc              randconfig-2001-20261127    gcc-14.4.0
openrisc              randconfig-2002-20261127    gcc-14.4.0
openrisc              randconfig-2200-20261127    gcc-12.5.0 smatch
openrisc             randconfig-r2100-20261127    gcc-13.5.0 cocci
openrisc             randconfig-r2108-20261127    clang-24   cocci
openrisc             randconfig-r2108-20261127    gcc-13.5.0 cocci
openrisc             randconfig-r2110-20261127    gcc-13.5.0 cocci
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261129    gcc-14.4.0
parisc                randconfig-1000-20261130    gcc-11.5.0
parisc                randconfig-1001-20261129    gcc-14.4.0
parisc                randconfig-1001-20261130    gcc-11.5.0
parisc                randconfig-2000-20261127    clang-24
parisc                randconfig-2001-20261127    clang-24
parisc                randconfig-2200-20261127    gcc-10.5.0 smatch
parisc               randconfig-r2104-20261127    gcc-15.3.0 cocci
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc               randconfig-1000-20261129    gcc-14.4.0
powerpc               randconfig-1000-20261130    gcc-11.5.0
powerpc               randconfig-1001-20261129    gcc-14.4.0
powerpc               randconfig-1001-20261130    gcc-11.5.0
powerpc               randconfig-2000-20261127    gcc-15.3.0
powerpc               randconfig-2001-20261127    gcc-15.3.0
powerpc               randconfig-2002-20261127    gcc-15.3.0
powerpc               randconfig-2200-20261127    clang-24   smatch
powerpc              randconfig-r2110-20261127    clang-24   cocci
powerpc              randconfig-r2304-20261127    clang-17   sparse
powerpc                     socrates_defconfig    gcc-16.2.0
powerpc64             randconfig-1000-20261129    gcc-14.4.0
powerpc64             randconfig-1000-20261130    gcc-11.5.0
powerpc64             randconfig-1001-20261129    gcc-14.4.0
powerpc64             randconfig-1001-20261130    gcc-11.5.0
powerpc64             randconfig-2000-20261127    gcc-15.3.0
powerpc64             randconfig-2001-20261127    gcc-15.3.0
powerpc64             randconfig-2002-20261127    gcc-15.3.0
powerpc64             randconfig-2200-20261127    gcc-15.3.0 smatch
powerpc64            randconfig-r2100-20261127    gcc-15.3.0 cocci
powerpc64            randconfig-r2101-20261127    gcc-15.3.0 cocci
powerpc64            randconfig-r2302-20261127    clang-17   sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261129    gcc-15.3.0
riscv                 randconfig-1000-20261130    gcc-10.5.0
riscv                 randconfig-1001-20261129    gcc-15.3.0
riscv                 randconfig-1001-20261130    gcc-10.5.0
riscv                 randconfig-2000-20261127    clang-17
riscv                 randconfig-2001-20261127    clang-17
riscv                 randconfig-2002-20261127    clang-17
riscv                 randconfig-2003-20261127    clang-17
riscv                 randconfig-2004-20261127    clang-17
riscv                 randconfig-2005-20261127    clang-17
riscv                 randconfig-2200-20261127    gcc-13.5.0 smatch
riscv                randconfig-r2303-20261127    gcc-12.5.0 sparse
riscv                randconfig-r2305-20261127    clang-17   sparse
riscv                randconfig-r2305-20261127    gcc-12.5.0 sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261129    gcc-15.3.0
s390                  randconfig-1000-20261130    gcc-10.5.0
s390                  randconfig-1001-20261129    gcc-15.3.0
s390                  randconfig-1001-20261130    gcc-10.5.0
s390                  randconfig-2000-20261127    clang-24
s390                  randconfig-2001-20261127    clang-24
s390                  randconfig-2002-20261127    clang-24
s390                  randconfig-2003-20261127    clang-24
s390                  randconfig-2004-20261127    clang-24
s390                  randconfig-2005-20261127    clang-24
s390                  randconfig-2200-20261127    clang-18   smatch
s390                 randconfig-r2101-20261127    gcc-15.3.0 cocci
s390                 randconfig-r2107-20261127    clang-24   cocci
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                    randconfig-1000-20261129    gcc-15.3.0
sh                    randconfig-1000-20261130    gcc-10.5.0
sh                    randconfig-1001-20261129    gcc-15.3.0
sh                    randconfig-1001-20261130    gcc-10.5.0
sh                    randconfig-2000-20261127    gcc-12.5.0
sh                    randconfig-2001-20261127    gcc-12.5.0
sh                    randconfig-2002-20261127    gcc-12.5.0
sh                    randconfig-2003-20261127    gcc-12.5.0
sh                    randconfig-2004-20261127    gcc-12.5.0
sh                    randconfig-2005-20261127    gcc-12.5.0
sh                    randconfig-2200-20261127    gcc-16.2.0 smatch
sh                   randconfig-r2101-20261127    gcc-14.4.0 cocci
sh                   randconfig-r2106-20261127    gcc-13.5.0 cocci
sh                   randconfig-r2109-20261127    clang-24   cocci
sh                   randconfig-r2302-20261127    gcc-12.5.0 sparse
sh                      sh7710voipgw_defconfig    gcc-16.2.0
sparc                             alldefconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261129    gcc-14
sparc                 randconfig-1000-20261130    gcc-8.5.0
sparc                 randconfig-1001-20261129    gcc-14
sparc                 randconfig-1001-20261130    gcc-8.5.0
sparc                 randconfig-2000-20261127    gcc-13.5.0
sparc                 randconfig-2001-20261127    gcc-13.5.0
sparc                 randconfig-2200-20261127    gcc-12.5.0 smatch
sparc                randconfig-r2109-20261127    gcc-14.4.0 cocci
sparc                randconfig-r2308-20261127    gcc-11.5.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261129    gcc-14
sparc64               randconfig-1000-20261130    gcc-8.5.0
sparc64               randconfig-1001-20261129    gcc-14
sparc64               randconfig-1001-20261130    gcc-8.5.0
sparc64               randconfig-2000-20261127    gcc-13.5.0
sparc64               randconfig-2001-20261127    gcc-13.5.0
sparc64               randconfig-2200-20261127    clang-20   smatch
sparc64              randconfig-r2104-20261127    gcc-15.3.0 cocci
sparc64              randconfig-r2105-20261127    gcc-14.4.0 cocci
sparc64              randconfig-r2105-20261127    gcc-15.3.0 cocci
sparc64              randconfig-r2301-20261127    clang-17   sparse
sparc64              randconfig-r2301-20261127    gcc-12.5.0 sparse
sparc64              randconfig-r2306-20261127    gcc-11.5.0 sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261129    gcc-14
um                    randconfig-1000-20261130    gcc-8.5.0
um                    randconfig-1001-20261129    gcc-14
um                    randconfig-1001-20261130    gcc-8.5.0
um                    randconfig-2000-20261127    gcc-13.5.0
um                    randconfig-2001-20261127    gcc-13.5.0
um                    randconfig-2200-20261127    clang-24   smatch
um                   randconfig-r2102-20261127    gcc-15.3.0 cocci
um                   randconfig-r2105-20261127    gcc-13.5.0 cocci
um                   randconfig-r2107-20261127    clang-24   cocci
um                   randconfig-r2111-20261127    gcc-14.4.0 cocci
um                   randconfig-r2300-20261127    clang-17   sparse
um                   randconfig-r2300-20261127    gcc-12.5.0 sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261129    gcc-14
x86_64      buildonly-randconfig-1000-20261130    gcc-14
x86_64      buildonly-randconfig-1001-20261129    gcc-14
x86_64      buildonly-randconfig-1001-20261130    gcc-14
x86_64      buildonly-randconfig-1002-20261129    gcc-14
x86_64      buildonly-randconfig-1002-20261130    gcc-14
x86_64      buildonly-randconfig-1003-20261129    gcc-14
x86_64      buildonly-randconfig-1003-20261130    gcc-14
x86_64      buildonly-randconfig-1004-20261129    gcc-14
x86_64      buildonly-randconfig-1004-20261130    gcc-14
x86_64      buildonly-randconfig-1005-20261129    gcc-14
x86_64      buildonly-randconfig-1005-20261130    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261129    clang-22
x86_64                randconfig-1000-20261130    clang-22
x86_64                randconfig-1001-20261129    clang-22
x86_64                randconfig-1001-20261130    clang-22
x86_64                randconfig-1002-20261129    clang-22
x86_64                randconfig-1002-20261130    clang-22
x86_64                randconfig-1003-20261129    clang-22
x86_64                randconfig-1003-20261130    clang-22
x86_64                randconfig-1004-20261129    clang-22
x86_64                randconfig-1004-20261130    clang-22
x86_64                randconfig-1005-20261129    clang-22
x86_64                randconfig-1005-20261130    clang-22
x86_64                randconfig-2000-20261127    gcc-14
x86_64                randconfig-2001-20261127    gcc-14
x86_64                randconfig-2002-20261127    gcc-14
x86_64                randconfig-2003-20261127    gcc-14
x86_64                randconfig-2004-20261127    gcc-14
x86_64                randconfig-2005-20261127    gcc-14
x86_64                randconfig-2100-20261127    clang-22   cocci
x86_64                randconfig-2101-20261127    clang-22   cocci
x86_64                randconfig-2102-20261127    clang-22   cocci
x86_64                randconfig-2103-20261127    clang-22   cocci
x86_64                randconfig-2104-20261127    clang-22   cocci
x86_64                randconfig-2105-20261127    clang-22   cocci
x86_64                randconfig-2200-20261127    gcc-14     smatch
x86_64                randconfig-2300-20261127    gcc-13     sparse
x86_64                randconfig-2301-20261127    gcc-13     sparse
x86_64                randconfig-2302-20261127    gcc-13     sparse
x86_64               randconfig-r2102-20261127    gcc-15.3.0 cocci
x86_64               randconfig-r2106-20261127    clang-24   cocci
x86_64               randconfig-r2109-20261127    gcc-13.5.0 cocci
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
xtensa                randconfig-1000-20261129    gcc-14
xtensa                randconfig-1000-20261130    gcc-8.5.0
xtensa                randconfig-1001-20261129    gcc-14
xtensa                randconfig-1001-20261130    gcc-8.5.0
xtensa                randconfig-2000-20261127    gcc-12.5.0
xtensa                randconfig-2000-20261128    gcc-16.2.0
xtensa                randconfig-2001-20261127    gcc-12.5.0
xtensa                randconfig-2001-20261128    gcc-16.2.0
xtensa                randconfig-2200-20261127    gcc-10.5.0 smatch
xtensa               randconfig-r2103-20261127    gcc-14.4.0 cocci
xtensa               randconfig-r2104-20261127    gcc-13.5.0 cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
