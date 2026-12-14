Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247578;
	b=hjFD9FAtbT2iREoIRQIUqvG4jJ3lnY8WK8gckjHX2g2a1Yku+I9PgYBNKb5nnrxA6Gge
	 Ud4W4C+7OZLFKSDrMpIRdAGxB5+CXSnO2pEzbRAWJJ0iE7QqaA2rZZrv09LtJeurNuaWl
	 kR+hb9Jt+f0l5XvQsPfGVPe68ONI0VMcrUOX0xCppqKB0Spy0qr+Wqi0sO1uZzjAG5BU0
	 r/xivdv/0bsYQBMody/rC5ELuK4ndmX0kOLEFkkIZS9CZMV26JWGcQmk5D/8u0mR0Dlfv
	 HGD4gt7cYO5VRjR5WuY4m+o7eqMG2jXWCHuo6bFx0CkFUiqF0AzBcEHnr6q+CzlorzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247578;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=quvNLrH6dZsSI8vtttufMpH/30rwl2eAZ4jzK1xGcVA=;
	b=KBDDQidcJgQGIBLMrO9aVEyqIlG7sVHi4hQtZtW67DHpatQb1IEC/0vTPj3x0m1uM6EM
	 X4Gzy1hQxjMT3lpO1Y4Ff22Ah07DNY8B81Y6Mk/izkbLmG0uapyslhliOEz/4MnnNWNK9
	 rtp/whdgrDk+1pp3kVOqrUsDFXUDLEkOOAsP3PSNDoJPs/7l/TNmZmafGSqCXX7VIY9gA
	 SZzUgbH8AHqLx+rMa3JYn2RBG6Egsg3P3RKOmWqZNwE6gczzUqfJ/nm9QGUu60AP/q1hK
	 5HlDPYs7FHuA9eLPvOO35INLn+kO5xyc6hoiMK35nQczyy0nLjnvtysCnDGjzzkwAxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=flV+D8B3;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D3B606A329
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 11:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99D3B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=flV+D8B3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797247578; x=1828783578;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=TljRg1iK5fmKotJrtAFwwV3uaVV5/GPlnION/FloZ1g=;
  b=flV+D8B3oi9p/1fH91aMUkUui24XzkR8LxYKXAahLUumlWeO0cvjWBkB
   OyUBbcs+mPeJNBiOTYACwDRedzyZgCOXpIqkCd7nzXDLK28pZOh5ntqYL
   iZUh4acFHodzBvM8tAgfc1sKR2cPgoGXAijbSRxholavIrdpUqN1Q56Tr
   r/OT9zhC9mo/5MsaeiEm0er5XhmbRzKalWhsPWepdP78f9nrIOuFlmH2A
   W93BLbVQvXCHQzlc6kJU4hR8wZYnikKMB0dpWzzcAuG3AM6j28xSfo1mz
   W5dIX4FyUG0lejr3aM4+pwu8nOo6/LSRgIxMzTkpPFCRiP9i4Gp2rUOKf
   Q==;
X-CSE-ConnectionGUID: lwfi7NUvTYitlT997rNd+A==
X-CSE-MsgGUID: yF9c6xCnSamvRNEG0DkJug==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="127766"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="127766"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:26:17 -0800
X-CSE-ConnectionGUID: vDUdbMTkQmiaVs71oQ/epQ==
X-CSE-MsgGUID: 1TZzpwP9Sj2V7fYKddMpgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16809852"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:26:14 -0800
Date: Mon, 14 Dec 2026 13:26:11 +0200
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
Subject: Re: [PATCH v4 04/14] gpio: rtd1625: create the IRQ domain from the
 gpio-regmap callback
Message-ID: <ax_SU5SW87rs8euP@ashevche-desk.local>
References: <20261214093925.367529-1-mwalle@kernel.org>
 <20261214093925.367529-5-mwalle@kernel.org>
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
In-Reply-To: <20261214093925.367529-5-mwalle@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 14, 2026 at 10:39:12AM +0100, Michael Walle wrote:
> Use the new .create_irq_domain() to actually create the domain. This
> way, there is no window where a NULL pointer could be dereferenced.
> 
> Switch the irq host_data to the gpio_regmap pointer because it will
> already be needed in the irq domain callbacks. Otherwise the
> .create_irq_domain() callback would have to set the data->gpio_reg
> pointer which looks odd.
> 
> Split the interrupt handling into two steps: first fill in the
> interrupts and in the callback attach the handler.
> 
> Don't use device managed resources anymore. Instead use the new
> .remove_irq_domain() callback. The driver didn't dispose any of the IRQ
> mappings before, although irq_domain_remove() mandates that. Thus add
> that to this callback, too.

...

>  static int rtd1625_gpio_irq_request_resources(struct irq_data *d)
>  {
> -	struct rtd1625_gpio *data = irq_data_get_irq_chip_data(d);
> +	struct gpio_regmap *gpio_reg = irq_data_get_irq_chip_data(d);
>  
> -	return gpio_regmap_reqres_irq(data->gpio_reg, d->hwirq);
> +	return gpio_regmap_reqres_irq(gpio_reg, d->hwirq);

For the sake of consistency and following documentation examples this should also use

	irq_hw_number_t hwirq = irqd_to_hwirq(d);

But I'm fine to defer this to the followup change as your patch is not
a culprit here.

>  }

Ditto for some other calls.

-- 
With Best Regards,
Andy Shevchenko


