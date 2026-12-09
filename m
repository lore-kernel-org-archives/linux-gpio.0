Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828282;
	b=LYokQ96bawDldRT/KysG0SahoKtED6mVnZhAx96Z52YfQOxOAcBp8HE3SkGt3tV3TPsV
	 6abPbUyVxMF7S9wpyC01pKUFzftJT4ijufmbTyxoLlJq8+gKflWevjPsyllkQaKagh8+X
	 qxhtFDkSeSabpMAFnAFa3mnADpvxfoaz1pmQYqrjy8UiucBl2CdIDzRkmvA4nK2yhaEGD
	 RHuYtpxLbd78INh4pzD+hT1dOob9GHdUJyFdQJ7QtKBq6PaSUjnlp9fObaccNtRf6IjgV
	 uT8Cgzq3FCulwH0irYWHe9E1hAvrqEUYA8Mn7xJ30onOnZSDIsOe3lKzJCevfbNjN9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828282;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=KqZWgvbTh1Ok7DYSgpXQakWK1hgXwe9mWkamK3t/TWw=;
	b=EjS2ubnK7fX3uXL8IBBnbHKS65gTA5ffARsjd3pwjF6B3U3Mf0BTVcgt58USefmzVrp5
	 KU7BtRKu1+a+p2MzO+1NsbDauVudnEY4XMFESw1WVdym0/qi+S6GxwAa4LE3pGae6UHGV
	 4911rhOexotPxdh7HaY0Zi3WifPHRcmdTHdvM1Ie7YP30/Y3SfE2sZXNljtYWbhyjyugt
	 phO9rNPP0xYzbenda1Hj2bIrjGJ34znxvzJMow6vUsuQdsolRscGYnaieiYECkB3UUXzg
	 nDhSlTApTR3jv3BFpKEcV/xHR94NB4O7NH6THmgc5S2hJJUnUBRn9zBdb7VGwZLvbSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L4671Gzc;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D98606A31D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 14:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88D98606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L4671Gzc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796828283; x=1828364283;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=KqZWgvbTh1Ok7DYSgpXQakWK1hgXwe9mWkamK3t/TWw=;
  b=L4671Gzcws8HkXsU3xMrqSK+cZnuWjAJz4XzPFgmb0A85nJQ5FqaBCkI
   0FtiWmTpuafvNKJzdyr0OdX/+GV6t+Eo20D3hwT/RTb0zLU/WX7FZOUrz
   mPhH1E6nFsWMFwmJJ9lODl/CjMdWl1vLnxzGdJPj9GLyri/cBhhQ9M3kQ
   twITvjpn/z3N6NFnhh5dfFTMgJKxnpFkn3Sh0iYdgvQEGsgr4cmwiQbOj
   JiHwov/cOTd2TC8hWdLIm7QKKeA8CSFnqtE+c3Z20x5kOjFJKb5WFVpxL
   qEmcomOvxWgB8rFsSxNKw18K4naQA/5KM7E31NoFIcwZ8HNUuxgi6HU94
   A==;
X-CSE-ConnectionGUID: 8gj5uSW+S9GhJBf6nCrCoA==
X-CSE-MsgGUID: QwMK8//7Qm+Cbnmpmkhp1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5739621"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5739621"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 06:58:02 -0800
X-CSE-ConnectionGUID: TiFDMvPoQTOcoE97NIfqRg==
X-CSE-MsgGUID: IlXKJFwDSuS5rSwNPJG8/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15690896"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.67])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 06:57:59 -0800
Date: Wed, 9 Dec 2026 16:57:56 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>, Lee Jones <lee@kernel.org>,
	linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: Re: [PATCH v2 0/4] gpio: Unify the GPIO controller node check
Message-ID: <axlsdGiciYDpL2JM@ashevche-desk.local>
References: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
 <s6a7nuzcqxrlw7qgfogdk5bit45nhuw2naflrmzutw6gzpit63@k4bf4rdks7id>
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
In-Reply-To: <s6a7nuzcqxrlw7qgfogdk5bit45nhuw2naflrmzutw6gzpit63@k4bf4rdks7id>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 03:26:43PM +0100, Bartosz Golaszewski wrote:
> On Tue, Dec 08, 2026 at 07:35:09PM +0100, Andy Shevchenko wrote:
> > There are handful of drivers perform the same check in different variations
> > over and over with a potential to make subtle mistakes. Unify the check by
> > providing a new helper and convert a few users as an example.
> > 
> 
> Does this series have any dependencies? Sashiko failed to apply it. It
> looks good to me but I'd like the clanker to sign off anyway.

Yes, it was written in the changelog. And seems you applied that dependency
already. Do you know if it's possible to restart Sashiko?

> BTW Linus: is it ok for me to take it through the GPIO tree?

-- 
With Best Regards,
Andy Shevchenko


