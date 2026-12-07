Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670441;
	b=rR73N29/4GOcIKWCx+qZL55H4qSK2YxEfjioOHu5/0E6N7KVpy4EreXEWTnq5HK+790Y
	 KdjfLq9TY/863celYQBfTzDupqoW+fD5Dctho+6Z2lnB4CnUF5weMnUxEkLbE4pJ8wTIc
	 I694dyPb28godTTRzii6XQMdEiDe/c24C+FDDd2/xVtDVqeQDeOFF1Zmv2/BhXhtPTaB9
	 G7xXBb+Yu9bHzNfCNZTGCLtSWbERY4noFmab4dN7OyPpZ/xs39xaAoCiGSEW+TSi+Zd+3
	 pybatBxnitguOP/r3C+Tb7bSPVlzplUYpbc9DI3GazBx7qysSwdYNINl7KAfzVZ29iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670441;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=T3loG2JlykOMX7+fqkKP4IkSIv4jsr2opY2xsF0e/WI=;
	b=EbKjpNhbyiRj4Dsie1CIlFanLuvjq3TC+DeHU+voZcPo70iLQPxYCP3O5KKzPowszoRb
	 ix2FWhmAGHtgi+NnxG76wUqIOndrR9cfXjE3OZbugU+FPrbWwGcsWfD167U1uENordFSI
	 MlW9mCuvNsnqtXkh6WvHW2KyPdFFA8uVLEaZkT2x9YFIhEwxfrISHY0m5M+Mckv/glkv5
	 UHi69C5TFrwwD074lGryGBMgm2MAmM39yUxKqTYIJoqBh4rmkkAM0acamZVkAa86isgLZ
	 B/ZYRsqW2Q9EL/Vxtl2w6pnh4eY4y4A3gP15Jb0GBNYCTlQFFTUmVYs1Gy+4yMXc4HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GOvXHPva;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D608B606A31D
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 19:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D608B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GOvXHPva
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796670440; x=1828206440;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=Gu9xgDWENt0Mle6y9SpiOdkwuDriSVMyCwrYaTSMsuU=;
  b=GOvXHPvaj64rLK5aC/NguFaA9EE4rd/+KRmv5eEsk++cnhrwlvAOKaoj
   IKUZ8L6p5McmcGTsbNLxV28Z7ydhw3szBNoMR3Jcs3nXwa4GU9WoHaIo+
   1H6/NyVFeCV0gE/ge4GOVjpwL0GnE8H5uTL2Qh7xiSwnURgLq8JQP9OKv
   IxyAkuCFEzJNt7voguB/lfHp+4OMcPvn6iRLjNDprkGjqyQ9cIlSId+sF
   dKNWLJ+RVEYRY+mTOu8r3PZVBFXGD44rgHcbNF+wd6cYo2S9my0lziREj
   bpeZF99cZvFX792Ex2zs3kdT5wpB89PIbXOvKBDTWhFwWYQM58ZsBSZ3V
   A==;
X-CSE-ConnectionGUID: zG497a78RhODHO1d9L348Q==
X-CSE-MsgGUID: jysKeC2WTdqguP3DAZjNKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="203870"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="203870"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:07:19 -0800
X-CSE-ConnectionGUID: yZKJwq5fT5uAFLgMc+GKMg==
X-CSE-MsgGUID: 2jOqvJJbTUi7sScCQfdb9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="16419480"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.95])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:07:18 -0800
Date: Mon, 7 Dec 2026 21:07:15 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: BillyChou =?utf-8?B?5ZGo5Y2a5YCr?= <BillyChou@aaeon.com.tw>
Cc: Thomas Richard <thomas.richard@bootlin.com>,
	GaryWang <is0124@gmail.com>,
	JunYingLai =?utf-8?B?6LO05L+K56mO?= <JunYingLai@aaeon.com.tw>,
	"linux-gpio@vger.kernel.org" <linux-gpio@vger.kernel.org>,
	JasonHuang =?utf-8?B?6buD5LuB5p2w?= <JasonHuang@aaeon.com.tw>
