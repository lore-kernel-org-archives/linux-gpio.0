Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337880;
	b=Dufc2ejFVt1L/vqaL/sUgkwkh3XUXUueWAVmjfOL2ibBrLupjkvZN9nIPv92aOiWNUET
	 24Rf1fME8VfV7//PquDDIZwTfeOzVEotZ/ke54cXVl8QQHkC1pGmlYmzcmTKDtVFr8PTT
	 AsDYkVTHSJ62O8rJVZQLTgroWDlIc6721WoUnVy91/+CM3Dk5y73Zq6bdHyi7WqCXvd8K
	 Z6IsGqZN0Le2Iux23UO0jmlGW3ELBTyIWCQyxdjBuGhQrv5kgponIPT3nCgOssbQyubDk
	 U+4QbDznwyPGxCkGCgdSptjEOtuV1ibW/65TrRYTPrrV0PN/KbrrPk9TYmF5yb4Ny2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337880;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=u2Oei7PxkYhlGPAprSNCsLXZ0bb5xjBchYg4VUvwnHI=;
	b=XjRM+ytQB8g49HXez6dGM3wKH0bXwddnMPnF80RlwDpJ67hbz+qJIQhbqudh9LNa/sF4
	 EsRLirtt5zg6KppXwZMVT4iRvtIwNCW7II6kAjoDoAF58KAOyKdva93keI5Nmu3NNNGEO
	 q1FAGs7Wf3V+nPEmnr26zmxE7iweP3vp1QSjgVEeic3Tp/93lXrXJBcuE09HGoS50peUh
	 2sVT2uX5ZQkwSx6B9VQjdf3VhXAa1AjD0MIcQO7jf3p7HmhdCNw5YjrQDYHpBYR8ghFQS
	 olB+kxZpa1jisy/Tr6f0F+86SL3/AMNx+o/SgeFblB9JTQM31idEhpwET3eqz2aEhxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h88KXhl7;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301D6606A321;
	Tue, 15 Dec 2026 12:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 301D6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h88KXhl7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797337880; x=1828873880;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=u2Oei7PxkYhlGPAprSNCsLXZ0bb5xjBchYg4VUvwnHI=;
  b=h88KXhl7pq8ee4XD3ZxTpfviurFJPmdrB6dd6vcp3LNfJ1esp0wmxL/q
   WCNpWPBqnheE12mrOt9TryAMLS5kXIubQxi2wNupSoHi1m0J8RhQmKbf3
   gdHA48Ve+ZYU/Mz9owWtBrQfmsItFAj7S9ygNTk5kghMO2GVLraT9uxMx
   Is5OuT3E6aDQwgdCALL3Fw0T4+2N9PiP2O8O1a7Ov0ND+XmyoaNEfB7rG
   32BDOlO02+bQO/gQDPl/TPYzl9Fx+fwxyM0MNUccZcPopy+7RR7IaTODq
   5e5ziPT1IW5gl7NrWdaZsAQHTmEk+0g3XnIOpf7ekon3UAk8jb+E3bJfR
   g==;
X-CSE-ConnectionGUID: MOZwVVeVRg6vFGfYzKEz4g==
X-CSE-MsgGUID: vubus97YTquafQVDIOORXA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6463795"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6463795"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:31:19 -0800
X-CSE-ConnectionGUID: Ium31ra4Rfm5TWAubsWh3w==
X-CSE-MsgGUID: JScrWNlgRT+WkPo+pB4GDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17110321"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa005.fm.intel.com with ESMTP; 15 Dec 2026 04:31:17 -0800
Received: from black.igk.intel.com (localhost [IPv6:::1])
	by black.igk.intel.com (Postfix) with ESMTP id B395699;
	Tue, 15 Dec 2026 13:31:15 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Mika Westerberg <mika.westerberg@linux.intel.com>, 
 Andy Shevchenko <andy@kernel.org>, Mateus Seiboth <mateusseiboth@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261215120511.776619-1-mateusseiboth@gmail.com>
References: <20261215120511.776619-1-mateusseiboth@gmail.com>
Subject: Re: [PATCH] pinctrl: intel: Restore HOSTSW_OWN of IRQ-locked GPIO
 lines on resume
Message-Id: <179733787572.3430835.14218687571985779973.b4-ty@b4>
Date: Tue, 15 Dec 2026 13:31:15 +0100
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


On Tue, 15 Dec 2026 08:05:11 -0400, Mateus Seiboth wrote:
> On some laptops the touchpad stops working after resume from S3. An
> example is the ASUS E402NA (Apollo Lake) with an ELAN1200 04F3:3045 I2C
> HID touchpad, whose interrupt is an ACPI GpioInt() on a pin of
> INT3452:00 (pinctrl-broxton). After resume the touchpad is dead until
> the I2C device is unbound and bound again.
> 
> During S3 the firmware hands such pads back to ACPI, so after resume
> HOSTSW_OWN reads 0 for them. The host controller then no longer updates
> GPI_IS for the pad and the interrupt never reaches the kernel.
> 
> [...]

Applied, thanks!

[1/1] pinctrl: intel: Restore HOSTSW_OWN of IRQ-locked GPIO lines on resume
      commit: 94849e2fd360d626f7f95358cbc062bbc59ce321

Best regards,
-- 
With Best Regards,
Andy Shevchenko




