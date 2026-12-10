Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914287;
	b=iH0ey7F1E3Way6kmmlJC2096id2iJFJbEad0kkrEqZsdxU/0rR5QPUVOFzbYO+N41FkK
	 THRzo6JCd+0Hm8jVF2VLCyxwQiSmhhr4meXjVQVnNr8q2/IwQKcFWh3dmExM0bjzFz9Hr
	 5MHmnbmpLdoRmWM7Iqrq6OEAVUWI6X0ihOdAJLvEzqTj4UsZ2kMMhxKIC727VbAd7JiwJ
	 XYPkjqBBsbFNporaNs3SFQiLFDwljeDmwUk1j7F1IC93EVkMia/lHO2loq7bAKXFpbS2k
	 4qk+yuHncXbQEg55RuN92c7dc+kLuT0a67YFie23oLJLxvLEEpn9jCPY5NST0RsBhHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914287;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=8hBPQ47j+7Du8A3LwKdym4IjX8DsfFIZtJo5KXO225E=;
	b=QWqjqqSmBbtMjV2EhNXBL0Vuaa3Ec2I3sN90kpNiftufv48eGm059cBKPyKSC3/GX9Jv
	 Tk40KcLP4NGALR3kiAzyFHmdK77j8+oONbC1oVox1yiuzhyvUoY1ja7nHxVDT7zyU/VPH
	 /zApUl7BrghwhzFuvAt/sBo9VEFb5R8vTRsuqA4cwW2TcWOQ50q6ooEkQ2IgWfBcxjOSA
	 ruG2oNcapKynntMg6Qc9YHUEK/4mpkNRJVjiyu+5RCnS66EC4wugJAzIol6CPHL+OOxa1
	 rM4VqWSiwrKHnhd+N5hKLvPt+nTFy1RqKGjA8lKGNY2ROy42CImVMKbqYRNTKw7Zavw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M8ZcvqdZ;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F7C606A31D
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 14:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52F7C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M8ZcvqdZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796914288; x=1828450288;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=8hBPQ47j+7Du8A3LwKdym4IjX8DsfFIZtJo5KXO225E=;
  b=M8ZcvqdZk32nUfJ5qlxY7algn4pe8y7DQSNKAm/1KnSbmyY5xtx7/uL4
   IagDANHcaqiK/8aHt+z93wQ6ThsGXYlb79ghCeCOu5Q4eaVlZHb8AJBD0
   yE4/exDw9idKUXt3dMIhgtGnOU4n7kwF6wtUh7bFyzPQjrk8Cod9ko67r
   nf4Udoc9lgtTwLnmdtfBoHKlyhfIFrecHjMRhPnHhWwygCjx6/gqdVTCk
   KUOcC/AvB8VChsJj6HZoGiQaKYP7qAZzokV9wk5xtbwngipzN2qF5zFYJ
   2m1sZMVKpZ9ALEk25gmj7SwvvKD4VuR20idODDfNywZT8/hP8W2lHAVT7
   w==;
X-CSE-ConnectionGUID: HNA8s1fGR5Kmj3Q0nNwzug==
X-CSE-MsgGUID: lbt8kXXjRuOvBJwuntZVHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5836168"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5836168"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:51:27 -0800
X-CSE-ConnectionGUID: jPNH0+cbQH6yySCFFu70+w==
X-CSE-MsgGUID: sp1CEq+dTAWq9A93jSJXDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15489715"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:44:24 -0800
Date: Thu, 10 Dec 2026 16:44:21 +0200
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
	linux-arm-kernel@lists.infradead.org, Long Zhao <zl020895@163.com>
Subject: Re: [PATCH v3 03/14] gpio: regmap: add callbacks to handle IRQ
 domains
Message-ID: <axq6xfkuF695Abfe@ashevche-desk.local>
References: <20261209155314.2686390-1-mwalle@kernel.org>
 <20261209155314.2686390-4-mwalle@kernel.org>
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
In-Reply-To: <20261209155314.2686390-4-mwalle@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 04:53:01PM +0100, Michael Walle wrote:
> At the moment, an IRQ domain is attached via config->irq_domain.
> This means, that it has to be created before the gpio_regmap_register()
> call. The callbacks of the IRQ domain might use the gpio_regmap_*_irq()
> functions. Consumers can already use the domain as soon as it is
> created and this creates a small window where the callbacks dereference
> a NULL pointer.
> 
> To fix this, create a new create_irq_domain() callback, that is called
> after the gpio_chip is added.
> 
> Also add a remove_irq_domain() callback, which is called after the
> gpio_chip is removed and before the gpio_regmap is freed. It is supposed
> to dispose the IRQ mappings and remove the domain.
> 
> Also ordering of the resources matter, so we forbid any device managed
> resource handling. Any resources allocated in the create_irq_domain()
> callback has to be freed manually in the remove_irq_domain() callback.

Okay, this contains some temporary stuff, but the series converts all users and
kill it.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko


