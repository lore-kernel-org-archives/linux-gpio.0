Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059739;
	b=ncA1/A2njpta+nOTJkMLnTWIR4lepQHrKu62AM67Uh0SuiSgH47rBhGI6p0gVkxvuVPw
	 y96kWiqbtuP0iOcnX3tc9+MV06RDztnNewOFe54OOTagfjN+iXhWEUx3UM8x3iq7xFftJ
	 m4BYRkmAUGJBAqKH30IbtmrET90pFk1lHHoGU4omOiRPWbbhTKoLAtDo8igbx89WObsRi
	 +0jBztPU/6zwPda2vblog9Z+PT9cYB91MHXfOFR6etqG9uQj/aDQo3oH50/Vu8pKWWbvM
	 g+zFqzOCGe0U//evW28ArFFGDydk8I3ZTN9Cf8ZnSBu14gVP8RdB0u2WnKfrLClqZdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059739;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=B0EJqA2F7qkIcsL4r8AbcQvX61B3dGDkW5EfLulnVXM=;
	b=UhTOx6lcAaYjgPEbANyRq8WwqYmkyeIzuz3eybs5Qwlni0EXn+N3XaGeblN2Wl0uKjQO
	 LVUATnJUZX+SvMwaFTGlpBxZXpQ5Y2fJlZYBmz9uQtcuGVtd4HHOgT9933V7NyXZCnFOu
	 3rHD7NO7HFjd8Y+7JWBk/n7svECmNGErohmm/RFDCjQ0dYPV6p7IuXcHgOBEZot4L4tle
	 JConPiWJs/P/buX8Ozxc6XpZEpZUR3/Lo+gi66aytOIk1oFQU9qOIJu9DwcOVvhx0oSQT
	 iOL+dlANEnGIWoZ2UHFeZ7d+vU5mGP9udvk7/+P5ZZCJwik/ME13oAWTAufdK4fLmag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h4gO6WU1;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCE5606A339;
	Mon, 30 Nov 2026 17:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DCE5606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h4gO6WU1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796059740; x=1827595740;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=B0EJqA2F7qkIcsL4r8AbcQvX61B3dGDkW5EfLulnVXM=;
  b=h4gO6WU1uUbh2zt0TTgNTjDhIp3KA1IHfrjGsJG+pQsaOsn3Mv66R/Qi
   JmUeufta15TFYVusojEE/8xG6JBczKjV64aomqAXjpsxocSOChhOxY5gi
   RIqZ1V1Acv/tIwlSV2ummlvlAgN8FA/1DvnIiZk91zCOxG2A4ulETqf6m
   igU6L6XD+T5lNdyA3CFz2NFf3ZRXwnNL2IkDwmbBaxsX3hzP1I8Ie7GFt
   3LCL9SxvB5lqQ2Xyk4bWgb464MgHFelwSosbd5MPTT+NhA41IJGW3/4c/
   14ar1W21QFhzEiI+AS233Ovo6fgfC1WD+EGm4LpmC6envbuF1dV4L95uZ
   w==;
X-CSE-ConnectionGUID: IF91FpVlQimD7FtgVJlTHg==
X-CSE-MsgGUID: jdffH+fBQCSwmUH3YAGTqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4752768"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4752768"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:28:59 -0800
X-CSE-ConnectionGUID: YAqOdNs6QImiL/si05tohQ==
X-CSE-MsgGUID: ZmAaawWAShGQb2qe5T8Idw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13375364"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.117])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:28:56 -0800
Date: Mon, 30 Nov 2026 19:28:53 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Gary Wang <is0124@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Thomas Richard <thomas.richard@bootlin.com>,
	Daniele Cleri <danielecleri@aaeon.eu>,
	JunYingLai <junyinglai@aaeon.com.tw>,
	Louis Chen <louischen@aaeon.com.tw>,
	BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 5/5] pinctrl: upboard: add device id INTC1055 &
 INTC1057 & INTC105E based UP boards support
Message-ID: <aw2yVYfofrb6ABcw@ashevche-desk.local>
References: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
 <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-5-2ca1440b4e5c@gmail.com>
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
In-Reply-To: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-5-2ca1440b4e5c@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Nov 30, 2026 at 07:25:38PM +0800, Gary Wang wrote:
> Add support "UP Xtreme ARL","UP Xtreme i14","UP Squared Pro 7000",
> "UP Squared i12","UP 7000" and I2C/PWM/UART/SPI pins mapping data.

Split this to rename adl --> upxadlp and the rest, so you should have two
patches out of this one.

-- 
With Best Regards,
Andy Shevchenko


