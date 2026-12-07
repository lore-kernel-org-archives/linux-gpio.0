Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659967;
	b=og26ucx3BSSvlH1mI+a/7DSrfZAcvlhxTOC9HprjPbPxPsvBtccU2DaWBM2TIZM1/2Ms
	 iqjCbYuSQzLWM9YrlrWueXBQmb9OUYoHstTTPSJnfzmpBHCdkQCqLucyBzEbjXGje0zlT
	 S2BuMmtHB9ZY0gqbayXgSRTOlk14dgo8bZo00+/EjXY1kFIfCChU7BPAHdczGwznCexkR
	 E+c+P8n8FZN2DPDGXAgeAsMtpKtTZPh0RRbP+v4QDlw3v6kldN1E8moJHxhFoM5NCpGWT
	 5HE7u1cWnJgqlVI/OG1L7chEn/V0IaZvCE1De5kk98fMYHIkM4YP2fRSEuxi+S62xOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659967;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=+IOz/E524znOywMjg1AcPNmLT6T56POsi0wiRtZDy8w=;
	b=P7I7B3gKtDjyRD+K2CXrkzlvvE+Q3KtlRXduGqgueIry0EI2Ondp4b7DJMWvnwKRd1nh
	 KVxETI2urEgEtKJCuA81mqSNxw5nV9l+msZhkSlWdt/Wzbq05VDS2akxcVOdykjoUqgC4
	 28gw2wzgPRJ8LrxnEQknlJ109jSSwaflIr0oB8uuNyU2BHVRUfDULRjBB6rrvBqnyPjoy
	 wtXqgzl4WOTircjoLVXJjkDJmGspx8HZnkOch3cTNPwrriE7f6P3kGlzzjy9kqVNOGhL/
	 FV3W7fUIxN3KsS3oVUDCXEKvHjLuXRYPd+ZwQsWQTtqVsRIE1xQLNcPOKxF/ExwVETw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EYGewzhm;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 225A1606A337
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 16:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 225A1606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EYGewzhm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796659968; x=1828195968;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=+IOz/E524znOywMjg1AcPNmLT6T56POsi0wiRtZDy8w=;
  b=EYGewzhmmwJ3NtobtMG29QSkH53uOnUFncjBXnGwqnxjmqLLOv5TDq1l
   ZEVaVjeiPsaEzopE6g9U0BJFPdxJ6c4REAe5Yhl0aA13O/3uXFZjOuItj
   kxxzIPTSnLCntY3qxucdvvlc0ru9PNHTQ5sZrY87HwBQujyc9l3sSAKf9
   YV30DBKC/t9tDDIdOkzqxLaKuyzlW0OZXOj2Tl6hm0aeIo6fq4qqM1OmK
   mlTrj02PPgQDAqWTmI7Hhfx95OWS29jNU1IZZeevpnyH5MV1s5SjrkCmh
   rR3g2EczFgM0uipFboGtcF9fAps+n4IPocMkxrsR+xdFSt52zryXqP7nt
   A==;
X-CSE-ConnectionGUID: SDqKCi1qRMKJhVOoivvnAA==
X-CSE-MsgGUID: 6zaANgtMS2GPgXXXkrAIgA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5500570"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5500570"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:12:47 -0800
X-CSE-ConnectionGUID: ARY65d4pSgi7vrv+eKZITg==
X-CSE-MsgGUID: GjpHy0cxQICF2eoPW5nHkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6195399"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:12:44 -0800
Date: Mon, 7 Dec 2026 18:12:40 +0200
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
	linux-arm-kernel@lists.infradead.org
Subject: Re: [RFT PATCH v2 04/14] gpio: rtd1625: create the IRQ domain from
 the gpio-regmap callback
