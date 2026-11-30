Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017543;
	b=JQvmJp2H2IFJ2PgKsdNBfwodSVjcp6XxA5i2RnOGiZzZlq2ndqfMEIHikh3qSKH7tSoJ
	 J0XU3Gu37FP13OzaeOo/AaQWcb6frLYHUMeVIZ/WeP9fijBfs2SB+Hbnfugu79SMHZ7sR
	 bmYRdHO9g527iK3IrOoSv3QZnyjcfo1EqD7RoG664ecHInhPg3FJBdl0uVc1o/pH0X2bB
	 96V08MB4tNgOnX/r4LI1XjJo4WSU8EKI8HCOODKzVGh8Y1FEYC9inleBtaNjiCZ8cvRF2
	 U0zSGwoyhGQlHRmePxJvbeJOG1wrqUDrgXDRzn3B0Gzs5V9wdNNGUUubuYx7rGwVUiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017543;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=iD0kLv972cnDcUZ3K7pC0z/PVosty2cgK2U7MtAf+BM=;
	b=sfguWbScCs/STKfJintYi5qGpeow0yPZWvvQbrwztY+LL0Aql2vl58bExIghPaL0RM9P
	 u1e/QTCpglnfXC53FH3ShYjXqx4ZqRfxz7NRh4AMCwaQ2fYJb4l2oxWJuhqKzjqJWCI4M
	 gzG/OHEcRdJoQp5MOJkwigO6/PPKcfWiHA/8XyA4KNcTgN4ofA2vdnHqsrp6DNFw7m5Ux
	 ArrRp+WZqgyhrhZoh7zssse+YycF+lIcfn02vP62tR7oiheXvwp0mwQPoh/zNF+tTHwCi
	 cqjpZEKiFLeZjfmnRkJb+5Vg6o62BJ+w2SLNVboCNdrauFfPjk3jNzUkeWBeiiZcgkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LRidxMhL;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB32606A31C;
	Mon, 30 Nov 2026 05:45:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB32606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LRidxMhL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796017543; x=1827553543;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=iD0kLv972cnDcUZ3K7pC0z/PVosty2cgK2U7MtAf+BM=;
  b=LRidxMhLvmTsazRgIQ1NDdl64c621pwa1GmdbrgW2GVssx0CWEXUNt4g
   QY7omJmaQJMDcmiB8mlosZOYYmvh8l9GEzRKv8oblQlfCcOxyRY9DylRH
   raU/DFrvGix1KNGM2FhIuKFLorCRZaon4G9uhMFt5Dpgzc1bstb+dYzDV
   VzCxmyLz0n90KR/9+tcYNwb6Quv2oh2zMIsMGAC9bONQtfm5fO+rWPKqA
   ame8DlE208f5yeqGZRrRPi7c6Syvy7ylUwblKBhOeJyL3S8Wn9d2ZuRYm
   wHQ7J5vdij+LjWxtdnu/Dgc2hUQ0v0O14jW65dbHUauCGWuMMhJyESSxP
   w==;
X-CSE-ConnectionGUID: CyVADsIaTzKYMQHBFzbRnw==
X-CSE-MsgGUID: A0hJWfmISOqPprXT2bS3Eg==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4734747"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4734747"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 21:45:42 -0800
X-CSE-ConnectionGUID: KgfYvjJnTN+G2ywNw8E13A==
X-CSE-MsgGUID: U7iqZfADTwWFCKng2IJ9bA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12717949"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa004.jf.intel.com with ESMTP; 29 Nov 2026 21:45:40 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id AE61B98; Mon, 30 Nov 2026 06:45:38 +0100 (CET)
Date: Mon, 30 Nov 2026 06:45:38 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Maciej Strozek <mstrozek@opensource.cirrus.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	patches@opensource.cirrus.com, linux-gpio@vger.kernel.org,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
	Charles Keepax <ckeepax@opensource.cirrus.com>
Subject: Re: [PATCH v2] pinctrl: cs42l43: Add GPIO controlled mic/spk mute
 LEDs
Message-ID: <20261130054538.GF953667@black.igk.intel.com>
References: <20261127132550.1677771-1-mstrozek@opensource.cirrus.com>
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
In-Reply-To: <20261127132550.1677771-1-mstrozek@opensource.cirrus.com>

On Fri, Nov 27, 2026 at 01:25:50PM +0000, Maciej Strozek wrote:
> Add ability to use cs42l43's GPIOs to drive speaker and microphone mute
> LEDs. The LEDs must be described using
> 01fa-global-mute-led-(spk|mic)-mute-gpio ACPI property, which tells
> which of the 3 available cs42l43's GPIOs to use for the respective
> function.
> 
> Signed-off-by: Maciej Strozek <mstrozek@opensource.cirrus.com>
> Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Reviewed-by: Mika Westerberg <westeri@kernel.org>
