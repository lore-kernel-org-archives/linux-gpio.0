Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412199;
	b=ibLXYMm28cMucW8NGGpVuowgejKENPDOqqrWIgrXMtsUfBsnhrN5I/658MtpqPeYHB6G
	 ZdMw+ubdqux0Dm7QsMk67irjzztQUePA7lhjH9HOY5yWMzahw1ebcuqGcLcXSNC698Zj+
	 7qtzDpZ8/GI4YM5Mphtqz+mTQ9wm3NXK7E5rZVfIfMK2PGSjsbSLSzI622auFgsmqa+Pb
	 l2YSc3nSJ7Yj2BuOz9ugf5D3ek1BcEANmLEIPyAAHiwX3Vr95PBMMGc1h0j5pL6UJDO3R
	 Gk6tuHqu+PbmdJtTfq5fbKo1O07FsRxBuFG3zsf60djRzhmNLEJ1s4sJTFpzfce3j3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412199;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Organization;
	bh=J3jOM6WV1fg0ajNWYsxVMyLEYYBRycoXpaUrF8AnbfQ=;
	b=H5Ajwroil3kneQSroA/z0dgIksqnvE95JLasEmrym/EhiHtX/Rq2qGEg97pzbcNWQ/qd
	 +wLTR4dN/Yl7evaSGVQVAPM8pZvRgyd+tGE/OLlgA5iC8rEbrYpVP8cpxI365FGz2S0O6
	 J9JAuYmeDoj/Uw0Jd8GucPG9lkLruxNMT4imeFpupxnk3Hajkbbliji+ipzW2utEZe7As
	 LGtX6WBGkPLaaJeAyUn1acbVXt4HC1/h71eDNVpAr9lQ0pgi9CNcVBel4cd5A7yF0IBqG
	 TI8Youw685rkqOnWZnM4Dt+PW5ik9uvtBC4rN+URIdPtx3joFNR2L54/HQQVbR7MWzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yt6Y570r;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AFC606A334
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 09:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18AFC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yt6Y570r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797412199; x=1828948199;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=J3jOM6WV1fg0ajNWYsxVMyLEYYBRycoXpaUrF8AnbfQ=;
  b=Yt6Y570rLGC6kMRnQwyqvPdaSUY4NWrnS7gaEFXdxUroiMHoddQGzeLe
   l52sx9sg1a0hzDBliTjUHMmLVRi3+QLypRK+U7xyzEjKCdgzVSpzrb/0V
   bPIxYGAytP69tsfBkz3HdmcR5573FAFbN1l90KVhWTmyjl0dj+p6TP4Gr
   ssU7ijTkJby6/qszwfu405hcaOhFF6UmNXTGQT9awo8eXlOKwr2pwsSMG
   nOx0V2OB8+hzR8wNfKh5i9JaLIj3U57t/0J1KUb4h40lIA9eH7UxK87Vy
   2Fq3on9R28mxSlxV2VyDJZPTt5l8xhsMdggah7OHlJ0AyhOGsDP0P9ceh
   w==;
X-CSE-ConnectionGUID: KfH/wneFQUuK+mwX0TA1cw==
X-CSE-MsgGUID: 0gYaUhItS9aTHbF2dUBtBQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6529599"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6529599"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 01:09:59 -0800
X-CSE-ConnectionGUID: pX3JTxRfQKa/ApoyDC5n+A==
X-CSE-MsgGUID: HjC/WGwMQUWRH8r+N14+1Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17224118"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa004.fm.intel.com with ESMTP; 16 Dec 2026 01:09:57 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 7C69599; Wed, 16 Dec 2026 10:09:56 +0100 (CET)
Date: Wed, 16 Dec 2026 10:09:56 +0100
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Linux GPIO <linux-gpio@vger.kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Andy Shevchenko <andy@kernel.org>
Subject: [GIT PULL] intel-gpio for 7.5-1
Message-ID: <ayJVZIsCISbEwbY5@black.igk.intel.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: Intel Finland Oy - BIC 0357606-4 - Westendinkatu 7, 02160 Espoo

Hi Linux GPIO  maintainers,

It was very quiet cycle (most of the patches came directly to GPIO tree) for
Intel GPIO, hence this very small PR with the content that was in Linux Next
for weeks without reported issues. Please, pull for v7.5-rc1.

Thanks,

With Best Regards,
Andy Shevchenko

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/andy/linux-gpio-intel.git tags/intel-gpio-v7.5-1

for you to fetch changes up to f6ed209a9e92bb04cac691b4e8c1330550de2de3:

  gpio: wcove: use regmap_assign_bits() for conditional set/clear (2026-11-19 12:36:10 +0100)

----------------------------------------------------------------
intel-gpio for v7.5-1

* Use regmap_assign_bits() for conditional set/clear bits

----------------------------------------------------------------
Peng Fan (1):
      gpio: wcove: use regmap_assign_bits() for conditional set/clear

 drivers/gpio/gpio-wcove.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

-- 
With Best Regards,
Andy Shevchenko


