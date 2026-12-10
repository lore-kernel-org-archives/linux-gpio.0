Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896078;
	b=yGhHgXd1Mn4py0afmiHCj+YJR7S6F5NY9gGfcZdkcqRF+u3W14HylQhWfBzbArnbKPPz
	 foxC/K9eJ/f/rhkwA0j6wzl/ivJX9a9Se+UIoctyP6Z7mpNFXDBz+VJihQgbT+QELioHd
	 Djl1HEn5CYT6VRFEO0ykti98yJbFlC/bq+URe1BeSJrN2209C8FZLWIuv2d8GREcG82Uj
	 tcB/3+msSeNPmtNCGaC4P/GW0hYIhh7h5HccAiKjCGuulqnS4BeKWMfRR4jwTQ7Gzh5Yg
	 sH34irLyCAfLOF8HOpmeOKh7S/1hTqi02lyDihGBeOaAgPj+mM4Cw7E92rz/YLEwGkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896078;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=DGS+1Jdg4q9XewUtqg92WKQbVcR/nXRyAgdVqYOys+s=;
	b=J/hX0v0mhjtpMiUBlAGc45RnZ/1zoqImA1NPT7+ksqAdvOThIJiCZ0zr4dLz56R1XA+V
	 9ZkKco3f9qOE3jYh/jUMRTdhfnC6MXs3pzvxTztXENy0vN4VCHCWWa5CyFuqi4tHc+ZTR
	 jxo9YSbKiM+9rAcL91vlfpKbz7jlBO5SRdLGN7Q5j8NTQCeYloWSsraw7SktOZQ4ZUa13
	 Ag1G76srj7stulLypEbkkAg8pkO9ozt7aS9J/fHUvwyDiKKdrKd0GpbJCyX8htZLirT5D
	 PMjerqZ5eoiHx1Z7aPDBFYZsoEYZyrTHJxzkDxecuQcqXpVULN2f8OD7qfXnKq0GZfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NVSrbgGj;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68BEE606A31D
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 09:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68BEE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NVSrbgGj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796896079; x=1828432079;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=DGS+1Jdg4q9XewUtqg92WKQbVcR/nXRyAgdVqYOys+s=;
  b=NVSrbgGjuRw9Duyr0pi7XdtdhyeBoTgEVvWZHhmcEZ30lsyKf++iVN4t
   onQ55UI7fj3OtGmtgf9af5qcPzMd5D37/anJeKerMFh/jQZm6EZc4f/Ej
   XEihXmGbIIGf2REApoxUutW2770VtAn4uFOMYSlYr913hgfEh+h9d9XRk
   x9iF9Jnyb6UgoO0TW++P/lspXkwW3pRL2/G6s6N/IkEjPJTNfJuz29rPI
   QUTGvzM9y23g2XlBlsUAYb2FwL3keLG0dZmmk2WOCqXbD3v/XyNeuki9W
   oqD+ZJlDY2f95m/bKsLDHO/dgfh1ff/AaZnhPbBeF3INMYVHa8AoBJtzM
   A==;
X-CSE-ConnectionGUID: 8EoSqnfPTgGQJIDw2qyWlA==
X-CSE-MsgGUID: BNQvycY1TtuzO9mRZEHQXg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5808514"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5808514"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:47:58 -0800
X-CSE-ConnectionGUID: ACxR9PYeRAWKguIkBcqVTA==
X-CSE-MsgGUID: TtBbcxcMRHmmtsfLbdCfKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15572518"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:47:57 -0800
Date: Thu, 10 Dec 2026 11:47:54 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-gpio@vger.kernel.org
Subject: Re: [PATCH v3 1/4] gpio: Split fwnode_is_gpiochip() helper
Message-ID: <axp1SrvawF_fS5Ky@ashevche-desk.local>
References: <20261210093024.842770-1-andriy.shevchenko@linux.intel.com>
 <20261210093024.842770-2-andriy.shevchenko@linux.intel.com>
 <sashiko-outbox-260687@kernel.org>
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
In-Reply-To: <sashiko-outbox-260687@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 09:36:14AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] gpio: fwnode_is_gpiochip() drops const qualifier on fwnode
>   parameter
> --

> > +static inline bool fwnode_is_gpiochip(struct fwnode_handle *fwnode)
> > +{
> > +	return fwnode_property_present(fwnode, "gpio-controller");
> > +}
> 
> [Severity: Low]
> Should fwnode_is_gpiochip() take a const struct fwnode_handle *?

It is not obligatory, but it can and it makes sense.

> fwnode_property_present() and sibling helpers such as
> fwnode_graph_is_endpoint() and gpio_device_find_by_fwnode() take a const
> struct fwnode_handle *.  Omitting const prevents callers with a const
> fwnode handle (for example from dev_fwnode() on a const struct device *)
> from using this helper without a discarded-qualifier warning.

-- 
With Best Regards,
Andy Shevchenko