Subject: Re: Up Squared Pro 7000 (UPN-ADLN01) broken BIOS?
Message-ID: <axcDx5s-EBzDcTNm@ashevche-desk.local>
References: <KL1PR02MB723976B817F54AEB9785B51D9FDE2@KL1PR02MB7239.apcprd02.prod.outlook.com>
 <anl8TtJweGgob1kp@ashevche-desk.local>
 <KL1PR02MB7239DF2E12270CC4B58F55429FA42@KL1PR02MB7239.apcprd02.prod.outlook.com>
 <aoadazG84iGSWCuI@ashevche-desk.local>
 <aoadmbnFae8C4y3q@ashevche-desk.local>
 <KL1PR02MB7239A0882DE535296B4ED5249FA42@KL1PR02MB7239.apcprd02.prod.outlook.com>
 <aqRF9CrO42-_nwMO@ashevche-desk.local>
 <034a8506-f158-4fe1-af61-ff821744a63c@bootlin.com>
 <KL1PR02MB72391D5102537DE71532B1A79F832@KL1PR02MB7239.apcprd02.prod.outlook.com>
 <KL1PR02MB7239585570C627FDA1BDAA7C9F572@KL1PR02MB7239.apcprd02.prod.outlook.com>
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
In-Reply-To: <KL1PR02MB7239585570C627FDA1BDAA7C9F572@KL1PR02MB7239.apcprd02.prod.outlook.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 11:27:50AM +0000, BillyChou 周博倫 wrote:
> > -----Original Message-----
> > From: BillyChou 周博倫
> > Sent: Tuesday, September 22, 2026 11:30 PM
> > > -----Original Message-----
> > > From: Thomas Richard <thomas.richard@bootlin.com>
> > > Sent: Monday, September 14, 2026 4:01 PM
> > > On 9/11/26 8:18 PM, Andy Shevchenko wrote:
> > > > On Thu, Aug 20, 2026 at 10:04:13AM +0000, BillyChou 周博倫 wrote:
> > > >>> On Thu, Aug 20, 2026 at 09:23:43AM +0300, Andy Shevchenko wrote:
> > > >>>> On Thu, Aug 20, 2026 at 05:19:06AM +0000, BillyChou 周博倫 wrote:
> > > >>>>>> On Mon, Aug 10, 2026 at 04:17:43AM +0000, BillyChou 周博倫
> > > wrote:
> > > >>>>>>>
> > > >>>>>>> Thank you for your feedback, and we sincerely apologize for
> > > >>>>>>> the
> > > delay.
> > > >>>>>>>
> > > >>>>>>> We are currently updating the BIOS to configure the HAT
> > > >>>>>>> connector pins to GPIO/GPO mode, which will ensure interrupt
> > > >>>>>>> support
> > > >>> on the OS side.
> > > >>>>>>> We will update the BIOS as soon as possible and share it with
> > > >>>>>>> you for
> > > >>> testing.
> > > >>>>>>>
> > > >>>>>>> Thanks again for your patience and support.
> > > >>>>>>
> > > >>>>>> Thanks for the good news, I'm looking forward to test it!
> > > >>>>>>
> > > >>>>> The updated BIOS for the UPN-ADLN01 project with the HAT
> > > >>>>> connector pin
> > > >>> configurations is ready. Kindly download it here for testing:
> > >
> > > >>>> Hmm... I can't login there with my @intel.com account. I suppose
> > > >>>> that share is only for your company. Maybe MS Teams will work better?
> > > >>>
> > > >>> Or just sent an archive privately to my @intel.com address?
> > > >>>
> > > >> Sorry about that! I’ve updated the download link and fixed the
> > > permissions. Could you please give it another try? Thanks!

> > > > Thank you!
> > > >
> > > > Sorry for the delayed reply (for the record I have updated BIOS more
> > > > than two weeks ago, but haven't had time actually perform any tests).
> > > > Today I tried to use so called GPIO 11 and GPIO 12 (on 40-pin HAT
> > > > connector) as input for the event generation. It works nicely. Also
> > > > I have briefly looked at the 'pins' file for the pins 205 and 208
> > > > (Is that correct mapping? I took it from the _CRS of the respective
> > > > Device object
> > > in DSDT), and also checked the whole list at a glance.
> > > > All seems much better now — no [ACPI], no [LOCKED *] flags were set,
> > > > which is the goal. TL;DR: I can confirm it works for me! Would this
> > > > be an official one or should I wait for the official release and re-test?
> > > >
> > > I have a Up Squared Pro 7000, so I'm also interested by this fix.
> > > Please let me know once the official release is available.

> > Andy,
> > Thanks for the update and for re-testing.
> > The BIOS you tested is a pre-release/engineering version.
> > We will provide the official BIOS release as soon as possible.
> > Thomas,
> > Thanks for your interest. The same BIOS fix will also be applied to the UP
> > Squared Pro 7000.
> > We will provide the official BIOS release as soon as possible.
> > Thanks again for the testing and confirmation.

> The official BIOS release for UP SQUARED PRO 7000 is now available.
> Please note that this BIOS supports both Intel Alder Lake-N (ADL-N) and Twin Lake (TWL) platforms.
> BIOS Version: UNTWAM15
> Download:
> https://newdata.aaeon.com.tw/DOWNLOAD/BIOS/UPN-TWL01(UP%20Squared%20Pro%20TWL)/UNTWAM15.zip
> Please give it a try and let us know if you encounter any issues.

Yes I encounter an issue. It may not be flashed, it complains "ROM file ROMID
is not compatible with the existing BIOS ROMID". Note, I have previously flashed
your tested BIOS. Maybe you haven't tested an update from it to this version?
Or is there any other steps I need to follow in order to make this flashable?

> Thanks again for your patience and support.

-- 
With Best Regards,
Andy Shevchenko


