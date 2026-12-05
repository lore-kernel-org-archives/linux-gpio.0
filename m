Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434353;
	b=TIUAF1LhlNV+p4yCMo0WIKNR182TRJ7wIoML2lRihbYIne4QcnJ436f0JY5gI9DvwpIg
	 9Yqex5qHS5lhp+zAwVDVDqaSspjc+citBFUk79t9Usun2icjzLXYSpI1US7IbxESEOZOL
	 NU8nZSx7kl5PMJhj//aprIz6P9b7kNrbLJ+lOU4tWikWVPyYInsqIGL5sC8QuArvhipzq
	 /sIS047HGduHax+ZZ5wgkt6RcDukxs5YoQr+zKBUQPsD90/KXcxktEQYrngGTkeYEDzHh
	 8IBq3CpCCiV51Ww7Xa9sBgxFzTkn6eIlAq/q9HbUD1zB/9WZUKYkBhCTo0KifzP7gPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434353;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=MIZHcrD1ibvsN8NcwsggAyVReCKHvPwWBMUlTbsLTDw=;
	b=jDeyF2AVrYVBcQTKamMEzW4rUBr+9cL2kR+XkhjY2x/kleXWiOZ+xI4y4knwRY736yBs
	 L6+e4zVQ/f9IqxbjGgjSC4+hafg/qq829DR65yB0wH+O0W+vw89KgTWK2Mc4ktkToeG0Z
	 Jn67AdX2UfP9FcLwlrS4YEn1k9P3pBzCmdELt1YItO++TWy72IVn/GONDCyXgnENtKYRl
	 SSwBd3mm8SNllXTjE9zeBU6aMxXYpbQarVBmb0+dCtyNh3OdQpHVtDbGRnqx4VoFltn8b
	 f2Q8vksWsLmKQq2Qjy4M5c7zQaunc9kszYMtp+DpKnLmjxDZ1e7CPpn0ANeh2eAaeaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mFc25anH;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D3B606A698
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 01:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D3B606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mFc25anH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796434353; x=1827970353;
  h=date:from:to:cc:subject:message-id;
  bh=MIZHcrD1ibvsN8NcwsggAyVReCKHvPwWBMUlTbsLTDw=;
  b=mFc25anHidbaf7wNzS8cd09NOCZxpp+Qc099q/rTv6UEUH4iEIVEepUa
   Z5xoNgFuiQYc/w9pJmSX4PKKwBcKtmqTi02tiJVqDESv7lklA9UR7KILK
   muj5c04x4hhhYeGyxk8IMWCtCPi/u7qyQVFBLJqxyWzApGBqaKB3hXPwx
   FiykWNQBEykHYh+ZHXaptdMq8AlfsROsr3ViMtK83aIwC0+EqopBrMm3n
   j2AhB/qrGy1btd6BRAKC52KU4670fvg3E4KHcBQbvW2zRstVj+bL5H+Pq
   W2TYFlLmKy6yn5IWL/GFzGAg3d9ZpFZAIFLti9ieM1M/fVwsYcIJZs2bj
   g==;
X-CSE-ConnectionGUID: zTcWaKHWTmOVN2JCn81KlQ==
X-CSE-MsgGUID: uSNcs40jTzKp1i9u3WbQHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5342723"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5342723"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 17:32:26 -0800
X-CSE-ConnectionGUID: Lww06MNIRaa6bBNAghUyyg==
X-CSE-MsgGUID: nXlClJ5UR3e35sb0Hxv3Ew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14329504"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 04 Dec 2026 17:32:26 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZedS-00000001lR3-3JXG;
	Sat, 05 Dec 2026 01:32:22 +0000
Date: Sat, 05 Dec 2026 09:31:25 +0800
From: kernel test robot <lkp@intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org
Subject: [brgl:gpio:for-next] BUILD SUCCESS
 0e320f0c98b38bcea61b4ccda1bb1d929342b8f7
