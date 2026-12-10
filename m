Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896183;
	b=OMIVuftQA+oUIgXbDQ66LgbhaYSOq/vE4+NY6K6XBALwlwl2A3gC3y2g/RXjD/4c8rZG
	 pBnLe2ozGKMrhWhQmNLcWaRCj7Oyyo3BxGaAiBofwtjAegsNqr2UE2D9GvBHN7a95hcGD
	 F2JWJU3bjqpKUqHJMrqNma5v0cQDcgDZss2FPiERlV0va8fesneEU6gsnXlbBVPEjUSky
	 y52+TcAm3H+joOBR+Jj9lm5JzV+iKtGA3fSwReX5Gvko0WSDBQoo80TP5CUlmxoPVaTsd
	 NUogL7iO52Gis7kSSa51X7Iq6IoH6MLA8tmpQ8CZo8zp6xLg7RuKUDQyWCnE/7trDTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896183;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=FFlY5NwhoQGTkOhNYUC/xifIxoqRCW4LtaSPTpcae0M=;
	b=pac2fRgMs2eVJ/69fmdNuGPDvZ7yT1mmSqAKmjnseLANqpRLcxJC4K2dlsyqtsNLxdEk
	 CWDTosMVfXEm+SSoj5ANSFlqe+pKtlDblR2nk/3kWuIFKxh0/Hia83gdgzDvzYKYLD/mG
	 u7YuoykIW8eQXI4/Ub0c5kncNSmhxk2Ub/U3BSRjMrWm98bFvDrcK4rs1CQ9ZMTMTVGfR
	 q/Blb2zLIIksyNPf1B4p+BPY/8L5Kg0suEa1s/0sFqSPZlJ/FSMH9fpZ+DFewve2nB6ZM
	 1FnqGBjNMOsrYUqwSV7uKoQ4KbVTFVxXWfeeXm8m/cTIjN23x+JL6LHrf2MDBOx/GIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U9y4XeE3;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABCF606A327
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 09:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ABCF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U9y4XeE3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796896183; x=1828432183;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=FFlY5NwhoQGTkOhNYUC/xifIxoqRCW4LtaSPTpcae0M=;
  b=U9y4XeE3P7rjgigYVQCZ86JlpsaY8u6JTptYIENya4y4YQZ1XkwI5NOh
   +iLO+jpXuoBTrIjusyicLpDF+jdxIvhhjluIkmXNLeRTI80IimXBBLFrT
   Duitr+PWELeF0mr+/GSWzAIJwDX6yFlxoK23T0LTC54wKm7Ukn/s0AVq5
   x8CqDxKrjZi6/Y83ufaOIncOpD73qEtm4yWDIITOp4ilgrepNWyOnn9aV
   1ayvear38ssS16xGvuzOr2v60BYLPnZUKuGSAkLQHuMlNY7stkIyOD78j
   hz313TLITOZVuZKU/jOOYQz19EWlQi1rI6bD/OPelBHleU3kxH2gdRPqR
   Q==;
X-CSE-ConnectionGUID: A4FgA3iaTS+tk28lpfcm3w==
X-CSE-MsgGUID: Og29yIi/Qyu4DfSCkfz0+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5806756"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5806756"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:49:43 -0800
X-CSE-ConnectionGUID: iDmnxIT+TGuMXGK9RNqbzA==
X-CSE-MsgGUID: hOwTLsblSYWEs6tVoeltzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15500851"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:49:42 -0800
Date: Thu, 10 Dec 2026 11:49:39 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-gpio@vger.kernel.org
Subject: Re: [PATCH v3 2/4] gpio: shared: Replace open coded
 fwnode_is_gpiochip()
Message-ID: <axp1s8z_nE5qLQMc@ashevche-desk.local>
References: <20261210093024.842770-1-andriy.shevchenko@linux.intel.com>
 <20261210093024.842770-3-andriy.shevchenko@linux.intel.com>
 <sashiko-outbox-260693@kernel.org>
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
In-Reply-To: <sashiko-outbox-260693@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 09:37:26AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] gpio: split __free(fwnode_handle) declaration in
>   gpio_shared_of_traverse()
> --

...

> > -			struct device_node *np __free(device_node) = NULL;
> > +			struct fwnode_handle __free(fwnode_handle) *fwnode = NULL;
> >  			char *con_id __free(kfree) = NULL;
> >  			struct fwnode_handle *curr_fwnode;


> >  			if (ret)
> >  				continue;
> >  
> > -			np = args.np;
> > -
> > -			if (!of_property_present(np, "gpio-controller"))
> > +			fwnode = of_fwnode_handle(args.np);
> > +			if (!fwnode_is_gpiochip(fwnode))
> >  				continue;
> 
> [Severity: Low]
> Can fwnode be defined and initialized in a single statement after the
> of_parse_phandle_with_args() error check?

I don't think so. The problem here is the scope. And TBH I have no idea
how 'continue' affects the scope of the variables defined with __free().
So, the implementation is at least safe for all these cases.

> include/linux/cleanup.h recommends defining and initializing __free()
> variables at the point of acquisition rather than declaring them as NULL at
> the top of a block.  Moving the definition to the assignment keeps the same
> scope and avoids a no-op cleanup when of_parse_phandle_with_args() fails.

-- 
With Best Regards,
Andy Shevchenko


