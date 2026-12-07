Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636026;
	b=jAv11nJ7xskUUmXuuILqbivZAscFj7vaX4NKNsCawuF8XiWCOw4Or8/8BYpGkL60Gw3e
	 /VHiE8Jtl6T+W9WVuE1vQbGvExLTQCwrlAKFbcRZ8qEbMkpFA5O9jyTtE3BpMR08Y3XaZ
	 UQdvuG1dW+Smw0lAq9qVik3l//PLbQ3pGvx7IBPMRUgJVQwuTVNLakJ/uH4ELW9P1dbjJ
	 b6xBhhGv72rNkN32jctCXASF1wSj0Jpzb0FtXqKuB4BvcQ6E0y/onPnU9unPdAPJYqvEB
	 rzyfgyS/jMcNTLyiauk9B5k7wSvUmn80RGHKGKpsIC5o75pvao8l/d36A62TXcEtkXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636026;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=OCksvkc/PoYZ7f6cZJuy8ExXWUI/n9c2ErEBDdEuhDA=;
	b=x9gai1d2uKYd+cJrFWkxOko1yUWq43Y0iYMh8T/c8bCSORj4BBERx3y/5eqPb61nUdAa
	 uye4uayIQVEU37EXODapHxxrCtpZCLH4br3isHt2usANI3gtySypl3P/+h2GU2MlbdUUl
	 LkKrrk4wWVYZh47HUY3nFKi7wp0JHxVy273pmg7I5vaQbSGopxZ2J97ajw+Kn5z0HT9WY
	 ZakgTqgiNyn/TLt4oorz+nahI8tJ+nqXSLqcKg32ybp/Bb+plNdA8c2NMLqfqUt3lRAK6
	 1hncm7jprCXkrGKLmhEQTLB8/AesqNjtt3rXZmW7exEPAkHEUu8WOt77h3AyB0AwmnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NKkblmyb;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F305606A6B4;
	Mon,  7 Dec 2026 09:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F305606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NKkblmyb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796636026; x=1828172026;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=OCksvkc/PoYZ7f6cZJuy8ExXWUI/n9c2ErEBDdEuhDA=;
  b=NKkblmybKwsI4qjl0cR6L9sXkHReF55j6c+7gSn/uLE2n4I0jKSnRZ+B
   4SwWYY68O4HGJFHKL5KT2pcqBUXD+DgeffBlROi8T70+rk9hEUdAfdy3V
   PY5+Ht0X7pk2T9XuPcC9Fww67gs9hiW3oLndqmGubKnFDPXJRGHtISzuI
   nD0/n8R9R6PJrVhxzA4GInTpQ4bVdrZ/my408UaiV7FTTR3DKesV2qCGc
   oYjFdNDAXKTel9uTiVjG9VYFpv4HAobg4KMy7uV4ywIziPeXPUEAeg8nx
   +x7dNYjNnfw/BSEi/nA2JmsfAtcPifrRWmdPA80HdiZ8GIHokKlZeTG2e
   g==;
X-CSE-ConnectionGUID: JJoRAM8aTN6PGf4gFJzi/g==
X-CSE-MsgGUID: Zwwz+WKxQTWwhRUHFODXfg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5481438"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5481438"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:33:46 -0800
X-CSE-ConnectionGUID: mYRQL2lVSYijsuLTvBQf8g==
X-CSE-MsgGUID: DLyOs7jQRDyD713n63STxg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="16286834"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:33:42 -0800
Date: Mon, 7 Dec 2026 11:33:40 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: zl020895 <zl020895@163.com>
Cc: Michael Walle <mwalle@kernel.org>, longzhao@ambarella.com,
	Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org,
	Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Mika Westerberg <westeri@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: Re: [PATCH v15 03/14] gpio: regmap: remove gpiochip before
 tearing down irqchip
Message-ID: <axZ9dDUaHErJQ_jk@ashevche-desk.local>
References: <20261118-cv75-gpio-v15-0-e3c563673fe1@ambarella.com>
 <20261118-cv75-gpio-v15-3-e3c563673fe1@ambarella.com>
 <av6n3oNVl2pyeLBK@ashevche-desk.local>
 <58bc2391.8c7d.1a2178371d0.Coremail.zl020895@163.com>
 <DN54QQWONZY2.188GEUWLPOSOS@kernel.org>
 <axKnbV-Uew_7pRgX@ashevche-desk.local>
 <778fc2ff.4103.1a24ec740c6.Coremail.zl020895@163.com>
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
In-Reply-To: <778fc2ff.4103.1a24ec740c6.Coremail.zl020895@163.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 12:33:30PM +0800, zl020895 wrote:
> At 2026-12-04 19:43:41, "Andy Shevchenko" <andriy.shevchenko@linux.intel.com> wrote:
> >On Thu, Nov 26, 2026 at 01:09:34PM +0100, Michael Walle wrote:
> >> On Thu Nov 26, 2026 at 12:00 PM CET, zl020895 wrote:
> >> > At 2026-11-19 15:40:14, "Andy Shevchenko" <andriy.shevchenko@linux.intel.com> wrote:
> >> >>So, AFAIR Michael rose the question that this patch makes the unregister flow
> >> >>not reverse symmetrical to the register one. I took a look at this and I can
> >> >>say that this is a bit twisted. The pure creation part is independent, but
> >> >>to function it requires GPIO chip to be instantiated. So, yeah, this patch
> >> >>is a bit controversial. Let me see what we can do here.
> >> > Hi Andy,
> >> >
> >> > Any conclusion on the unregister ordering in 03/14? I have a v16 ready
> >> > (Sashiko IRQ-defer fix). OK to send v16 as-is, or should I wait for your proposal
> >> > on the teardown order?
> >> 
> >> FWIW, I'm working on a cleanup and a fix for
> >> https://lore.kernel.org/r/20261123040142.48880-1-joseph@telaak.dev
> >> 
> >> This might also help with your case.
> >> 
> >> I hope I'll have something ready later today.
> >
> >Thanks! Indeed, that looks awesome. I suggest Ambarella people to incorporate
> >what Michael does into your tree and give a good test. And if works as
> >expected, rebase patches based on Michael's series.
> 
> Hi Andy, Michael,
> 
> Thanks for the nice solution.
> 
> I already tested Michael's v2 on Ambarella CV75 with gpio-pl061
> converted to the new create/remove_irq_domain contract: unbind/bind
> stress and gpio-hammer both look fine. I will rebase our GPIO series
> on top of his once it settles.
> 
> I had planned to reply with a Tested-by, but my @ambarella.com
> address appends a confidentiality footer by default, so it is not
> suitable for list mail. That is why I always use this @163.com
> address for replies. I am checking with IT whether that can be
> removed.

You can use @163.com address for the tag, as we know that it's you.

-- 
With Best Regards,
Andy Shevchenko


