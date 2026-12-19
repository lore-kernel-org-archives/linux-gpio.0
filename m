Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797650956;
	b=4j8nKQWuoLFQsOMthBppekuFWiLgXgTyu9/4zfhwO6xVhYSrrxATGtztW2bpTbc6/Umz
	 dJWiJZ4HBvpXr0zjkwAey/N762FuIEi2F1Qq1uJ/Tnz7yhJfUBv79jNnJHYLETUdxm2Eh
	 T9PFj8KzNnIFEGpaiHjBAomGXiUPUvLIoHfu8XVyPCshgv1ky+LzUTNR+xipk6c5vhVbh
	 bmKAhYw6kvrp+vE7vnyrDon25RrbOEgNU0fsZZ+opN1JMn0DIo8tqjtjRO7j8hIce2w57
	 RoGJHrndHrrzCIVY5FFVvRMOe4jKylKztieEdXWXk4nQ/wj9xxIYg8HAeR8YE9dcc4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797650956;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=RMnPp4gc4Cu2YGi6u6h+l7mTiONHxPbTtEgjVa0yEnw=;
	b=bVArcIDiZjyUDI0btQwEjyZKQphDnfnyJU/6rOFNVTJRjC47ZdfrN9XKg7ZMNgUUnBRo
	 h1SObtsb/CH+7y20svXprrGx1dNkU277dJsVm2MyZf2KA6HW5vdK+FU7/eOeJ+j7ycG+l
	 byahslwA6tCz/WeOMLAD34f5/Dc36CAGWqPLXuLxz1jFX2HoukbSqCL7PB/zeVgDA29aE
	 okz5hH1IhDVjXwN/OOZzZt88i7UZx8Y5XmiNTCXvXC8Gor3M36ZDQwbRZqXxeYAa+A6yQ
	 /LMkM0hKfCr24jXVAho8GKsgAaSlziOL6vr3w+R6bm0C/AC7cOzKFOMPgpxcG823YVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KMj2JZ4B;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B141E606A331
	for <linux-gpio@vger.kernel.org>; Sat, 19 Dec 2026 03:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B141E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KMj2JZ4B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797650956; x=1829186956;
  h=date:from:to:cc:subject:message-id;
  bh=RMnPp4gc4Cu2YGi6u6h+l7mTiONHxPbTtEgjVa0yEnw=;
  b=KMj2JZ4BjRy25uHmfFCGOwKqB2wUK3KmNpKShPEwpJuNOKohItkfZnzO
   KRuCCcapFYcG2A0wroKTwKbnTGglWXvtM3eyW1i/aO03nRtUDEuoGO2V0
   Zb5vj6Mm9wNHVVXNaYOcInmTNVAjdNtvTGMMYb5XzlTjYvRdhVyiamD1L
   LQdL2CCGwZOmmtbcp6beVF7r7NcHaR0yC2fgke2a5jdlI3e0tSfLf3x4i
   BWFsjQE2P/MZU4F8DXD1DmRjxutBng7hz9is2hS5srNtQydAJ4ztdDePx
   vq723MhEQidobrgeCMiZKCd6DJjkaHbB1LW489Q5NPiFCVcmYc38fHcnO
   w==;
X-CSE-ConnectionGUID: xDVbdzTHTz27BKpaqrjSkg==
X-CSE-MsgGUID: s260WiETQ4aQPIjNToU1Qg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6685745"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6685745"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 19:29:15 -0800
X-CSE-ConnectionGUID: 3bfRq3Y9TkSFwT8SZaoV0Q==
X-CSE-MsgGUID: yVGz6XWZRbaZsfhjGxQalw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="17901173"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 18 Dec 2026 19:29:13 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xel8A-00000000SOh-2SHx;
	Sat, 19 Dec 2026 03:29:10 +0000
Date: Sat, 19 Dec 2026 11:28:26 +0800
From: kernel test robot <lkp@intel.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-gpio@vger.kernel.org
Subject: [linusw-pinctrl:devel] BUILD SUCCESS
 1d64a876e8f2a7c03de384e0b2f9de5219b4f8ce
Message-ID: <20261219112826.T9WDi8hz-lkp@intel.com>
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
branch HEAD: 1d64a876e8f2a7c03de384e0b2f9de5219b4f8ce  pinctrl: ingenic: Use raw spinlock for regmap

elapsed time: 2975m

