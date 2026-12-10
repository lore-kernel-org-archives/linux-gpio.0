Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913745;
	b=p7v4ZX54SWTr65GpLdg0BY+CglHYsV+emlVsaBrC9EV2EIQ4rQ11nCXdQ/GQtjK3P7YZ
	 MQuZ/uVOvhWcNItFGl0SpZBqwTVpafr6+hRcqNNtWc1LbDLO67my8OiDxkpQ7oE9L+W8O
	 ZE2Im8m5HA2tmStobvoQjPqBmh/mnTPleXoNia7O0TcbGuncMu1g5mDFJTA3ijW1O4VCt
	 ZPydXzQjVaZWIUEziwCFPlvCyYk9BO1ibnnlDzM4Jh6LHkfPy0i2J6cfgE5dZhmgsJLDR
	 sVajvyKELK3GbEz8OCZ6zQ+YjzlYCDZR2GY1gBCxDRX7jN1oZmQa3oMH57O5HAe7orA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913745;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=jBUgSI3holcHkGvuA0LgNNvqqNxynqC287aYInVvxHE=;
	b=VXi3WJwj8sz1CIbUhu2xQ937E13LM1vFL8bh0fCsKv2L3WiH4qlvdTiXX+KCdHFhKv+O
	 ypBC61pvgX2q8HAMZ9Imfq0IFgseOuLeTRtSS+CCtS+CmbkQkvP+i/TPXl3V8X2S7CTon
	 6i2rvenkKylmdoSkgZHeQWA32YraCiQ9uvPFfQRR9Ara8bMsx/EqSbGLIvaQXWqakeHAL
	 voLPLajO2+b3g56YI8ra9F/8CBWGOa0i7LpUBc/eVAKrUirmmCHC0SOOxDQzkqfrFID3j
	 l2adRSR5e8ICOCF6i3kt525X6MHtUwcHvr+gAoZ0GOBmGoHHEA0avBNhS65cDVYK0xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="SLxOir/g";
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D95606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 14:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64D95606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SLxOir/g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796913746; x=1828449746;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=jBUgSI3holcHkGvuA0LgNNvqqNxynqC287aYInVvxHE=;
  b=SLxOir/gKjgI5jo4r4y/m1jP+t4tceMk/apXz1DawbTuRMKX8FM5b75y
   3zaJRpNpiD0nnOXGLsZ8miYVbA912fdsXb+WM4XP7j7NNQA0ZSSPVUAwl
   TJiLcrGQ1wc7m5olcdDiW0K8nSYVSymqwW6C57Ju4EuAQ5Sd+OpLqsr6P
   /p27JAaQa2dIwwoRCBCXywvELy2YCNCbyjp2sSv6cqzS85NQNCPqNMef3
   C8Qn7aujyD/xKScl+x2acxcboXHo/KVc4/G4JvgcVVVN5ynQ93YFEn2Dh
   VSR/g9iTTTCCKu4Ob2wOqzw6jrhFmISHR8vvIbvTzOvSeFrEj2cD3xLeR
   A==;
X-CSE-ConnectionGUID: Zt3F3e1kRJeKXMyXEPse8Q==
X-CSE-MsgGUID: dBRQn6QIRRqu/u08UjLceg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5817398"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5817398"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:42:25 -0800
X-CSE-ConnectionGUID: PbMVZimJTFutlHzBrcqXuw==
X-CSE-MsgGUID: EaWlLSDTQpWOnZ9LGJAPZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15621767"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:42:21 -0800
Date: Thu, 10 Dec 2026 16:42:18 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Michael Walle <mwalle@kernel.org>
Cc: William Breathitt Gray <wbg@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Petar Stepanovic <pstepanovic@axiado.com>,
	SriNavmani A <srinavmani@axiado.com>,
	Prasad Bolisetty <pbolisetty@axiado.com>,
	Tzu-Hao Wei <twei@axiado.com>,
	Karthikeyan Mitran <kmitran@axiado.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Lee Jones <lee@kernel.org>, Long Zhao <longzhao@ambarella.com>,
	Joseph Telaak <joseph@telaak.dev>, linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v3 01/14] gpio: regmap: use the correct number for
 .ngpio_per_reg
Message-ID: <axq6Slu-9snX-bjU@ashevche-desk.local>
References: <20261209155314.2686390-1-mwalle@kernel.org>
 <20261209155314.2686390-2-mwalle@kernel.org>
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
In-Reply-To: <20261209155314.2686390-2-mwalle@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 04:52:59PM +0100, Michael Walle wrote:
> Setting .ngpio_per_reg to 0 means that gpio-regmap assumes there is only
> one register. If the number of GPIOs comes from gpiochip_get_ngpios()
> config->ngpio is still 0 and it's taking over the wrong number.
> 
> Fix it by using chip->ngpio, which uses either config->ngpio or
> gpiochip_get_ngpios().

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko


