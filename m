Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308215;
	b=cwxzHV/e0aP+bFXVJmGAtczBHjF+s+puKDcTP1NcXgrJb6mBoyuDbjGSqYQ+GQZ7TEic
	 Y40xUFOunHE4H2RB3TTVle7rsNwWvi3HiDxvxkJb/CWU9QwCAw05ivYSGC78xxPlWmuWQ
	 i7rsXLxNxF/pgMvYpr6YmHHRxpk4vhjbxaf/VKuhiDSfvQ+Hui0o6eVantC0R2hLzNz2x
	 ZRZnPcIojlIA1vIlwbiB0x4sHcVddFzD9Zb83ct1WltMgffDz/S1DlHdFe1K4hxpA4KdA
	 HgMkyLusUP5phfijJTxA4V81dtAqglwplz3T+utHPmE/wwiX55Ani7r4zSpsGJ10nfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308215;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=MdcrfYxqliAdX6vtnC2lPIkynuI/TosW1HGdGwu/1Do=;
	b=IsZUr7htnvYc8IL20c6A891R9S1c2x1UB3G4rtgOIZ9cY0QV0mBDcxZjtWB4pItdhzFc
	 KFaw9doqtJhHqN3VrL9GfV8ej90EFPI3nm9UgYtXVObvEI+ydO5xBjTOwoM1ZeEzikGpR
	 389QWtA/3Rv1MpshrAwYruGaRc4phdEcMgXumlA63O3wNOXg6/CPbU3pL4kwxPzUqAELu
	 J/SNxXWUhbEA+ORs87P6OH+Kk4voNN4aBHDwosNU695uDo5cQfT0jF5Swa6tAnujcKZxl
	 +FouANfhtnMKNPWt8MwzC1L5RRLXtSfVTBLdzx8Gy4VrzhHL8GT/iyj/YbW8i0xM7eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PZRj+QGX;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8B7606A32C
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 14:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E8B7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PZRj+QGX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796308215; x=1827844215;
  h=date:from:to:cc:subject:message-id;
  bh=MdcrfYxqliAdX6vtnC2lPIkynuI/TosW1HGdGwu/1Do=;
  b=PZRj+QGXCWMN3uW4QXBC5Lheer2nyoFS0GcB/KdUB1zLLXyiIv8nccFl
   iBuUnH12MxE5AnB8XfEx8KKrKzmhC+Qf7Wq8dV/oice/O04RnjZiepoBg
   3Uc19psPRoL35NPcdz2z7NEHy2fooDoZmJ5rIRrwwALoyI+PvLb5hziW8
   OcG6bvJrgIaEqBlQURmpct9yP1TTW4BLkPouOSrPjAJAyZlN5zixvVwBb
   JFrq+Tk8BBfMq0P3uQ/abwE9llMSUUalMz5UymMKoH+EFjV2/3YwDKtiu
   WpIk34Mo/yD454znZDvEvZkPCBg6xnBNV1Bxn/lbLdtTSo9xoPczbr3p0
   A==;
X-CSE-ConnectionGUID: 8zxDTGDfT7OrCDOLY21MWA==
X-CSE-MsgGUID: tXahKEl/Qy6K5LgHEawtkA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5281168"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5281168"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:30:13 -0800
X-CSE-ConnectionGUID: rPnPNXFbQJCvarBUqN0ezw==
X-CSE-MsgGUID: T6I0MmMTRGC8hNbwtqoPJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14212062"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa009.jf.intel.com with ESMTP; 03 Dec 2026 06:30:11 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ7p3-00000001hu1-1UAu;
	Thu, 03 Dec 2026 14:30:09 +0000
Date: Thu, 03 Dec 2026 22:30:07 +0800
From: kernel test robot <lkp@intel.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-gpio@vger.kernel.org
Subject: [linusw-pinctrl:fixes] BUILD SUCCESS
 5ae02132d8038b5290a21e05c0fa5376472c191a
Message-ID: <20261203223007.xsQS4oPL-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git fixes
branch HEAD: 5ae02132d8038b5290a21e05c0fa5376472c191a  pinctrl: scmi: convert the drive strength with MICRO / MILLI

elapsed time: 826m

