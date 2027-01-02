Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798907137;
	b=1ikSBlAUXfep+7a0agTg7wrWhSR+LK6+mWPK8xrf9tJLwnF7rNndrENyGIQdXKgDKCEz
	 cw2W+4MLjSAm0Z7SVQlbiv5maycvGj3ljgYy22haWHYRImEQ2fB2RMKwa4hLOuYWJX3Em
	 sWIzYilS7aywTalMzWw/x3LDDnyaJSCSurvvhAl8+cSGoAyjAsl+KGY6YMsThQSyDw6Lp
	 uwwCWykB38jWY0fcM07pEBgDOVWrBbRKbtuZouH3BR0xtcPSci7zwHKy+0tDJiTtERTPd
	 4EiFwo+IugjW79fcFeYBNtqPqHQUR8nYg/cGgYrabKVyyZ2CBTbgqHPy6L4elNFdRGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798907137;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=9ToAsmOD4kySarPo+7rdXrKMRXVsrAyWr+TXBbaV3Uw=;
	b=WO0C9zBs49NIARsgOKu1y+ImRkNSolLbhy+BrhSrP8YNLNDYwNzIgu7P1u6ltGtEEXRh
	 bJhGTQXYph+VOvtfGgbUHtfymM1Vnrfw9Wh6f+Lz90JNmfy8LJTqW4CzCvlePTE/wic6A
	 r5YJXMwMtAmBIoG3uspgM57y7ZIQ2WrbataIYlrUEPtG6f6wTc7/Fh/EuNYFNR2F8hMDR
	 byTkRg3TteIgFuPHOzT4YSLRM37UHJPCOxOTZzOnY2z3iUXZnix74NxTxQ+diIFUe685T
	 QNfW90jSt1zOZd/iJLStkt3HaTOmbK++qlPnMct0yUaNOmI/ru2WPIkoZPzZHA39t7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DXbfhd8s;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8503606A31F;
	Sat,  2 Jan 2027 16:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8503606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DXbfhd8s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798907136; x=1830443136;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=9ToAsmOD4kySarPo+7rdXrKMRXVsrAyWr+TXBbaV3Uw=;
  b=DXbfhd8s9/a8BYQ2i3mc+R7jK3Ub4wGc8OdqpDrIKcCT+rtdlIP6lv2i
   uKgcZtMnyCsh95z/7i/8tRiKaiQirarrDmSCFPPGvZ/NX9PU23Lvyytds
   szAPyeB3aPojSqMBRLiaSlqYZWNYWMfGefZO9K/6S6g5Ex/yNnxg9OyfX
   ma5Um7rTMRjXw28l5wJ14mL2QTxRDxfozBZngb2FEkuW1vtUG9/itSlwj
   zk1n45CdAbVMFKzTl1hOcgsech5ux5G5vRS0d8j10DxXNBSz3MpsLFeT/
   wz8ISWAz2v/cYyxmUfplhCMOYA8B1DpBoyU5cxCLJ/NHYWfX1qeovGUAY
   Q==;
X-CSE-ConnectionGUID: x+YFARz5S+uGPUemFqJkOg==
X-CSE-MsgGUID: sP857wj/SGCNHNkRohjtFw==
X-IronPort-AV: E=McAfee;i="6800,10657,12013"; a="7613792"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7613792"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 08:25:35 -0800
X-CSE-ConnectionGUID: 4OwfTQuNS4Gt8D2Vxt9LEQ==
X-CSE-MsgGUID: cJJS5kmMSM26T9xVEDGWcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="21926779"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.232])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 08:25:25 -0800
Date: Sat, 2 Jan 2027 18:25:22 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	linux-pwm@vger.kernel.org, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org, Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Vincent Whitchurch <vincent.whitchurch@axis.com>,
	Stefan Wahren <wahrenst@gmx.net>, Andy Shevchenko <andy@kernel.org>,
	Sean Young <sean@mess.org>, stable@vger.kernel.org
Subject: Re: [PATCH v2] pwm: gpio: Set the GPIO direction in .request(), not
 in .apply()
Message-ID: <azkk8p0_4uwnOeFF@ashevche-desk.local>
References: <20270101223855.800667-1-sashal@kernel.org>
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
In-Reply-To: <20270101223855.800667-1-sashal@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Jan 01, 2027 at 05:38:55PM -0500, Sasha Levin wrote:
> pwm_gpio_apply() calls gpiod_direction_output(), which can sleep:
> gpiolib also sets the drive mode of the pin, and that takes mutexes in
> the pin control core if the GPIO chip uses gpiochip_generic_config().
> But the PWM chip is marked as atomic, so the PWM core calls .apply()
> with a spinlock held, and pwm-ir-tx calls it from a hrtimer. Enabling
> the PWM through sysfs on pinctrl-bcm2835 (QEMU's Raspberry Pi 3) gives
> 
>   BUG: sleeping function called from invalid context at kernel/locking/mutex.c:623
>   in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 1, name: init
>   [...]
>   Call trace:
>    [...]
>    __mutex_lock+0x5c/0xc20
>    mutex_lock_nested+0x20/0x28
>    pinctrl_get_device_gpio_range+0x38/0xe8
>    pinctrl_gpio_set_config+0x30/0xa8
>    gpiochip_generic_config+0x20/0x30
>    gpio_do_set_config+0xe4/0x170
>    gpiod_direction_output_nonotify+0x64/0x1c4
>    gpiod_direction_output+0x2c/0x74
>    pwm_gpio_apply+0x74/0x1a8
>    __pwm_apply+0x130/0x2ec
>    pwm_apply_might_sleep+0x48/0x84
>    enable_store+0x80/0xb4
>    [...]
> 
> If the mutex is contended, the task schedules with the spinlock held,
> which can hang the machine.
> 
> Set the direction in .request(), which may sleep, and only set the value
> in .apply(). The probe function already refuses GPIO chips that are
> marked as sleeping, so the PWM chip can stay atomic.
> 
> The pin now becomes an output at the request, and an error fails the
> request, not the enable. The polarity isn't known yet, so the pin is
> set to the level that is read, or to logical 0 if it can't be read,
> until the first state change (with pwm-ir-tx, the first transmission).
> 
> Found while analysing a report from slockdep, a static lock-order checker.

>  struct pwm_gpio {
>  	struct hrtimer gpio_timer;
>  	struct gpio_desc *gpio;
> +	bool is_output;
>  	struct pwm_state state;
>  	struct pwm_state next_state;

With `pahole` you can prove that the best location for the new member is
elsewhere, id est at the end. Yes, I understand your wish to group the GPIO
fields, but the naming of the variable still odd.

TL;DR: I would name it gpio_is_output and move to the end. Or even better name
it 'direction' as there is already 'level' member.

-- 
With Best Regards,
Andy Shevchenko