configs tested: 243
configs skipped: 3

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261216    gcc-10.5.0
alpha        randconfig-2001-20261216    gcc-10.5.0
alpha        randconfig-2200-20261216    gcc-14.4.0 smatch
alpha       randconfig-r2309-20261216    gcc-16.2.0 sparse
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261216    gcc-14.4.0
arc          randconfig-2001-20261216    gcc-14.4.0
arc          randconfig-2002-20261216    gcc-14.4.0
arc          randconfig-2003-20261216    gcc-14.4.0
arc          randconfig-2004-20261216    gcc-14.4.0
arc          randconfig-2005-20261216    gcc-14.4.0
arc          randconfig-2006-20261216    clang-17
arc          randconfig-2007-20261216    clang-17
arc          randconfig-2200-20261216    gcc-10.5.0 smatch
arc         randconfig-r2102-20261216    clang-17   cocci
arc         randconfig-r2109-20261216    clang-24   cocci
arc         randconfig-r2311-20261216    gcc-16.2.0 sparse
arm                         defconfig    gcc-16.2.0
arm                  exynos_defconfig    clang-17
arm                   h3600_defconfig    clang-17
arm          randconfig-2000-20261216    gcc-8.5.0
arm          randconfig-2001-20261216    gcc-8.5.0
arm          randconfig-2002-20261216    gcc-8.5.0
arm          randconfig-2003-20261216    clang-17
arm          randconfig-2004-20261216    clang-17
arm          randconfig-2005-20261216    clang-17
arm          randconfig-2006-20261216    clang-17
arm          randconfig-2200-20261216    gcc-16.2.0 smatch
arm         randconfig-r2109-20261216    gcc-10.5.0 cocci
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261216    gcc-8.5.0
arm64        randconfig-2001-20261216    gcc-8.5.0
arm64        randconfig-2002-20261216    gcc-8.5.0
arm64        randconfig-2003-20261216    gcc-14.4.0
arm64        randconfig-2004-20261216    gcc-14.4.0
arm64        randconfig-2005-20261216    gcc-14.4.0
arm64        randconfig-2006-20261216    gcc-14.4.0
arm64        randconfig-2200-20261216    gcc-13.5.0 smatch
arm64       randconfig-r2100-20261216    gcc-8.5.0  cocci
arm64       randconfig-r2308-20261216    gcc-9.5.0  sparse
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261216    gcc-12.5.0
csky         randconfig-2001-20261216    gcc-12.5.0
csky         randconfig-2002-20261216    gcc-14.4.0
csky         randconfig-2003-20261216    gcc-14.4.0
csky         randconfig-2200-20261216    gcc-16.2.0 smatch
csky        randconfig-r2307-20261216    gcc-9.5.0  sparse
csky        randconfig-r2310-20261216    gcc-16.2.0 sparse
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261216    gcc-12.5.0
hexagon      randconfig-2001-20261216    gcc-12.5.0
hexagon      randconfig-2002-20261216    clang-24
hexagon      randconfig-2003-20261216    clang-24
hexagon      randconfig-2200-20261216    clang-24   smatch
hexagon     randconfig-r2103-20261216    gcc-8.5.0  cocci
hexagon     randconfig-r2107-20261216    gcc-10.5.0 cocci
hexagon     randconfig-r2309-20261216    gcc-9.5.0  sparse
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261216    gcc-14
i386         randconfig-2001-20261216    gcc-14
i386         randconfig-2002-20261216    gcc-14
i386         randconfig-2003-20261216    gcc-14
i386         randconfig-2004-20261216    gcc-14
i386         randconfig-2005-20261216    gcc-14
i386         randconfig-2006-20261216    clang-23
i386         randconfig-2007-20261216    clang-23
i386         randconfig-2008-20261216    clang-23
i386         randconfig-2009-20261216    clang-23
i386         randconfig-2010-20261216    clang-23
i386         randconfig-2011-20261216    clang-23
i386         randconfig-2012-20261216    clang-23
i386         randconfig-2100-20261216    clang-23   cocci
i386         randconfig-2101-20261216    clang-23   cocci
i386         randconfig-2102-20261216    clang-23   cocci
i386         randconfig-2103-20261216    clang-23   cocci
i386         randconfig-2104-20261216    clang-23   cocci
i386         randconfig-2105-20261216    clang-23   cocci
i386         randconfig-2200-20261216    gcc-14     smatch
i386         randconfig-2300-20261216    gcc-14     sparse
i386         randconfig-2301-20261216    gcc-14     sparse
i386         randconfig-2302-20261216    gcc-14     sparse
i386        randconfig-r2301-20261216    clang-23   sparse
i386        randconfig-r2310-20261216    gcc-9.5.0  sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261216    gcc-10.5.0
loongarch    randconfig-2001-20261216    gcc-10.5.0
loongarch    randconfig-2002-20261216    clang-24
loongarch    randconfig-2003-20261216    clang-24
loongarch    randconfig-2200-20261216    gcc-13.5.0 smatch
loongarch   randconfig-r2106-20261216    clang-24   cocci
loongarch   randconfig-r2110-20261216    clang-24   cocci
m68k                        defconfig    clang-22
m68k         randconfig-2000-20261216    gcc-10.5.0
m68k         randconfig-2001-20261216    gcc-10.5.0
m68k         randconfig-2200-20261216    gcc-11.5.0 smatch
microblaze                  defconfig    clang-22
microblaze   randconfig-2000-20261216    gcc-10.5.0
microblaze   randconfig-2001-20261216    gcc-10.5.0
microblaze   randconfig-2200-20261216    gcc-8.5.0  smatch
microblaze  randconfig-r2104-20261216    gcc-8.5.0  cocci
microblaze  randconfig-r2302-20261216    gcc-11.5.0 sparse
microblaze  randconfig-r2308-20261216    gcc-16.2.0 sparse
mips                 cobalt_defconfig    clang-17
mips         randconfig-2000-20261216    clang-24
mips         randconfig-2001-20261216    clang-24
mips         randconfig-2002-20261216    clang-24
mips         randconfig-2200-20261216    clang-23   smatch
mips        randconfig-r2108-20261216    gcc-10.5.0 cocci
mips        randconfig-r2305-20261216    gcc-11.5.0 sparse
nios2                       defconfig    clang-22
nios2        randconfig-2000-20261216    gcc-10.5.0
nios2        randconfig-2001-20261216    gcc-10.5.0
nios2        randconfig-2002-20261216    clang-24
nios2        randconfig-2003-20261216    clang-24
nios2        randconfig-2200-20261216    gcc-8.5.0  smatch
nios2       randconfig-r2102-20261216    gcc-8.5.0  cocci
nios2       randconfig-r2311-20261216    gcc-9.5.0  sparse
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261216    clang-24
openrisc     randconfig-2001-20261216    clang-24
openrisc     randconfig-2002-20261216    clang-24
openrisc     randconfig-2200-20261216    gcc-16.2.0 smatch
openrisc    randconfig-r2306-20261216    gcc-9.5.0  sparse
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261216    gcc-10.5.0
parisc       randconfig-2001-20261216    gcc-10.5.0
parisc       randconfig-2200-20261216    gcc-8.5.0  smatch
parisc64                    defconfig    clang-22
powerpc         mpc837x_rdb_defconfig    clang-17
powerpc      randconfig-2000-20261216    gcc-11.5.0
powerpc      randconfig-2001-20261216    gcc-11.5.0
powerpc      randconfig-2002-20261216    gcc-11.5.0
powerpc     randconfig-r2103-20261216    clang-17   cocci
powerpc     randconfig-r2300-20261216    clang-23   sparse
powerpc     randconfig-r2300-20261216    gcc-11.5.0 sparse
powerpc              tqm8xx_defconfig    clang-17
powerpc64    randconfig-2000-20261216    gcc-11.5.0
powerpc64    randconfig-2001-20261216    gcc-11.5.0
powerpc64    randconfig-2002-20261216    gcc-11.5.0
powerpc64    randconfig-2200-20261216    gcc-8.5.0  smatch
powerpc64   randconfig-r2304-20261216    gcc-11.5.0 sparse
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261216    gcc-15.3.0
riscv        randconfig-2001-20261216    gcc-15.3.0
riscv        randconfig-2002-20261216    gcc-15.3.0
riscv        randconfig-2003-20261216    gcc-15.3.0
riscv        randconfig-2004-20261216    gcc-15.3.0
riscv        randconfig-2005-20261216    gcc-15.3.0
riscv        randconfig-2006-20261216    gcc-8.5.0
riscv        randconfig-2007-20261216    gcc-8.5.0
riscv        randconfig-2200-20261216    gcc-8.5.0  smatch
riscv       randconfig-r2101-20261216    clang-17   cocci
riscv       randconfig-r2111-20261216    gcc-10.5.0 cocci
riscv       randconfig-r2301-20261216    gcc-11.5.0 sparse
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261216    clang-20
s390         randconfig-2001-20261216    clang-20
s390         randconfig-2002-20261216    clang-20
s390         randconfig-2003-20261216    clang-20
s390         randconfig-2004-20261216    clang-20
s390         randconfig-2005-20261216    clang-20
s390         randconfig-2006-20261216    gcc-8.5.0
s390         randconfig-2007-20261216    gcc-8.5.0
s390         randconfig-2200-20261216    gcc-11.5.0 smatch
s390        randconfig-r2303-20261216    gcc-11.5.0 sparse
sh                edosk7760_defconfig    clang-17
sh                  kfr2r09_defconfig    clang-17
sh           randconfig-2000-20261216    gcc-16.2.0
sh           randconfig-2001-20261216    gcc-16.2.0
sh           randconfig-2002-20261216    gcc-16.2.0
sh           randconfig-2003-20261216    gcc-16.2.0
sh           randconfig-2004-20261216    gcc-16.2.0
sh           randconfig-2005-20261216    gcc-16.2.0
sh           randconfig-2006-20261216    gcc-8.5.0
sh           randconfig-2007-20261216    gcc-8.5.0
sh          randconfig-r2105-20261216    clang-17   cocci
sh          randconfig-r2106-20261216    gcc-10.5.0 cocci
sh          randconfig-r2110-20261216    gcc-10.5.0 cocci
sh          randconfig-r2305-20261216    clang-23   sparse
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261216    clang-24
sparc        randconfig-2001-20261216    clang-24
sparc        randconfig-2002-20261216    clang-24
sparc        randconfig-2003-20261216    clang-24
sparc        randconfig-2200-20261216    gcc-16.2.0 smatch
sparc       randconfig-r2107-20261216    clang-24   cocci
sparc       randconfig-r2111-20261216    clang-24   cocci
sparc       randconfig-r2302-20261216    clang-23   sparse
sparc       randconfig-r2304-20261216    clang-23   sparse
sparc       randconfig-r2307-20261216    gcc-16.2.0 sparse
sparc64      randconfig-2000-20261216    clang-24
sparc64      randconfig-2001-20261216    clang-24
sparc64      randconfig-2002-20261216    clang-24
sparc64      randconfig-2003-20261216    clang-24
sparc64      randconfig-2200-20261216    gcc-15.3.0 smatch
sparc64     randconfig-r2100-20261216    clang-17   cocci
sparc64     randconfig-r2108-20261216    clang-24   cocci
um           randconfig-2000-20261216    clang-24
um           randconfig-2001-20261216    clang-24
um           randconfig-2002-20261216    clang-24
um           randconfig-2003-20261216    clang-24
um           randconfig-2200-20261216    clang-24   smatch
um          randconfig-r2306-20261216    gcc-16.2.0 sparse
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261216    gcc-14
x86_64       randconfig-2001-20261216    gcc-14
x86_64       randconfig-2002-20261216    gcc-14
x86_64       randconfig-2003-20261216    gcc-14
x86_64       randconfig-2004-20261216    gcc-14
x86_64       randconfig-2005-20261216    gcc-14
x86_64       randconfig-2006-20261216    clang-23
x86_64       randconfig-2007-20261216    clang-23
x86_64       randconfig-2008-20261216    clang-23
x86_64       randconfig-2009-20261216    clang-23
x86_64       randconfig-2010-20261216    clang-23
x86_64       randconfig-2011-20261216    clang-23
x86_64       randconfig-2100-20261216    gcc-13     cocci
x86_64       randconfig-2101-20261216    gcc-13     cocci
x86_64       randconfig-2102-20261216    gcc-13     cocci
x86_64       randconfig-2103-20261216    gcc-13     cocci
x86_64       randconfig-2104-20261216    gcc-13     cocci
x86_64       randconfig-2105-20261216    gcc-13     cocci
x86_64       randconfig-2200-20261216    clang-23   smatch
x86_64       randconfig-2300-20261216    gcc-14     sparse
x86_64       randconfig-2301-20261216    gcc-14     sparse
x86_64       randconfig-2302-20261216    gcc-14     sparse
x86_64      randconfig-r2101-20261216    gcc-8.5.0  cocci
x86_64      randconfig-r2104-20261216    clang-17   cocci
x86_64      randconfig-r2303-20261216    clang-23   sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa       randconfig-2000-20261216    gcc-12.5.0
xtensa       randconfig-2001-20261216    gcc-12.5.0
xtensa       randconfig-2002-20261216    clang-24
xtensa       randconfig-2003-20261216    clang-24
xtensa       randconfig-2200-20261216    gcc-16.2.0 smatch
xtensa      randconfig-r2105-20261216    gcc-8.5.0  cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
