Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143249;
	b=JNwajHv0QguMNUmUa35xtxtb45FKsfMBY+OWUohJRiyNjfkdtodsR/gyUrWgzk6gPtmN
	 LLtxNSlc9aVQcwDlL6HbCob7El242MA4R6EMSbOegKZwiaFzZ1K1phyBJdKzEnyZRJGdk
	 YCMzuC2G2GSQffzffIh/gZr+ej3PaWQ2mvH3sTXDQ1sHhSH9LcvbvPsSfRw6GVIzX9CF7
	 RLbztPvZJ8VtmNWU5eDhYz0qk007KhUKQYmHm+f72Yav8VEqPkd9yPW5NlisOPpna3SE0
	 mHci4YFTB5J3nZHJaw3uR8a6Uk8hxOA7Kc7Kfb2nt99+Eru4BNEYTs1AcoYHJGUTpsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143249;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=cylj9H9Tcf77REG1w7P7XGvtS7Wytd20zEwZqC+Uud4=;
	b=a72e8Z+7RPupfwnSYSgwUK5HG/owoMEBtDIaLOYuvnb3x7LDn4x2aascOqV8f0NFn29W
	 0PoDTufKPU02AZcXKfZnGgIYKPDIp3+PF7dNFGe63V/CTP0AQRv9qySSyWwDJeG+GBO5Q
	 YxHfgFUNqftUPqSTwoxfr0KL7IhaZwBZISR0cdMBUwTCsX33JkEdNeyQ5EeK3MVg/zoyD
	 slKN77jeRtGhplYYkG0gBFKGQH5Ze0eBj2Z0l7KDpfTmDkpnuPLGaQmALLhKfuSgKKQKf
	 5UvdcrAHSvEwK+7gRbE11Z98X3OL3McQVlN0UymVyw87/fxakm/mU+TRK7zu1kLsy6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=laDDHixX;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C62606A31A;
	Tue,  1 Dec 2026 16:40:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C62606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=laDDHixX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796143249; x=1827679249;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=cylj9H9Tcf77REG1w7P7XGvtS7Wytd20zEwZqC+Uud4=;
  b=laDDHixXZSucQCSY54w723AxTUs2X4x+x6/1IABMaoyf8rjCDYddpnzY
   EPPf4nzsP1hsNQmonGxxNMM/pGWSK0XqqxgA69xTceQkWuZHSSYqi0QH0
   vpooRJc+lwGJUHgep77NM0zLdle2FTU8zSK4A+325nTaBUim3J6+aO3on
   hG9YoWHSnZTOH74Cz0Iv5zX0cR2jdQRezWJg7EnqjrOzqSRK9WLfDETU0
   9R7mgxnJroOUHuyzO2cTrh19WNmWUETtNNCiyF7qkcs8Bcs6DPNut8Euv
   YH99FpIVinYPD8jLRKNFizs+9oysIfOgoYB6R0z7sjcdWyfT7qY2ncOUz
   g==;
X-CSE-ConnectionGUID: QMT5Vs1xS16nt+ZM/wXPuA==
X-CSE-MsgGUID: 0H49QttPSfCEtiDBA3qu6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4945619"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4945619"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 08:40:48 -0800
X-CSE-ConnectionGUID: e8ItWWWMReKnMhvntVagcQ==
X-CSE-MsgGUID: z979m0zCQdSUWlDO3tKTAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13155348"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa003.jf.intel.com with ESMTP; 01 Dec 2026 08:40:45 -0800
Received: from black.igk.intel.com (localhost [IPv6:::1])
	by black.igk.intel.com (Postfix) with ESMTP id 6B51F80;
	Tue, 01 Dec 2026 17:40:44 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, Gary Wang <is0124@gmail.com>
Cc: Daniele Cleri <danielecleri@aaeon.eu>, 
 JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
 BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-2-2ca1440b4e5c@gmail.com>
References: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-2-2ca1440b4e5c@gmail.com>
Subject: Re: (subset) [PATCH v5 2/5] pinctrl: alderlake: add some groups
 and functions for INTC1057
Message-Id: <179614324442.101364.5925454214727064104.b4-ty@b4>
Date: Tue, 01 Dec 2026 17:40:44 +0100
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0


On Mon, 30 Nov 2026 19:25:35 +0800, Gary Wang wrote:
> Add ish_i2c0,ish_i2c1,i2c0,i2c1,pwm0,uart0,ish_spi pin groups & functions
> in adln_soc_data for device id INTC1057. The pinctrl-upboard driver set
> the correct pin function corresponding to these data.

Applied, thanks!

[2/5] pinctrl: alderlake: add some groups and functions for INTC1057
      commit: 375cce803d53b110786fd2b33946bb02a61bc64c

Best regards,
-- 
With Best Regards,
Andy Shevchenko




