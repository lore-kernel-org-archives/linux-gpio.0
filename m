Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798287350;
	b=gHyc9DTCoR8QeTh1ePZkmkWGZg56btvBCB5qsonnJWj+pWy85lrxSp0/MK1RE/u6D7LQ
	 8OGSPssLsReJ7SoK87wAC9ZKbkFETFXwd5aF8BGdhJ7M5qmuEMhe4dha/nPifnDfPSChY
	 IngPbZiADP5ml4/v6qAEiURs3SCD4j/jCNytBkLQ4qmpWtqkp7dy37yiSlpccfpuUyr7W
	 mqBnlVixzgxmp6R7L+qChTzJ4PQl4A7R4TaqG9EMwScM8l5KK57cWI0UKKpvgSdASa3UP
	 Bez3CmEt809uQiwsTIepCjlcJqdSk3l1AErzAABsAN44XvBL0Qz8Rt173FjhlMjkAMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798287350;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eNcCqnJoSlypA1LTBkwgc55ulOJoaTSsR/G9LPqhf+4=;
	b=TPwcAh61NpCxb/qIF6q6WJ4P+5G/P/+vQVRJXxATCiG19kR76OIVvYgQn1S/HW82yI9s
	 Y9Q//fOCqmpfBOWUQW7VGIW7qd7eKNFrq+7F4tMR/RKs8UE201BVm6BoShsMyXJZa9qiw
	 TTBK/jVxn0RwEeSUbCtDTdu1p6rcpoHNLWpOfgiT+0vOBLuaVdRkxYNXqgC4Y3htpQuTG
	 fRvvk3Unsfz2d5ptPv9B546xBHuPOEs4gLPExFZ/jx+8lYw1nF1q7I8z0FE12P+c71jiI
	 rXyc8cxeZyXrYTaYUaXl5N8iScYbzfmrvRdL4eRG226A9Qx+BTqJNAF+MDj8wBez91w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=k3BwkJ4R;
	arc=none smtp.remote-ip=91.218.175.244
Received: from out-244.mta0.migadu.com (out-244.mta0.migadu.com [91.218.175.244])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 588D8606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 12:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 588D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=k3BwkJ4R
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=dJUld/KDAV0xO7g2aJtfc29Mkdqzd3O42XCAgzebKhg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798287347; v=1; x=1798892147;
 b=k3BwkJ4Roxi0sCMtO55ZyJpj3GxELwCsfreZN2krKnZSQA5xkKYL4JljaHH0WEKYL0DkTzPE
 FQWpXL4p/xwhrnbBrJAYvxOrVqAF9tPhNr8fF4wtALFK6kPYUR7ORHJ5NbMWz96Vwjon//pUnVU
 BvPap4gS5idO+pMoLnA0B6D8=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 44a641b6e4ac0da1;
	Sat, 26 Dec 2026 12:15:47 +0000
X-Mizu-Trace-ID: 44a641b6e4ac0da1
X-Migadu-Flow: FLOW_OUT
Date: Sat, 26 Dec 2026 20:15:40 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com
Subject: Re: [PATCH 0/2] pinctrl: rp1: Fix pin group name typos
Message-ID: <20261226201316.9831@ccyhp.duckdns.org>
References: <20261216152808.18902-1-cheng-yang.chou@linux.dev>
 <ayLJBnpHX0em-C9q@apocalypse>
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
In-Reply-To: <ayLJBnpHX0em-C9q@apocalypse>

Hi Andrea, 

On Wed, Dec 16, 2026 at 06:23:18PM +0100, Andrea della Porta wrote:
> Hi,
> 
> On 23:28 Wed 16 Dec     , Cheng-Yang Chou wrote:
> > This series fix two pin group naming bugs.
> > 
> > - Patch 1 splits the accidentally merged "dpi_18bit" and
> >   "dpi_18bit_cpadhi" strings in rp1_func_names[].
> > - Patch 2 fixes the "gpio32" typo for "gpio23" in RP1_ALL_LEGACY_PINS.
> 
> Thanks for your submission!
> 
> Reviewed-by: Andrea della Porta <andrea.porta@suse.com>

Thanks for the review.

Linus, gentle ping! Thanks.

-- 
Cheers,
Cheng-Yang
