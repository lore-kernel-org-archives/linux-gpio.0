Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059391;
	b=gpRK68ryM8tjajkvixC4AvmpSUSQhm8fOCx8ueracpJne0hqqBqatnibDjQSHGEwDmIU
	 EdwgM6qXg1fXfDECBNud/sOITrttqyTgG3/UGi27MsUga5THfusJQYO5eP0GnXHqSJ7ZV
	 I9tjUG87A0Tm/qsip863fq7seWBgGpqu9LNWez5tYJzpcdgGd47F9v/s8J+ue8+JQPgSm
	 THWTX5/lNIFIRAus04UGJl/y12RF6O84HaaqqzEaIbi8XHAup3hDRoV7UTLLR8orksNQM
	 9p6K0NfD6LLXqN2MbaHS31TLwJsthSL0yNzsZe0o2dZ0CaTZvCCtIiUMHqis+g8oCWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059391;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=hKN5amsDxRBpHapOG7pJnMlvIT23UF9yLIYGBAzsaA8=;
	b=EgcI2AmstH5yLFn8fP813+gDkBGp59uV5lRq2QlIV7vHlHBsOdVceAMhsTzPnKZI5uKW
	 pg9MYmlOaD/mGGNcET0DlqAfxAlT6OTpDqf+ywGE7+OxpEXdH8nIIZrJBX3tu3OF4+0OW
	 BIhUCCbGNtdymltE2L2fALR0c3wzfEmcAhcv3pib6qsTp86bNxbn8OB7WbhJzOZeCoJHX
	 X8Rs+v32+VeRsnkgovAM/oogARprAbzOsJGX3jADil3h98ZbbTYnP6mzzAWPQ+0OqItmt
	 M/pPjVMpGBhakQ0XLfo72gJleB7tVJsCN8TltZI2sKCuyGRg6YJ5lBSD5CBhFITHVAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jaa1IuBg;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A7C606A327;
	Mon, 30 Nov 2026 17:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19A7C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jaa1IuBg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796059391; x=1827595391;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=hKN5amsDxRBpHapOG7pJnMlvIT23UF9yLIYGBAzsaA8=;
  b=Jaa1IuBgOPmoAbNJhrG6W17HysO8lSwc0nayqoalR4tp4o3eMquBIw+d
   1wTd2yK3EVgU1Tz4UmRSlW4sAQL+pFY8V1zaLV/iuRmnvCmLZyz/jzmeg
   AO/OxYi6ivixjy78rTHPzxvNZiCNuLEpgmuMP/SrfkIM/8quKpxT6FUzs
   Xt00eF4YUfV9+ODlhtvkHzKIMo+sksAcAdtznbqY/rh4owfqfsd2OKsr2
   R1a1rCHQ4uF3MHr/3gUY+qT5pG/IEvMB9FfCXi9JrDfDJ1/WaJcfJRZMP
   61mAwl2pfGt6oCf3eGoLBMMXQW3K4CnvH5m+0KiFAZiL16jXy1rhdzNEc
   w==;
X-CSE-ConnectionGUID: A3GPMf/kSvWJwSGROJbiRw==
X-CSE-MsgGUID: /XCv+Y4nQSGIWQMI3K+MOg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4807401"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4807401"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:23:10 -0800
X-CSE-ConnectionGUID: rKhxRReFTeuOsggj7jWCrg==
X-CSE-MsgGUID: lpSTDdCgQbmr6Y7kCSxeqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="12860272"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.117])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:23:08 -0800
Date: Mon, 30 Nov 2026 19:23:05 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Gary Wang <is0124@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Thomas Richard <thomas.richard@bootlin.com>,
	Daniele Cleri <danielecleri@aaeon.eu>,
	JunYingLai <junyinglai@aaeon.com.tw>,
	Louis Chen <louischen@aaeon.com.tw>,
	BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/5] pinctrl: alderlake: add some groups and functions
 for INTC1057
Message-ID: <aw2w-bvtadKtZfnO@ashevche-desk.local>
References: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
 <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-2-2ca1440b4e5c@gmail.com>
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
In-Reply-To: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-2-2ca1440b4e5c@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Nov 30, 2026 at 07:25:35PM +0800, Gary Wang wrote:
> Add ish_i2c0,ish_i2c1,i2c0,i2c1,pwm0,uart0,ish_spi pin groups & functions

Does ISH have a single SPI interface?

> in adln_soc_data for device id INTC1057. The pinctrl-upboard driver set
> the correct pin function corresponding to these data.

Note, I'm going to apply the rest two patches, this needs a clarification.

-- 
With Best Regards,
Andy Shevchenko


