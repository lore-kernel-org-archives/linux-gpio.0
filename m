Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416235;
	b=2joI46PStbiLIPASexSK69zQFflQv2ia9FwySCPffvHMHfQMM35LTUKea6IwLwdjs7fG
	 RitqUGi1kVjX0BKnDGJxfwaE0iNBHUeSUvN6JGyqaxn4ZM90loNMjtF5mNmx8mIhHAlxQ
	 AjsAo11Ixf78Y4fKnzqr9BkBFdy+7iIRcFwFhziJwD9SVPh25lAcm11FD++MCHAFNEgV6
	 o7tVWixiUtIVPGtcXCIBVticA231yjxNXAkH1k+2O8/fxjGHMN22PgPnrr9Ebh6eLoQ8y
	 B2fNwilXcFvmGh5rtXxflvP9H0OOMVAxWqkjBGKkj8+2/boxgIOJjLfvHICgI0ZhFNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416235;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=UOS8KRoTI9wIaIIQd3C53dFWEgjQ5ovRwpDLCTpY9v4=;
	b=Dhgjy6W5b626OAWxrXvq9llNdpTkZIPsBqrh/Iop/JGuAn2oucnZhu7EmeQywbk330lf
	 CwikWbLSvZkkNUG6x82/WsKjK2/WL+PF/EGN/7URMjMFQVUKFPL2tJeyrrmRHiNKYg4vh
	 zX9VYbDGQspJWcUY8cc4Vt3JUObrNOAUMAz5ZYpCH+CVCc29N2WykDh58Z4A/T7vMih5j
	 HpOpVYhzkOufdnhRNLhYeWAdp4HxgtRQeLxhVYt0/uUzic0JV8vFFSansiDGz/6GYEd6s
	 UIeWqYQ0WVHoEA0vbmD1jCvFj0NENorNbvU22OJHqoOCzEphpm+GSxkbUxROedXViSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gzDcdRez;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF2F606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 10:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BF2F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gzDcdRez
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797416234; x=1828952234;
  h=date:from:to:cc:subject:message-id;
  bh=WW5RGEId+8IXY49avtokF169yPwmKHy/Sid3nIB9ZrU=;
  b=gzDcdRezEcGu4ZzJ/l2I1sBjok9TpNaCHWe6li8LKxZxzSOzGYf/Cuwm
   xPYe9rtaHBu/B/xkN5i3J6OtGKdez62x6oxZyTfbqJUKV5RF6/ydnVtZA
   7wKX2+dYfRW5cBGvUEBWC9Q1a2pQkoU+sLrPQeGh29xwjcO7PvC2/a3An
   /s9el8QPtlDgfYaHMUcAO2lB8SfXWCaAXDW7uGIS9FIxgonPY67PjEkEF
   rG4IMJ/e/0xQqxT9ZZz8htk8btnuq+3lcdTxDQdMXm2pw0IX0v/fF6rxU
   +R3kyVy+gll3TzZ9apdIvgTPf70WVOCdqJ/OW/cpot1cyNfDAi60Olmet
   Q==;
X-CSE-ConnectionGUID: S3Opeq8gTAWkKliWEOnBGg==
X-CSE-MsgGUID: uvlN15gUQ++pk7grBQ5O4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="711864"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="711864"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 02:17:14 -0800
X-CSE-ConnectionGUID: dyJBsQxXQES0YwWdgH/V/A==
X-CSE-MsgGUID: maww5NA+Q1eIpj1/U/GYJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17544431"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa009.fm.intel.com with ESMTP; 16 Dec 2026 02:17:10 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdm4J-00000000KrV-1sWJ;
	Wed, 16 Dec 2026 10:17:07 +0000
Date: Wed, 16 Dec 2026 18:16:24 +0800
From: kernel test robot <lkp@intel.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-gpio@vger.kernel.org
Subject: [linusw-pinctrl:for-next] BUILD SUCCESS
 38ba73aad949426ab3dd618316e6f25cdec6651c
Message-ID: <20261216181624.LJtbHWKm-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git for-next
branch HEAD: 38ba73aad949426ab3dd618316e6f25cdec6651c  Merge branch 'devel' into for-next

elapsed time: 2166m

