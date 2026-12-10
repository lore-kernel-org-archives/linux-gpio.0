Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893070;
	b=JU0rfpY9+Lyg7gOV4n3pRk9CItg/+1xeb7t05PEzUhAbXX3HfvBQ8jA3oDZ9daBF4N6o
	 j60bA/xJPR8zeNjZZSR/xqeuIqCYBpttl0YoDtdcdAKKTeZTY3RkVP08XKOMRHSC+Cero
	 yO8iPYpGGwQFfYdzoODaVWyJVead7Zwk3n0FFFp35Ly7+nO1byaEviOfP2hlKd0+RA2WN
	 Vl7/en2voY/ZcdEBnYZto+hCf7H6z8GqIsyxenn54aMsPxf/1ymLBO7dD2OJMgng5WnSv
	 wOLya00h1j67hLJL16ZBuOx0Evq4M2+SNIfQjwREAxLl8vYyesclbArvsu8hKvRG8Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893070;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=OtmSDZW8qy4L97s/8IarOVgr3uKehOO5R3EMfeeqx6A=;
	b=QkQkR9ozW6K9YiWj3RLYa7PXjCZd+0D4JEq5Y3nigvLsV2p1g+3akp9iuTTUpbpqLeXX
	 cDegtor1hq1Iypb0oZyNgpZoZ9McUpYrGSwCXNTj/oB29oITwAcp4jxITSxHhCEi7wBwy
	 opdtATW7n8Xo9bI3x20X4DylErdl2zpc0Zhy2+ZtgLDR8qfzvX7cQ5+j7KSYTWgSUfOh2
	 CF6NAKHXWqRFPCnmdkLtS4HR+I8S7952jilGY7aHUdBZXAwIuqM/ERbUzFmwSIkdIBAJW
	 xX3CiKp16DY0ZMScaPtJ9I3ZoznAwJKb8HWi8cPp+ZVbNkbAe0wJZCV9jTyVsq/OJfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S2ipN8Xm;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EED6606A331
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 08:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EED6606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S2ipN8Xm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796893071; x=1828429071;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=OtmSDZW8qy4L97s/8IarOVgr3uKehOO5R3EMfeeqx6A=;
  b=S2ipN8Xmq0uv11Qoe3qUaOhc7LQQA7ivFv1Qu0YXoZp3XGsLGEhiEJ5T
   wkkwK89Gdrf+TUgMiWFXRlfJpb3cLX7GgT24rIYn4CyMn/rQGYxWwTE0Z
   qWKvWmHOzqs044DhOu0/hPMwTwysJNsd+BQ5SQsztwrXe6gQOAZcCZhZC
   ol7Rr2XGPpERiZXF9nIPGvD8rmCkx493w5tIOvqhQ5QehZnUR2m3xPRzM
   ISBJsfMT46RAHiafPG/IE+4uV4Jx+8CES85+LckFJ1zbujnMT7E2B/XzN
   b3jFcmEzH702Gd49Fei9IgbiNAUcmvhvasR94XyAdGzXE5KMmqMjUv1a1
   A==;
X-CSE-ConnectionGUID: UWZPfEP3Qv2nbHFXlew6/g==
X-CSE-MsgGUID: 9IQUagHHRQifK3LGj6dJkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5788540"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5788540"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 00:57:50 -0800
X-CSE-ConnectionGUID: a/R4jskqQQuyZ9W7Ktjeyg==
X-CSE-MsgGUID: 3psIiVGOShKE63c6wxhRJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15559783"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 00:57:47 -0800
Date: Thu, 10 Dec 2026 10:57:45 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>, Lee Jones <lee@kernel.org>,
	linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: Re: [PATCH v2 0/4] gpio: Unify the GPIO controller node check
Message-ID: <axppidbfBJ6fZN4S@ashevche-desk.local>
References: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
 <s6a7nuzcqxrlw7qgfogdk5bit45nhuw2naflrmzutw6gzpit63@k4bf4rdks7id>
 <axlsdGiciYDpL2JM@ashevche-desk.local>
 <3gmbzyws2milstwis7eqjzef6ynbjnielvhmn7a25t6r5do35s@2zk4b7agffig>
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
In-Reply-To: <3gmbzyws2milstwis7eqjzef6ynbjnielvhmn7a25t6r5do35s@2zk4b7agffig>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 04:16:07PM +0100, Bartosz Golaszewski wrote:
> On Wed, Dec 09, 2026 at 04:57:56PM +0200, Andy Shevchenko wrote:
> > On Wed, Dec 09, 2026 at 03:26:43PM +0100, Bartosz Golaszewski wrote:
> > > On Tue, Dec 08, 2026 at 07:35:09PM +0100, Andy Shevchenko wrote:
> > > > There are handful of drivers perform the same check in different variations
> > > > over and over with a potential to make subtle mistakes. Unify the check by
> > > > providing a new helper and convert a few users as an example.
> > > 
> > > Does this series have any dependencies? Sashiko failed to apply it. It
> > > looks good to me but I'd like the clanker to sign off anyway.
> > 
> > Yes, it was written in the changelog. And seems you applied that dependency
> > already. Do you know if it's possible to restart Sashiko?
> >
> 
> Arguably it wasn't written very clearly ("based on"?). I suggest using
> b4 dependencies.
> 
> And no, I didn't know I can restart Sashiko. How do I do it?

It seems no button for that, need to send a new version.


-- 
With Best Regards,
Andy Shevchenko


