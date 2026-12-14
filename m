Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247644;
	b=Adilfx2epD5639be1NSAoVoUNGqLiqqDRM82oZJ2eifBzwLwendAXLm1pkfVn8Dj6kOP
	 y1CQGu5ZyJ1O9IjwgcI5zJecRRn08bwO7pOjiZoK8gHtrVMO8uZxyKc3ZYyHxasAwKUVB
	 eZyynmF4Yx3RA1hzwZeXnulzrAkJeTwB6wZnMe6PQ7/l/L3xj8HK5EJN9P75b7T6bnBRp
	 NgRVvfa4qlYJWfPFLeVNKNRl5SPJPW0bczxJJw4acZg+gr3vdH2PNnAJC+cOEtS6A4as4
	 bG7A5CoApPZoo64o0391Y5zsp+uvbKhKd7o5CSPsL/vxc+Reh8Txs2foqSue1RU8dQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247644;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=CNLKKefv7IDnWLAauOuJD6T1Eye5OJFty+HRpRTr9Uc=;
	b=w+euEWACvifNkSrQH7fszCu+AzW4NoZ4R/lykD/OXihKWhKRFAORp/CzO9ywd1vQDr+C
	 TrJT6O2TPsZJwY4d5Uxkf5nKz4VaKlNfzLqmvt2DGyHy6G92Rf9VR8lRbFRQDS4bOOzm9
	 kIWPQ9/7PC+/OOt4g5NLCj9ucNYS8WUrxTFFt3AByU2lt9y+LGGE4La4igMf+M9KMXysE
	 9kUpLJnDk/k/6hwrUQSV7B2rmcTnpiB9+vQ7o5qixFZC0Mik4c8N6fr1h7/gl6Zj1NrxT
	 VkCJnAuEnz9OOYx1jnocqCcNO2v2CGBOM/6f+h7DWe2i9qP+I6iR3D4Sy0iAkmBcvcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Bb7hPqSi;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB4A5606A68E
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 11:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB4A5606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Bb7hPqSi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797247644; x=1828783644;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=9Q+kGG2PL9WhtGkZ0MMCYmcRHIgYBCI2zFgAaRwh60A=;
  b=Bb7hPqSiZLuKW3T6S6Ge0zdGIKQdb+4mEmOQkVZXcqDH+a0f1L7cJeWE
   RNLOlPTYb4OyhQyocddiTps6Zey+cyp18kanv5+DtsPNg81HRjfSuVGnz
   UO0OJojvReotpbsJLLNSyNoh3FMg6FiC7ceFIb9DZeqTHcfPUz2Mg5JIW
   opairR4ez/rajYf1EavfX6XW2DkQt4CaOFI/qUYk+6Nh7T2g66dXsvqm5
   zuGht8QFXFqAnM763BAfHEzuTqbGgyf6baF9MvjFgZioTqeIUNPyrs6yG
   eyvSqf39MlNHL7q1H01lI4GD7sHR0P4GpPvIumBTA4FjL0sdHT4451H4M
   g==;
X-CSE-ConnectionGUID: OiC+foRrSHuOgIVaeuES9Q==
X-CSE-MsgGUID: pYvq2/aaRliJDy9lqZPRrg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="578392"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="578392"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:27:24 -0800
X-CSE-ConnectionGUID: /lu2ZsUEQJWn3Oe+i3X8rA==
X-CSE-MsgGUID: 7m/qIp2vRDe4QVpIXYeoDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="17216199"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:27:19 -0800
Date: Mon, 14 Dec 2026 13:27:17 +0200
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
Subject: Re: [PATCH v4 05/14] gpio: axiado-sgpio: create the IRQ domain from
 the gpio-regmap callback
Message-ID: <ax_SlR1pW8Y2Yzvh@ashevche-desk.local>
References: <20261214093925.367529-1-mwalle@kernel.org>
 <20261214093925.367529-6-mwalle@kernel.org>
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
In-Reply-To: <20261214093925.367529-6-mwalle@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 14, 2026 at 10:39:13AM +0100, Michael Walle wrote:
> Use the new .create_irq_domain() to actually create the domain. This
> way, there is no window where a NULL pointer could be dereferenced in
> the irq callbacks.
> 
> Switch the irq host_data to the gpio_regmap pointer because it will
> already be needed in the irq domain callbacks. Otherwise, the
> .create_irq_domain() callback would have to set the sgpio->gpio pointer
> which looks odd.
> 
> Don't use device managed resources anymore. Instead use the new
> .remove_irq_domain() callback. The driver didn't dispose any of the IRQ
> mappings before, although irq_domain_remove() mandates that. Thus add
> that to this callback, too.

Same comment here, but again, not required to address it here.

-- 
With Best Regards,
Andy Shevchenko


