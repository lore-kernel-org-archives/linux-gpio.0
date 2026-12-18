Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601067;
	b=g49QU3hpdKVx3koaPsCW8Ymm+FbLZH0Y235uoIoQA5M4b029NiDzHLrlxU+Ahob1+gDb
	 5JapfqKjMH73WFWXNQtOhz4zyBMCRMc1c4+fKdRyJ7BpdpPAGYnilPYJrZcF+sYf75ulB
	 tOUgF3JXwxK8yN5l8x6pzeDT8zrNtZAc9BZlh3x5sVN7N3j/JkA+esv9rPq1h0dJcdDpL
	 oNvhjQcQuSEj+TcOkm11+MfZjCqshQNK7w1bqGW4p7IkcBxMarwRDv1RB9Sw9q77b8fVD
	 +X+gG+BmsLn15FfxlDr/lW8kb23JAuKDVfpyt3pVeqtk+ZG5S4fcG4d76jQvsxswQQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601067;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=XxHFHCQ1yK0TbQmw7mxc/ZIUVTBMdrxn/yCzoVeDoZA=;
	b=X97NaEQOBHo52YEoSihcBcP8vTH6i7Wa21op6mjLg/jZIEXMbnjcu2GmiF3qBE5q6xQ2
	 YMQFvTM7NajJmHvmIwP9PZ9QbCZmA6FCf1bapR9iH+BhehPaMJPjtjD0DTMcncuYouljJ
	 Mt8G17WLqjtJUQu+qfQUy1TxSM8gBOjfguK8Lcv22JMMXaIhQ3qTrShmR8dlauydXrEsI
	 LDKbejFNdgq9/nC21D4EQmfKQJ+nLbmu60iQNMMOuaIgMHu0sc01ZGrwA/CuM2R4UkfIJ
	 4Sb5hEu1Mvc4Q5b/N7KfuRIDGuAcTG9LI1b3V+EAzpMYUkmFzrpTn49S6EoqA+kXBpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OSaak8mH;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B78FE606A32D
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 13:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B78FE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OSaak8mH
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id ADC6AC072B8;
	Fri, 18 Dec 2026 13:38:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A58CD6044E;
	Fri, 18 Dec 2026 13:37:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 35D2F103C1A7E;
	Fri, 18 Dec 2026 14:37:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797601059; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=XxHFHCQ1yK0TbQmw7mxc/ZIUVTBMdrxn/yCzoVeDoZA=;
	b=OSaak8mHBP6HETNbKpJ28Dmu1YdLE9cBstfdsSDL93OUbyrRVDQ9Nf/LKPmvMJpzkMFKtA
	dmW9uGeTZomgGbS844dRvpd/S4ArAPVyHkqt9wWL+ZcLpdDqfSbOuCP8UiTgsxB77JT7Pt
	gqy0n3V59VeWI2/jPhWL00n6f1TcuQtzNe7GRl/uBP/8gOBrm/s8a90FwKRxBd9zDDYIyU
	VgWGBdW0QIzvg20nQQriOijPSSgTpZhPNMPrAECvrye8lM83GGWFYk3oDrnjUsqWd108xn
	MwxjXxcSsuvZ7un9d0hbHTreQ/0sie/rFQTqffPoJ/PJ24ntypUahzGhXGg4wA==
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
Subject: Re: [PATCH v2] gpio: cgbc: mark the chip as sleeping
From: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Thomas Richard <thomas.richard@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 Lee Jones <lee@kernel.org>, linux-gpio@vger.kernel.org
In-Reply-To: <20261218130100.2898787-1-sashal@kernel.org>
References: <20261218130100.2898787-1-sashal@kernel.org>
Date: Fri, 18 Dec 2026 14:37:21 +0100
Message-Id: <179760104158.2783683.8556944725230933220.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 18 Dec 2026 08:01:00 -0500, Sasha Levin <sashal@kernel.org> wrote:
> cgbc_gpio_get(), cgbc_gpio_set() and the direction callbacks of
> gpio-cgbc take a mutex and send a command to the board controller with
> cgbc_command(), which takes another mutex. The chip does not set
> can_sleep, so gpiolib treats it as safe to use in atomic context.
> 
> Set can_sleep so gpiolib knows the chip sleeps.
> 
> [...]

Reviewed-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>

-- 
Best Regards,
Thomas Richard

