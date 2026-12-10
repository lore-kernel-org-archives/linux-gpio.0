Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914244;
	b=HezDo2Q273GcMUL3XzFxqEkC1nldQTzpcFGqGkWET8hKUnrS7G80Q9p1e1SeAzkUL+kC
	 4gtDjdID2pikJigu/HkhQdFDE0zq4Ao9Zd+3zNPCKYZ7Jhzzy1f05RuiFcRM0XBchyKtJ
	 RDZpG9MGFuwaUFyrHQV+DxFjQIZRPso5RoatoNNj/IFPo8MapA0YY0zJbQIH2jzPLNfi0
	 lN0iYpYj9ClybL8OZTUcfe89js3y99CA3BHvNfvUOrjOaKniUaYSsEfvRw/39hLvsWaof
	 u6vsOOnPE2y3+fhvLHbEi/7rLlQQAyg0P6AIFDxYnLz0F1Mi/OHuls37P1vJakKn8Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914244;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=pon5X6uor8SSIfVPh5fnLLXJLRv/NY7lIyfJ9CMncJg=;
	b=D5w2r1iqBgUVvNnZq2Ye1iDrI9EHhaHTsC+soFdATq/3xkYRLkLBwBps6BGh0m5CQXuF
	 MFsUAt+OHVYDWWr9wA9iIdjVsjbjBjZ4dMazE1JgEPF36xpI2Nm5/8Z97F0KE69AMvWba
	 o6LtyqUJ3aeSEZVv99M9OBtDRFJndNy12VBK61XaYkl2nylkQKFBE6/AG1f2oeshd6Cc5
	 q6f/RKkwhY38YwAta3OHnwvd3RPVkvSv9hj3DSdBzleXx6iYg0pk6iksUNAFOVhmPI4uU
	 KTfvrgRChG8lHYb2KK02j5oMxRmkQd4/3xK1R9qClvo36l1Uuzb8VDFjoo6sbV1R1+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fVHel3sW;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6124F606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 14:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6124F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fVHel3sW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796914245; x=1828450245;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=pon5X6uor8SSIfVPh5fnLLXJLRv/NY7lIyfJ9CMncJg=;
  b=fVHel3sWcU4pRCQ9H4OONqH3S3b1CUiadlEjGq/morUbid05XrsKdC9M
   Ie/PGtWh0BlwD/s3cxLqn0KvZFsowIRM8Uj7ofu+O1UpXRYtLusNzPcgE
   HI9VNwtjPnDh6yXAAQB/sDmSAYT5VeT0tbGo6v1ztfgyyymEBpuLUYeJu
   WL4N1UmjbHEr7OMO1mgT3mJVFghS4LARKtI/qIEGDGlEPpd/xZpxkeZM2
   uzFLk1Pw+OHRkbIATJ9RjJhM6mHchcBf+DLALcqotQw+iG8jij5veEz4J
   lLImHA6QAH990MbyadSpebwlITanqSDYCn36VyRkip2mMmj2wJEjKcgdQ
   g==;
X-CSE-ConnectionGUID: RxutXSSNRNeF06yDDrl9cw==
X-CSE-MsgGUID: U6i8gDOiRIu8P74MqyzNsw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5859632"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5859632"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:50:44 -0800
X-CSE-ConnectionGUID: sTTW1rzYQXSEAHbzwyTZRg==
X-CSE-MsgGUID: TBR+EIwbQP2xgX1CCQTcfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15555623"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:50:41 -0800
Date: Thu, 10 Dec 2026 16:50:38 +0200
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
Subject: Re: [PATCH v3 06/14] gpio: regmap: add helpers to add a regmap-irq
 chip
Message-ID: <axq8Pr82pi6mn34v@ashevche-desk.local>
References: <20261209155314.2686390-1-mwalle@kernel.org>
 <20261209155314.2686390-7-mwalle@kernel.org>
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
In-Reply-To: <20261209155314.2686390-7-mwalle@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 04:53:04PM +0100, Michael Walle wrote:
> The most common use-case is to use regmap-irq together with gpio-regmap.
> To make life easier for that and to avoid code duplication, add helpers
> to create and attach a regmap-irq domain. These helpers are intended to
> be called by the new .create_irq_domain() callback.
> 
> gpio_regmap_add_irq_chip() locks the GPIO line while its interrupt is
> requested. This assumes that the hwirq numbers match the GPIO offsets.
> If a driver doesn't follow that, there is one without the locking called
> gpio_regmap_add_irq_chip_nolock().

Not that I'm fan of gpio_regmap_add_irq_chip_nolock() but we may address this
later (if it's possible to address).

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko


