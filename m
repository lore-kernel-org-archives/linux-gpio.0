Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120541;
	b=COTYLGRZd41fXAIkA/ucs870iHLAM1tFPO/e5Nmsi1pw6fom3yyV7B6Vllm6A0YQlVRq
	 ZkWy2XIzjyv0/KvN9bmn7REY8vG7bA35JB3DVYde01n/nLGux1AwaDwmXPBHtw4QblDqK
	 KeIMmZKoei0Fn9Rr0JUVUuFVFN89XN0+7WU1TC+b8D4MpiuAraT/wx1z4XUc7l0A0A4UO
	 k5cqsE+o710pGEzrqTmYfAclvOKs3TCtQrNRys1qrEPy+G5wTNET9ZnH6dEaFIGk2Jwti
	 Xt2OHw6w5GZMFSQQ5Gf3hkCNsoBPJI9gA+7ECLjkYeroAJx7p2RcHLbZHYyyeHvPp8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120541;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=Qp2yI+RxngAhBIpIGhNwGfxvsQP8xZrZSnfN6+31O4g=;
	b=byht9ReVD6RRXeRxLZqsFjX0JZERG2rPC+/Qp4bMTsCZQMgMW4zVFRzdZFtBfTAOdo4P
	 xrFcEJFkyrNLtn8Ze9ysd1uuLNv25+dtygZalUXjNgW/+TEtc7WzVVu07197+JHYHiBn4
	 l7Gb3Wiiuuhbhe2PcqbEA7guycDVqhxCNMWHSPTh8iy3KaWOAadK204Fd/9iQmZT/2oak
	 6VvJm68cT9tncAGct8KuQ+whj+69tRZ+HKB7Lh6EZ5MynHYeXW8klGTsoekbBX8T2PhS8
	 vVYytJp1FrUtRYkkZJHJ+uvE4zK0Kt6NDUMwGsXbNcAKbsXoi1MNQWsn/w72rW9VqoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Au/U3MmK";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E413606A32D;
	Tue,  1 Dec 2026 10:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E413606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Au/U3MmK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796120541; x=1827656541;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=Qp2yI+RxngAhBIpIGhNwGfxvsQP8xZrZSnfN6+31O4g=;
  b=Au/U3MmKyBU4Z0dhXHHVlypL50RJX2+V26MfthrExUe+boxkaS81320t
   2my2vNIy3WTwg/DA1vAm3OXEjT70ogP738T83YfFfjBFqDJwQ7PSqDHyX
   kkt8F5jX5CLDsznJMKEl+HEjDfeo4VaIUNeg0K3SuxTxin3y8GYPN/bEU
   8o0fYkrUAMfflB8aJ8B+ZxFpBM7UzFrAQpilfzOK57s+IRyHI2zVYEOZB
   CTswXBYvFNwtqJtA0F4288txfc1WLtIs/1+LsGaaHRoA/VODYLGVmw+XW
   G/uCwJ10APxoxldo3VAvUGs/HDGu6PeU7TiNdu0rWoPcuVIMuj0py1l4z
   Q==;
X-CSE-ConnectionGUID: x858fmpyR0qG7GKUQz9ZGA==
X-CSE-MsgGUID: JvRVa4s4TnmOiz4ZK9dzLw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4954673"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4954673"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 02:22:20 -0800
X-CSE-ConnectionGUID: 8eUfK0NGQl+szODdrBop1A==
X-CSE-MsgGUID: ZYs6pxotR1a+M5OC/KLArw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13365738"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 02:22:17 -0800
Date: Tue, 1 Dec 2026 12:22:15 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: GaryWang <is0124@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Thomas Richard <thomas.richard@bootlin.com>,
	Daniele Cleri <danielecleri@aaeon.eu>,
	JunYingLai <junyinglai@aaeon.com.tw>,
	Louis Chen <louischen@aaeon.com.tw>,
	BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/5] pinctrl: alderlake: add some groups and functions
 for INTC1057
Message-ID: <aw6f1_BioMPdn30Q@ashevche-desk.local>
References: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
 <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-2-2ca1440b4e5c@gmail.com>
 <aw2w-bvtadKtZfnO@ashevche-desk.local>
 <CANYHO6qbocc3Os4_vXc1xEo2fjV_6yf-yX0osVD9o7F3NK+MRA@mail.gmail.com>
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
In-Reply-To: <CANYHO6qbocc3Os4_vXc1xEo2fjV_6yf-yX0osVD9o7F3NK+MRA@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 01, 2026 at 03:04:16AM +0800, GaryWang wrote:
> On Tue, Dec 1, 2026 at 1:23 AM Andy Shevchenko
> <andriy.shevchenko@linux.intel.com> wrote:
> >
> > On Mon, Nov 30, 2026 at 07:25:35PM +0800, Gary Wang wrote:
> > > Add ish_i2c0,ish_i2c1,i2c0,i2c1,pwm0,uart0,ish_spi pin groups & functions
> >
> > Does ISH have a single SPI interface?
> >
> ISH only a single SPI interface.

Ok. So, does it mean I can take this patch as is?

> > > in adln_soc_data for device id INTC1057. The pinctrl-upboard driver set
> > > the correct pin function corresponding to these data.
> >
> > Note, I'm going to apply the rest two patches, this needs a clarification.
> Ok, I've checked with Intel EDS document.

-- 
With Best Regards,
Andy Shevchenko


