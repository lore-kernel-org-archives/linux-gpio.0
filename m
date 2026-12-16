Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410288;
	b=uMTFg1phKAPNOwa7JC6rx/Q2Bmr4Tsqi4D5NzsG9mxukWMr7dkBjkiN/sqmjb9eLyRp/
	 mSiYJWEEIQBnJwiYpxg1vsFXi3TQQEHb8cyl/pw/P4ZHe/AIjiRMn4QfmAso5bwriWEEn
	 osFBCHMRmUIFD9Caynhawgql5l682whvVA8ZKxIZfc9389LoMnFREmVX2Fq/yG0MQdJdj
	 V9i/SPdHv4N+NHXIJFs39C2JNmoPzCX/unIZvyP0sxOrrL094JlNLb7Ox0L1AYWOfeoXD
	 byo/kxX7KypeDGhcrUO2Glx1Gm5SaChhqa9PPupdvRBlbTNSxiZ0AmOWV3BX082QYOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410288;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=cd34yk4v2omI2Sfq8e/fD7ZDrMCqDBG/dpkjt3mlhf0=;
	b=IxMrmcmcd61xlBUlaXgkl5yOoI0+1nHT3HqfCAkpkytfyAruoZtVonTkwJwBThCywp6B
	 1UvnuIKkg7aUo8i9DZEA6Se5z6k8BYLBrjYWqkDNTYYYx21DhQji1I7KetRGKk5uBRMX/
	 2WOjmZDx0wdjTG9BXWyhyOIfKV0PRZhH0eB1CRTsiUXE5/YCepa5sVMJ970Yo0QkYQnK3
	 oM9/gi6mD0T9IdODOTEPnKwJ7O/jTsrG6BNG4MC1kelBpvIpPI1BrWGMhLsWjDw1+6nsL
	 OT1PRDKE4Vg9/qkLOGyPgpJaxwpjS1xLIMG99HIkpGtX2XjA9/Z9wmJLx24BcmqI+nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X0g2ujCh;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94CE7606A31F;
	Wed, 16 Dec 2026 08:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94CE7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X0g2ujCh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797410288; x=1828946288;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=cd34yk4v2omI2Sfq8e/fD7ZDrMCqDBG/dpkjt3mlhf0=;
  b=X0g2ujChn1sM31H7bLo8+9Xg1BYzxbxLvQBF7TqUAEdNO2n9Om1mCXTO
   17UwLiu92916ASH1jdIgk3Hz89NQSTOIuu2vqbbZ0ZSJx58k6vTUgo6RP
   CShb5k+/DIkYFI2mQgF2uXW0qZqfCiJojanjiAezNT7qBYDD88Yv2xYXk
   EQKBQ6Bnh+vkwqZjliPDO9JuN7k9hnjXpKBwxYBqByRLVXL9F9C6AFF+z
   c1zxnyyuEdff73bEdRsTBSM3XjRd3sAeqLyMhlpeBcSwGLSQwOQ99dzsV
   LQaWJKbXHiJiWxZwoC+F9ms8Ye0RTbbjXa/KbjJ3pxYJicMTESLduKH5l
   w==;
X-CSE-ConnectionGUID: Fmr3LrzuQzumZdR4PQTmPw==
X-CSE-MsgGUID: JtMz+VrET3icaOhMeoIYkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6443832"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6443832"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:37:47 -0800
X-CSE-ConnectionGUID: BuykUfJRTymOrGnOtilvDQ==
X-CSE-MsgGUID: WTDw4DfnTayyKLH9plIfVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17521219"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:37:45 -0800
Date: Wed, 16 Dec 2026 10:37:42 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Mika Westerberg <mika.westerberg@linux.intel.com>,
	Andy Shevchenko <andy@kernel.org>,
	Mateus Seiboth <mateusseiboth@gmail.com>,
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pinctrl: intel: Restore HOSTSW_OWN of IRQ-locked GPIO
 lines on resume
Message-ID: <ayJN1rymEvSgVUMK@ashevche-desk.local>
References: <20261215120511.776619-1-mateusseiboth@gmail.com>
 <179733787572.3430835.14218687571985779973.b4-ty@b4>
 <20261216015820.1486865-1-sashal@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216015820.1486865-1-sashal@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 15, 2026 at 08:58:20PM -0500, Sasha Levin wrote:
> On Tue, Dec 15, 2026 at 01:31:15PM +0100, Andy Shevchenko wrote:
> >[1/1] pinctrl: intel: Restore HOSTSW_OWN of IRQ-locked GPIO lines on resume
> >      commit: 94849e2fd360d626f7f95358cbc062bbc59ce321
> 
> This one doesn't build. The applied version drops the "unsigned int i"
> declaration and declares i in the new loop instead, but
> for_each_requested_gpio_in_range() right above it still needs it:
> 
> ../drivers/pinctrl/intel/pinctrl-intel.c: In function ‘intel_restore_hostown’:
> ../drivers/pinctrl/intel/pinctrl-intel.c:1886:56: error: ‘i’ undeclared (first use in this function)
>  1886 |         for_each_requested_gpio_in_range(&pctrl->chip, i, padgrp->gpio_base, padgrp->size, dummy)
>       |                                                        ^
> 
> 
> You need something like:

Right, sorry for that.

-- 
With Best Regards,
Andy Shevchenko


