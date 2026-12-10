Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921753;
	b=2waz/CXUj3jQvDhP47ZL0GiMvXGQHiyJ81lBpZ6O0zAvv/jodiwcrQBo+DQkz3NH44Xp
	 +FvCQSMY217eip2kBdxBU3D3125j7vEfopkYCDNbAlUFJHEKHavumqxbd+p/qQgsNmkOc
	 BO8xV2VArz+qjK2HZcSaMfpldpapzcTxSpBtjKskqvGCKLlNU1zVl2aWYRaHdg4GnJEpR
	 DHnAUCfCfhDtbHTNd4jDiEZeNwv3SRzuQMnXDBM2dMW0SQCcLx2o6qk8u396YU9fxM0de
	 2TzS4ozHNMKZ8bjL/NcIUQcHdztwUDK3f9MWSel2K7tIbcJ6wh7UuRAm8+ePm9dX/rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921753;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=7fxVZcJ6A2BDs5oY2Dtb4dB4QDQgsGiC6tfX/3EtmiM=;
	b=VcQlDJz9V9rGz5v4IqqdNaitI3bpAFDMHqEFOmYQ+qR0+dNnzrLj8K0e/ql+bykdXow2
	 SSMdlp+Fm/3eX0/oyeiNVCTUKs9UUPNGAj3KCcY2GoBbc1PJMWLrsQuT1ExWyCvwWNh2N
	 nnW+GSJiVZrwA+OY4Xd+NdPgiJtZOPCFAuqUzICzbIgu1W3qdhZu6o3XP10PKkfqsi8MP
	 tAa8qrF9ChCoU7hjU6Cl9MxY8O+J8GgfgcjZBPaXnBGp5JxdKcvM6m4Lw8jBPkb6W6fWd
	 6Ntk2XSdrmi6FseCuKf0eZ3MguBWcz3rsk3p80BGSMP4B7ES7EHnLOY8o59xVKJvaag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aKh9S+98;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99903606A334
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 16:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99903606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aKh9S+98
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796921753; x=1828457753;
  h=date:from:to:cc:subject:message-id;
  bh=7fxVZcJ6A2BDs5oY2Dtb4dB4QDQgsGiC6tfX/3EtmiM=;
  b=aKh9S+98c7LSwLua5GYUhmUPN0mlKnu4v1ouVPFFUHBh09O7EPXmRsYf
   JHa77cBx1Sjp6GWw3zELCneJIueFKHC+83Nbnk1+8yvROPPHZVv9I1bEk
   p6cTKeR2B8KcLl451UWZygh9DhfTD96tphfITqk91aMgyX5HEqzDTqJbz
   buNIKVKeDmUukz+Cbud6gsP2OD6yV0iaXeKhB3Ss131G3wvxADZxqyZp2
   FPmFygBtpd4Wlhz/5xJB3/tblC8Hp4mlihkdjAhGD0QX/xUCTtufwDigm
   ozU92O/tEbRgThUi1bV0qcrfr32q0UTJHbfhK2X1qHaiZI2BsJibnABpX
   w==;
X-CSE-ConnectionGUID: k5OzNLweSWmcnT/PQI+i/w==
X-CSE-MsgGUID: AQhI9BtoRG6Cl2y1xuQBxw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5851741"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5851741"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 08:55:53 -0800
X-CSE-ConnectionGUID: jc0W0XA9R4uu2T+T9vQ8hg==
X-CSE-MsgGUID: mRnZ6esATWSlwOenEwOY3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15431287"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 10 Dec 2026 08:55:51 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbhQq-000000006jD-3Qbu;
	Thu, 10 Dec 2026 16:55:48 +0000
Date: Fri, 11 Dec 2026 00:54:59 +0800
From: kernel test robot <lkp@intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org
Subject: [brgl:gpio:for-next] BUILD SUCCESS
 7da9712c2b3ccf28eb0775bb21370fd9cee6d243
Message-ID: <20261211005459.53HvVIZm-lkp@intel.com>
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
branch HEAD: 7da9712c2b3ccf28eb0775bb21370fd9cee6d243  gpio: shared: Don't define variable in the middle of the code

elapsed time: 1533m

configs tested: 57
configs skipped: 6

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha               allnoconfig    gcc-16.2.0
alpha              allyesconfig    gcc-16.2.0
arc                allmodconfig    clang-24
arc                 allnoconfig    gcc-16.2.0
arc                allyesconfig    gcc-16.2.0
arm                 allnoconfig    gcc-16.2.0
arm                allyesconfig    clang-24
arm64               allnoconfig    gcc-16.2.0
csky               allmodconfig    gcc-16.2.0
csky                allnoconfig    gcc-16.2.0
hexagon            allmodconfig    gcc-16.2.0
hexagon             allnoconfig    gcc-16.2.0
i386               allmodconfig    clang-22
i386                allnoconfig    gcc-16.2.0
i386               allyesconfig    clang-22
loongarch           allnoconfig    gcc-16.2.0
m68k               allmodconfig    gcc-16.2.0
m68k                allnoconfig    gcc-16.2.0
m68k               allyesconfig    clang-24
microblaze          allnoconfig    gcc-16.2.0
microblaze         allyesconfig    gcc-16.2.0
mips               allmodconfig    gcc-16.2.0
mips                allnoconfig    gcc-16.2.0
mips               allyesconfig    gcc-16.2.0
nios2              allmodconfig    clang-20
nios2               allnoconfig    clang-24
openrisc           allmodconfig    clang-20
openrisc            allnoconfig    clang-24
parisc             allmodconfig    gcc-16.2.0
parisc              allnoconfig    clang-24
parisc             allyesconfig    clang-17
powerpc            allmodconfig    gcc-16.2.0
powerpc             allnoconfig    clang-24
riscv               allnoconfig    clang-24
riscv              allyesconfig    clang-24
s390               allmodconfig    clang-17
s390                allnoconfig    clang-24
s390               allyesconfig    gcc-16.2.0
sh                 allmodconfig    gcc-16.2.0
sh                  allnoconfig    clang-24
sh                 allyesconfig    clang-17
sparc               allnoconfig    clang-24
sparc64            allmodconfig    clang-20
um                 allmodconfig    clang-17
um                  allnoconfig    clang-24
um                 allyesconfig    gcc-16.2.0
x86_64              allnoconfig    clang-24
x86_64                    kexec    clang-22
x86_64                 rhel-9.4    clang-22
x86_64             rhel-9.4-bpf    gcc-14
x86_64            rhel-9.4-func    clang-22
x86_64      rhel-9.4-kselftests    clang-22
x86_64           rhel-9.4-kunit    gcc-14
x86_64             rhel-9.4-ltp    gcc-14
x86_64            rhel-9.4-rust    clang-22
xtensa              allnoconfig    clang-24
xtensa             allyesconfig    clang-20

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
