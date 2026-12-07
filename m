Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643214;
	b=ovv7dilzu/dkqylTqtUYCik/BSkBa/0BkMTjRlGqijS/io2ilTkfewyd9K/gtkWdJbPz
	 5cItUv6D23kPEa6Bik1tM/OGmG4fzjSUysAXQQaFaL6tliTjftvv/ab07wM1qXkWSdTm8
	 6ufsslIHb6thLMfyTCWPHr5wDoMofMcnlvwIZJV78g+sfcSO0WX2WgXv8h2NEsy9DfWI6
	 dRG4iAHKc/l3BqqwPHRVu5QWVldxokBWUciV9wa+nkqPaCSiBaIlmpHnizn7fZRqSORVi
	 G1VlYf4+qOrX6M2AX+scJHKtYu6In62cKzZ2HzBRUhArhBuwHNAAXwbcWM95N+wNOnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643214;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=7l7Nq/5ifabAN+CvfhGRXmNuyv2ntNCeJZJp44YXVBw=;
	b=buMO0nAKdUSLgnhxK31P2NsEEo57jO42Rzs5Ptq5yuDkCv6768XTsCmwnCc6od+aXHWt
	 e+fq9/0Hun9cXJjY6JeYI7VsmwIvSWwKJCz7+rLzsCFZsTaA4C0gzcx2Wbms3bLP6mjkL
	 qz5FY20GeunqbzHeQvPuU6qvhNlAaL6f+YVdy64Rgiiz7AVjq/OmJjUEAZ6eBNhKnBAko
	 otqzNFPf7j7cqWXjTrb1EBTWDQ+hFlT11QzgPXQoDvehdr0Rhn+zdGK0BukfTpRa+rFXR
	 TICq7+u09sT30RHg5wUPr3EWhcI9U3L2ZVR/Ug0vhr37hhVC5AiAlCJQG+qXhidIYtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mHs8+p02;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F14A4606A31D
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 11:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F14A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mHs8+p02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796643214; x=1828179214;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=7l7Nq/5ifabAN+CvfhGRXmNuyv2ntNCeJZJp44YXVBw=;
  b=mHs8+p020p6jhFHUzPYwhLoK2gg1X1YlvO4x1HuPVilljh63xC8ctVC4
   jDv2dRXiA8pXAseAJwis59mwKpq3Uw2q3/tu9X5sSzGxSgN6z4cl9oz41
   I38XfTeIiWqWkJxN91U0G4HYH4yVBDnvS0pbtzP0tdenHvoldPGN22A/e
   5JXh/Mw2rRLvWvafUqBL/N4lj8Ro6nPeuzkcZKmBzV4B3N2jwsUn877Vw
   aJZAGpGuFKNmo0rVLCTFAn5R8S+4Sws5rAIfjeP4qtfRj4rCf19EpWVZ0
   Xia20/qJ+Wt8F1vPYyx/bbBQEwuoucSDRRrfy4qrhQWfGpUm2bjDvt9lS
   Q==;
X-CSE-ConnectionGUID: k4SoskdSS6ulRpeqnylb5w==
X-CSE-MsgGUID: jr4Ald6ESCeByXWsbImQ5A==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5452555"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5452555"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:33:33 -0800
X-CSE-ConnectionGUID: f+PxJXTzSGaXH4bGLFdR6g==
X-CSE-MsgGUID: rrFfuKkYTh+Txl0Td/vj5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14794980"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:33:30 -0800
Date: Mon, 7 Dec 2026 13:33:26 +0200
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
Message-ID: <axaZhpxuiXzOyaOj@ashevche-desk.local>
References: <20261127145232.814492-1-mwalle@kernel.org>
 <20261127145232.814492-5-mwalle@kernel.org>
 <awnMYpXTtH7scMet@ashevche-desk.local>
 <DN8ME0YWUW7K.OMN0VMKO6B8M@kernel.org>
 <axFCcOIS02In2zCR@ashevche-desk.local>
 <DNEFSOKH63QT.2VS9DJXMR210X@kernel.org>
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
In-Reply-To: <DNEFSOKH63QT.2VS9DJXMR210X@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 11:43:17AM +0100, Michael Walle wrote:
> On Thu Dec 3, 2026 at 11:20 AM CET, Andy Shevchenko wrote:
> > On Mon, Nov 30, 2026 at 03:37:17PM +0100, Michael Walle wrote:

...

> >> >> +static void rtd1625_gpio_remove_irq_domain(struct gpio_regmap *gpio_reg)
> >> >> +{
> >> >> +	struct rtd1625_gpio *data = gpio_regmap_get_drvdata(gpio_reg);
> >> >> +
> >> >> +	for (unsigned int i = 0; i < RTD1625_MAX_IRQS; i++) {
> >> >
> >> >> +		if (data->irqs[i])
> >> >
> >> > Do you need this? It seems to me that irq_to_desc() returns NULL
> >> > and scoped_irqdesc_get_and_buslock() does nothing. Yes, I know
> >> > it's a tricky code.
> >> 
> >> Maybe, but I couldn't find any code already relying on that. So do
> >> we really want to do that here?
> >
> > Because nobody before really went via the macro jungle to understand
> > the behaviour? It took me half an hour to hour to get it, actually.
> >
> >> Alternatively, we could add num_irqs to struct rtd1625_gpio and just
> >> end the for loop at that boundary. But I'm not sure that's worth it.
> >> 
> >> I don't care too much. I'm fine either way, but I haven't looked too
> >> closely if passing 0 as irq is fine.
> >
> > This depends on the IRQ == 0 valid or invalid. In Linux we consider IRQ == 0
> > as NOIRQ.  Do we have some specific code that break this?
> 
> It boils down to can irq_to_desc(0) return a non-NULL value, correct?

Yes. And only weird cases might lead to that.

> I think on arm32 with SPARSE_IRQ enabled, there is an irq #0, see
> [1].
> 
> We are using irq==0 as an indicator to say "this slot is unused" if
> num_irqs < RTD1625_MAX_IRQS. So if the above is true, we'd actually
> call the disconnect with a valid irq_desc.
> 
> This being an arm64 driver, it's not affected, but it might be a bad
> precedent example.
> 
> If you say drop it, I'll drop in v3 :)

data->irqs[X] either *all* 0 or all non-zero as far as I can read in
the code.  So the check, if you still wish to have it can be done only once
(data->irqs[0] == 0, or memchr_inv() against entire array to be sure) and
guarantee that this is the case for the optional IRQs.

But maybe we can leave with this mostly redundant check in a loop, it's not
a hot-path after all.

> [1] https://elixir.bootlin.com/linux/v7.3.4/source/kernel/irq/irqdesc.c#L552
> 
> >> >> +			irq_set_chained_handler_and_data(data->irqs[i], NULL, NULL);
> >> >> +	}
> >> >> +
> >> >> +	for (irq_hw_number_t hwirq = 0; hwirq < data->info->num_gpios; hwirq++)
> >> >> +		irq_dispose_mapping(irq_find_mapping(data->domain, hwirq));
> >> >> +
> >> >> +	irq_domain_remove(data->domain);
> >> >> +}

-- 
With Best Regards,
Andy Shevchenko


