Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162834;
	b=HY6PzLPZUkMHBuXINXMjKPrC9LBCS49haq2lcRdYqyq8N4aKVRRkSXs5xUM9mojsvCf9
	 FxJZgt5xhFzmS5twFwxsl02sFMTXaT2zq8n/FrwShVD18ZHj0Jj4LoX7KBVtSUvwJ2uyn
	 58x55hkYznz5uIiEyxr2TNB9C8Dv5C3VTT2OosYZs8AHXdWO1M3mazztr8xXiq0bjmOww
	 0uf8AFt50KaA3LSubxpUPnSsmPFvJyYkR4JXCRPXbom86yPvBmo/mpAb7EPzI2i1/L/r1
	 TCKn5Cd4RZh/VzX3PQM6ByT8qn79g7Q2WGSOVDEuDB1f0zdGVlUOYpnqPOaprzhqE/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162834;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=SthzkecRDK64CrdA4Ris36r2Zyb5fYSfpt9GMlIR2jE=;
	b=ujdaVy7/KSasgLHvUyhpljfvicouJwPOXBV4+AeLkDDfYJHS1jPWiO9nAP+hpCeKWQM5
	 OMvwBziHfLj8yfnTkZlznhP93OSBAhJm2PNgzN7a3rJ20kAS1Nb5xieUQk0pTzBf3C56N
	 odkgxUo26kJhpoKrrGFoEBY+6bRDUW6dx0yp1jq8MZBmcowoXHVzVa2S8G7ovqFp9uNu6
	 cEfZcchbrc6r0WnuzT++UvZq49/uG35DwS6oWjsa9JuOlttRYznw1ZajdudonGtqBgxix
	 YvX4ZEwyWIZaMBCHyLMEF3iGcB02XM9BnoCJiwVsYdzp0mlpa8RG8q/z2GspgjevAJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MnA0HcWH;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14470606A31D
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 11:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14470606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MnA0HcWH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797162834; x=1828698834;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=SthzkecRDK64CrdA4Ris36r2Zyb5fYSfpt9GMlIR2jE=;
  b=MnA0HcWH2PiAbcTRXFd9fw4prhJouSeVkYZPWf4bSfD/s30rxT9Ycjfj
   XcmcV+myvUD9oDQoMYqzT5IZuJEL9ECvSlPc5XDZu9CQOk13Y5sU8WaXH
   OibAq5Gf+p8LE0Zdpe/89VV/Ri1JLqzjApwQjKd8s8wnokaeklzNnrFBZ
   hmwcI19WxNrEmLIAFkW3ZZFAzE1I6+l2l87i4YTlSxic/im+Y9+grpbje
   1o/NBlBxHGhdf4GVu+5qOQjf77JWaZRDURMnmIUXkFHjtlonA1791kit+
   3E2WxaXEyGnSYUO9/lA69ZiZrqUiKSx5wrcRFPIFpZLyL78WUY5fKBsFu
   g==;
X-CSE-ConnectionGUID: sEv/vkSJQKeA5UH7cPBTWg==
X-CSE-MsgGUID: HFLYi3phQNCJobfmiMc07w==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6095489"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6095489"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 03:53:53 -0800
X-CSE-ConnectionGUID: IDVxtMo2T12YZTRVnqX5wg==
X-CSE-MsgGUID: f7VU2Qp/SlGuHVySCUVkHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16548442"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 03:53:50 -0800
Date: Sun, 13 Dec 2026 13:53:48 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: BillyChou =?utf-8?B?5ZGo5Y2a5YCr?= <BillyChou@aaeon.com.tw>
Cc: Thomas Richard <thomas.richard@bootlin.com>,
	GaryWang <is0124@gmail.com>,
	JunYingLai =?utf-8?B?6LO05L+K56mO?= <JunYingLai@aaeon.com.tw>,
	"linux-gpio@vger.kernel.org" <linux-gpio@vger.kernel.org>,
	JasonHuang =?utf-8?B?6buD5LuB5p2w?= <JasonHuang@aaeon.com.tw>
