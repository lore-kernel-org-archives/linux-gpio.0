Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322211;
	b=vWeXDTJAoJfahB3yMMxP4bFZq8t0W5qDE5CDlX9ALJMCLa8kBq1E320N0CXuPXkuUp9H
	 3JBDUe+mS08pOnjXk/SWga5Yho7wshX+Nqso3CVyNTsp4gfmRcHIFtlcfQhKGAUYWMANF
	 PMhHup0Vl9Wv4c58Rn1cuTx/iQsc4k6S4kaivchtMVikgfEamIDLSdmulW3vG7+HFvX/5
	 KKNCFrWyx+UFCkr+x1cfeqykD/8hiKWmalaMsf2I+OrSfdw0NRDFE/z2IE9BcKx8OvjZp
	 cihgx0MI1F9/w31JXBbN2ruDnERdQASyQ22RlNEk4HU9jv570REWhEX0lAyigL6gr8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322211;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=Cgq6ce2S/zpINywdI46mvOxZ/dgmR/Wguh5F/nlezc8=;
	b=hC2wx8HgwawNLnR9WuuOipJtnoT1VDaw/iNJUOzZTSRUR4fiECvvpHiy4KZqF/1sthOd
	 k5HwnUO+jdTZv6QT8xafg4LC1tfXigQhEc+hiRXTrOi+D5MfTLjvHRPnSJmAxE8VEB6/7
	 mWWCBT5DQEYdoMI7yHnaItNcMF/pk6EpXYgUNetgHrYEMePkkiEpUuZxNRg/yvLGWWvrF
	 6eFmRlpWo1DjEIzlS8Ds6pnYbvLFheIliz/kAsAc2ZAK627QBzsD/D8WIytQ6ukeEEjpJ
	 NYq9BqJ9fBT3PniGjTvwY/0sfl/RoegQqrbeRLgBLLoVwDc+iidFWFwIk9QoR9xqirw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YjitHj2G;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2201D606A33A
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 08:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2201D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YjitHj2G
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D0D07C08C95;
	Tue, 15 Dec 2026 08:10:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3E1E260080;
	Tue, 15 Dec 2026 08:10:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8E2C6103C1A34;
	Tue, 15 Dec 2026 09:10:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797322208; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=Cgq6ce2S/zpINywdI46mvOxZ/dgmR/Wguh5F/nlezc8=;
	b=YjitHj2GA3Fzb5LfPFWFos7h98pDuGyLfSb5mhKCtaympJ/aAkBVFYdjXhyBduxArloZlw
	cCl4WOQ5BZeNhsrgzIjGsNI+NdYOTJn7im9o2VMn5h3fcyOE+x7QNfvIyAvVV8xgSAELCY
	l4Qn+VEBW70bh7MimwpU4P83q5VFYpz6CQmwHBfXUPM1LeWifWN53uo6QYNvDpvEdi75Hi
	m4VMxHn51Uhr/YPu49uijj5WX4l5ctcQOT54F13WQXvjiC0yn4Cu+YNJAJiRhYdv99Oeb0
	Y5GscQSxoGxxtUTiNUO3IeU98IDUmhiNmf2C49R5FSuZHEIvUiWBVeMyBe0qgA==
Date: Tue, 15 Dec 2026 09:10:04 +0100
From: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
To: Rosen Penev <rosenp@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, 
	Gregory Clement <gregory.clement@bootlin.com>, Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
	Linus Walleij <linusw@kernel.org>, Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH 1/2] pinctrl: armada-xp: fix the soc info lookup in
 suspend/resume
Message-ID: <ayD1NhMuHWO7byYR@windsurf>
References: <20261214230321.327865-1-rosenp@gmail.com>
 <20261214230321.327865-2-rosenp@gmail.com>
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
In-Reply-To: <20261214230321.327865-2-rosenp@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

Hello,

On Mon, Dec 14, 2026 at 03:03:20PM -0800, Rosen Penev wrote:
> armada_xp_pinctrl_suspend() and armada_xp_pinctrl_resume() take the soc
> info from the driver data, but the driver data is the struct
> mvebu_pinctrl that mvebu_pinctrl_probe() sets.  The soc info is the
> platform data that armada_xp_pinctrl_probe() attaches before calling
> mvebu_pinctrl_simple_mmio_probe().
> 
> On 32-bit ARM, soc->nmodes then reads the pctlops pointer of the
> pinctrl_desc embedded in struct mvebu_pinctrl.  With the usual 3G/1G or
> 2G/2G split that pointer is negative as an int, nregs is negative, and
> the loops never run: the MPP registers are neither saved nor restored.
> With a 1G/3G split, nmodes is positive and the loops dereference the
> first bytes of the device name as an MMIO address.

This second paragraph seems very complicated for no reason. Was it
AI-generated?

Isn't the proper explanation more along the lines of:

- The ->driver_data of the struct device is set by
  mvebu_pinctrl_probe() as being a pointer to struct mvebu_pinctrl

- The ->suspend/->resume hooks retrieve the ->driver_data and cast it
  to a struct mvebu_pinctrl_soc_info pointer

Which obviously mixes apples and oranges. The pointer to the struct
mvebu_pinctrl_soc_info is stored inside ->platform_data, not
->driver_data.

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
