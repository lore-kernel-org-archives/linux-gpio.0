Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243150;
	b=ZvmcGHEwUFE8w8dE0vDVdbs33t7L8qgyPGC/mpK1Wa4tjSlbDaeM6yHZjFcx+zK+Hq1t
	 AuucgElEmfsy0nYcrvNNuTmiJb5fDE//VpOvCyWnQGJ+Zm/XBxo6xCiB5LDdAcGCNOtd8
	 qqks4YA/tC6EgtntafikRwa9wEuS1kWBPthQOFZfvO8XQkS33yXMbmSVtGMyg+7wNH0Rz
	 nEWLMnXRZ76anGagrBTUmINkuT7P/nJGGu3BTLj70aR5bRzdFyfIZ2/Wnrx14btOidpWm
	 geEMFi5I9Km+FJKklWn7eG+q68ZUX6ZivwFtN+WOawL0AkfQNMsBCaGjTFtHmvKAvYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243150;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=N+PmZRPKd3a0EUnAsI9Vvx6OwxAv75wvg8sKirSAzDc=;
	b=UwW7SQQsN6bJtj235P15t7R+ISa4n4B9l5uGWeZTa9QqA6FHqAiXUS1ueRXYwXg8Oa2L
	 o4bK/mPYSRBZdqRlNuNzi11z95fZqTRE3RPZlJ6Tg+wjyq5iKxA5yTfX7ZIGrjPKAzxLN
	 +prbVYfmHsRww1sm5E7AOcZJsahWP+QpQcZW1FosSKxL7T2H3YH+eVZKtb3Fzs6VLcHnG
	 B3bYeHDxlN2U3ogtLFsIc95KHo1h5nx234KVs8tacwVRIN1+cvcrKcPXFQj2rC5/ixDtC
	 0GYtGAfoN2KS5Ledce3QhGEwfWvowXjxud1QK3Y7cid/0B7xgDwI/zcdzZGavMiZhyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E+53Dlpa;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB6AB606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 10:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB6AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E+53Dlpa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797243150; x=1828779150;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=N+PmZRPKd3a0EUnAsI9Vvx6OwxAv75wvg8sKirSAzDc=;
  b=E+53DlpaVVAiYkGZfqTFTyu+Xj/J6YT+urUkyaCW+hL8wHmkfJULCuUn
   AlwxWkdLlkqKTai2o826ITFNrCuo8omv5Nh7oc/hPJHgQ3i3d0CnqYhTm
   vXGw0mJiWCI/Ace9nC/spQSbtvsCeFamhboHay2Q/NqDDCbyA6S1tsWKX
   aikJ+FnOHmRhqE2O/kAY89X/mp/hxtDo2nP9bFIA8SnV1O0bPitDvb28X
   A0af7G92hIu1UcaRgjJrIeI9I6So1HI0ljtjh/T/ubpitT3TYtF1V1p7x
   ErRSw5a9wIOxhOMrEB9A2vQe6JKHAbhtcsffaiLrLdQBYc8Vh+Eicsaoa
   g==;
X-CSE-ConnectionGUID: r8mFlhUpRWGZHZ036Nmk0Q==
X-CSE-MsgGUID: +AoxAglHSXmSQaSaejDVEg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6140260"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6140260"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:12:30 -0800
X-CSE-ConnectionGUID: Y81+759gRV2Vb7HTxsMHCA==
X-CSE-MsgGUID: SXd6RQxvQmCePizC8/KcxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18241536"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:12:28 -0800
Date: Mon, 14 Dec 2026 12:12:25 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: Re: [PATCH v4 0/4] gpio: Unify the GPIO controller node check
Message-ID: <ax_BCaBjhr3Ac-Xp@ashevche-desk.local>
References: <20261211173923.1607892-1-andriy.shevchenko@linux.intel.com>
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
In-Reply-To: <20261211173923.1607892-1-andriy.shevchenko@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 11, 2026 at 06:37:25PM +0100, Andy Shevchenko wrote:
> There are handful of drivers perform the same check in different variations
> over and over with a potential to make subtle mistakes. Unify the check by
> providing a new helper and convert a few users as an example.

Sashiko is clean now. Can we proceed with this version?

-- 
With Best Regards,
Andy Shevchenko


