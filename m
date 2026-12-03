Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292773;
	b=Uqf9+LDmtXH2W06Z4HJQCQagA5WfNS5yN6Xynre9UKBHyI/5DXf1WN5e/DqQfo59Xxpr
	 TCMrMdWYOrXau5YhrEdr2oKNhAtZhJlRIKbbDJczKT4S016KWgVP6/Aagp7yFAADXU5Vh
	 wia0aHpIZQLAWGvWIGgqz4enU46iWchgtBA5CxkXIk0pQg3CHQYE6gChfZL7zqYsJOjHy
	 /nae89VjASDKQAO2BkIYjseU/3Pj6H9oEqCennM5/jlaRKECJazeL4VwFoEarYhka0CC3
	 trOj/TuQyslkcXbPtFafVwbFbJrf1OhGwi7dbdsz+T143gI091Be/iPdq/yNXkatZoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292773;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=dmSvwIdYRQETjazy0b42C6BItAi3llWgXu3pUXBzR6w=;
	b=4R7i+FcY/v5QPSnPWDb24rHtDWmC+Z1VGJxMgwYPgoZg47a7Vz0Qhb8iVMGZTKB1OaWC
	 BcfMPaVr0ASujC9OJM9zG6va1Q20a0hHbf6fD7swyPk0fZLM7ORiCXx8n5Q1WaQFelZ1Z
	 meSRNBJFfpkfZaafx6uEKAOOy0Hitaz4zDXyfeRni6mJAc+TvYrt0XgRsCcyEYLg2nbyU
	 IbRn+LMeMROWml9Rx65kAbwwfaQbG0qE5ZgchJP3xSDoTXEPgKSYBmPcfIMunLEQ2aSc5
	 njzpXMY1C0Ot0yRFA8p6Bmm9VFOzwvbCS6s/yAhWm0cp4dnU+Hae3tJuLRcFChOb9EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ayo1ya0w;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52518606A322
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 10:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52518606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ayo1ya0w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796292773; x=1827828773;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=dmSvwIdYRQETjazy0b42C6BItAi3llWgXu3pUXBzR6w=;
  b=Ayo1ya0w0tZCjtgl+iqsYoGSV3wD8ZTEH87foerGNEvx7dqfrDREUC9B
   2kJJGV1FN3Bhc/Of5XKDcTJh1emAmUN9jayju1Kac8ksmJYpbLfTSY+Fn
   NdEiaeTQyT/ctRuOLHm0kqRKMV52NWrBjL1gxz71IcS1D+ceORgRuteu1
   t9FpGjxhGxaFFxsScAYj+NPMMWj5IsrTvPhM7gcvJ/5OWh7m/AV3tGR8Y
   +L3HW3SHkLrti/BHyLzebDxM+4o7ZAA2VqZeepq3RB6kC9v0JgUY3L9cO
   634PSHrDyW/o8Piw6GpelRGV113vHyNUsK/fUAWL4U7Tj374CPeoiVwWb
   A==;
X-CSE-ConnectionGUID: cyAprrEqQh24FezFkvSrDw==
X-CSE-MsgGUID: rcN3sg5OTdGtbjuCNv6cag==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5150201"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5150201"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:12:52 -0800
X-CSE-ConnectionGUID: 6IfyW/hMRJ26x8Qy90GBpg==
X-CSE-MsgGUID: tCOFwYBaQ9KyRFKXn8CTpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13909704"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:12:48 -0800
Date: Thu, 3 Dec 2026 12:12:45 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Michael Walle <mwalle@kernel.org>
Cc: William Breathitt Gray <wbg@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Petar Stepanovic <pstepanovic@axiado.com>,
	SriNavmani A <srinavmani@axiado.com>,
	Prasad Bolisetty <pbolisetty@axiado.com>,
	Tzu-Hao Wei <twei@axiado.com>,
	Karthikeyan Mitran <kmitran@axiado.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Lee Jones <lee@kernel.org>, Long Zhao <longzhao@ambarella.com>,
	Joseph Telaak <joseph@telaak.dev>, linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [RFT PATCH v2 01/14] gpio: regmap: use the correct number for
 .ngpio_per_reg
Message-ID: <axFAnZgZ7m7-Tke9@ashevche-desk.local>
References: <20261127145232.814492-1-mwalle@kernel.org>
 <20261127145232.814492-2-mwalle@kernel.org>
 <awm7qL5J02ivp_XC@ashevche-desk.local>
 <DN8GXX4639K9.32SWJ70NVKHVD@kernel.org>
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
In-Reply-To: <DN8GXX4639K9.32SWJ70NVKHVD@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Nov 30, 2026 at 11:21:09AM +0100, Michael Walle wrote:
> On Fri Nov 27, 2026 at 6:19 PM CET, Andy Shevchenko wrote:

...

> >>  	/* if not set, assume there is only one register */
> >
> > ^^^ Seems like the comment lacks of an adjustment.
> 
> No sure what you mean. If ngpio_per_reg is not set, it's still
> assumed there is only one register. Regardless what ngpio is now
> initialized with. Or do I miss something?

But can one register be longer say 32- or 64-bit?

> >>  	gpio->ngpio_per_reg = config->ngpio_per_reg;
> >>  	if (!gpio->ngpio_per_reg)
> >> -		gpio->ngpio_per_reg = config->ngpio;
> >> +		gpio->ngpio_per_reg = chip->ngpio;

-- 
With Best Regards,
Andy Shevchenko