Message-ID: <20261205093125.aRE5IbcQ-lkp@intel.com>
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
branch HEAD: 0e320f0c98b38bcea61b4ccda1bb1d929342b8f7  gpiolib: Use srcu_dereference() in gpiod_get_label()

elapsed time: 2928m

configs tested: 241
configs skipped: 0

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha        randconfig-2000-20261202    gcc-11.5.0
alpha        randconfig-2000-20261202    gcc-8.5.0
alpha        randconfig-2001-20261202    gcc-11.5.0
alpha        randconfig-2200-20261202    gcc-8.5.0  smatch
alpha       randconfig-r2100-20261202    clang-24   cocci
arc          randconfig-2000-20261202    gcc-8.5.0
arc          randconfig-2000-20261204    gcc-15.3.0
arc          randconfig-2001-20261202    gcc-8.5.0
arc          randconfig-2001-20261204    gcc-15.3.0
arc          randconfig-2002-20261202    gcc-8.5.0
arc          randconfig-2002-20261204    gcc-15.3.0
arc          randconfig-2003-20261202    gcc-8.5.0
arc          randconfig-2003-20261204    gcc-15.3.0
arc          randconfig-2004-20261202    gcc-8.5.0
arc          randconfig-2004-20261204    gcc-15.3.0
arc          randconfig-2005-20261202    gcc-8.5.0
arc          randconfig-2005-20261204    gcc-15.3.0
arc          randconfig-2200-20261202    gcc-8.5.0  smatch
arc         randconfig-r2304-20261202    gcc-10.5.0 sparse
arc         randconfig-r2309-20261202    gcc-8.5.0  sparse
arm          randconfig-2000-20261202    gcc-13.5.0
arm          randconfig-2001-20261202    gcc-13.5.0
arm          randconfig-2002-20261202    gcc-13.5.0
arm          randconfig-2200-20261202    gcc-8.5.0  smatch
arm          randconfig-2200-20261204    gcc-8.5.0  smatch
arm         randconfig-r2103-20261202    clang-24   cocci
arm64        randconfig-2000-20261202    gcc-13.5.0
arm64        randconfig-2001-20261202    gcc-13.5.0
arm64        randconfig-2002-20261202    gcc-13.5.0
arm64        randconfig-2200-20261202    clang-19   smatch
arm64        randconfig-2200-20261204    gcc-14.4.0 smatch
arm64       randconfig-r2102-20261202    clang-24   cocci
arm64       randconfig-r2109-20261204    gcc-12.5.0 cocci
arm64       randconfig-r2110-20261202    clang-19   cocci
csky         randconfig-2000-20261202    clang-24
csky         randconfig-2000-20261202    gcc-9.5.0
csky         randconfig-2001-20261202    clang-24
csky         randconfig-2001-20261202    gcc-15.3.0
csky         randconfig-2200-20261202    gcc-16.2.0 smatch
csky         randconfig-2200-20261204    gcc-16.2.0 smatch
csky        randconfig-r2101-20261204    gcc-16.2.0 cocci
csky        randconfig-r2303-20261204    gcc-9.5.0  sparse
csky        randconfig-r2307-20261202    gcc-8.5.0  sparse
hexagon      randconfig-2000-20261202    clang-17
hexagon      randconfig-2000-20261202    clang-24
hexagon      randconfig-2001-20261202    clang-24
hexagon      randconfig-2200-20261202    clang-17   smatch
hexagon      randconfig-2200-20261204    clang-17   smatch
hexagon     randconfig-r2100-20261204    gcc-16.2.0 cocci
hexagon     randconfig-r2107-20261204    gcc-12.5.0 cocci
hexagon     randconfig-r2302-20261202    gcc-10.5.0 sparse
hexagon     randconfig-r2310-20261202    clang-24   sparse
i386         randconfig-2000-20261202    gcc-13
i386         randconfig-2000-20261202    gcc-14
i386         randconfig-2001-20261202    clang-22
i386         randconfig-2001-20261202    gcc-14
i386         randconfig-2002-20261202    gcc-14
i386         randconfig-2003-20261202    gcc-14
i386         randconfig-2004-20261202    gcc-14
i386         randconfig-2005-20261202    clang-22
i386         randconfig-2005-20261202    gcc-14
i386         randconfig-2100-20261202    clang-22   cocci
i386         randconfig-2100-20261204    gcc-14     cocci
i386         randconfig-2101-20261202    clang-22   cocci
i386         randconfig-2101-20261204    gcc-14     cocci
i386         randconfig-2102-20261202    clang-22   cocci
i386         randconfig-2102-20261204    gcc-14     cocci
i386         randconfig-2103-20261202    clang-22   cocci
i386         randconfig-2103-20261204    gcc-14     cocci
i386         randconfig-2104-20261202    clang-22   cocci
i386         randconfig-2104-20261204    gcc-14     cocci
i386         randconfig-2105-20261202    clang-22   cocci
i386         randconfig-2105-20261204    gcc-14     cocci
i386         randconfig-2200-20261202    clang-22   smatch
i386         randconfig-2300-20261203    gcc-14     sparse
i386         randconfig-2301-20261203    gcc-14     sparse
i386         randconfig-2302-20261203    clang-22   sparse
i386        randconfig-r2100-20261202    gcc-13     cocci
i386        randconfig-r2306-20261202    gcc-8.5.0  sparse
loongarch    randconfig-2000-20261202    clang-24
loongarch    randconfig-2000-20261204    clang-24
loongarch    randconfig-2001-20261202    clang-24
loongarch    randconfig-2001-20261204    clang-24
loongarch    randconfig-2200-20261202    clang-18   smatch
loongarch    randconfig-2200-20261204    clang-18   smatch
loongarch   randconfig-r2306-20261202    gcc-16.2.0 sparse
m68k         randconfig-2000-20261202    gcc-11.5.0
m68k         randconfig-2000-20261202    gcc-8.5.0
m68k         randconfig-2001-20261202    gcc-11.5.0
m68k         randconfig-2001-20261202    gcc-14.4.0
m68k         randconfig-2200-20261202    gcc-8.5.0  smatch
m68k         randconfig-2200-20261204    gcc-16.2.0 smatch
m68k        randconfig-r2303-20261202    gcc-10.5.0 sparse
microblaze   randconfig-2000-20261202    gcc-11.5.0
microblaze   randconfig-2000-20261202    gcc-9.5.0
microblaze   randconfig-2001-20261202    gcc-11.5.0
microblaze   randconfig-2001-20261202    gcc-15.3.0
microblaze   randconfig-2200-20261203    gcc-8.5.0  smatch
microblaze   randconfig-2200-20261204    gcc-13.5.0 smatch
microblaze  randconfig-r2101-20261202    clang-24   cocci
microblaze  randconfig-r2103-20261204    gcc-16.2.0 cocci
microblaze  randconfig-r2305-20261204    gcc-9.5.0  sparse
microblaze  randconfig-r2310-20261202    gcc-8.5.0  sparse
mips         randconfig-2000-20261202    clang-17
mips         randconfig-2000-20261202    gcc-13.5.0
mips         randconfig-2001-20261202    gcc-13.5.0
mips         randconfig-2001-20261202    gcc-8.5.0
mips         randconfig-2002-20261202    clang-17
mips         randconfig-2002-20261202    gcc-13.5.0
mips         randconfig-2200-20261202    gcc-8.5.0  smatch
mips         randconfig-2200-20261204    gcc-11.5.0 smatch
mips        randconfig-r2101-20261202    gcc-8.5.0  cocci
mips        randconfig-r2103-20261202    gcc-8.5.0  cocci
mips        randconfig-r2105-20261204    gcc-16.2.0 cocci
mips        randconfig-r2111-20261202    clang-19   cocci
nios2        randconfig-2000-20261202    clang-24
nios2        randconfig-2000-20261204    clang-24
nios2        randconfig-2001-20261202    clang-24
nios2        randconfig-2001-20261204    clang-24
nios2        randconfig-2200-20261202    gcc-11.5.0 smatch
nios2        randconfig-2200-20261204    gcc-8.5.0  smatch
nios2       randconfig-r2300-20261202    gcc-10.5.0 sparse
openrisc     randconfig-2000-20261202    gcc-13.5.0
openrisc     randconfig-2001-20261202    gcc-13.5.0
openrisc     randconfig-2001-20261202    gcc-16.2.0
openrisc     randconfig-2002-20261202    gcc-13.5.0
openrisc     randconfig-2002-20261202    gcc-9.5.0
openrisc     randconfig-2200-20261202    gcc-15.3.0 smatch
openrisc     randconfig-2200-20261204    gcc-9.5.0  smatch
openrisc    randconfig-r2108-20261202    clang-19   cocci
parisc       randconfig-2000-20261202    clang-24
parisc       randconfig-2000-20261204    clang-24
parisc       randconfig-2001-20261202    clang-24
parisc       randconfig-2001-20261204    clang-24
parisc       randconfig-2200-20261202    gcc-9.5.0  smatch
parisc      randconfig-r2102-20261202    clang-24   cocci
parisc      randconfig-r2106-20261204    gcc-12.5.0 cocci
parisc      randconfig-r2302-20261204    gcc-9.5.0  sparse
parisc      randconfig-r2305-20261202    gcc-10.5.0 sparse
powerpc      randconfig-2000-20261202    gcc-8.5.0
powerpc      randconfig-2000-20261204    clang-17
powerpc      randconfig-2001-20261202    gcc-8.5.0
powerpc      randconfig-2001-20261204    clang-17
powerpc      randconfig-2002-20261202    gcc-8.5.0
powerpc      randconfig-2002-20261204    clang-17
powerpc      randconfig-2200-20261204    clang-24   smatch
powerpc     randconfig-r2308-20261202    clang-24   sparse
powerpc64    randconfig-2000-20261202    gcc-8.5.0
powerpc64    randconfig-2000-20261204    clang-17
powerpc64    randconfig-2001-20261202    gcc-8.5.0
powerpc64    randconfig-2001-20261204    clang-17
powerpc64    randconfig-2002-20261202    gcc-8.5.0
powerpc64    randconfig-2002-20261204    clang-17
powerpc64    randconfig-2200-20261202    clang-17   smatch
powerpc64   randconfig-r2106-20261202    clang-19   cocci
powerpc64   randconfig-r2107-20261202    clang-19   cocci
powerpc64   randconfig-r2109-20261202    clang-19   cocci
powerpc64   randconfig-r2311-20261202    gcc-8.5.0  sparse
riscv        randconfig-2000-20261202    clang-24
riscv        randconfig-2001-20261202    clang-24
riscv        randconfig-2002-20261202    clang-24
riscv        randconfig-2003-20261202    clang-24
riscv        randconfig-2004-20261202    clang-24
riscv        randconfig-2005-20261202    clang-24
riscv        randconfig-2200-20261202    gcc-14.4.0 smatch
riscv       randconfig-r2102-20261204    gcc-16.2.0 cocci
riscv       randconfig-r2105-20261202    clang-24   cocci
riscv       randconfig-r2108-20261204    gcc-12.5.0 cocci
s390         randconfig-2200-20261202    gcc-10.5.0 smatch
s390         randconfig-2200-20261204    gcc-8.5.0  smatch
s390        randconfig-r2301-20261202    gcc-10.5.0 sparse
s390        randconfig-r2301-20261204    gcc-9.5.0  sparse
sh           randconfig-2200-20261202    gcc-15.3.0 smatch
sh          randconfig-r2104-20261204    gcc-16.2.0 cocci
sh          randconfig-r2300-20261204    gcc-9.5.0  sparse
sh          randconfig-r2309-20261202    gcc-9.5.0  sparse
sparc        randconfig-2000-20261202    gcc-14
sparc        randconfig-2000-20261202    gcc-16.2.0
sparc        randconfig-2000-20261204    gcc-14
sparc        randconfig-2001-20261202    gcc-14
sparc        randconfig-2001-20261202    gcc-8.5.0
sparc        randconfig-2001-20261204    gcc-14
sparc        randconfig-2200-20261202    gcc-11.5.0 smatch
sparc        randconfig-2200-20261204    gcc-16.2.0 smatch
sparc       randconfig-r2104-20261202    clang-24   cocci
sparc64      randconfig-2000-20261202    clang-24
sparc64      randconfig-2000-20261202    gcc-14
sparc64      randconfig-2000-20261204    gcc-14
sparc64      randconfig-2001-20261202    clang-22
sparc64      randconfig-2001-20261202    gcc-14
sparc64      randconfig-2001-20261204    gcc-14
sparc64      randconfig-2200-20261202    gcc-8.5.0  smatch
sparc64      randconfig-2200-20261204    gcc-8.5.0  smatch
sparc64     randconfig-r2105-20261202    clang-24   cocci
sparc64     randconfig-r2311-20261202    gcc-8.5.0  sparse
um           randconfig-2000-20261202    gcc-14
um           randconfig-2000-20261204    gcc-14
um           randconfig-2001-20261202    gcc-14
um           randconfig-2001-20261204    gcc-14
um           randconfig-2200-20261202    gcc-12     smatch
um           randconfig-2200-20261204    clang-21   smatch
x86_64                          kexec    clang-22
x86_64       randconfig-2000-20261202    clang-22
x86_64       randconfig-2001-20261202    clang-22
x86_64       randconfig-2002-20261202    clang-22
x86_64       randconfig-2003-20261202    clang-22
x86_64       randconfig-2004-20261202    clang-22
x86_64       randconfig-2005-20261202    clang-22
x86_64       randconfig-2100-20261202    clang-22   cocci
x86_64       randconfig-2101-20261202    clang-22   cocci
x86_64       randconfig-2101-20261202    gcc-14     cocci
x86_64       randconfig-2102-20261202    clang-22   cocci
x86_64       randconfig-2102-20261202    gcc-14     cocci
x86_64       randconfig-2103-20261202    clang-22   cocci
x86_64       randconfig-2103-20261202    gcc-14     cocci
x86_64       randconfig-2104-20261202    clang-22   cocci
x86_64       randconfig-2105-20261202    clang-22   cocci
x86_64       randconfig-2200-20261202    clang-22   smatch
x86_64       randconfig-2200-20261204    clang-22   smatch
x86_64       randconfig-2300-20261203    clang-22   sparse
x86_64       randconfig-2301-20261203    clang-22   sparse
x86_64       randconfig-2302-20261203    clang-22   sparse
x86_64      randconfig-r2111-20261204    gcc-12.5.0 cocci
x86_64      randconfig-r2304-20261204    gcc-9.5.0  sparse
x86_64                       rhel-9.4    clang-22
x86_64                   rhel-9.4-bpf    clang-22
x86_64                  rhel-9.4-func    clang-22
x86_64            rhel-9.4-kselftests    clang-22
x86_64                 rhel-9.4-kunit    clang-22
x86_64                   rhel-9.4-ltp    clang-22
x86_64                  rhel-9.4-rust    clang-22
xtensa       randconfig-2000-20261202    clang-24
xtensa       randconfig-2000-20261202    gcc-8.5.0
xtensa       randconfig-2001-20261202    clang-24
xtensa       randconfig-2001-20261202    gcc-13.5.0
xtensa       randconfig-2200-20261202    gcc-9.5.0  smatch
xtensa       randconfig-2200-20261204    gcc-11.5.0 smatch
xtensa      randconfig-r2104-20261202    gcc-10.5.0 cocci
xtensa      randconfig-r2110-20261204    gcc-12.5.0 cocci
xtensa      randconfig-r2307-20261202    gcc-14.4.0 sparse
xtensa      randconfig-r2308-20261202    gcc-8.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
