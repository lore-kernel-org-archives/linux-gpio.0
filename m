Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261334;
	b=sR1ysRYhpuxS5iUCn7lNiL2xpsvEf/VM6CBUdsSgXZKJWWLDjW73Z/p3WAJtqbgAqnIx
	 mNLHFYH3sudj7G/37lEjPuCBeYSwY5BrnRaH2EWp2V6jieDaUnShs3Ei2yTRf8l5H2h2A
	 eTfHUxuCqjiHzFAOwn7XesrMFv74IqLjeqztUHS9J1qKCwTFQAFJyLB6aIjf98/FAnt+Z
	 l5cjsF2Mr9e4fJxbqePV43SJ94fY/qjZqWI7KchLpMR4YZFaCls0RvlSN4ZH1P6G11R//
	 wgLsBZmSBZryZYERV0vBZhidp96sXDOvWVV/EdcS2R3/XCGLMhiX8gNh+HHuOcnNf/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261334;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=5Zf9kJUoO/lleytb18hrCWcD1SCAr/bUeNEYB5s9Gzg=;
	b=vUdbsjmjTPe/7q4fFRwLGI5W2lcu0KjYoL1UHMfBvBk52KCwNrS3rDcmpmyfZN6i7NcR
	 D1slxuPKUGntEqASNo+Mv5Ejf8jsFCQhJJGpVPzQEuZ9CvAuUgfiZPSzNr72HRifRzZB7
	 OqBHkAvRN7r3dccyFZjCLV3WQNE4oH+u7EE+E6oaoz4f+RoX09lcbGhsb4o50liZ9xP5/
	 i8KxZBM6TqrA50PqalpzUtW9WHCH0j9VYvTw/5mhsYE3jyCHO6DOMnkYKOheIrqn7DfQ/
	 sR841378eyUEKRviZi/kiZWOTnyj317Wv2LKm1WWIY/cBk+AjpF7Cs+PdiM6dxZ88cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MgbMb1Vh;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A4C3606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 15:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A4C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MgbMb1Vh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797261334; x=1828797334;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=5Zf9kJUoO/lleytb18hrCWcD1SCAr/bUeNEYB5s9Gzg=;
  b=MgbMb1VhFvhLbzo8inroE1Lad5pXwFIdOqM5vEQZd31bta49ZC+J4DIO
   tNftyfmyjDkd4C8HQDz6fe0CisRCpj5ZuhTznWky5IaAd5GugBAczEMM1
   s7pNRxz1EI68WJ3CsswU2OQY0oeLHyz/dumNDtRIP8puhvtGTKV7LrLDg
   weRuAhcfW1cKAXwAMJbeuuN3EF+o0UmkupuCV6zy1FJScpkanlemtA2YC
   /o4kN2kBl1cLDlphnWW9LFF7Sf8KnO3RcC9oQ/sYAcc4Bpv6AId4RA9dv
   L+8bwTWoBYdF3ctnRJeR+U+c7IN05yB4xuEiE8v2XHBMFHPysx1nwZE40
   w==;
X-CSE-ConnectionGUID: Z7sprNtcT725Qx2kxaISxA==
X-CSE-MsgGUID: D2x/RqqYTF6pYJ9KNTEEBw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6310175"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6310175"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:15:34 -0800
X-CSE-ConnectionGUID: Zufgng3wQKuFQIgoLN1kxQ==
X-CSE-MsgGUID: pD6J2V3CQiK3153qN2DApA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16863075"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:15:31 -0800
Date: Mon, 14 Dec 2026 17:15:29 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: Re: [PATCH v4 0/4] gpio: Unify the GPIO controller node check
Message-ID: <ayAIEWoLpU5PfVWv@ashevche-desk.local>
References: <20261211173923.1607892-1-andriy.shevchenko@linux.intel.com>
 <ax_BCaBjhr3Ac-Xp@ashevche-desk.local>
 <tmqd6onhi2yxu2ksr7y2vjf52zkaji2dghm3cvijjpntlkdbtn@7mpif3yuuojn>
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
In-Reply-To: <tmqd6onhi2yxu2ksr7y2vjf52zkaji2dghm3cvijjpntlkdbtn@7mpif3yuuojn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 14, 2026 at 02:29:34PM +0100, Bartosz Golaszewski wrote:
> On Mon, Dec 14, 2026 at 12:12:25PM +0200, Andy Shevchenko wrote:
> > On Fri, Dec 11, 2026 at 06:37:25PM +0100, Andy Shevchenko wrote:
> > > There are handful of drivers perform the same check in different variations
> > > over and over with a potential to make subtle mistakes. Unify the check by
> > > providing a new helper and convert a few users as an example.
> > 
> > Sashiko is clean now. Can we proceed with this version?
> 
> Yes we can but you sent it three days ago, haven't we talked about
> giving me a week to respond before pinging?

Oh, you are right, I thought it was somewhat a week ago, so much were going on
lately...


-- 
With Best Regards,
Andy Shevchenko


