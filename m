Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753168;
	b=ZGN3VPErUq9MFQAWo72O55R4bb0Q9dpUeoMORFWrVSAJzqmLNr1upV/BO6hQ1YKmLSo9
	 UH7RXXaePnXSTHmO/dLhp/FBp2ETxEMHKDsbe36OiqeHgIe+ZEPYjcpXcA6ixkAiH/meJ
	 h01ouUS6GkOblkiSfqnNm7850O8BnOOKY7DuKPgQpaAIIfraV9GZp5jsXfjMYHP66sMT3
	 ubm848NmeAq48iZaAGrhF/dO/CU99xYNrgJ3FjhHkQSnYTm1tUC0Cy2zexdyGG1sBviei
	 IpoExMuS+nXxfBfdiuR+yhc/vSSjYaXI68xESXoqAIXKDxmSwsrw0QduyUaynhmgcbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753168;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=7wiNYPHAIttNfxGwSzVgcdcdjJSphpTUAE0aLqU9P/Q=;
	b=3dHPrlZZqbaq345Crn2O8lwlzxjFjg4i3LfAaq22ozamOfxlykfJJKBtdWb0mfqaoNYy
	 kO9ZdT6043ISQAQe/3U0o850A7+mV9TnjoCrafIoXD7DjxlDB3rDGgwXXrgLUpVNXlg9r
	 tKRK2d1HVAzvBbYr72/vop709gxS7OUEOJO/cqp7bnzcGSkZKXg2pHwm7EJ9MHKRWefpt
	 q5QyUS8vHdJl3M1utlAQ39bgL9gmud3qkcxH23B+W3lGLBui8FCDv0egtF1fNktbGc1XM
	 w7TKVmjh8mtGW9xz0oljPNyiEcpKOp3Pj656qe6ej8JlQO5al6CSCzJte6SrEJAtvSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KFn1rnFI;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB41A606A31D
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 18:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB41A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KFn1rnFI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796753168; x=1828289168;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=7wiNYPHAIttNfxGwSzVgcdcdjJSphpTUAE0aLqU9P/Q=;
  b=KFn1rnFIj8SYD9kSqCNmW7RktK4jTX66GQxnW6fwAIngpxMao9Q2REV7
   LvlbGmr/cD7CtZEc6U0ORQwcfeKnS9QGeRaRF36r+y/X1i0jGCJ5hMd1I
   DGqrKREdIKNYhaGYYh0LhbtpmgOTYunbjm3sIoOkGVC76xhIFCcKSoicG
   MD/uDd/vh+O+U1xj7dyy11ryGwtrIqUg+NNTD0STy05AKyZX8znEBUu29
   S5UBW9fVika48yNmPU4cP9kpOzR0TuVzocSr7o8E+EyeCasjyddHGo+ri
   A1x+7HzR25JoaV0KF/BFMiWjdNWkIg0H50QphDl/9I+dshRmhPOLNVL6d
   g==;
X-CSE-ConnectionGUID: afP7QRMtSmSdF8G/USIVqQ==
X-CSE-MsgGUID: 0eMMKSzdRAmcIMvBYz4iaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5585568"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5585568"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 10:06:06 -0800
X-CSE-ConnectionGUID: exSiSQshQYOf+acN+5zb9g==
X-CSE-MsgGUID: uGkb4L6sSoGKAMdfggF2fQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14936262"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.199])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 10:06:04 -0800
Date: Tue, 8 Dec 2026 20:06:00 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org
Cc: Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH v2 1/1] gpiolib: Put stubs in order in linux/gpio/driver.h
Message-ID: <axhHCHG1jd5q0yJ0@ashevche-desk.local>
References: <20261208171628.402662-1-andriy.shevchenko@linux.intel.com>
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
In-Reply-To: <20261208171628.402662-1-andriy.shevchenko@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 08, 2026 at 06:16:09PM +0100, Andy Shevchenko wrote:
> The stubs in linux/gpio/driver.h go in a slightly different order
> than declarations. Put stubs in the same order.

Missed Rb by Linus from v1:

Reviewed-by: Linus Walleij <linusw@kernel.org>

-- 
With Best Regards,
Andy Shevchenko