Subject: Re: Up Squared Pro 7000 (UPN-ADLN01) broken BIOS?
Message-ID: <ax6HTCwSlrKjenjy@ashevche-desk.local>
References: <aoadazG84iGSWCuI@ashevche-desk.local>
 <aoadmbnFae8C4y3q@ashevche-desk.local>
 <KL1PR02MB7239A0882DE535296B4ED5249FA42@KL1PR02MB7239.apcprd02.prod.outlook.com>
 <aqRF9CrO42-_nwMO@ashevche-desk.local>
 <034a8506-f158-4fe1-af61-ff821744a63c@bootlin.com>
 <KL1PR02MB72391D5102537DE71532B1A79F832@KL1PR02MB7239.apcprd02.prod.outlook.com>
 <KL1PR02MB7239585570C627FDA1BDAA7C9F572@KL1PR02MB7239.apcprd02.prod.outlook.com>
 <axcDx5s-EBzDcTNm@ashevche-desk.local>
 <bd0e922f-da59-41fd-ba9d-0d6901e6ed7c@bootlin.com>
 <KL1PR02MB72392FA77821AC87D0F155C69F552@KL1PR02MB7239.apcprd02.prod.outlook.com>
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
In-Reply-To: <KL1PR02MB72392FA77821AC87D0F155C69F552@KL1PR02MB7239.apcprd02.prod.outlook.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 02:38:31AM +0000, BillyChou 周博倫 wrote:
> > -----Original Message-----
> > From: Thomas Richard <thomas.richard@bootlin.com>
> > Sent: Tuesday, December 8, 2026 4:18 PM
> > On 12/7/26 8:07 PM, Andy Shevchenko wrote:
> > > On Mon, Dec 07, 2026 at 11:27:50AM +0000, BillyChou 周博倫 wrote:
> > >>> -----Original Message-----
> > >>> From: BillyChou 周博倫
> > >>> Sent: Tuesday, September 22, 2026 11:30 PM
> > >>>> -----Original Message-----
> > >>>> From: Thomas Richard <thomas.richard@bootlin.com>
> > >>>> Sent: Monday, September 14, 2026 4:01 PM On 9/11/26 8:18 PM, Andy
> > >>>> Shevchenko wrote:
> > >>>>> On Thu, Aug 20, 2026 at 10:04:13AM +0000, BillyChou 周博倫 wrote:
> > >>>>>>> On Thu, Aug 20, 2026 at 09:23:43AM +0300, Andy Shevchenko wrote:
> > >>>>>>>> On Thu, Aug 20, 2026 at 05:19:06AM +0000, BillyChou 周博倫 wrote:
> > >>>>>>>>>> On Mon, Aug 10, 2026 at 04:17:43AM +0000, BillyChou 周博倫 wrote:
> > >>>>>>>>>>>
> > >>>>>>>>>>> Thank you for your feedback, and we sincerely apologize for
> > >>>>>>>>>>> the delay.
> > >>>>>>>>>>>
> > >>>>>>>>>>> We are currently updating the BIOS to configure the HAT
> > >>>>>>>>>>> connector pins to GPIO/GPO mode, which will ensure interrupt
> > >>>>>>>>>>> support on the OS side.
> > >>>>>>>>>>> We will update the BIOS as soon as possible and share it
> > >>>>>>>>>>> with you for testing.
> > >>>>>>>>>>>
> > >>>>>>>>>>> Thanks again for your patience and support.
> > >>>>>>>>>>
> > >>>>>>>>>> Thanks for the good news, I'm looking forward to test it!
> > >>>>>>>>>>
> > >>>>>>>>> The updated BIOS for the UPN-ADLN01 project with the HAT
> > >>>>>>>>> connector pin configurations is ready. Kindly download it here
> > >>>>>>>>> for testing:
> > >>>>
> > >>>>>>>> Hmm... I can't login there with my @intel.com account. I
> > >>>>>>>> suppose that share is only for your company. Maybe MS Teams will
> > >>>>>>>> work better?
> > >>>>>>>
> > >>>>>>> Or just sent an archive privately to my @intel.com address?
> > >>>>>>>
> > >>>>>> Sorry about that! I’ve updated the download link and fixed the
> > >>>> permissions. Could you please give it another try? Thanks!

> > >>>>> Thank you!

> > >>>>> Sorry for the delayed reply (for the record I have updated BIOS
> > >>>>> more than two weeks ago, but haven't had time actually perform any
> > >>>>> tests).

> > >>>>> Today I tried to use so called GPIO 11 and GPIO 12 (on 40-pin HAT
> > >>>>> connector) as input for the event generation. It works nicely.
> > >>>>> Also I have briefly looked at the 'pins' file for the pins 205 and
> > >>>>> 208 (Is that correct mapping? I took it from the _CRS of the
> > >>>>> respective Device object in DSDT), and also checked the whole list at
> > >>>>> a glance.  All seems much better now — no [ACPI], no [LOCKED *] flags
> > >>>>> were set, which is the goal. TL;DR: I can confirm it works for me!
> > >>>>> Would this be an official one or should I wait for the official
> > >>>>> release and re-test?
> > >>>>>
> > >>>> I have a Up Squared Pro 7000, so I'm also interested by this fix.
> > >>>> Please let me know once the official release is available.
> > >
> > >>> Andy,
> > >>> Thanks for the update and for re-testing.
> > >>> The BIOS you tested is a pre-release/engineering version.
> > >>> We will provide the official BIOS release as soon as possible.
> > >>> Thomas,
> > >>> Thanks for your interest. The same BIOS fix will also be applied to
> > >>> the UP Squared Pro 7000.
> > >>> We will provide the official BIOS release as soon as possible.
> > >>> Thanks again for the testing and confirmation.
> > >
> > >> The official BIOS release for UP SQUARED PRO 7000 is now available.
> > >> Please note that this BIOS supports both Intel Alder Lake-N (ADL-N) and
> > >> Twin Lake (TWL) platforms.
> > >> BIOS Version: UNTWAM15

> > >> Please give it a try and let us know if you encounter any issues.
> > >
> > > Yes I encounter an issue. It may not be flashed, it complains "ROM
> > > file ROMID is not compatible with the existing BIOS ROMID". Note, I
> > > have previously flashed your tested BIOS. Maybe you haven't tested an
> > > update from it to this version?
> > > Or is there any other steps I need to follow in order to make this flashable?
> > >
> > Got the same issue.
> > BIOS version: UNADAM21
> > BIOS release: 5.26

> Sorry for the inconvenience.
> Under UEFI, please try flashing the BIOS using the following command:
> AfuEfix64_5.15.03.0081.efi UNTWAM15.bin /P /N /B /ME /RLC:M /X
> The additional /X parameter tells AFU to skip the ROM ID check, which should
> resolve the ROM ID compatibility issue and allow the BIOS to be flashed
> successfully.

It doesn't help much, there is another error 3: ROM file size doesn't match.
Please, can somebody on your side test it first?

-- 
With Best Regards,
Andy Shevchenko


