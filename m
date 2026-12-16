Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410579;
	b=oygagU7Z/EVmK+1D8h+5JtPwxrgfkO1WEqT+HPTiaMeBPZWDTqR9j1i4vhqM+bGuazVr
	 BvDAt50/wZIGCSLGge74CgyttMAtgmY6s7/rORXTGIdaAeSDB0tcNhQz+hB5ELj/jh4jx
	 waNE+ce6Fg0W2FgtH4fiMbpnPyUe/WYjlSlujxOiintS2wrwt424auNR8R1aWuTPXa1hI
	 Uzff4ADUrYK8ubCdb18VpExpu83rdPCvX+iNN5lS9e1UbDKV+RVa8s/vCHXU/CLc0TBgx
	 ENO1kRPk24kgOu/kQ9yOp64UJkL8k4eqZ+JBGktzqA/entMm5o9p8v3w2vD6Gp5JbJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410579;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=uL0FU4zbxvUyLoW10+J75U/DELQRtrAj40VGbwVSAKI=;
	b=bjcnToL8F0+/HotJqafLmd5hvKvBGJDAF4L0Yyx4CToi+msgL1D3ue3XNUwe+LgKQaSU
	 FHT1XCEcFJ1yC2Y4foyDyYs8LPTfbZQXOkIXfrVUzlftwcwORnn62cu0YNew/M4+GQnAA
	 Nbivsg32dVMS0Om+3qIxQFRAATYi83eWE8mvS12e2BM+jcjy6ril67lGR13Cy6T5VboZt
	 IOiJ1VDgL1TyRx9E0jXB2WYIMKqqwXFngF96RPmfRC2IBNV6BDzSh0APDbftwl06pz/SL
	 iSSkRlyKbXB+jZo25cvYaJ1hpbg+k3USYrtaiU3eAvf30JqzYb/FoL+zCN7JL9rc8Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="JP8V/xB1";
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E4E606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E4E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JP8V/xB1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797410579; x=1828946579;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=y3zXuyct+2k5IM3+TNbkx6Dj8CAbyPdQcTHa24ttXz0=;
  b=JP8V/xB1+21/JljH8QI/80Vl68xDTfXxr6SVQuUyAhFrgLRAmDK2F49A
   MSLtNRqPPmEUkPiKuIIiwqiXEfWvExReTkuK1w0slZVI02QrFPfPy8gTV
   MaMmUlj4OTa77oEMHCekVtnC9mZDv6uwb1ft4U2hHxnhQ6EZXFg+hAr4M
   9N2Jvksl7A9gZvhdPnd88qbStWNA9g8JS7iRzYg/E4TTgkfx96Tary51u
   3fwQgkRw1HaxPGdUYsAhN0/K+tt/yzI+1dx9rSCQFTZD4F/Z2icaAgY3D
   fu2toyRrO1NEUldOKmPZGTZYk/fMW1QNyPPHaX625NRD+bmW/xP9PHTi1
   A==;
X-CSE-ConnectionGUID: Pmf1zz59TsuJlaIpWnJrxw==
X-CSE-MsgGUID: iwXt+J4MQ++nUCZOCWZSjg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="1251266"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="1251266"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:42:59 -0800
X-CSE-ConnectionGUID: uozpa56eQZerBjWBmDMDcA==
X-CSE-MsgGUID: whDX20HiSk+PeBHn5DrtLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17391403"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:42:57 -0800
Date: Wed, 16 Dec 2026 10:42:55 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Linux pin control <linux-gpio@vger.kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Andy Shevchenko <andy@kernel.org>
Subject: Re: [GIT PULL] intel-pinctrl for 7.5-1
Message-ID: <ayJPD4R2E4FZNLMf@ashevche-desk.local>
References: <ayHmbdQaROHmxDx2@black.igk.intel.com>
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
In-Reply-To: <ayHmbdQaROHmxDx2@black.igk.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 02:16:29AM +0100, Andy Shevchenko wrote:
> Hi Linux pin control  maintainers,
> 
> A set of fixes, cleanups, and extensions for Intel pin control drivers.
> The lot was at least a few days in Linux Next without reported regressions.
> Please, pull for v7.5-rc1.

Yeah, doing something ASAP is not always a good idea. Please, skip this,
I will send a fixed one (which has no compilation errors).

-- 
With Best Regards,
Andy Shevchenko


