Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472080;
	b=VCA2oW3gWWTk50nzbtTINjKl41Aq5Lyf+mGT3n74RDToiINTc7cIFeTqndn8wEjX3sE8
	 BqmEyULmCFifI9fXBH4xPxbIIcoN452YrcLetHqURTTV8gVBDdWAbFgr+35WUKCbupuNS
	 xUG7fkgsYYCcM3kks6vbDUcNY5yMhWn2QR7Ar/+2Bf7BB7zbd4ImxFAR3R/cFyKnWcNZA
	 /t3SsWNPsZmXg4uSxPgww63VIozvI9B18ENNVBNLEXqMSBVFTeTsSDNmd/O2DJ9mHL65Y
	 2Lkn8LrFb8NE/k71klkLKrOrkEUjvgDJa/mQerLuUITEg2oU5wxMlEMgwa8jP1fmx+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472080;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=fRLZzBcSpdz/yQ7CwEKgYt03oyitFfvpjdVS2qc8scs=;
	b=uo5/oT218S9vAtH5lRHDWMIUtiPJ2mX/3mdmgJoMDCwU25k1K0xW5leNDndH1+2epIzK
	 QRqbZQ2iMQvNk6K066+WYR8HBSEMcQFEWrhOS8qZ7j1YKEY+Lp1FBW2MLP3a3A5AvLKxZ
	 xPk9cY2zHhH7pblIiK6oCVQN4/5gm6dVw/WVEKaVAXoQYL6Ut7NFlQR3yxmCyJrbim4jF
	 x5xiLgfkt3Is5YDJFiieHhY8jU+fYM9zu5z5WvpBbyiGhHcULY1tgTCPIcs8oXn3tqCIW
	 kRrVseXeObsE6gQvR+ftZz/4wteC0R4Sej8K4gGcynX8h4hRNDluAnjg+hQF25DnUJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ed3GWRNB;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20610606A681;
	Sat,  5 Dec 2026 12:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20610606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ed3GWRNB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796472080; x=1828008080;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=fRLZzBcSpdz/yQ7CwEKgYt03oyitFfvpjdVS2qc8scs=;
  b=ed3GWRNBAKEDrNUeQEMFKbCF/IfUg/TYT0PgbJaA+U7YOB+m2K1FPwxI
   zq4SQ6HYp2PdncMNNh0+pbOsDpM0tLVxZuJMbubFlf8Pov7eVCC8Fi7SS
   CTvXN8Pg7b5h1wqyxq7Tig6vwqfCSgwRtfXADvhuHfx9zRvK2U3iik2b7
   lqpfOoE/htQtM4kes8CJkE9DgmBKsosGxxNEcR9jUvJxudnbjlvH4N03y
   dyatlUOYx3epzHWSleVgMdjKZX3m0jsNDITAPQIdU/ZwI36stXW+2AEx+
   vttPtDLnBkd7a92CMAfHg10ggLlAaAJ8dlA+aALYcbYSRppMZoWTrz1k/
   g==;
X-CSE-ConnectionGUID: T1TsBkpERHK0PRjxCLEoiw==
X-CSE-MsgGUID: fGd/bFdqSRSH/zrmXn1y6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5328095"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5328095"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 04:01:19 -0800
X-CSE-ConnectionGUID: pDIj4wTcSNW0sSs4EXwNkw==
X-CSE-MsgGUID: IHp9S+2+SienM6zNjrjREA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14182737"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.126])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 04:01:15 -0800
Date: Sat, 5 Dec 2026 14:01:12 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Support Opensource <support.opensource@diasemi.com>,
	Linus Walleij <linusw@kernel.org>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Laxman Dewangan <ldewangan@nvidia.com>,
	Richard Fitzgerald <rf@opensource.cirrus.com>,
	Lee Jones <lee@kernel.org>, Joseph Chen <chenjh@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Herve Codina <herve.codina@bootlin.com>,
	Christophe Leroy <chleroy@kernel.org>,
	David Rhodes <david.rhodes@cirrus.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Nikita Shubin <nikita.shubin@maquefel.me>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org,
	linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 01/12] pinctrl: devicetree: Factor out
 dt_find_controller() helper
Message-ID: <axP9CAK_0k6GAOye@ashevche-desk.local>
References: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
 <20261204-pinctrl-fwnode-fix-v1-1-8589cbd35fb2@gmail.com>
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
In-Reply-To: <20261204-pinctrl-fwnode-fix-v1-1-8589cbd35fb2@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 10:38:29PM -0800, Dmitry Torokhov wrote:
> Move the ancestor walk that locates the pin controller for a DT
> configuration node out of dt_to_map_one_config() into a new
> dt_find_controller() helper using __free(device_node) to manage the
> device node reference across all exit paths. Return an ERR_PTR() on
> lookup failure, NULL when skipping a self-referenced hog, or the matched
> controller pointer, eliminating the magic return value of 1 between
> dt_to_map_one_config() and pinctrl_dt_to_map().
> 
> No functional change intended.

Is it just for keeping exit paths unified in terms of device node references?
I think the commit message needs more elaboration on "why?".

...

> +static int dt_to_map_one_config(struct pinctrl *p,
> +				struct pinctrl_dev *hog_pctldev,
> +				const char *statename,
> +				struct device_node *np_config)
> +{
> +	struct pinctrl_dev *pctldev;
> +	const struct pinctrl_ops *ops;
> +	int ret;
> +	struct pinctrl_map *map;
> +	unsigned int num_maps;

Make it reversed xmas tree order, please.

> +	pctldev = dt_find_controller(p, hog_pctldev, np_config);
> +	if (IS_ERR(pctldev))
> +		return PTR_ERR(pctldev);
> +	if (!pctldev)
> +		return 0;

-- 
With Best Regards,
Andy Shevchenko