Message-ID: <axba-GGrfZHvro3O@ashevche-desk.local>
References: <20261127145232.814492-1-mwalle@kernel.org>
 <20261127145232.814492-5-mwalle@kernel.org>
 <awnMYpXTtH7scMet@ashevche-desk.local>
 <DN8ME0YWUW7K.OMN0VMKO6B8M@kernel.org>
 <axFCcOIS02In2zCR@ashevche-desk.local>
 <DNEFSOKH63QT.2VS9DJXMR210X@kernel.org>
 <axaZhpxuiXzOyaOj@ashevche-desk.local>
 <DNEJ5T1O7ZQM.2VXSH46YQ8YCQ@kernel.org>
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
In-Reply-To: <DNEJ5T1O7ZQM.2VXSH46YQ8YCQ@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 02:21:29PM +0100, Michael Walle wrote:
> On Mon Dec 7, 2026 at 12:33 PM CET, Andy Shevchenko wrote:
> > On Mon, Dec 07, 2026 at 11:43:17AM +0100, Michael Walle wrote:
> >> On Thu Dec 3, 2026 at 11:20 AM CET, Andy Shevchenko wrote:
> >> > On Mon, Nov 30, 2026 at 03:37:17PM +0100, Michael Walle wrote:

...

> >> >> >> +static void rtd1625_gpio_remove_irq_domain(struct gpio_regmap *gpio_reg)
> >> >> >> +{
> >> >> >> +	struct rtd1625_gpio *data = gpio_regmap_get_drvdata(gpio_reg);
> >> >> >> +
> >> >> >> +	for (unsigned int i = 0; i < RTD1625_MAX_IRQS; i++) {
> >> >> >
> >> >> >> +		if (data->irqs[i])
> >> >> >
> >> >> > Do you need this? It seems to me that irq_to_desc() returns NULL
> >> >> > and scoped_irqdesc_get_and_buslock() does nothing. Yes, I know
> >> >> > it's a tricky code.
> >> >> 
> >> >> Maybe, but I couldn't find any code already relying on that. So do
> >> >> we really want to do that here?
> >> >
> >> > Because nobody before really went via the macro jungle to understand
> >> > the behaviour? It took me half an hour to hour to get it, actually.
> >> >
> >> >> Alternatively, we could add num_irqs to struct rtd1625_gpio and just
> >> >> end the for loop at that boundary. But I'm not sure that's worth it.
> >> >> 
> >> >> I don't care too much. I'm fine either way, but I haven't looked too
> >> >> closely if passing 0 as irq is fine.
> >> >
> >> > This depends on the IRQ == 0 valid or invalid. In Linux we consider IRQ == 0
> >> > as NOIRQ.  Do we have some specific code that break this?
> >> 
> >> It boils down to can irq_to_desc(0) return a non-NULL value, correct?
> >
> > Yes. And only weird cases might lead to that.
> >
> >> I think on arm32 with SPARSE_IRQ enabled, there is an irq #0, see
> >> [1].
> >> 
> >> We are using irq==0 as an indicator to say "this slot is unused" if
> >> num_irqs < RTD1625_MAX_IRQS. So if the above is true, we'd actually
> >> call the disconnect with a valid irq_desc.
> >> 
> >> This being an arm64 driver, it's not affected, but it might be a bad
> >> precedent example.
> >> 
> >> If you say drop it, I'll drop in v3 :)
> >
> > data->irqs[X] either *all* 0 or all non-zero as far as I can read in
> > the code.  So the check, if you still wish to have it can be done only once
> > (data->irqs[0] == 0, or memchr_inv() against entire array to be sure) and
> > guarantee that this is the case for the optional IRQs.
> 
> rtd1625_gpio_get_irqs() either set num_irqs to 2 or 3. So only the
> last slot might be 0, too.

Okay, so num_irqs should be kept in the private data structure and for-loop
here to go up to that number. With that being done the inner check (or outer
check) won't be needed at all.

> > But maybe we can leave with this mostly redundant check in a loop, it's not
> > a hot-path after all.
> >
> >> [1] https://elixir.bootlin.com/linux/v7.3.4/source/kernel/irq/irqdesc.c#L552
> >> 
> >> >> >> +			irq_set_chained_handler_and_data(data->irqs[i], NULL, NULL);
> >> >> >> +	}
> >> >> >> +
> >> >> >> +	for (irq_hw_number_t hwirq = 0; hwirq < data->info->num_gpios; hwirq++)
> >> >> >> +		irq_dispose_mapping(irq_find_mapping(data->domain, hwirq));
> >> >> >> +
> >> >> >> +	irq_domain_remove(data->domain);
> >> >> >> +}

-- 
With Best Regards,
Andy Shevchenko


