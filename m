Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596591;
	b=Y1yboiCQYWFDO9LI0YlAdjUbgM1IrypZyVrWW0OmvREz7I0v2BaWNrHqDIJJ4ZZDZEv0
	 mDsaOnoZ+/bR7ilDJz6nwiE3zL2Z+0C/cTI80pTvF545r06aVyW5Ki6GlU9QnaPzJBSur
	 RE5fpCYBG4qNGqpsTzTjsfn+HCZeSpH15RLQNVCU5mXGt1sHp/puOm4iPKmwlMI5xmCIy
	 gJR7fWeDZv0RF+mVWi073qPEHKResxzpZyOUMw9jwa04afg1ctfIiRF3rdwGbLhbV+USe
	 iGn/1LJp6foyRN99iFriAzUy1XKFQGv0h/moCdg2Upnq466BwklfHqfYWh60J7wp9MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596591;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=NVN3iiJGnsy0hAF4rC5SdM5XBFpcOcR97QdujiaR7GI=;
	b=wzlrCAeD2FeoiUHURa8UxY6akD7haJwT7OSb7jl09AP6apvJR6jC+Lz4K/zFali2is7Q
	 g45sFPfl82QANZpyJD+7EZG7ZAZa0SH25ZvH20/gOVI5WLAsTMjnWQnze90ucIt2Jitjy
	 QcMXoFhBr1NxpW1ityZQrNKzlwwvsYGJRPApPVPxsEQFHem5DDznTxNLzxM6ogZl9+MzU
	 p+LnMdeg5dYe+Pe4+B0W9lwTPt8c97eIXZTqT1IKyoXGkQgRczaUmbIPNMJTZsBa+XnlB
	 D9yEdP/1YcB5nSXJ4NRUclkOvtPHwU2qI978jmdt9tNKY+02glH7fD7ynAOzbmgZInA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mvHjqXPS;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80EB3606A32D
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 12:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80EB3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mvHjqXPS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797596591; x=1829132591;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=iOKYfJ8yBcxRGblqMBigcTCreXnll9DeeUPWC728zbQ=;
  b=mvHjqXPSKpLqd9GqG+EULzP3X3C+WAMqzujJ/22hNA7A0lkgUmY7xEfV
   PBwqitHC1gFRG6Xb6O7u5GMeDHyjm5tazlYussP3X02B0wItS4ZTVDYNT
   3tkKF9kucBj6l+WPPB7uSzxLsZA4xbxaf14qa2ieVLhRurIgLczD0sd08
   16CVZIlCvtM45quYX52/ZUONJZGyKJ5NaKYnmPmqtaZg3vNLpUwn+eqh9
   k+0lSGPD0zFySQNuHrFUNPYIVXYtTX/2MPo2ZhMaeDBu8C/lrfLHGnDOT
   yKVVY67ntG+6ymqR9Smm+v4hDe3MTnOnLJIt4PKg/S2V1peN9ZMmfVDpV
   w==;
X-CSE-ConnectionGUID: tTvXoK2ZSiGF4IOycScIlg==
X-CSE-MsgGUID: xQf6J29cQ7iunchgvoACQw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="1512811"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1512811"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:23:10 -0800
X-CSE-ConnectionGUID: 29Wgk4UzReeXWMvWl8q9aw==
X-CSE-MsgGUID: HS0vY7bUTzW+L9WaETnfPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19961722"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:23:08 -0800
Date: Fri, 18 Dec 2026 14:23:04 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: tim_tang@lecomputing.com
Cc: Hoan Tran <hoan@os.amperecomputing.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, Lumin_Liu@lecomputing.com,
	braden_zhang@lecomputing.com, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v2] GPIO: dwapb: Fix IRQ setup for ACPI devices with
 several interrupts
Message-ID: <ayUlqE72ywc9pt24@ashevche-desk.local>
References: <20261218-gpio-v2-1-7cd28bddc197@lecomputing.com>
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
In-Reply-To: <20261218-gpio-v2-1-7cd28bddc197@lecomputing.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 18, 2026 at 11:48:39AM +0800, Tim Tang via B4 Relay wrote:

Slow down, there is no rush. And now for the unknown reason you capitalised
GPIO. What did make you to do that?

> Since commit c1b291e96a6d ("gpio: dwapb: Unify ACPI enumeration checks
> in get_irq() and configure_irqs()"), every ACPI-enumerated DesignWare
> GPIO controller is assumed to have a single parental IRQ that may be
> shared with other devices. Only the first interrupt is requested, with
> IRQF_SHARED and dwapb_irq_handler_mfd(), and any other one is ignored.
> 
> This does not hold for all platforms. The DW_apb_gpio IP can be
> configured with a dedicated interrupt output per Port A GPIO (see the
> GPIO_INTR_IO parameter in the databook), and the firmware then
> describes them as several Interrupt() resources in _CRS. The driver
> already collects all of them in dwapb_get_irq(), and the non-ACPI path
> installs a chained handler on each of them, but on ACPI the remaining
> ones are never requested. The GPIOs behind them can be configured as
> interrupt sources and gpiod_to_irq() succeeds, but their parental
> interrupts are never enabled, so the events are not delivered.
> 
> Handle the interrupt as shared only when a single one is provided,
> which is the case the existing comment describes. When there are
> several, they are dedicated to the GPIOs, so use them as the parental
> IRQs the same way as in the non-ACPI case. Platforms that provide a
> single interrupt are not affected.


> Fixes: c1b291e96a6d ("gpio: dwapb: Unify ACPI enumeration checks in get_irq() and configure_irqs()")

The commit message is unclear if there was working configuration before that
commit. As I interpret it there was never working configuration. Also it would
be good to describe more about that platform in the comment block.

> Signed-off-by: Tim Tang <tim_tang@lecomputing.com>
> ---

Explain here what the platform requires that and if it was working or not
before (assuming it's an old hardware).

> Changes in v2:
> - Fix unclosed block comment in dwapb_configure_irqs() (v1 build breakage)
> - Add Fixes: tag for commit c1b291e96a6d
> 
> - Link to v1: https://patch.msgid.link/20261218-gpio-v1-1-4f5d7152e65a@lecomputing.com

...

Code wise LGTM, I would be able to test this later on on the Intel Galileo
platform where this IP is used with ACPI for any regressions.

-- 
With Best Regards,
Andy Shevchenko