configs tested: 651
configs skipped: 5

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261202    gcc-11.5.0
alpha                 randconfig-2000-20261203    gcc-8.5.0
alpha                 randconfig-2001-20261202    gcc-11.5.0
alpha                 randconfig-2001-20261203    gcc-8.5.0
alpha                 randconfig-2200-20261202    gcc-8.5.0  smatch
alpha                 randconfig-2200-20261203    gcc-8.5.0  smatch
alpha                randconfig-r2100-20261202    gcc-8.5.0  cocci
alpha                randconfig-r2103-20261202    clang-24   cocci
alpha                randconfig-r2107-20261202    gcc-14     cocci
alpha                randconfig-r2109-20261202    gcc-16.2.0 cocci
alpha                randconfig-r2303-20261202    gcc-8.5.0  sparse
alpha                randconfig-r2304-20261202    gcc-14.4.0 sparse
alpha                randconfig-r2305-20261202    gcc-9.5.0  sparse
alpha                randconfig-r2307-20261202    clang-18   sparse
alpha                randconfig-r2309-20261202    gcc-13.5.0 sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261203    gcc-8.5.0
arc                   randconfig-1001-20261203    gcc-8.5.0
arc                   randconfig-2000-20261202    gcc-8.5.0
arc                   randconfig-2000-20261203    gcc-12.5.0
arc                   randconfig-2001-20261202    gcc-8.5.0
arc                   randconfig-2001-20261203    gcc-12.5.0
arc                   randconfig-2002-20261202    gcc-8.5.0
arc                   randconfig-2002-20261203    gcc-12.5.0
arc                   randconfig-2003-20261202    gcc-8.5.0
arc                   randconfig-2003-20261203    gcc-12.5.0
arc                   randconfig-2004-20261202    gcc-8.5.0
arc                   randconfig-2004-20261203    gcc-12.5.0
arc                   randconfig-2005-20261202    gcc-8.5.0
arc                   randconfig-2005-20261203    gcc-12.5.0
arc                   randconfig-2200-20261202    gcc-8.5.0  smatch
arc                   randconfig-2200-20261203    gcc-8.5.0  smatch
arc                  randconfig-r2100-20261202    gcc-8.5.0  cocci
arc                  randconfig-r2100-20261203    gcc-8.5.0  cocci
arc                  randconfig-r2105-20261202    gcc-14.4.0 cocci
arc                  randconfig-r2106-20261202    gcc-15.3.0 cocci
arc                  randconfig-r2106-20261202    gcc-8.5.0  cocci
arc                  randconfig-r2108-20261202    gcc-13.5.0 cocci
arc                  randconfig-r2109-20261202    gcc-15.3.0 cocci
arc                  randconfig-r2302-20261202    gcc-8.5.0  sparse
arc                  randconfig-r2306-20261202    gcc-8.5.0  sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                          orion5x_defconfig    clang-21
arm                   randconfig-1000-20261203    gcc-8.5.0
arm                   randconfig-1001-20261203    gcc-8.5.0
arm                   randconfig-1002-20261203    gcc-8.5.0
arm                   randconfig-1003-20261203    gcc-8.5.0
arm                   randconfig-2000-20261202    gcc-13.5.0
arm                   randconfig-2000-20261203    clang-24
arm                   randconfig-2001-20261202    gcc-13.5.0
arm                   randconfig-2001-20261203    clang-24
arm                   randconfig-2002-20261202    gcc-13.5.0
arm                   randconfig-2002-20261203    clang-24
arm                   randconfig-2200-20261202    gcc-8.5.0  smatch
arm                   randconfig-2200-20261203    clang-24   smatch
arm                  randconfig-r2100-20261202    clang-24   cocci
arm                  randconfig-r2101-20261202    clang-24   cocci
arm                  randconfig-r2104-20261202    gcc-8.5.0  cocci
arm                  randconfig-r2105-20261202    gcc-8.5.0  cocci
arm                  randconfig-r2106-20261202    gcc-12.5.0 cocci
arm                  randconfig-r2106-20261203    gcc-13.5.0 cocci
arm                  randconfig-r2107-20261202    gcc-15.3.0 cocci
arm                  randconfig-r2111-20261202    gcc-15.3.0 cocci
arm                  randconfig-r2300-20261202    clang-24   sparse
arm                  randconfig-r2300-20261202    gcc-8.5.0  sparse
arm                  randconfig-r2310-20261203    gcc-14     sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261203    clang-24
arm64                 randconfig-1001-20261203    clang-24
arm64                 randconfig-1002-20261203    clang-24
arm64                 randconfig-1003-20261203    clang-24
arm64                 randconfig-2000-20261202    gcc-13.5.0
arm64                 randconfig-2000-20261203    clang-24
arm64                 randconfig-2001-20261202    gcc-13.5.0
arm64                 randconfig-2001-20261203    clang-24
arm64                 randconfig-2002-20261202    gcc-13.5.0
arm64                 randconfig-2002-20261203    clang-24
arm64                 randconfig-2200-20261202    clang-19   smatch
arm64                 randconfig-2200-20261203    clang-21   smatch
arm64                randconfig-r2102-20261202    clang-24   cocci
arm64                randconfig-r2109-20261202    gcc-8.5.0  cocci
arm64                randconfig-r2110-20261202    clang-17   cocci
arm64                randconfig-r2304-20261202    gcc-8.5.0  sparse
arm64                randconfig-r2306-20261202    gcc-13.5.0 sparse
arm64                randconfig-r2308-20261202    gcc-13.5.0 sparse
arm64                randconfig-r2309-20261203    gcc-16.2.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261203    clang-24
csky                  randconfig-1001-20261203    clang-24
csky                  randconfig-2000-20261202    clang-24
csky                  randconfig-2000-20261203    clang-24
csky                  randconfig-2001-20261202    clang-24
csky                  randconfig-2001-20261203    clang-24
csky                  randconfig-2200-20261202    gcc-16.2.0 smatch
csky                  randconfig-2200-20261203    gcc-10.5.0 smatch
csky                 randconfig-r2101-20261202    gcc-14.4.0 cocci
csky                 randconfig-r2104-20261202    gcc-14.4.0 cocci
csky                 randconfig-r2105-20261202    gcc-8.5.0  cocci
csky                 randconfig-r2108-20261202    gcc-12.5.0 cocci
csky                 randconfig-r2109-20261202    gcc-9.5.0  cocci
csky                 randconfig-r2110-20261202    gcc-15.3.0 cocci
csky                 randconfig-r2111-20261202    gcc-13.5.0 cocci
csky                 randconfig-r2111-20261202    gcc-16.2.0 cocci
csky                 randconfig-r2111-20261202    gcc-9.5.0  cocci
csky                 randconfig-r2300-20261202    gcc-14.4.0 sparse
csky                 randconfig-r2303-20261202    clang-24   sparse
csky                 randconfig-r2309-20261202    gcc-16.2.0 sparse
csky                 randconfig-r2310-20261202    gcc-9.5.0  sparse
csky                 randconfig-r2311-20261202    clang-18   sparse
csky                 randconfig-r2311-20261202    gcc-8.5.0  sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261203    gcc-11.5.0
hexagon               randconfig-1001-20261203    gcc-11.5.0
hexagon               randconfig-2000-20261202    clang-24
hexagon               randconfig-2000-20261203    clang-24
hexagon               randconfig-2001-20261202    clang-24
hexagon               randconfig-2001-20261203    clang-24
hexagon               randconfig-2200-20261202    clang-17   smatch
hexagon               randconfig-2200-20261203    clang-17   smatch
hexagon              randconfig-r2101-20261202    gcc-8.5.0  cocci
hexagon              randconfig-r2102-20261202    gcc-8.5.0  cocci
hexagon              randconfig-r2104-20261203    gcc-8.5.0  cocci
hexagon              randconfig-r2106-20261202    gcc-14     cocci
hexagon              randconfig-r2107-20261203    gcc-14     cocci
hexagon              randconfig-r2110-20261202    gcc-16.2.0 cocci
hexagon              randconfig-r2111-20261202    gcc-12.5.0 cocci
hexagon              randconfig-r2111-20261202    gcc-14     cocci
hexagon              randconfig-r2306-20261202    gcc-9.5.0  sparse
hexagon              randconfig-r2309-20261202    gcc-9.5.0  sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261203    clang-22
i386        buildonly-randconfig-1001-20261203    clang-22
i386        buildonly-randconfig-1002-20261203    clang-22
i386        buildonly-randconfig-1003-20261203    clang-22
i386        buildonly-randconfig-1004-20261203    clang-22
i386        buildonly-randconfig-1005-20261203    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261203    clang-22
i386                  randconfig-1001-20261203    clang-22
i386                  randconfig-1002-20261203    clang-22
i386                  randconfig-1003-20261203    clang-22
i386                  randconfig-1004-20261203    clang-22
i386                  randconfig-1005-20261203    clang-22
i386                  randconfig-1006-20261203    clang-22
i386                  randconfig-2000-20261202    gcc-14
i386                  randconfig-2000-20261203    gcc-14
i386                  randconfig-2001-20261202    gcc-14
i386                  randconfig-2001-20261203    gcc-14
i386                  randconfig-2002-20261202    gcc-14
i386                  randconfig-2002-20261203    gcc-14
i386                  randconfig-2003-20261202    gcc-14
i386                  randconfig-2003-20261203    gcc-14
i386                  randconfig-2004-20261202    gcc-14
i386                  randconfig-2004-20261203    gcc-14
i386                  randconfig-2005-20261202    gcc-14
i386                  randconfig-2005-20261203    gcc-14
i386                  randconfig-2100-20261202    clang-22   cocci
i386                  randconfig-2100-20261203    gcc-14     cocci
i386                  randconfig-2101-20261202    clang-22   cocci
i386                  randconfig-2101-20261203    gcc-14     cocci
i386                  randconfig-2102-20261202    clang-22   cocci
i386                  randconfig-2102-20261203    gcc-14     cocci
i386                  randconfig-2103-20261202    clang-22   cocci
i386                  randconfig-2103-20261203    gcc-14     cocci
i386                  randconfig-2104-20261202    clang-22   cocci
i386                  randconfig-2104-20261203    gcc-14     cocci
i386                  randconfig-2105-20261202    clang-22   cocci
i386                  randconfig-2105-20261203    gcc-14     cocci
i386                  randconfig-2200-20261202    clang-22   smatch
i386                  randconfig-2200-20261203    gcc-14     smatch
i386                  randconfig-2300-20261202    gcc-14     sparse
i386                  randconfig-2300-20261203    gcc-14     sparse
i386                  randconfig-2301-20261202    gcc-14     sparse
i386                  randconfig-2301-20261203    gcc-14     sparse
i386                  randconfig-2302-20261202    gcc-14     sparse
i386                  randconfig-2302-20261203    gcc-14     sparse
i386                 randconfig-r2105-20261202    gcc-8.5.0  cocci
i386                 randconfig-r2106-20261202    gcc-11.5.0 cocci
i386                 randconfig-r2110-20261202    gcc-14     cocci
i386                 randconfig-r2111-20261203    gcc-13.5.0 cocci
i386                 randconfig-r2301-20261202    clang-24   sparse
i386                 randconfig-r2301-20261202    gcc-14.4.0 sparse
i386                 randconfig-r2308-20261202    gcc-16.2.0 sparse
i386                 randconfig-r2310-20261202    clang-18   sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261203    gcc-11.5.0
loongarch             randconfig-1001-20261203    gcc-11.5.0
loongarch             randconfig-2000-20261202    clang-24
loongarch             randconfig-2000-20261203    gcc-16.2.0
loongarch             randconfig-2001-20261202    clang-24
loongarch             randconfig-2001-20261203    gcc-16.2.0
loongarch             randconfig-2200-20261202    clang-18   smatch
loongarch             randconfig-2200-20261203    clang-24   smatch
loongarch            randconfig-r2100-20261202    gcc-14.4.0 cocci
loongarch            randconfig-r2102-20261203    gcc-8.5.0  cocci
loongarch            randconfig-r2105-20261202    gcc-14.4.0 cocci
loongarch            randconfig-r2108-20261203    gcc-9.5.0  cocci
loongarch            randconfig-r2110-20261202    gcc-11.5.0 cocci
loongarch            randconfig-r2300-20261202    clang-24   sparse
loongarch            randconfig-r2300-20261202    gcc-9.5.0  sparse
loongarch            randconfig-r2301-20261202    gcc-9.5.0  sparse
loongarch            randconfig-r2303-20261202    gcc-9.5.0  sparse
loongarch            randconfig-r2305-20261202    clang-24   sparse
loongarch            randconfig-r2306-20261202    clang-18   sparse
loongarch            randconfig-r2309-20261202    clang-18   sparse
loongarch            randconfig-r2310-20261202    clang-18   sparse
loongarch            randconfig-r2310-20261202    gcc-16.2.0 sparse
loongarch            randconfig-r2310-20261202    gcc-8.5.0  sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                        m5249evb_defconfig    gcc-11.5.0
m68k                  randconfig-2000-20261202    gcc-11.5.0
m68k                  randconfig-2000-20261203    gcc-8.5.0
m68k                  randconfig-2001-20261202    gcc-11.5.0
m68k                  randconfig-2001-20261203    gcc-8.5.0
m68k                  randconfig-2200-20261202    gcc-8.5.0  smatch
m68k                  randconfig-2200-20261203    gcc-11.5.0 smatch
m68k                 randconfig-r2102-20261202    gcc-14.4.0 cocci
m68k                 randconfig-r2103-20261202    gcc-8.5.0  cocci
m68k                 randconfig-r2103-20261203    gcc-15.3.0 cocci
m68k                 randconfig-r2104-20261202    gcc-8.5.0  cocci
m68k                 randconfig-r2106-20261202    gcc-9.5.0  cocci
m68k                 randconfig-r2108-20261202    gcc-9.5.0  cocci
m68k                 randconfig-r2304-20261202    clang-24   sparse
m68k                 randconfig-r2307-20261203    gcc-16.2.0 sparse
m68k                 randconfig-r2308-20261202    clang-18   sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261202    gcc-11.5.0
microblaze            randconfig-2000-20261203    gcc-8.5.0
microblaze            randconfig-2001-20261202    gcc-11.5.0
microblaze            randconfig-2001-20261203    gcc-8.5.0
microblaze            randconfig-2200-20261203    gcc-8.5.0  smatch
microblaze           randconfig-r2108-20261202    gcc-15.3.0 cocci
microblaze           randconfig-r2305-20261202    gcc-14.4.0 sparse
microblaze           randconfig-r2306-20261202    gcc-9.5.0  sparse
microblaze           randconfig-r2306-20261203    gcc-10.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                         bcm47xx_defconfig    gcc-11.5.0
mips                         bcm63xx_defconfig    gcc-11.5.0
mips                            ci20_defconfig    clang-21
mips                      cu1000-neo_defconfig    clang-21
mips                            ip30_defconfig    gcc-11.5.0
mips                  randconfig-2000-20261202    gcc-13.5.0
mips                  randconfig-2000-20261203    gcc-16.2.0
mips                  randconfig-2001-20261202    gcc-13.5.0
mips                  randconfig-2001-20261203    gcc-16.2.0
mips                  randconfig-2002-20261202    gcc-13.5.0
mips                  randconfig-2002-20261203    gcc-16.2.0
mips                  randconfig-2200-20261202    gcc-8.5.0  smatch
mips                  randconfig-2200-20261203    clang-17   smatch
mips                 randconfig-r2102-20261202    gcc-8.5.0  cocci
mips                 randconfig-r2102-20261203    clang-22   cocci
mips                 randconfig-r2104-20261202    gcc-8.5.0  cocci
mips                 randconfig-r2108-20261202    gcc-11.5.0 cocci
mips                 randconfig-r2108-20261203    gcc-14     cocci
mips                 randconfig-r2109-20261203    gcc-13.5.0 cocci
mips                 randconfig-r2111-20261202    gcc-11.5.0 cocci
mips                 randconfig-r2300-20261202    clang-18   sparse
mips                 randconfig-r2303-20261202    clang-24   sparse
mips                 randconfig-r2304-20261202    clang-24   sparse
mips                 randconfig-r2306-20261203    gcc-14     sparse
mips                 randconfig-r2311-20261202    gcc-16.2.0 sparse
mips                           rm200_defconfig    clang-21
nios2                             alldefconfig    gcc-11.5.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261203    gcc-11.5.0
nios2                 randconfig-1001-20261203    gcc-11.5.0
nios2                 randconfig-2000-20261202    clang-24
nios2                 randconfig-2000-20261203    gcc-16.2.0
nios2                 randconfig-2001-20261202    clang-24
nios2                 randconfig-2001-20261203    gcc-16.2.0
nios2                 randconfig-2200-20261202    gcc-11.5.0 smatch
nios2                 randconfig-2200-20261203    gcc-10.5.0 smatch
nios2                randconfig-r2107-20261202    clang-17   cocci
nios2                randconfig-r2107-20261202    gcc-11.5.0 cocci
nios2                randconfig-r2109-20261202    clang-17   cocci
nios2                randconfig-r2110-20261203    gcc-9.5.0  cocci
nios2                randconfig-r2301-20261202    clang-18   sparse
nios2                randconfig-r2301-20261202    clang-24   sparse
nios2                randconfig-r2304-20261202    clang-24   sparse
nios2                randconfig-r2305-20261202    clang-18   sparse
nios2                randconfig-r2305-20261202    clang-24   sparse
nios2                randconfig-r2307-20261202    clang-18   sparse
nios2                randconfig-r2308-20261202    clang-22   sparse
nios2                randconfig-r2308-20261202    gcc-9.5.0  sparse
nios2                randconfig-r2308-20261203    gcc-14     sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261202    gcc-13.5.0
openrisc              randconfig-2000-20261203    gcc-16.2.0
openrisc              randconfig-2001-20261202    gcc-13.5.0
openrisc              randconfig-2001-20261203    gcc-16.2.0
openrisc              randconfig-2002-20261202    gcc-13.5.0
openrisc              randconfig-2002-20261203    gcc-16.2.0
openrisc              randconfig-2200-20261202    gcc-15.3.0 smatch
openrisc              randconfig-2200-20261203    gcc-16.2.0 smatch
openrisc             randconfig-r2100-20261203    gcc-15.3.0 cocci
openrisc             randconfig-r2103-20261203    gcc-8.5.0  cocci
openrisc             randconfig-r2106-20261202    gcc-16.2.0 cocci
openrisc             randconfig-r2107-20261202    gcc-16.2.0 cocci
openrisc             randconfig-r2109-20261202    gcc-13.5.0 cocci
openrisc             randconfig-r2110-20261203    gcc-14     cocci
openrisc             randconfig-r2301-20261202    clang-24   sparse
openrisc             randconfig-r2306-20261203    gcc-14     sparse
openrisc             randconfig-r2309-20261202    gcc-8.5.0  sparse
openrisc             randconfig-r2310-20261202    gcc-13.5.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261203    gcc-8.5.0
parisc                randconfig-1001-20261203    gcc-8.5.0
parisc                randconfig-2000-20261202    clang-24
parisc                randconfig-2000-20261203    gcc-16.2.0
parisc                randconfig-2001-20261202    clang-24
parisc                randconfig-2001-20261203    gcc-16.2.0
parisc                randconfig-2200-20261202    gcc-9.5.0  smatch
parisc                randconfig-2200-20261203    gcc-16.2.0 smatch
parisc               randconfig-r2103-20261202    gcc-14.4.0 cocci
parisc               randconfig-r2105-20261202    gcc-14     cocci
parisc               randconfig-r2108-20261202    gcc-8.5.0  cocci
parisc               randconfig-r2302-20261202    gcc-9.5.0  sparse
parisc               randconfig-r2307-20261202    gcc-9.5.0  sparse
parisc               randconfig-r2307-20261203    gcc-10.5.0 sparse
parisc               randconfig-r2307-20261203    gcc-14     sparse
parisc               randconfig-r2308-20261203    gcc-10.5.0 sparse
parisc               randconfig-r2310-20261202    gcc-9.5.0  sparse
parisc               randconfig-r2311-20261203    gcc-14     sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                  linkstation_defconfig    gcc-11.5.0
powerpc                  mpc8313_rdb_defconfig    gcc-11.5.0
powerpc               randconfig-1000-20261203    gcc-8.5.0
powerpc               randconfig-1001-20261203    gcc-8.5.0
powerpc               randconfig-2000-20261202    gcc-8.5.0
powerpc               randconfig-2000-20261203    gcc-8.5.0
powerpc               randconfig-2001-20261202    gcc-8.5.0
powerpc               randconfig-2001-20261203    gcc-8.5.0
powerpc               randconfig-2002-20261202    gcc-8.5.0
powerpc               randconfig-2002-20261203    gcc-8.5.0
powerpc               randconfig-2200-20261202    clang-18   smatch
powerpc               randconfig-2200-20261203    gcc-15.3.0 smatch
powerpc              randconfig-r2100-20261203    clang-22   cocci
powerpc              randconfig-r2102-20261202    gcc-8.5.0  cocci
powerpc              randconfig-r2108-20261202    gcc-14     cocci
powerpc              randconfig-r2303-20261202    gcc-14.4.0 sparse
powerpc              randconfig-r2307-20261202    gcc-8.5.0  sparse
powerpc              randconfig-r2310-20261203    gcc-10.5.0 sparse
powerpc                     socrates_defconfig    clang-21
powerpc64             randconfig-1000-20261203    gcc-8.5.0
powerpc64             randconfig-1001-20261203    gcc-8.5.0
powerpc64             randconfig-2000-20261202    gcc-8.5.0
powerpc64             randconfig-2000-20261203    gcc-8.5.0
powerpc64             randconfig-2001-20261202    gcc-8.5.0
powerpc64             randconfig-2001-20261203    gcc-8.5.0
powerpc64             randconfig-2002-20261202    gcc-8.5.0
powerpc64             randconfig-2002-20261203    gcc-8.5.0
powerpc64             randconfig-2200-20261202    clang-17   smatch
powerpc64             randconfig-2200-20261203    gcc-8.5.0  smatch
powerpc64            randconfig-r2101-20261203    clang-22   cocci
powerpc64            randconfig-r2104-20261202    gcc-14.4.0 cocci
powerpc64            randconfig-r2105-20261203    gcc-15.3.0 cocci
powerpc64            randconfig-r2107-20261202    gcc-12.5.0 cocci
powerpc64            randconfig-r2108-20261202    clang-17   cocci
powerpc64            randconfig-r2111-20261203    gcc-14     cocci
powerpc64            randconfig-r2111-20261203    gcc-9.5.0  cocci
powerpc64            randconfig-r2302-20261202    clang-24   sparse
powerpc64            randconfig-r2303-20261202    clang-18   sparse
powerpc64            randconfig-r2304-20261202    clang-18   sparse
powerpc64            randconfig-r2304-20261202    gcc-9.5.0  sparse
powerpc64            randconfig-r2309-20261203    gcc-10.5.0 sparse
powerpc64            randconfig-r2310-20261203    gcc-16.2.0 sparse
powerpc64            randconfig-r2311-20261203    gcc-10.5.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261203    gcc-13.5.0
riscv                 randconfig-1001-20261203    gcc-13.5.0
riscv                 randconfig-2000-20261202    clang-24
riscv                 randconfig-2001-20261202    clang-24
riscv                 randconfig-2002-20261202    clang-24
riscv                 randconfig-2003-20261202    clang-24
riscv                 randconfig-2004-20261202    clang-24
riscv                 randconfig-2005-20261202    clang-24
riscv                 randconfig-2200-20261202    gcc-14.4.0 smatch
riscv                 randconfig-2200-20261203    gcc-8.5.0  smatch
riscv                randconfig-r2100-20261202    gcc-8.5.0  cocci
riscv                randconfig-r2107-20261202    gcc-9.5.0  cocci
riscv                randconfig-r2302-20261202    clang-18   sparse
riscv                randconfig-r2307-20261202    clang-22   sparse
riscv                randconfig-r2308-20261203    gcc-16.2.0 sparse
riscv                randconfig-r2309-20261202    clang-18   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261203    gcc-13.5.0
s390                  randconfig-1001-20261203    gcc-13.5.0
s390                  randconfig-2000-20261202    clang-21
s390                  randconfig-2000-20261203    gcc-11.5.0
s390                  randconfig-2001-20261202    clang-21
s390                  randconfig-2001-20261203    gcc-11.5.0
s390                  randconfig-2002-20261202    clang-21
s390                  randconfig-2002-20261203    gcc-11.5.0
s390                  randconfig-2003-20261202    clang-21
s390                  randconfig-2003-20261203    gcc-11.5.0
s390                  randconfig-2004-20261202    clang-21
s390                  randconfig-2004-20261203    gcc-11.5.0
s390                  randconfig-2005-20261202    clang-21
s390                  randconfig-2005-20261203    gcc-11.5.0
s390                  randconfig-2200-20261202    gcc-10.5.0 smatch
s390                  randconfig-2200-20261203    clang-17   smatch
s390                 randconfig-r2101-20261202    gcc-8.5.0  cocci
s390                 randconfig-r2102-20261203    gcc-15.3.0 cocci
s390                 randconfig-r2106-20261203    gcc-14     cocci
s390                 randconfig-r2107-20261202    gcc-13.5.0 cocci
s390                 randconfig-r2108-20261202    gcc-16.2.0 cocci
s390                 randconfig-r2300-20261202    clang-24   sparse
s390                 randconfig-r2303-20261202    clang-24   sparse
s390                 randconfig-r2305-20261202    clang-24   sparse
s390                 randconfig-r2308-20261202    clang-18   sparse
s390                 randconfig-r2308-20261202    gcc-8.5.0  sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                         edosk7760_defconfig    clang-21
sh                    randconfig-1000-20261203    gcc-13.5.0
sh                    randconfig-1001-20261203    gcc-13.5.0
sh                    randconfig-2000-20261202    gcc-16.2.0
sh                    randconfig-2000-20261203    gcc-12.5.0
sh                    randconfig-2001-20261202    gcc-16.2.0
sh                    randconfig-2001-20261203    gcc-12.5.0
sh                    randconfig-2002-20261202    gcc-16.2.0
sh                    randconfig-2002-20261203    gcc-12.5.0
sh                    randconfig-2003-20261202    gcc-16.2.0
sh                    randconfig-2003-20261203    gcc-12.5.0
sh                    randconfig-2004-20261202    gcc-16.2.0
sh                    randconfig-2004-20261203    gcc-12.5.0
sh                    randconfig-2005-20261202    gcc-16.2.0
sh                    randconfig-2005-20261203    gcc-12.5.0
sh                    randconfig-2200-20261202    gcc-15.3.0 smatch
sh                    randconfig-2200-20261203    gcc-10.5.0 smatch
sh                   randconfig-r2111-20261202    gcc-8.5.0  cocci
sh                   randconfig-r2306-20261203    gcc-14.4.0 sparse
sh                   randconfig-r2307-20261202    gcc-13.5.0 sparse
sh                   randconfig-r2310-20261203    gcc-14.4.0 sparse
sh                   randconfig-r2311-20261202    clang-18   sparse
sh                   randconfig-r2311-20261202    clang-22   sparse
sh                   randconfig-r2311-20261202    gcc-13.5.0 sparse
sh                            se7206_defconfig    gcc-11.5.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261203    gcc-14
sparc                 randconfig-1001-20261203    gcc-14
sparc                 randconfig-2000-20261202    gcc-14
sparc                 randconfig-2000-20261203    clang-24
sparc                 randconfig-2001-20261202    gcc-14
sparc                 randconfig-2001-20261203    clang-24
sparc                 randconfig-2200-20261202    gcc-11.5.0 smatch
sparc                 randconfig-2200-20261203    gcc-14.4.0 smatch
sparc                randconfig-r2102-20261202    gcc-14     cocci
sparc                randconfig-r2104-20261202    clang-24   cocci
sparc                randconfig-r2104-20261202    gcc-8.5.0  cocci
sparc                randconfig-r2105-20261202    gcc-8.5.0  cocci
sparc                randconfig-r2105-20261203    clang-22   cocci
sparc                randconfig-r2106-20261202    clang-17   cocci
sparc                randconfig-r2106-20261202    gcc-13.5.0 cocci
sparc                randconfig-r2107-20261203    gcc-9.5.0  cocci
sparc                randconfig-r2109-20261202    gcc-14     cocci
sparc                randconfig-r2110-20261202    gcc-8.5.0  cocci
sparc                randconfig-r2301-20261202    gcc-8.5.0  sparse
sparc                randconfig-r2302-20261202    clang-24   sparse
sparc                randconfig-r2306-20261202    clang-22   sparse
sparc                randconfig-r2308-20261203    gcc-14.4.0 sparse
sparc                randconfig-r2310-20261203    gcc-14     sparse
sparc                randconfig-r2311-20261203    gcc-14.4.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261203    gcc-14
sparc64               randconfig-1001-20261203    gcc-14
sparc64               randconfig-2000-20261202    gcc-14
sparc64               randconfig-2000-20261203    clang-24
sparc64               randconfig-2001-20261202    gcc-14
sparc64               randconfig-2001-20261203    clang-24
sparc64               randconfig-2200-20261202    gcc-8.5.0  smatch
sparc64               randconfig-2200-20261203    clang-24   smatch
sparc64              randconfig-r2100-20261202    gcc-14.4.0 cocci
sparc64              randconfig-r2100-20261202    gcc-8.5.0  cocci
sparc64              randconfig-r2101-20261203    gcc-8.5.0  cocci
sparc64              randconfig-r2105-20261202    clang-24   cocci
sparc64              randconfig-r2106-20261203    gcc-9.5.0  cocci
sparc64              randconfig-r2107-20261202    gcc-8.5.0  cocci
sparc64              randconfig-r2108-20261203    gcc-13.5.0 cocci
sparc64              randconfig-r2109-20261202    gcc-11.5.0 cocci
sparc64              randconfig-r2110-20261203    gcc-13.5.0 cocci
sparc64              randconfig-r2111-20261202    clang-17   cocci
sparc64              randconfig-r2306-20261202    clang-18   sparse
sparc64              randconfig-r2306-20261203    gcc-16.2.0 sparse
sparc64              randconfig-r2307-20261202    gcc-9.5.0  sparse
sparc64              randconfig-r2309-20261203    gcc-14     sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261203    gcc-14
um                    randconfig-1001-20261203    gcc-14
um                    randconfig-2000-20261202    gcc-14
um                    randconfig-2000-20261203    clang-24
um                    randconfig-2001-20261202    gcc-14
um                    randconfig-2001-20261203    clang-24
um                    randconfig-2200-20261202    gcc-12     smatch
um                    randconfig-2200-20261203    clang-18   smatch
um                   randconfig-r2100-20261202    gcc-14     cocci
um                   randconfig-r2102-20261202    gcc-14.4.0 cocci
um                   randconfig-r2105-20261203    gcc-8.5.0  cocci
um                   randconfig-r2109-20261202    gcc-12.5.0 cocci
um                   randconfig-r2109-20261203    gcc-14     cocci
um                   randconfig-r2109-20261203    gcc-9.5.0  cocci
um                   randconfig-r2110-20261202    gcc-13.5.0 cocci
um                   randconfig-r2302-20261202    gcc-14.4.0 sparse
um                   randconfig-r2307-20261202    gcc-16.2.0 sparse
um                   randconfig-r2308-20261203    gcc-14     sparse
um                   randconfig-r2309-20261202    clang-22   sparse
um                   randconfig-r2309-20261202    gcc-9.5.0  sparse
um                   randconfig-r2309-20261203    gcc-14.4.0 sparse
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
x86_64                randconfig-1000-20261203    clang-22
x86_64                randconfig-1001-20261203    clang-22
x86_64                randconfig-1002-20261203    clang-22
x86_64                randconfig-1003-20261203    clang-22
x86_64                randconfig-1004-20261203    clang-22
x86_64                randconfig-1005-20261203    clang-22
x86_64                randconfig-2000-20261202    clang-22
x86_64                randconfig-2000-20261203    gcc-14
x86_64                randconfig-2001-20261202    clang-22
x86_64                randconfig-2001-20261203    gcc-14
x86_64                randconfig-2002-20261202    clang-22
x86_64                randconfig-2002-20261203    gcc-14
x86_64                randconfig-2003-20261202    clang-22
x86_64                randconfig-2003-20261203    gcc-14
x86_64                randconfig-2004-20261202    clang-22
x86_64                randconfig-2004-20261203    gcc-14
x86_64                randconfig-2005-20261202    clang-22
x86_64                randconfig-2005-20261203    gcc-14
x86_64                randconfig-2100-20261202    clang-22   cocci
x86_64                randconfig-2100-20261203    clang-22   cocci
x86_64                randconfig-2101-20261202    clang-22   cocci
x86_64                randconfig-2101-20261203    clang-22   cocci
x86_64                randconfig-2102-20261202    clang-22   cocci
x86_64                randconfig-2102-20261203    clang-22   cocci
x86_64                randconfig-2103-20261202    clang-22   cocci
x86_64                randconfig-2103-20261203    clang-22   cocci
x86_64                randconfig-2104-20261202    clang-22   cocci
x86_64                randconfig-2104-20261203    clang-22   cocci
x86_64                randconfig-2105-20261202    clang-22   cocci
x86_64                randconfig-2105-20261203    clang-22   cocci
x86_64                randconfig-2200-20261202    clang-22   smatch
x86_64                randconfig-2200-20261203    gcc-14     smatch
x86_64                randconfig-2300-20261202    gcc-14     sparse
x86_64                randconfig-2300-20261203    gcc-14     sparse
x86_64                randconfig-2301-20261202    gcc-14     sparse
x86_64                randconfig-2301-20261203    gcc-14     sparse
x86_64                randconfig-2302-20261202    gcc-14     sparse
x86_64                randconfig-2302-20261203    gcc-14     sparse
x86_64               randconfig-r2103-20261202    gcc-14.4.0 cocci
x86_64               randconfig-r2103-20261202    gcc-8.5.0  cocci
x86_64               randconfig-r2103-20261203    clang-22   cocci
x86_64               randconfig-r2104-20261202    gcc-14     cocci
x86_64               randconfig-r2104-20261203    clang-22   cocci
x86_64               randconfig-r2104-20261203    gcc-15.3.0 cocci
x86_64               randconfig-r2107-20261203    gcc-13.5.0 cocci
x86_64               randconfig-r2110-20261202    gcc-12.5.0 cocci
x86_64               randconfig-r2305-20261202    gcc-8.5.0  sparse
x86_64               randconfig-r2307-20261203    gcc-14     sparse
x86_64               randconfig-r2308-20261202    gcc-9.5.0  sparse
x86_64               randconfig-r2310-20261202    clang-22   sparse
x86_64               randconfig-r2311-20261202    gcc-9.5.0  sparse
x86_64               randconfig-r2311-20261203    gcc-14     sparse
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
xtensa                randconfig-1000-20261203    gcc-14
xtensa                randconfig-1001-20261203    gcc-14
xtensa                randconfig-2000-20261202    clang-24
xtensa                randconfig-2000-20261203    clang-24
xtensa                randconfig-2001-20261202    clang-24
xtensa                randconfig-2001-20261203    clang-24
xtensa                randconfig-2200-20261202    gcc-9.5.0  smatch
xtensa                randconfig-2200-20261203    gcc-12.5.0 smatch
xtensa               randconfig-r2101-20261202    gcc-14     cocci
xtensa               randconfig-r2101-20261202    gcc-8.5.0  cocci
xtensa               randconfig-r2101-20261203    gcc-15.3.0 cocci
xtensa               randconfig-r2103-20261202    gcc-14     cocci
xtensa               randconfig-r2110-20261202    gcc-9.5.0  cocci
xtensa               randconfig-r2306-20261202    gcc-16.2.0 sparse
xtensa               randconfig-r2307-20261203    gcc-14.4.0 sparse
xtensa               randconfig-r2309-20261203    gcc-14     sparse
xtensa               randconfig-r2311-20261202    gcc-9.5.0  sparse
xtensa               randconfig-r2311-20261203    gcc-16.2.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