configs tested: 586
configs skipped: 5

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                          defconfig    gcc-16.2.0
alpha           randconfig-2000-20261215    gcc-13.5.0
alpha           randconfig-2000-20261216    gcc-10.5.0
alpha           randconfig-2001-20261215    gcc-13.5.0
alpha           randconfig-2001-20261216    gcc-10.5.0
alpha           randconfig-2200-20261215    gcc-13.5.0 smatch
alpha           randconfig-2200-20261216    gcc-14.4.0 smatch
alpha          randconfig-r2100-20261215    gcc-9.5.0  cocci
alpha          randconfig-r2101-20261215    gcc-8.5.0  cocci
alpha          randconfig-r2103-20261215    gcc-8.5.0  cocci
alpha          randconfig-r2103-20261215    gcc-9.5.0  cocci
alpha          randconfig-r2106-20261215    gcc-13.5.0 cocci
alpha          randconfig-r2106-20261216    gcc-11.5.0 cocci
alpha          randconfig-r2108-20261215    gcc-8.5.0  cocci
alpha          randconfig-r2110-20261216    gcc-11.5.0 cocci
alpha          randconfig-r2300-20261215    clang-23   sparse
alpha          randconfig-r2301-20261215    clang-21   sparse
alpha          randconfig-r2302-20261216    clang-24   sparse
alpha          randconfig-r2307-20261215    gcc-11.5.0 sparse
arc                     axs101_defconfig    gcc-16.2.0
arc                            defconfig    gcc-16.2.0
arc                       hsdk_defconfig    gcc-16.2.0
arc                   nsim_700_defconfig    gcc-16.2.0
arc             randconfig-2000-20261215    gcc-13.5.0
arc             randconfig-2001-20261215    gcc-13.5.0
arc             randconfig-2002-20261215    gcc-13.5.0
arc             randconfig-2003-20261215    gcc-13.5.0
arc             randconfig-2004-20261215    gcc-13.5.0
arc             randconfig-2005-20261215    gcc-13.5.0
arc             randconfig-2006-20261215    clang-17
arc             randconfig-2006-20261216    clang-17
arc             randconfig-2007-20261215    clang-17
arc             randconfig-2007-20261216    clang-17
arc             randconfig-2200-20261215    gcc-9.5.0  smatch
arc             randconfig-2200-20261216    gcc-10.5.0 smatch
arc            randconfig-r2102-20261215    gcc-8.5.0  cocci
arc            randconfig-r2103-20261215    clang-24   cocci
arc            randconfig-r2105-20261215    gcc-8.5.0  cocci
arc            randconfig-r2106-20261215    gcc-14.4.0 cocci
arc            randconfig-r2107-20261215    gcc-14.4.0 cocci
arc            randconfig-r2109-20261215    gcc-14.4.0 cocci
arc            randconfig-r2301-20261215    clang-24   sparse
arc            randconfig-r2308-20261215    clang-17   sparse
arc            randconfig-r2310-20261215    clang-17   sparse
arc            randconfig-r2311-20261216    gcc-15.3.0 sparse
arm                    assabet_defconfig    gcc-16.2.0
arm                   clps711x_defconfig    gcc-16.2.0
arm                            defconfig    gcc-16.2.0
arm                     exynos_defconfig    gcc-16.2.0
arm                        mxs_defconfig    gcc-16.2.0
arm                   neponset_defconfig    gcc-16.2.0
arm                     pxa168_defconfig    gcc-16.2.0
arm                     pxa3xx_defconfig    gcc-16.2.0
arm             randconfig-2000-20261215    clang-24
arm             randconfig-2000-20261216    gcc-8.5.0
arm             randconfig-2001-20261215    clang-24
arm             randconfig-2001-20261216    gcc-8.5.0
arm             randconfig-2002-20261215    clang-24
arm             randconfig-2002-20261216    gcc-8.5.0
arm             randconfig-2003-20261215    clang-17
arm             randconfig-2003-20261216    clang-17
arm             randconfig-2004-20261215    clang-17
arm             randconfig-2004-20261216    clang-17
arm             randconfig-2005-20261215    clang-17
arm             randconfig-2005-20261216    clang-17
arm             randconfig-2006-20261215    clang-17
arm             randconfig-2006-20261216    clang-17
arm             randconfig-2200-20261215    clang-17   smatch
arm             randconfig-2200-20261216    gcc-16.2.0 smatch
arm            randconfig-r2103-20261216    gcc-16.2.0 cocci
arm            randconfig-r2104-20261216    gcc-16.2.0 cocci
arm            randconfig-r2106-20261215    gcc-14.4.0 cocci
arm            randconfig-r2108-20261215    clang-17   cocci
arm            randconfig-r2109-20261216    gcc-10.5.0 cocci
arm            randconfig-r2111-20261215    gcc-8.5.0  cocci
arm            randconfig-r2300-20261215    clang-21   sparse
arm            randconfig-r2303-20261216    clang-24   sparse
arm            randconfig-r2306-20261215    gcc-16.2.0 sparse
arm            randconfig-r2307-20261216    gcc-15.3.0 sparse
arm            randconfig-r2308-20261215    gcc-9.5.0  sparse
arm            randconfig-r2310-20261215    gcc-9.5.0  sparse
arm                        rpc_defconfig    gcc-16.2.0
arm                   spear3xx_defconfig    gcc-16.2.0
arm                      stm32_defconfig    gcc-16.2.0
arm                    wpcm450_defconfig    gcc-16.2.0
arm64                          defconfig    gcc-16.2.0
arm64           randconfig-2000-20261215    clang-24
arm64           randconfig-2000-20261216    gcc-8.5.0
arm64           randconfig-2001-20261215    clang-24
arm64           randconfig-2001-20261216    gcc-8.5.0
arm64           randconfig-2002-20261215    clang-24
arm64           randconfig-2002-20261216    gcc-8.5.0
arm64           randconfig-2003-20261215    gcc-16.2.0
arm64           randconfig-2003-20261216    gcc-14.4.0
arm64           randconfig-2004-20261215    gcc-16.2.0
arm64           randconfig-2004-20261216    gcc-14.4.0
arm64           randconfig-2005-20261215    gcc-16.2.0
arm64           randconfig-2005-20261216    gcc-14.4.0
arm64           randconfig-2006-20261215    gcc-16.2.0
arm64           randconfig-2006-20261216    gcc-14.4.0
arm64           randconfig-2200-20261215    clang-21   smatch
arm64           randconfig-2200-20261216    gcc-13.5.0 smatch
arm64          randconfig-r2105-20261215    gcc-8.5.0  cocci
arm64          randconfig-r2110-20261216    gcc-10.5.0 cocci
arm64          randconfig-r2111-20261215    gcc-9.5.0  cocci
arm64          randconfig-r2301-20261215    clang-21   sparse
arm64          randconfig-r2304-20261215    clang-23   sparse
arm64          randconfig-r2305-20261215    clang-17   sparse
csky                           defconfig    gcc-16.2.0
csky            randconfig-2000-20261215    gcc-15.3.0
csky            randconfig-2000-20261216    gcc-12.5.0
csky            randconfig-2001-20261215    gcc-15.3.0
csky            randconfig-2001-20261216    gcc-12.5.0
csky            randconfig-2002-20261215    gcc-16.2.0
csky            randconfig-2002-20261216    gcc-14.4.0
csky            randconfig-2003-20261215    gcc-16.2.0
csky            randconfig-2003-20261216    gcc-14.4.0
csky            randconfig-2200-20261215    gcc-9.5.0  smatch
csky            randconfig-2200-20261216    gcc-16.2.0 smatch
csky           randconfig-r2100-20261216    gcc-16.2.0 cocci
csky           randconfig-r2104-20261215    clang-24   cocci
csky           randconfig-r2105-20261215    gcc-16.2.0 cocci
csky           randconfig-r2110-20261215    gcc-14.4.0 cocci
csky           randconfig-r2111-20261216    gcc-11.5.0 cocci
csky           randconfig-r2302-20261215    gcc-12.5.0 sparse
csky           randconfig-r2304-20261215    clang-17   sparse
csky           randconfig-r2309-20261215    gcc-16.2.0 sparse
csky           randconfig-r2309-20261215    gcc-9.5.0  sparse
hexagon                        defconfig    gcc-16.2.0
hexagon         randconfig-2000-20261215    gcc-15.3.0
hexagon         randconfig-2000-20261216    gcc-12.5.0
hexagon         randconfig-2001-20261215    gcc-15.3.0
hexagon         randconfig-2001-20261216    gcc-12.5.0
hexagon         randconfig-2002-20261215    clang-17
hexagon         randconfig-2002-20261216    clang-24
hexagon         randconfig-2003-20261215    clang-17
hexagon         randconfig-2003-20261216    clang-24
hexagon         randconfig-2200-20261215    clang-24   smatch
hexagon         randconfig-2200-20261216    clang-24   smatch
hexagon        randconfig-r2105-20261215    gcc-16.2.0 cocci
hexagon        randconfig-r2300-20261215    clang-24   sparse
hexagon        randconfig-r2300-20261216    clang-24   sparse
hexagon        randconfig-r2303-20261215    clang-23   sparse
hexagon        randconfig-r2303-20261215    clang-24   sparse
hexagon        randconfig-r2303-20261215    gcc-12.5.0 sparse
hexagon        randconfig-r2307-20261215    clang-24   sparse
hexagon        randconfig-r2308-20261215    clang-24   sparse
hexagon        randconfig-r2310-20261215    gcc-16.2.0 sparse
i386                           defconfig    gcc-16.2.0
i386            randconfig-2000-20261215    clang-23
i386            randconfig-2000-20261216    gcc-14
i386            randconfig-2001-20261215    clang-23
i386            randconfig-2001-20261216    gcc-14
i386            randconfig-2002-20261215    clang-23
i386            randconfig-2002-20261216    gcc-14
i386            randconfig-2003-20261215    clang-23
i386            randconfig-2003-20261216    gcc-14
i386            randconfig-2004-20261215    clang-23
i386            randconfig-2004-20261216    gcc-14
i386            randconfig-2005-20261215    clang-23
i386            randconfig-2005-20261216    gcc-14
i386            randconfig-2006-20261215    clang-23
i386            randconfig-2006-20261216    clang-23
i386            randconfig-2007-20261215    clang-23
i386            randconfig-2007-20261216    clang-23
i386            randconfig-2008-20261215    clang-23
i386            randconfig-2008-20261216    clang-23
i386            randconfig-2009-20261215    clang-23
i386            randconfig-2009-20261216    clang-23
i386            randconfig-2010-20261215    clang-23
i386            randconfig-2010-20261216    clang-23
i386            randconfig-2011-20261215    clang-23
i386            randconfig-2011-20261216    clang-23
i386            randconfig-2012-20261215    clang-23
i386            randconfig-2012-20261216    clang-23
i386            randconfig-2100-20261215    clang-23   cocci
i386            randconfig-2100-20261216    clang-23   cocci
i386            randconfig-2101-20261215    clang-23   cocci
i386            randconfig-2101-20261216    clang-23   cocci
i386            randconfig-2102-20261215    clang-23   cocci
i386            randconfig-2102-20261216    clang-23   cocci
i386            randconfig-2103-20261215    clang-23   cocci
i386            randconfig-2103-20261216    clang-23   cocci
i386            randconfig-2104-20261215    clang-23   cocci
i386            randconfig-2104-20261216    clang-23   cocci
i386            randconfig-2105-20261215    clang-23   cocci
i386            randconfig-2105-20261216    clang-23   cocci
i386            randconfig-2200-20261215    gcc-14     smatch
i386            randconfig-2200-20261216    gcc-14     smatch
i386            randconfig-2300-20261215    clang-23   sparse
i386            randconfig-2301-20261215    clang-23   sparse
i386            randconfig-2302-20261215    clang-23   sparse
i386           randconfig-r2100-20261215    gcc-16.2.0 cocci
i386           randconfig-r2111-20261215    gcc-14.4.0 cocci
i386           randconfig-r2301-20261215    clang-17   sparse
i386           randconfig-r2301-20261216    clang-24   sparse
i386           randconfig-r2303-20261215    clang-17   sparse
i386           randconfig-r2303-20261215    gcc-14     sparse
i386           randconfig-r2304-20261215    gcc-14     sparse
i386           randconfig-r2307-20261215    gcc-8.5.0  sparse
loongarch                   alldefconfig    clang-17
loongarch                   alldefconfig    clang-24
loongarch                      defconfig    clang-22
loongarch       randconfig-2000-20261215    gcc-9.5.0
loongarch       randconfig-2000-20261216    gcc-10.5.0
loongarch       randconfig-2001-20261215    gcc-9.5.0
loongarch       randconfig-2001-20261216    gcc-10.5.0
loongarch       randconfig-2002-20261215    clang-17
loongarch       randconfig-2002-20261216    clang-24
loongarch       randconfig-2003-20261215    clang-17
loongarch       randconfig-2003-20261216    clang-24
loongarch       randconfig-2200-20261215    clang-18   smatch
loongarch       randconfig-2200-20261216    gcc-13.5.0 smatch
loongarch      randconfig-r2100-20261215    gcc-8.5.0  cocci
loongarch      randconfig-r2101-20261215    clang-24   cocci
loongarch      randconfig-r2102-20261215    gcc-16.2.0 cocci
loongarch      randconfig-r2104-20261215    gcc-9.5.0  cocci
loongarch      randconfig-r2111-20261215    gcc-14.4.0 cocci
loongarch      randconfig-r2300-20261215    gcc-14     sparse
loongarch      randconfig-r2301-20261215    gcc-12.5.0 sparse
loongarch      randconfig-r2309-20261215    clang-17   sparse
loongarch      randconfig-r2310-20261215    gcc-9.5.0  sparse
m68k                           defconfig    clang-22
m68k                  m5235evb_defconfig    gcc-16.2.0
m68k                  m5329evb_defconfig    gcc-16.2.0
m68k            randconfig-2000-20261215    gcc-13.5.0
m68k            randconfig-2000-20261216    gcc-10.5.0
m68k            randconfig-2001-20261215    gcc-13.5.0
m68k            randconfig-2001-20261216    gcc-10.5.0
m68k            randconfig-2200-20261215    gcc-12.5.0 smatch
m68k            randconfig-2200-20261216    gcc-11.5.0 smatch
m68k           randconfig-r2110-20261215    clang-17   cocci
m68k           randconfig-r2110-20261215    gcc-9.5.0  cocci
m68k           randconfig-r2111-20261215    gcc-13.5.0 cocci
m68k           randconfig-r2310-20261215    clang-24   sparse
microblaze                     defconfig    clang-22
microblaze      randconfig-2000-20261215    gcc-13.5.0
microblaze      randconfig-2000-20261216    gcc-10.5.0
microblaze      randconfig-2001-20261215    gcc-13.5.0
microblaze      randconfig-2001-20261216    gcc-10.5.0
microblaze      randconfig-2200-20261215    gcc-8.5.0  smatch
microblaze     randconfig-r2101-20261215    gcc-16.2.0 cocci
microblaze     randconfig-r2102-20261215    clang-24   cocci
microblaze     randconfig-r2109-20261215    gcc-9.5.0  cocci
microblaze     randconfig-r2308-20261215    gcc-11.5.0 sparse
microblaze     randconfig-r2308-20261215    gcc-16.2.0 sparse
microblaze     randconfig-r2309-20261215    clang-24   sparse
microblaze     randconfig-r2310-20261215    gcc-11.5.0 sparse
mips                     ath79_defconfig    clang-17
mips                   bcm47xx_defconfig    clang-17
mips                    cobalt_defconfig    gcc-16.2.0
mips                     eyeq5_defconfig    gcc-16.2.0
mips                      ip30_defconfig    gcc-16.2.0
mips                      ip32_defconfig    clang-24
mips                      jazz_defconfig    gcc-16.2.0
mips             maltasmvp_eva_defconfig    gcc-16.2.0
mips                 pic32mzda_defconfig    clang-17
mips            randconfig-2000-20261215    gcc-8.5.0
mips            randconfig-2000-20261216    clang-24
mips            randconfig-2001-20261215    gcc-8.5.0
mips            randconfig-2001-20261216    clang-24
mips            randconfig-2002-20261215    gcc-8.5.0
mips            randconfig-2002-20261216    clang-24
mips            randconfig-2200-20261215    clang-17   smatch
mips            randconfig-2200-20261216    clang-23   smatch
mips           randconfig-r2101-20261215    gcc-16.2.0 cocci
mips           randconfig-r2105-20261215    gcc-9.5.0  cocci
mips           randconfig-r2107-20261216    gcc-11.5.0 cocci
mips           randconfig-r2301-20261215    gcc-14     sparse
mips           randconfig-r2302-20261215    clang-21   sparse
mips           randconfig-r2306-20261215    clang-17   sparse
mips           randconfig-r2307-20261215    gcc-16.2.0 sparse
mips           randconfig-r2311-20261215    clang-17   sparse
mips           randconfig-r2311-20261215    clang-24   sparse
nios2                          defconfig    clang-22
nios2           randconfig-2000-20261215    gcc-9.5.0
nios2           randconfig-2000-20261216    gcc-10.5.0
nios2           randconfig-2001-20261215    gcc-9.5.0
nios2           randconfig-2001-20261216    gcc-10.5.0
nios2           randconfig-2002-20261215    clang-17
nios2           randconfig-2002-20261216    clang-24
nios2           randconfig-2003-20261215    clang-17
nios2           randconfig-2003-20261216    clang-24
nios2           randconfig-2200-20261215    gcc-9.5.0  smatch
nios2           randconfig-2200-20261216    gcc-8.5.0  smatch
nios2          randconfig-r2109-20261216    gcc-11.5.0 cocci
nios2          randconfig-r2304-20261215    clang-24   sparse
nios2          randconfig-r2305-20261215    gcc-14     sparse
nios2          randconfig-r2308-20261215    gcc-8.5.0  sparse
openrisc              de0_nano_defconfig    gcc-16.2.0
openrisc    de0_nano_multicore_defconfig    gcc-16.2.0
openrisc                       defconfig    gcc-16.2.0
openrisc        randconfig-2000-20261215    gcc-8.5.0
openrisc        randconfig-2000-20261216    clang-24
openrisc        randconfig-2001-20261215    gcc-8.5.0
openrisc        randconfig-2001-20261216    clang-24
openrisc        randconfig-2002-20261215    gcc-8.5.0
openrisc        randconfig-2002-20261216    clang-24
openrisc        randconfig-2200-20261215    gcc-9.5.0  smatch
openrisc        randconfig-2200-20261216    gcc-16.2.0 smatch
openrisc       randconfig-r2100-20261215    clang-24   cocci
openrisc       randconfig-r2100-20261215    gcc-16.2.0 cocci
openrisc       randconfig-r2102-20261215    gcc-9.5.0  cocci
openrisc       randconfig-r2105-20261215    gcc-9.5.0  cocci
openrisc       randconfig-r2105-20261216    gcc-16.2.0 cocci
openrisc       randconfig-r2109-20261215    gcc-8.5.0  cocci
openrisc       randconfig-r2111-20261215    clang-17   cocci
openrisc       randconfig-r2307-20261215    gcc-9.5.0  sparse
parisc                         defconfig    gcc-16.2.0
parisc          randconfig-2000-20261215    gcc-9.5.0
parisc          randconfig-2000-20261216    gcc-10.5.0
parisc          randconfig-2001-20261215    gcc-9.5.0
parisc          randconfig-2001-20261216    gcc-10.5.0
parisc          randconfig-2002-20261215    gcc-10.5.0
parisc          randconfig-2002-20261216    gcc-13.5.0
parisc          randconfig-2003-20261215    gcc-10.5.0
parisc          randconfig-2003-20261216    gcc-13.5.0
parisc          randconfig-2200-20261215    gcc-11.5.0 smatch
parisc          randconfig-2200-20261216    gcc-8.5.0  smatch
parisc         randconfig-r2100-20261215    gcc-8.5.0  cocci
parisc         randconfig-r2108-20261216    gcc-10.5.0 cocci
parisc         randconfig-r2109-20261215    gcc-13.5.0 cocci
parisc         randconfig-r2109-20261215    gcc-14.4.0 cocci
parisc         randconfig-r2110-20261215    gcc-13.5.0 cocci
parisc         randconfig-r2301-20261215    clang-23   sparse
parisc         randconfig-r2304-20261215    clang-21   sparse
parisc         randconfig-r2304-20261215    gcc-12.5.0 sparse
parisc         randconfig-r2306-20261215    clang-24   sparse
parisc         randconfig-r2306-20261215    gcc-8.5.0  sparse
parisc         randconfig-r2308-20261216    gcc-15.3.0 sparse
parisc         randconfig-r2311-20261215    gcc-16.2.0 sparse
parisc64                       defconfig    clang-22
powerpc            linkstation_defconfig    clang-17
powerpc             mpc885_ads_defconfig    clang-24
powerpc                rainier_defconfig    gcc-16.2.0
powerpc         randconfig-2000-20261215    clang-23
powerpc         randconfig-2000-20261216    gcc-11.5.0
powerpc         randconfig-2001-20261215    clang-23
powerpc         randconfig-2001-20261216    gcc-11.5.0
powerpc         randconfig-2002-20261215    clang-23
powerpc         randconfig-2002-20261216    gcc-11.5.0
powerpc         randconfig-2003-20261215    gcc-10.5.0
powerpc         randconfig-2003-20261216    gcc-13.5.0
powerpc         randconfig-2004-20261215    gcc-10.5.0
powerpc         randconfig-2004-20261216    gcc-13.5.0
powerpc         randconfig-2200-20261215    gcc-12.5.0 smatch
powerpc         randconfig-2200-20261216    clang-24   smatch
powerpc        randconfig-r2101-20261216    gcc-16.2.0 cocci
powerpc        randconfig-r2106-20261216    gcc-10.5.0 cocci
powerpc        randconfig-r2107-20261215    gcc-14.4.0 cocci
powerpc        randconfig-r2300-20261215    clang-21   sparse
powerpc        randconfig-r2302-20261215    clang-17   sparse
powerpc        randconfig-r2305-20261215    clang-23   sparse
powerpc        randconfig-r2311-20261215    gcc-11.5.0 sparse
powerpc               socrates_defconfig    gcc-16.2.0
powerpc                tqm8548_defconfig    gcc-16.2.0
powerpc64       randconfig-2000-20261215    clang-23
powerpc64       randconfig-2000-20261216    gcc-11.5.0
powerpc64       randconfig-2001-20261215    clang-23
powerpc64       randconfig-2001-20261216    gcc-11.5.0
powerpc64       randconfig-2002-20261215    clang-23
powerpc64       randconfig-2002-20261216    gcc-11.5.0
powerpc64       randconfig-2003-20261215    gcc-10.5.0
powerpc64       randconfig-2003-20261216    gcc-13.5.0
powerpc64       randconfig-2004-20261215    gcc-10.5.0
powerpc64       randconfig-2004-20261216    gcc-13.5.0
powerpc64       randconfig-2200-20261215    clang-17   smatch
powerpc64       randconfig-2200-20261216    gcc-8.5.0  smatch
powerpc64      randconfig-r2103-20261215    gcc-8.5.0  cocci
powerpc64      randconfig-r2104-20261215    gcc-8.5.0  cocci
powerpc64      randconfig-r2107-20261215    clang-17   cocci
powerpc64      randconfig-r2108-20261215    gcc-9.5.0  cocci
powerpc64      randconfig-r2109-20261215    clang-17   cocci
powerpc64      randconfig-r2303-20261215    clang-21   sparse
powerpc64      randconfig-r2306-20261215    gcc-9.5.0  sparse
powerpc64      randconfig-r2306-20261216    gcc-15.3.0 sparse
powerpc64      randconfig-r2307-20261215    clang-17   sparse
powerpc64      randconfig-r2309-20261215    gcc-9.5.0  sparse
powerpc64      randconfig-r2309-20261216    gcc-15.3.0 sparse
riscv                          defconfig    gcc-16.2.0
riscv           randconfig-2000-20261215    clang-24
riscv           randconfig-2000-20261216    gcc-15.3.0
riscv           randconfig-2001-20261215    clang-24
riscv           randconfig-2001-20261216    gcc-15.3.0
riscv           randconfig-2002-20261215    clang-24
riscv           randconfig-2002-20261216    gcc-15.3.0
riscv           randconfig-2003-20261215    clang-24
riscv           randconfig-2003-20261216    gcc-15.3.0
riscv           randconfig-2004-20261215    clang-24
riscv           randconfig-2004-20261216    gcc-15.3.0
riscv           randconfig-2005-20261215    clang-24
riscv           randconfig-2005-20261216    gcc-15.3.0
riscv           randconfig-2006-20261215    gcc-8.5.0
riscv           randconfig-2006-20261216    gcc-8.5.0
riscv           randconfig-2007-20261215    gcc-8.5.0
riscv           randconfig-2007-20261216    gcc-8.5.0
riscv           randconfig-2200-20261215    gcc-12.5.0 smatch
riscv           randconfig-2200-20261216    gcc-8.5.0  smatch
riscv          randconfig-r2100-20261215    gcc-9.5.0  cocci
riscv          randconfig-r2103-20261215    gcc-9.5.0  cocci
riscv          randconfig-r2106-20261215    gcc-8.5.0  cocci
riscv          randconfig-r2107-20261215    gcc-9.5.0  cocci
riscv          randconfig-r2108-20261215    gcc-13.5.0 cocci
riscv          randconfig-r2108-20261215    gcc-14.4.0 cocci
riscv          randconfig-r2311-20261215    gcc-8.5.0  sparse
s390                     debug_defconfig    clang-17
s390                           defconfig    gcc-16.2.0
s390            randconfig-2000-20261215    gcc-10.5.0
s390            randconfig-2000-20261216    clang-20
s390            randconfig-2001-20261215    gcc-10.5.0
s390            randconfig-2001-20261216    clang-20
s390            randconfig-2002-20261215    gcc-10.5.0
s390            randconfig-2002-20261216    clang-20
s390            randconfig-2003-20261215    gcc-10.5.0
s390            randconfig-2003-20261216    clang-20
s390            randconfig-2004-20261215    gcc-10.5.0
s390            randconfig-2004-20261216    clang-20
s390            randconfig-2005-20261215    gcc-10.5.0
s390            randconfig-2005-20261216    clang-20
s390            randconfig-2006-20261215    gcc-8.5.0
s390            randconfig-2006-20261216    gcc-8.5.0
s390            randconfig-2007-20261215    gcc-8.5.0
s390            randconfig-2007-20261216    gcc-8.5.0
s390            randconfig-2200-20261215    gcc-8.5.0  smatch
s390            randconfig-2200-20261216    gcc-11.5.0 smatch
s390           randconfig-r2101-20261215    gcc-9.5.0  cocci
s390           randconfig-r2105-20261215    clang-24   cocci
s390           randconfig-r2107-20261215    gcc-8.5.0  cocci
s390           randconfig-r2110-20261215    gcc-14.4.0 cocci
s390           randconfig-r2302-20261215    clang-21   sparse
s390           randconfig-r2305-20261215    gcc-12.5.0 sparse
s390           randconfig-r2306-20261215    gcc-11.5.0 sparse
s390           randconfig-r2309-20261215    gcc-8.5.0  sparse
s390           randconfig-r2311-20261215    gcc-9.5.0  sparse
s390                  zfcpdump_defconfig    gcc-16.2.0
sh                             defconfig    gcc-14
sh           ecovec24-romimage_defconfig    gcc-16.2.0
sh                       hp6xx_defconfig    gcc-16.2.0
sh                       migor_defconfig    gcc-16.2.0
sh              randconfig-2000-20261215    gcc-15.3.0
sh              randconfig-2001-20261215    gcc-15.3.0
sh              randconfig-2002-20261215    gcc-15.3.0
sh              randconfig-2003-20261215    gcc-15.3.0
sh              randconfig-2004-20261215    gcc-15.3.0
sh              randconfig-2005-20261215    gcc-15.3.0
sh              randconfig-2006-20261215    gcc-8.5.0
sh              randconfig-2006-20261216    gcc-8.5.0
sh              randconfig-2007-20261215    gcc-8.5.0
sh              randconfig-2007-20261216    gcc-8.5.0
sh              randconfig-2200-20261215    gcc-13.5.0 smatch
sh              randconfig-2200-20261216    gcc-10.5.0 smatch
sh             randconfig-r2101-20261215    gcc-8.5.0  cocci
sh             randconfig-r2101-20261215    gcc-9.5.0  cocci
sh             randconfig-r2102-20261215    gcc-8.5.0  cocci
sh             randconfig-r2108-20261216    gcc-11.5.0 cocci
sh             randconfig-r2300-20261215    clang-17   sparse
sh             randconfig-r2300-20261215    gcc-12.5.0 sparse
sh             randconfig-r2305-20261215    clang-24   sparse
sh             randconfig-r2307-20261215    gcc-9.5.0  sparse
sh                      se7206_defconfig    clang-17
sh                       shmin_defconfig    gcc-16.2.0
sh                        shx3_defconfig    clang-17
sh                       titan_defconfig    clang-24
sparc                          defconfig    gcc-16.2.0
sparc           randconfig-2000-20261215    clang-21
sparc           randconfig-2000-20261216    clang-24
sparc           randconfig-2001-20261215    clang-21
sparc           randconfig-2001-20261216    clang-24
sparc           randconfig-2002-20261215    gcc-14
sparc           randconfig-2002-20261216    clang-24
sparc           randconfig-2003-20261215    gcc-14
sparc           randconfig-2003-20261216    clang-24
sparc           randconfig-2200-20261215    gcc-8.5.0  smatch
sparc           randconfig-2200-20261216    gcc-16.2.0 smatch
sparc          randconfig-r2104-20261215    gcc-8.5.0  cocci
sparc          randconfig-r2110-20261215    gcc-8.5.0  cocci
sparc          randconfig-r2302-20261215    clang-23   sparse
sparc          randconfig-r2309-20261215    gcc-11.5.0 sparse
sparc64                        defconfig    gcc-14
sparc64         randconfig-2000-20261215    clang-21
sparc64         randconfig-2000-20261216    clang-24
sparc64         randconfig-2001-20261215    clang-21
sparc64         randconfig-2001-20261216    clang-24
sparc64         randconfig-2002-20261215    gcc-14
sparc64         randconfig-2002-20261216    clang-24
sparc64         randconfig-2003-20261215    gcc-14
sparc64         randconfig-2003-20261216    clang-24
sparc64         randconfig-2200-20261215    gcc-16.2.0 smatch
sparc64         randconfig-2200-20261216    gcc-15.3.0 smatch
sparc64        randconfig-r2102-20261215    gcc-9.5.0  cocci
sparc64        randconfig-r2111-20261216    gcc-10.5.0 cocci
sparc64        randconfig-r2304-20261216    clang-24   sparse
sparc64        randconfig-r2305-20261216    clang-24   sparse
um                             defconfig    gcc-14
um                        i386_defconfig    gcc-14
um              randconfig-2000-20261215    clang-21
um              randconfig-2000-20261216    clang-24
um              randconfig-2001-20261215    clang-21
um              randconfig-2001-20261216    clang-24
um              randconfig-2002-20261215    gcc-14
um              randconfig-2002-20261216    clang-24
um              randconfig-2003-20261215    gcc-14
um              randconfig-2003-20261216    clang-24
um              randconfig-2200-20261215    gcc-14     smatch
um              randconfig-2200-20261216    clang-24   smatch
um             randconfig-r2104-20261215    gcc-16.2.0 cocci
um             randconfig-r2106-20261215    clang-17   cocci
um             randconfig-r2106-20261215    gcc-9.5.0  cocci
um             randconfig-r2107-20261216    gcc-10.5.0 cocci
um             randconfig-r2302-20261215    clang-24   sparse
um             randconfig-r2305-20261215    clang-21   sparse
um             randconfig-r2306-20261215    gcc-9.5.0  sparse
um             randconfig-r2308-20261215    gcc-9.5.0  sparse
um                      x86_64_defconfig    gcc-14
x86_64                         defconfig    gcc-14
x86_64                             kexec    clang-23
x86_64          randconfig-2000-20261215    gcc-14
x86_64          randconfig-2000-20261216    gcc-14
x86_64          randconfig-2001-20261215    gcc-14
x86_64          randconfig-2001-20261216    gcc-14
x86_64          randconfig-2002-20261215    gcc-14
x86_64          randconfig-2002-20261216    gcc-14
x86_64          randconfig-2003-20261215    gcc-14
x86_64          randconfig-2003-20261216    gcc-14
x86_64          randconfig-2004-20261215    gcc-14
x86_64          randconfig-2004-20261216    gcc-14
x86_64          randconfig-2005-20261215    gcc-14
x86_64          randconfig-2005-20261216    gcc-14
x86_64          randconfig-2006-20261215    gcc-14
x86_64          randconfig-2006-20261216    clang-23
x86_64          randconfig-2007-20261215    gcc-14
x86_64          randconfig-2007-20261216    clang-23
x86_64          randconfig-2008-20261215    gcc-14
x86_64          randconfig-2008-20261216    clang-23
x86_64          randconfig-2009-20261215    gcc-14
x86_64          randconfig-2009-20261216    clang-23
x86_64          randconfig-2010-20261215    gcc-14
x86_64          randconfig-2010-20261216    clang-23
x86_64          randconfig-2011-20261215    gcc-14
x86_64          randconfig-2011-20261216    clang-23
x86_64          randconfig-2100-20261215    gcc-14     cocci
x86_64          randconfig-2100-20261216    gcc-13     cocci
x86_64          randconfig-2101-20261215    gcc-14     cocci
x86_64          randconfig-2101-20261216    gcc-13     cocci
x86_64          randconfig-2102-20261215    gcc-14     cocci
x86_64          randconfig-2102-20261216    gcc-13     cocci
x86_64          randconfig-2103-20261215    gcc-14     cocci
x86_64          randconfig-2103-20261216    gcc-13     cocci
x86_64          randconfig-2104-20261215    gcc-14     cocci
x86_64          randconfig-2104-20261216    gcc-13     cocci
x86_64          randconfig-2105-20261215    gcc-14     cocci
x86_64          randconfig-2105-20261216    gcc-13     cocci
x86_64          randconfig-2200-20261215    clang-23   smatch
x86_64          randconfig-2200-20261216    clang-23   smatch
x86_64          randconfig-2300-20261215    clang-23   sparse
x86_64          randconfig-2301-20261215    clang-23   sparse
x86_64          randconfig-2302-20261215    clang-23   sparse
x86_64         randconfig-r2102-20261216    gcc-16.2.0 cocci
x86_64         randconfig-r2103-20261215    gcc-16.2.0 cocci
x86_64         randconfig-r2107-20261215    gcc-13.5.0 cocci
x86_64         randconfig-r2310-20261216    gcc-15.3.0 sparse
x86_64                          rhel-9.4    clang-23
x86_64                      rhel-9.4-bpf    clang-23
x86_64                     rhel-9.4-func    clang-23
x86_64               rhel-9.4-kselftests    clang-23
x86_64                    rhel-9.4-kunit    clang-23
x86_64                      rhel-9.4-ltp    clang-23
x86_64                     rhel-9.4-rust    clang-23
xtensa             cadence_csp_defconfig    clang-24
xtensa                  common_defconfig    gcc-16.2.0
xtensa          randconfig-2000-20261215    gcc-15.3.0
xtensa          randconfig-2000-20261216    gcc-12.5.0
xtensa          randconfig-2001-20261215    gcc-15.3.0
xtensa          randconfig-2001-20261216    gcc-12.5.0
xtensa          randconfig-2002-20261215    gcc-14
xtensa          randconfig-2002-20261216    clang-24
xtensa          randconfig-2003-20261215    gcc-14
xtensa          randconfig-2003-20261216    clang-24
xtensa          randconfig-2200-20261215    gcc-11.5.0 smatch
xtensa          randconfig-2200-20261216    gcc-16.2.0 smatch
xtensa         randconfig-r2102-20261215    gcc-16.2.0 cocci
xtensa         randconfig-r2103-20261215    gcc-16.2.0 cocci
xtensa         randconfig-r2104-20261215    gcc-16.2.0 cocci
xtensa         randconfig-r2108-20261215    gcc-14.4.0 cocci
xtensa         randconfig-r2302-20261215    gcc-14     sparse
xtensa         randconfig-r2310-20261215    gcc-8.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
