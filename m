Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045261;
	b=sYCSH3qNDscVVA/HQ/WPA7HUzazuO/TQbrtaCtNm5pRKolQ0l7bW/HufcJRagDSu8tXH
	 EB09vo5Fr2qgs3A+eAzkv1qTwNN2mXjdcGZ0BiXbzWt1HAl07gmUQQVKzSMN6Ey0Lz6Z7
	 0BlEap2yJtbUGbKlM9GfBAeaCo4ynwC8vsuR1PVpYjTVEZWu/+MQcM3YL7DbrvMl6y5jL
	 Y9bA2f4Anj4vpPSunc/5mSKHV6dWfyiXIb3RZrZjTQIyBDh3mFAsq2ZJh0SUcqtH4udII
	 vNX6Mis7l6Vi1i/P/bHC/CQW4w1+UDyCHmdpJANGrn5rtusX6lXrVpftHJrYPtJW6BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045261;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=s4jiG0VDE43pFybRggVYuZZQQh09C/CtusGSiGRqKPk=;
	b=EX9Cla3Y514wnggSBPxSCmik1IxGNz2d55GvB/CYdX40Zo6SplzeLAC4kx22XfxlGCWB
	 sWavzxDr/GDxQuOtj5gUdsM0nE9ileLvvRyEv5DZFzB4m2W8Ta/xngApJ1wXJmuumIsYv
	 n1FTwpTCW/6a2CnsNHETzzlYctkd6g+xy2iCUpAohOMnDbi2ok2y7DCCJAfakXR8tOHlx
	 oaKpUjTmG+cGOZ+iXRQ+8b7NKGFyMQjH5yA6mKOVZjexE8CDS1H05sCQHLvvYbuzR2hpT
	 Vkox/29kwbLfb8GCLXfhSGwNOAENrzkPDAr/b8pqlwhNzOyl11GNhl5oGMudAgqbCGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=URL5VGd6;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB3CA606A31A
	for <linux-gpio@vger.kernel.org>; Wed, 23 Dec 2026 17:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB3CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=URL5VGd6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798045260; x=1829581260;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=s4jiG0VDE43pFybRggVYuZZQQh09C/CtusGSiGRqKPk=;
  b=URL5VGd6tLolxZpZiWC2Y3JPp40l4YaPZ7ENMSyoIRhkiqhxRSGcQeOJ
   eUf+dQHmkxYwOhYuB1IUnK0En3Tn+UZxvAKyS9Gx7kWd4aAKv9/uBRAd7
   nVajG0Arn5rY7pNSXwAZoSEWCbTkJSNkPfG8TZsDArtunv63rS8l3o3iL
   Ul2J8SUvN0+LkgXvlwaxfx4jxRR0t0k458kS9YrZlmyvV1/MTKeeysDJU
   RM7DdTWQXwfneQGZLBzz2faBcWlcbjlsA8fxLWABEwWy+jLy5LXMO0N5G
   QgdwiA/EpCIf+UjcgI3vVFdmr3CQbfWrsDqNXqZP2JrGzYQoR6UdfuT4E
   Q==;
X-CSE-ConnectionGUID: rji0XxRjS1OqfIqZchGwqQ==
X-CSE-MsgGUID: J/IIw+JaTr2DY0puOszh+A==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7101044"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7101044"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 09:00:59 -0800
X-CSE-ConnectionGUID: C+3KsGqJTMqTc4phwBAklg==
X-CSE-MsgGUID: eaNJTrHRTrK7nma1Y8OT+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="16170854"
Received: from zzombora-mobl1 (HELO localhost) ([10.245.244.189])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 09:00:57 -0800
Date: Wed, 23 Dec 2026 19:00:55 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Javier MV <javiermv@gmail.com>, correctmost <cmlists@sent.com>
Cc: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v1] pinctrl: intel: Quirk for the pins used as GpioInt()
 in Direct IRQ mode
Message-ID: <ayv-R0JAFq838A_K@ashevche-desk.local>
References: <20261223162349.3521134-1-heikki.krogerus@linux.intel.com>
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
In-Reply-To: <20261223162349.3521134-1-heikki.krogerus@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 23, 2026 at 05:23:49PM +0100, Heikki Krogerus wrote:
> The Direct IRQ mode can be cleared up front for the GPIO pins that are
> referenced in the ACPI GpioInt() resources simply by finding them
> during probe. That will stop the interrupt storm caused by the GPIO pin
> being routed to an IOxAPIC line (that's what the Direct IRQ mode
> means) used by other devices. This way the interrupt storm will stop
> even when there is no consumer (driver) for the GpioInt().
> 
> Other GPIO pins in Direct IRQ mode are not affected.

...

>  drivers/pinctrl/intel/pinctrl-intel.c | 130 ++++++++++++++++++++++++--
>  drivers/pinctrl/intel/pinctrl-intel.h |   1 +
>  2 files changed, 124 insertions(+), 7 deletions(-)

It's all nice, but it won't work. As I explained (you can read what Javier
posted with his experiments) it's too late in the boot sequence. But if you
want to be sure, ask Javier to test this one.

-- 
With Best Regards,
Andy Shevchenko


