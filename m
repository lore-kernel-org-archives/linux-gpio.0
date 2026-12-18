Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586247;
	b=tcc7Sfu9cptk/clDRIx+Qd4e0C911wLpOHzOVsL3UVxbTcIHQzUwHlji2ba1v15QXx9f
	 HUR5vLZIGXpye0sAzz/tgKLZR0HvOwKVxmYCgrpBlbWgZZWCwMP9ep4xDtBhSYy3aAXyG
	 CFTX5gcsdarEfbd9zBquwLEN2qv39zt1U5J2snhIEgTgeEi8XRy8DNgXrY7QgEzamghHj
	 uKFAJ4JMKcjyi/lHDg3yAN4vyQN84JFpnWqnjTAJZRk/0LnVXezDySYGTMg27DQOHae77
	 yET1+O3HVGl3nKDIpA8Ojc0pruaHdYfu3aOBI2ZPgjcdD6oMR6rw2JQniXjDMSFmo3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586247;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=BOMTDSnLn4iKNOAgIZVGNHmf+ZVnAwhbca/AGjlQBBM=;
	b=B/RHEcMWBNILX8IxqcGDPNNfXRYXxky/W7WZ35cYlkKvuxHYgCEQPpUOMgbrouIt/iMI
	 twQLLrBAXVw5GW8A4eDvEpkOECiV58CG75oN3r1rMIdY9BY99hnww2q0cyAw6uRKpQKXd
	 1Z17ibwS3Cbe8p/RyE2zZO7dsJvtC7x1JqIcZaI+Mf0RFMDbxjyhDHLRUckFTuajGjkNT
	 6pCk5vk5JeRmuV7TIgJSypLSZaX6oCPPA9TYxJONUzEPwCvoVsItoY2rB7tUT/VIOLRuB
	 0+JFw/y+0jcaKhOOkHb/Nna71G69+ZrXBAY9oyDVuIfwbvJnZRbEpULpGSjx84dowuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=R1hnRJDj;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B2C606A32E
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 09:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5B2C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=R1hnRJDj
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 6FD231A1B1A;
	Fri, 18 Dec 2026 09:30:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 443E86054E;
	Fri, 18 Dec 2026 09:30:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 69ACC103C1CE2;
	Fri, 18 Dec 2026 10:30:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797586244; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=BOMTDSnLn4iKNOAgIZVGNHmf+ZVnAwhbca/AGjlQBBM=;
	b=R1hnRJDjyesq0U6Vg+6cjNk9RJjxInvZQKatZbCSCtyY2waaPAMp/5Ej/4WMoltvr/4Yis
	QARiY5KhICDbsZtMChwcQu64ixAlvzVYg//N/pLFVuMo6WUPGsp37+NronPFAg0VWXwgdT
	vC/cgsRlxxyPVArqfEb3wPrgbFIhI+LRGy9eOG1y4V8qG+71WigFlYjIUJr1adoeeoGOoz
	4MJKq2WqjJKwXNgeRFYV1OgmDqP+vuVBkRUbl4dNkFokG3EcRCx35N8+Hi8/YWrdS6p5ZG
	gvlrlFiGFntkRkRVJWAKMlTQs9kOmTUXIihlIx6D/dp1XjHJ+5fOQBUxdn8UFw==
Message-ID: <4655dd4e-8f06-41e1-8494-46bb901ce4fd@bootlin.com>
Date: Fri, 18 Dec 2026 10:30:42 +0100
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] gpio: cgbc: mark the chip as sleeping
To: Sasha Levin <sashal@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>
Cc: Lee Jones <lee@kernel.org>, linux-gpio@vger.kernel.org
References: <20261218011016.1669155-1-sashal@kernel.org>
Content-Language: en-US
From: Thomas Richard <thomas.richard@bootlin.com>
In-Reply-To: <20261218011016.1669155-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Sasha,

On 12/18/26 2:10 AM, Sasha Levin wrote:
> The value and direction callbacks of gpio-cgbc take the driver's mutex
> and then send a command to the board controller with cgbc_command(),
> which takes the controller's mutex. The chip does not set can_sleep, so
> gpiod_cansleep() is false for its lines and consumers may use them in
> atomic context.
> 
> The GPIO aggregator does: when none of the lines of a forwarder can
> sleep, it calls gpiod_get_array_value() and gpiod_set_array_value()
> under a spinlock with interrupts disabled. Reading or setting the lines
> of an aggregator built over gpio-cgbc lines through its character device
> then takes both mutexes in atomic context. The *_atomic attributes of
> gpio-virtuser call the line accessors from hard interrupt context in the
> same way.
> 
> Set can_sleep. The aggregator then makes its forwarder a sleeping chip
> and uses its mutex, gpio-virtuser refuses the atomic attributes, and the
> character device and sysfs interfaces already use the sleeping
> accessors. No in-tree driver consumes these lines.
> 
> Found while looking for other instances of a report from slockdep.
The diff is okay, though the commit message is unreadable for humans.
I'm sure we can make it clearer and more concise.

Best Regards,
Thomas
