Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638403;
	b=lZYL/qBfAuoFlv2toIz32CQPyRSkQfta52ECdZwfTjCFdZ8tiulcZhg8dr0aAc2+nkIr
	 B3KyNNrP/HdmB3j06mcI7Cz5OvoxjFgIFx02y1Fmg0R2NZii4WiMC4vajbApyS7n/ZTNn
	 NmFi9XYNI4qbamxNG3Po94Gy0a9e+nPYU+ZnJbQpoIAQYGXiumEg4/3cDWI+We/sW/tGO
	 ESPOeYh/25lmA1MOO+IqR+/LYZcxR0Jbs9OU7HK4eYi+lS/hOIspow7MP8bKjgrpwt7Pz
	 u+eNaqC/vm29ffmed24lSQ60t6vvGafTbOvMkKxTbeIUkN2cYoH5WWs0sEA6J6lmQOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638403;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=hpVKaDYIo1iE0XvkxCjeojRkJTneI28dVg+++La3lS0=;
	b=LZjDnjLdg2jcw7PWSCc4sM5itkRpXjRi5AtTuBGcA0s+WgZoKe6uF0V3bXEg05zUp9Z4
	 D60Zsk9Oa2BOitLEoiipcagxY576fYsjnBy6zsYB8z8POpFBHLnkTHAfnFnu0ZCV/se7m
	 WyfamTzBgLwq8VmAYMMuDs11qYoFa7i+lTYvWiAXVEL2SJasTiEmqq7mePglCmgCOTLTT
	 MdzRUi6eqnwDdKtupDG50PvwzBLlFn5cnNUx2/lm+2mKtX2aNUAnxFfCf94/11shL9Zhh
	 ZcM/VdJnOxMsFU16SsygJdluakJ3tZXf0uuF7f/DbJj9XpWq6izM9ZdFeY9hX86ywvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WKa5TNK0;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD6C606A326
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 10:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AD6C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WKa5TNK0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796638404; x=1828174404;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=hpVKaDYIo1iE0XvkxCjeojRkJTneI28dVg+++La3lS0=;
  b=WKa5TNK0K4AZ8yigBI4HAF6iv0p+/tdqffoQ+9PKOvxYNJIQJI0E4pfu
   si9dMsFRw1xdQ1SChmZNSZbqacK8hFhaBHXzxRQbjlck5ldYYwuu83XIi
   fc9j0yY6QMEvVXji6EVxoi3EW2/aZItv/9Bmm/7vTv1SfjTrWA1N/4Xl2
   OJQ0A2xTlrdBAQTMkX0L00rSURwwBY8248M2yr9KgChI/Tf+WEVDzYHwQ
   dy6ad439v+BK5fuiFIEl7pOtnZcWqbDpjm69lgjM/qDoUhCXShU9PIPLA
   JI3kIOPDyld5HKPjgRXqB7c6aR7XrpukgVrOsEah+jYnt/xOVugDCLiLj
   w==;
X-CSE-ConnectionGUID: CmfVeJzQSsmma+eeMvcOzg==
X-CSE-MsgGUID: UW1YJ8gyQn+GxziyqhqLDg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5553793"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5553793"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:13:23 -0800
X-CSE-ConnectionGUID: 1psDXqlWShenQLupgRef2w==
X-CSE-MsgGUID: UzJIaPncSvK/Y5P/L3txQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15138228"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:13:19 -0800
Date: Mon, 7 Dec 2026 12:13:16 +0200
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
Message-ID: <axaGvCHVJYkf7k-f@ashevche-desk.local>
References: <20261127145232.814492-1-mwalle@kernel.org>
 <20261127145232.814492-2-mwalle@kernel.org>
 <awm7qL5J02ivp_XC@ashevche-desk.local>
 <DN8GXX4639K9.32SWJ70NVKHVD@kernel.org>
 <axFAnZgZ7m7-Tke9@ashevche-desk.local>
 <DNEEA921WU7N.317591BAHCRC7@kernel.org>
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
In-Reply-To: <DNEEA921WU7N.317591BAHCRC7@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 10:32:12AM +0100, Michael Walle wrote:
> On Thu Dec 3, 2026 at 11:12 AM CET, Andy Shevchenko wrote:
> > On Mon, Nov 30, 2026 at 11:21:09AM +0100, Michael Walle wrote:
> >> On Fri Nov 27, 2026 at 6:19 PM CET, Andy Shevchenko wrote:

...

> >> >>  	/* if not set, assume there is only one register */
> >> >
> >> > ^^^ Seems like the comment lacks of an adjustment.
> >> 
> >> No sure what you mean. If ngpio_per_reg is not set, it's still
> >> assumed there is only one register. Regardless what ngpio is now
> >> initialized with. Or do I miss something?
> >
> > But can one register be longer say 32- or 64-bit?
> 
> It can only be "unsigned int" because we are bound to that by
> regmap. Thus I still think the comment is correct.

Okay, let's go with it as is!

> >> >>  	gpio->ngpio_per_reg = config->ngpio_per_reg;
> >> >>  	if (!gpio->ngpio_per_reg)
> >> >> -		gpio->ngpio_per_reg = config->ngpio;
> >> >> +		gpio->ngpio_per_reg = chip->ngpio;

-- 
With Best Regards,
Andy Shevchenko


