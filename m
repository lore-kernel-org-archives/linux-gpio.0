Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412303;
	b=bcFJUkioXnT9VKWrueTSMSI7Qd6WwnOvdZU/cQrHE9I3mT2VOZCZDWGyoVazvT7PkB2v
	 9n/qCusdoEyqnH0UXLcQBqQ5J7adlglonUtYx8Cs4GfeySdhBXJOGq7EGRUsC5OH/93Fi
	 8BeDkb9Ou+KAVeOocRSk2oB0fXu68AegFOqt0Wk5XFHDpt6Ncfhb1GIO0Q5IRPUl2exUo
	 tRK1cXfuXAwpCIVKE7zvUx8kfzTG7jUAnllHnFrGN33eD81qsHh+xkWVr6GHV0Cbn7A5m
	 mhYj0KypTgOvd9eDKLym0kL9lJao1riux209iBZmxKxixi6Yhw6awur9JxUIB36aUOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412303;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=yYJw9HwA/jfMZthMzM4YrsLhDD4hvM2Eu3HOvJG//W8=;
	b=RmJVyETowImJhuXUor6zZwmX6hJM7+tW9bjnClsla/AAGUZfUcKvenuNVsX6W1VKtjln
	 em5VUoWL1xH7a11dSUbVTIdb4seNwrMdfYOYAfcIJGO0bLkFWdTVJuHyYeio8mgMYR4cY
	 NfyMsvtqMIeR4GBcs1W21AcRtBvwNQxoj1EWSFCjolZua8ApSLuGgAKfbuji16crUMd/6
	 JHEDJNpT2N6RCRBEF2z/h0lKY8TtwD76oPnprOQUowyQxgnlyMsU7DhqegWHsf0sK2RE5
	 k5Z7H7hOfbbouFuv7yOYI2KIEV0GpN5tbjYIbOkTik5ZhfyREZbJ/X07ykwfA+AterQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nncaov1Y;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D9F6606A320;
	Wed, 16 Dec 2026 09:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D9F6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nncaov1Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797412304; x=1828948304;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=yYJw9HwA/jfMZthMzM4YrsLhDD4hvM2Eu3HOvJG//W8=;
  b=Nncaov1YDqHalSTPRKMRyPp7cDCHI4LnpRg5zSxe8NztLzdqggzPxi66
   icabpoKczHc/pEOYJ485OAJv0UO0TUChvi8LMlHiOqfvAuV0frm2oyRhJ
   pcqOvUOLViZTDXMAlNcbiSrKTXCKnWKKxOE2j4jvo5R/j53b5KBHkukRv
   503J/L49CtAukae0STucssrMnb9nm3ztCdWm8LQQd9khEATDHc5hNKhHw
   l4PWWoZQRPTbrvPzaPs+74PeCSme5JOOInyR4hsf5lTwiBR6lSB7FsbL8
   q7UzjaWhtYPgvgvZFikAfLizvfw2kcgowZ2iOUsxDkj55Ax4jdcR3+C/t
   g==;
X-CSE-ConnectionGUID: tfdaanzqQiyeuO7PG3uVDg==
X-CSE-MsgGUID: l0hwwIOLR2Sguvv0/0BD/A==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6513838"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6513838"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 01:11:43 -0800
X-CSE-ConnectionGUID: g6hxKizsSti4rJQlS+fsTA==
X-CSE-MsgGUID: SGNDLPp7RYunOlreAwG4XA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="19015279"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 01:11:41 -0800
Date: Wed, 16 Dec 2026 11:11:38 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Mika Westerberg <mika.westerberg@linux.intel.com>,
	Andy Shevchenko <andy@kernel.org>,
	Mateus Seiboth <mateusseiboth@gmail.com>,
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pinctrl: intel: Restore HOSTSW_OWN of IRQ-locked GPIO
 lines on resume
Message-ID: <ayJVyh3hQh7zn3bw@ashevche-desk.local>
References: <20261215120511.776619-1-mateusseiboth@gmail.com>
 <179733787572.3430835.14218687571985779973.b4-ty@b4>
 <20261216015820.1486865-1-sashal@kernel.org>
 <ayJN1rymEvSgVUMK@ashevche-desk.local>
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
In-Reply-To: <ayJN1rymEvSgVUMK@ashevche-desk.local>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 10:37:42AM +0200, Andy Shevchenko wrote:
> On Tue, Dec 15, 2026 at 08:58:20PM -0500, Sasha Levin wrote:
> > On Tue, Dec 15, 2026 at 01:31:15PM +0100, Andy Shevchenko wrote:
> > >[1/1] pinctrl: intel: Restore HOSTSW_OWN of IRQ-locked GPIO lines on resume
> > >      commit: 94849e2fd360d626f7f95358cbc062bbc59ce321
> > 
> > This one doesn't build. The applied version drops the "unsigned int i"
> > declaration and declares i in the new loop instead, but
> > for_each_requested_gpio_in_range() right above it still needs it:
> > 
> > ../drivers/pinctrl/intel/pinctrl-intel.c: In function ‘intel_restore_hostown’:
> > ../drivers/pinctrl/intel/pinctrl-intel.c:1886:56: error: ‘i’ undeclared (first use in this function)
> >  1886 |         for_each_requested_gpio_in_range(&pctrl->chip, i, padgrp->gpio_base, padgrp->size, dummy)
> >       |                                                        ^
> > 
> > 
> > You need something like:
> 
> Right, sorry for that.

Now fixed, thanks for catching this!

-- 
With Best Regards,
Andy Shevchenko


