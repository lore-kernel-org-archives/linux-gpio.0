Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438475;
	b=33+fXJsAwwlpsdHkJUBQYmQavyhlUVMJRvffVQiZoYWtomuTe835PHEzEzYJSCfSF4x7
	 sbPrxm49FBdBpFNVtiO6wIn6EmoYiydFH9q75c9V2y6FZ1V3WzP4MozCnu3+To2gUh28d
	 WXOWs6ZH2Ckcmq+ax0e6qNKD6Qmn0zjBJquJYCIAytYl/Blup4gPDX1O+jbCRyVtjN5AE
	 vHvjEcn++PY18VBeHf+VNsWybt821aXX4oKPyBuya4bePYux/aumhfI2w5rri32NFlwbe
	 z8xjcFyAHvzPVDG/JUIyDiQ9H3GicUhEMUjxcWe4wDgOJ73AVTxi5/4YBnbIuZsGqGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438475;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=RSXsun2o2q7QzJikecIu5D6NfBlpde61b4ZHrnam0Ko=;
	b=wyiqlVpYfLPDbLIYWZXFoF/0BPuGeqVmYd8dgmnjTUiQgYtQMGooWrdS9pLcRznHUiVM
	 H0CbDcLDEFvZpun1a/fyVfgnN51aTsZSveNh+xGPfy26Itqv+LXwKMT/nAqRnHGo6CGSe
	 R8qDCfKE9Ul/4P+ZYbpPaiNeE2SHrf76HpV6LCxkHbdeGytYtYcB32gEfKv/+CCY6vB08
	 vmNVl0f0ifvoyPZYM/a/RiJN5okyPevNtspMjvWF8nn3DMzKSua5upKPMHSF8iqi8kXYh
	 sRGvYliMJCzrYAwQ7Gh55o01tRPm3fZclkYCPp0n4AZvuW/mcvRouZtBGuC5H1owuYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lW4sDzKK;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AACB606A322
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 16:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AACB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lW4sDzKK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797438474; x=1828974474;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=RSXsun2o2q7QzJikecIu5D6NfBlpde61b4ZHrnam0Ko=;
  b=lW4sDzKKzl7AEYvEmxX/aBMQUtERmvGStQEVCzYO2POliveXMFPKfuHw
   MjSjh2huBwpUONa53MuVqhJxB3p72n7j5DH8c3LSAUhQoxRL5hujC8xH2
   ek+86pYXqUtE+D/25Niihcfyee8qEQqSWhuwWPru7iu69aHUD/5O7w5/N
   6lOUmT6JOrlJ6PVvgqTxCedt54mYQjvp6a0/9nbarYsPRTzwmMiv8SVs+
   iG4g/jX7Ugzhieau1yuBi1JdYW/31omnMhjGDBxPm9RmWLVQ9MsK9QKXB
   HIfXbBt0QlhPCoN0JCCgwu8YpTFittNnGZdoojsfqwOyimoXu1ggCKfX2
   A==;
X-CSE-ConnectionGUID: ZRSyJvOPRtamDQUdGipMLg==
X-CSE-MsgGUID: zrGy0CWqSo2fJhvMjHEnWA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6534621"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6534621"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:27:54 -0800
X-CSE-ConnectionGUID: 9dRUnwqwQtqTaBjLe4DLzg==
X-CSE-MsgGUID: +NP/YGP9Tcysg7QIkgQKBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17499294"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:27:53 -0800
Date: Wed, 16 Dec 2026 18:27:50 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Minwoo Choi <binast.c@proton.me>
Cc: Linus Walleij <linusw@kernel.org>,
	"linux-gpio@vger.kernel.org" <linux-gpio@vger.kernel.org>
Subject: Re: [PATCH] pinctrl: pistachio: release bank nodes when GPIO
 registration fails
Message-ID: <ayK8BiBOZN8FzoCh@ashevche-desk.local>
References: <eQqVDhNKWHprcNylXNkN5ZXJT5dCwMfiQlewDgB6gYJjBkAuQjZH-TiTOYU8PbTsmsBUSaEFcmRZo1HGZ0c2L4nRBtThr05IZh1nBGQAvcs=@proton.me>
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
In-Reply-To: <eQqVDhNKWHprcNylXNkN5ZXJT5dCwMfiQlewDgB6gYJjBkAuQjZH-TiTOYU8PbTsmsBUSaEFcmRZo1HGZ0c2L4nRBtThr05IZh1nBGQAvcs=@proton.me>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 01:45:22PM +0000, Minwoo Choi wrote:
> device_get_named_child_node() gives each GPIO bank an owned firmware
> node reference. The early validation errors release it, but failures
> after assigning it to gpio_chip.fwnode leave the current bank's
> reference behind. Error unwinding also removes earlier GPIO chips
> without releasing their bank references.
> 
> Route all errors after acquiring a child through one put, and release
> the earlier banks' references after removing their GPIO chips. A
> KUnit reproducer makes gpiochip_add_data() reject a zero-line bank:
> the child node reference count rises from 3 to 4 before this change
> and stays at 3 afterward.
> 
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.

This paragraph is okay to be in the comment block after '---' line below.

> Fixes: 1074e1d23a5c ("pinctrl: pistachio: Switch to use fwnode instead of")

Why? This didn't change the original refcounting (or leaks).

> 

There should be no blank lines in a tag block.

> Signed-off-by: Minwoo Choi <binast.c@proton.me>

...

>  	for (i = 0; i < pctl->nbanks; i++) {
>  		char child_name[sizeof("gpioXX")];
> -		struct fwnode_handle *child;

Perhaps you want __free() instead of all this?

>  		struct gpio_irq_chip *girq;

-- 
With Best Regards,
Andy Shevchenko


