Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322503;
	b=GCx0jPfZmsQNbGRpsy9fCRvz/33gv3HQApIHGjb4i6z1FDikBE+H9+ZF36RHRmSUxOxO
	 P0IqQCtFfObcTq85WZnd/nWxXTye3s8PSw8X2pPe1S94D9XJn7mVmdJWYMpfGpdYwmcTe
	 dqjK6pWoFP8rFXBLob1f9r6BLxKcT6tKO4qp/kIr85QfzJKhhJDVEU0QBzXrRLdNsJyVR
	 7DOD/kCrJasiKklWZAGXWEs0F8wE1LbjY9EZtdSyqUU38il/LPDRVDIauOIZXVu7u5xL2
	 pKx7IERXni8zRuFVzE73/YIjeoFFNZqZGAqWXzxG8+L/a/0I5qp5Vpband/t6fMfdlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322503;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=2/ELkKAR+M15ZvKa0WRgp2xklXWe34QCoCt3T5EzfQw=;
	b=JjriirlagvxCFosi+GrOQDDgzrd2Z41il7bEvwrR5Ql/iiboKF+r1kdXwDifne6023sn
	 B+zJmxazHTXC+HAFVFBq2ec66pm9MN5QlOf/cbWelLs5oX3ynXQqp6LlWGvzZcN+XjN0f
	 q2Tu1CbQouMW7RcPLu3K/etqsKmWhmK9ICf55F08qF6tH3A88BhWuNnXD/6Dl3JwJeC+Y
	 kulo0D0JWP6v0SInx8TZtGpkLpFbQ0urXIzYDEDE9JT6jqQ6FF7uCg4Mf/9XtPv19UG5d
	 ZZQzYYrrD18r2ivxwpYOqGerG9QpeEy7LgOgfTGILMM592e0dX+1EDZfomkO/f7wUsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZNb7WWpo;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700DF606A326
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 08:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 700DF606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZNb7WWpo
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 0E789C08C95;
	Tue, 15 Dec 2026 08:15:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 62EA060080;
	Tue, 15 Dec 2026 08:15:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 00839103C1C48;
	Tue, 15 Dec 2026 09:14:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797322500; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=2/ELkKAR+M15ZvKa0WRgp2xklXWe34QCoCt3T5EzfQw=;
	b=ZNb7WWpo+65FIU34ijijbVrelydjOtsLkWMig2ih/GkERpVkzKSTDjwytWFaLbQD/kI2/W
	gHFgOmm9/YU0Iudjj1MKHfQOrJGibcO2eGKvJEEJXSfjI+AqmdDx3IwZrfVzm3rT8SlBfv
	1rx62WNzR8HPwG+zqkwhmnBQC6/I8k4B/leoy5nPAyjSI+FV+qtCnLetSRo4kgdY4uf7un
	HRj6VIGgvW+Bsgee4kdTA9a7P0WYSzft8E7IlKUlmzuxuYzJk5SfB3hZwTPlGoQEs0MTGi
	Aa35TF8COIaid3t8ndtNo4dHfhFyj6vYuZs5XDkrM5+6A4A/baGEDJIpMFOIFA==
Date: Tue, 15 Dec 2026 09:14:58 +0100
From: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
To: Rosen Penev <rosenp@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, 
	Gregory Clement <gregory.clement@bootlin.com>, Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
	Linus Walleij <linusw@kernel.org>, Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH 2/2] pinctrl: armada-xp: restore the MPP configuration in
 the noirq phase
Message-ID: <ayD2KmkPmgGOM_R-@windsurf>
References: <20261214230321.327865-1-rosenp@gmail.com>
 <20261214230321.327865-3-rosenp@gmail.com>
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
In-Reply-To: <20261214230321.327865-3-rosenp@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Mon, Dec 14, 2026 at 03:03:21PM -0800, Rosen Penev wrote:
> The MPP registers are restored by the legacy platform .resume callback,
> which runs in dpm_resume().  By then dpm_resume_noirq() has already
> called resume_device_irqs(), which unmasks the GPIO interrupts, and the
> drivers with noirq callbacks have restored their state, all with the
> pins still muxed as the reset or the bootloader left them.
> 
> Move the save and restore to noirq callbacks through dev_pm_ops, as
> commit f4f1b0746912 ("pinctrl: armada-37xx: change suspend/resume time")
> did for Armada 37xx.  The pin controller is added before the GPIO
> controllers, so in the noirq phase it resumes before them and suspends
> after them.

Change sounds good, but "The pin controller is added before the GPIO
controllers" is a bit vague. Added to what? Are you talking about
order of registration/probing, and the fact that by luck pinctrl is at
18000 and gpios are at 18100, 18140, 18180?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
