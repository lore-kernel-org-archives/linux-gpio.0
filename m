Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472468;
	b=byyzYvu9vwfXQZsJcA4xDj3T9Wl8qXxZ8QbaV0gw/joDv3GRSEutl7fRBIF77eKE7llD
	 VdbS24XVHXXIIc4EpcKgD5lzBDKENgC2XKXVcGR25ovivSGLTeL8fAaEzuaWqb7hX1RZY
	 xOzvyhvI+RsB/TDjFDoV7uvpH7zIfiQsHmhLkhOTsBJnT3Jwj/gH0S05Mta+NGpnAtgRf
	 YZIPFWeJNcMV9DCwUH6vKsocv61VS5L4P3aliBRezL2plvIDhkof0e5eeCZ9MKCjmdQo1
	 USjacUKJL18JUcE1MkDoduI/iSzveCez4c39MLkGd0y+/fQNspygCCaRJzvUF4yzfDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472468;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=kaSOBsL7tiY0bmdc7GSLL4sgFyZ+/8AGFhDrm/XYFjU=;
	b=ZoKgXasTtQDNqmZqmgplDSPOWoUe94dF71OlZUpobozOl95J8qqdostSaiscW3yXz6De
	 dlNhF0EbvCWDYltvpAf04688IMB9hm1T9RfjnogxEdQd44Ag3gGsxShnICc3CI0+ka/4t
	 kD03kC6+o+K9Acb0TorUaTd6a/dzJTW3JGJDm4qtPzWr/Xgt5pCy+PRo2sCCrW5SjsX6z
	 fIqKOP0qvH1TCWrgI9SvDHiCbTy/Y+sua546NjtIhTYnmHcfqpjdJeODZJZETV3qm6UYW
	 bHDRoHJiUMvtc/Y2KAamZwJpK2Qmp+B/+8p4tKTwZnzBX+FBcJOu7Q2WX7elSyDUkcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="jn/0MV6b";
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 073EC606A322;
	Sat,  5 Dec 2026 12:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 073EC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jn/0MV6b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796472467; x=1828008467;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=kaSOBsL7tiY0bmdc7GSLL4sgFyZ+/8AGFhDrm/XYFjU=;
  b=jn/0MV6bR/Pbr978KfkHSU7falrtC1PZ5uWuLtzzq9hHQ2xWdHOqpbB7
   e4c6vaqaqZqvrqLkoXYvmaz/pI23oD2FotgtX6ZomOig3HRBWVon5VU7H
   7/98fmj5HGqPxpbbAKyqL+Ygyp0dwVILMfwayAl7mG4XiDVahq5fDq6Jb
   waoDo6L/G8npRrZ1vtFWUQr1kiP5o8RCGN+RLCO3kRMM/edjajjlnrC99
   fhm5YbrzHBxQjQn/9HLY8VQkbJJnnJ61BoNhMRP4+IlCB+Mx4i16RXLMJ
   EEqcznaTjggwgml9guJVg0J7vpXEbn4eEkl1yqSnlrKWCPFEh3I8RVflW
   g==;
X-CSE-ConnectionGUID: SulFXxGjSlSePGLDrRkcEQ==
X-CSE-MsgGUID: SGC7xg/lRPKaS6yMaNMSiA==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5445006"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5445006"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 04:07:47 -0800
X-CSE-ConnectionGUID: jSdKEKiGT/qU5VgqSHmwVQ==
X-CSE-MsgGUID: ryd3DqGOQfeRL2VGtzHT1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14406028"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.126])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 04:07:42 -0800
Date: Sat, 5 Dec 2026 14:07:40 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Support Opensource <support.opensource@diasemi.com>,
	Linus Walleij <linusw@kernel.org>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Laxman Dewangan <ldewangan@nvidia.com>,
	Richard Fitzgerald <rf@opensource.cirrus.com>,
	Lee Jones <lee@kernel.org>, Joseph Chen <chenjh@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Herve Codina <herve.codina@bootlin.com>,
	Christophe Leroy <chleroy@kernel.org>,
	David Rhodes <david.rhodes@cirrus.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Nikita Shubin <nikita.shubin@maquefel.me>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org,
	linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 03/12] pinctrl: Add optional fwnode to struct pinctrl_desc
Message-ID: <axP-jAaI-Y1pPxrn@ashevche-desk.local>
References: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
 <20261204-pinctrl-fwnode-fix-v1-3-8589cbd35fb2@gmail.com>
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
In-Reply-To: <20261204-pinctrl-fwnode-fix-v1-3-8589cbd35fb2@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 10:38:31PM -0800, Dmitry Torokhov wrote:
> Pin controller drivers for MFD or auxiliary sub-devices often need to
> associate their controller with a parent or child firmware node for DT
> lookups and hog parsing. Attaching that node directly to the live
> device during probe mutates dev->fwnode and dev->of_node concurrently
> with readers such as uevent_show() and leads to reference count
> underflows, leaks, or rebind conflicts on release.
> 
> Add an optional fwnode field to struct pinctrl_desc so drivers can
> supply a controller firmware node directly, mirroring struct gpio_chip.
> Keep the pinctrl core DT-agnostic by holding firmware node references
> in struct pinctrl_dev and struct pinctrl, replacing
> get_pinctrl_dev_from_of_node() with get_pinctrl_dev_from_fwnode(), and
> updating devicetree.c to convert between struct device_node and struct
> fwnode_handle. Release both references before freeing the structs on
> teardown.

...

> -struct pinctrl_dev *get_pinctrl_dev_from_of_node(struct device_node *np)
> +struct pinctrl_dev *get_pinctrl_dev_from_fwnode(const struct fwnode_handle *fwnode)
>  {
>  	struct pinctrl_dev *pctldev;
>  
> +	if (!fwnode)
> +		return NULL;

Theoretically fwnode may contain an error pointer. So the better test is
IS_ERR_OR_NULL().

-- 
With Best Regards,
Andy Shevchenko


