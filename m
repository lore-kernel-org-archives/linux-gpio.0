Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913176;
	b=TKSNMx4OU3hx/Hwa5hmrcpf0fB2QNTHg3J1EdvTOlnI74+kjOr7UloG3djhZJuGooaXd
	 tB0Q9SYq7OepsUZSZbZAgOTsl6djl4TkaX67V15Q7pO3dJVt+1pseMj4iuMRqg+aElNEM
	 5OXqTHQ7QQ+4zjq1NgVasqORIvsymyiZqayaFZYns6EG1YckG4AlEsyJaMvRSF1mQt1Qw
	 KB9U1KX88+fgF0dnYdaanJZm5r2ZNlj7hcHBxnZfmwKAGV9mzApGcEGqp0PMiesjHJjPa
	 MrLpPU055q6ooANx9cYwgq/XQwrDHIdqUd6wO/jg9KE3FaldPUbgFXcrHEnx4EN+iWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913176;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=dp+lKKYGRxXSNx5wVKHC24e28BMO/Bu+WnwsqTA4GOE=;
	b=KNNtohIRpEkoEJhdyD5+U5Rs5tJw/w38rM7HwFp1mtDHfOkvGie/xCj01ppZE3LD+dlB
	 X0emyLEyiSUyvgraHgvYt/ssUYA8/2glhxgjs8zm3fE4kxY3m7HWPiJw7XvAy2TU4n4Zt
	 HL1hl0vv8SJ18kL0biC7nCdlxE6+ngMrF5turmweIn6A4Kmbg/7k+OovhKMY8VN3hbuhF
	 Zp09w1IYLb5LO+dzEMJxIpJfvjhRgyYsxkz6aBolSAeAb9hX7yL/kEn7Y3bvWyXBKwTLF
	 p+esvWuQEb2SUMpcFpd1m59eDnZYFHAyjc/VU1XiwTummVJN7uq2FYv3xIXYW0ce5ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mf2+C9I3;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A9F606A31A;
	Thu, 10 Dec 2026 14:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19A9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mf2+C9I3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796913177; x=1828449177;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=dp+lKKYGRxXSNx5wVKHC24e28BMO/Bu+WnwsqTA4GOE=;
  b=mf2+C9I3OYS5EO1QVUFPWcpOhWpVMpqiFCj1+fcL8WdZNGNr6eENgJcU
   jIzzzwyrJwa8Ua4BWqmlWAnuE0FAyFVC3qqX5Gfw7UBhAikfcJDeganuQ
   pN/sHzSvrtBD3XUXaiSd2NLGcrZlICtePSzxezIg5r9KOsYfT1wUO/g71
   FBqrbtN/3hP69H9jrkizZ7aR/dtFaa1PsxZdHlQa2hyvY3IYSn8alVaWE
   QRKr6zmT4U8fOmUfdduAYHQp8aA8xPWC+1fq05Q1WH2UppvbA9V+9N1ke
   OsrO9qwfflVXKRwmTyRsTaGxACcFUvbaz5sLkagRGD+arYVVi4hqKtR+e
   A==;
X-CSE-ConnectionGUID: GkIBsTH9SUi2Tgor5qPv9A==
X-CSE-MsgGUID: pJP0iKYUQbKyg5NIy9TA2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5921951"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5921951"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:32:23 -0800
X-CSE-ConnectionGUID: B5dNaNISSLGB2Tg979rpDw==
X-CSE-MsgGUID: Wm4n6yVkRp+g8qP/8775bg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15409021"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:32:11 -0800
Date: Thu, 10 Dec 2026 16:32:08 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Andy Shevchenko <andy.shevchenko@gmail.com>,
	Gary Wang <is0124@gmail.com>, Andy Shevchenko <andy@kernel.org>,
	Thomas Richard <thomas.richard@bootlin.com>,
	Daniele Cleri <danielecleri@aaeon.eu>,
	JunYingLai <junyinglai@aaeon.com.tw>,
	Louis Chen <louischen@aaeon.com.tw>,
	BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 5/5] pinctrl: upboard: add device id INTC1055 &
 INTC1057 & INTC105E based UP boards support
Message-ID: <axq36MSgIlkTG1En@ashevche-desk.local>
References: <20261126-upboard-pinctrl-add-intc1057-intc105e-support-v3-0-81d35c9ba246@gmail.com>
 <20261126-upboard-pinctrl-add-intc1057-intc105e-support-v3-5-81d35c9ba246@gmail.com>
 <CAD++jL=C7qZhWJRsdDiPWGKJms=x4jr-D2P4boNUdyuu75J7Ng@mail.gmail.com>
 <CAHp75VdRjBwW69nQToTXA-8BKGFnqNN5nTYKMisRO44AbCQA1g@mail.gmail.com>
 <CAD++jLmdqDyXgVRHNRrdLdJ8jSeUiif=6R=AcV0caUL6DpyGmw@mail.gmail.com>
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
In-Reply-To: <CAD++jLmdqDyXgVRHNRrdLdJ8jSeUiif=6R=AcV0caUL6DpyGmw@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 03:29:01PM +0100, Linus Walleij wrote:
> On Sun, Dec 6, 2026 at 12:25 PM Andy Shevchenko
> <andy.shevchenko@gmail.com> wrote:
> > On Sun, Dec 6, 2026 at 12:12 AM Linus Walleij <linusw@kernel.org> wrote:
> > > On Thu, Nov 26, 2026 at 4:10 PM Gary Wang <is0124@gmail.com> wrote:
> > >
> > > > Add support "UP Xtreme ARL","UP Xtreme i14","UP Squared Pro 7000",
> > > > "UP Squared i12","UP 7000" and I2C/PWM/UART/SPI pins mapping data.
> > > >
> > > > Signed-off-by: Gary Wang <is0124@gmail.com>
> > >
> > > This is in series with Intel patches so I hope Andy can pick this one
> > > too.
> >
> > I can do it, but they are not under Intel realm, it's related to
> > specific CPLD on the UP boards which are not made by Intel. TBH, I
> > prefer not to mix it, I picked up Intel stuff already, though.

> OK I applied this patch 5/5 separately.

But there were two patches and I asked for a split, so we are waiting for v4
with three patches against pinctrl-upboard as far as I understand.

-- 
With Best Regards,
Andy Shevchenko


