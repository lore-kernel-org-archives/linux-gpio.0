Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208331;
	b=DkAyJ9QT48YgCbXCAjiy8KnLw7kteXbAgFNyNdQIMBphCxVWxPp8A/Iuepmo1qpVJ0MX
	 p/1JqzKoW+m5fa4949sUPN0oMRefzZkziKH+k2OzFWZZuFbgDIm/pVOppyZS28cU9Sxmh
	 AoTtaub4fLi54NSmOJzM7CraaqC5hP75aG2KYarISJyVkhaxHFiWrI1jk+9glFvJMvpPw
	 1LEkQ5rjnpefol6CFG9XPngYNpYhRnFgsX3PVXOdpbzg6AkpCcIcenppl80DEoMq760XE
	 H3jxDKm6qXk6Mrw65+FYaXq9v0j9FkAR6zqiyWDWxL0GvbfppFXr8IfW8HZGFyK6Rfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208331;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=8NjZ3aHe3Vtwze/wKSGEj4cUHHMWuPHhZVi9RHqviLQ=;
	b=HCVFJNkqrC9swlaMuPhOE1z3+Gxi1nU6mUzP03qN0JYIkVXmuKjKA02TCUvZo5EFm6wG
	 VchJQ0qbjBf5Ptc4kkL0Ax+nfS3uFhpzFGuM3PlQWpDV+S6wTl2ln07iit/1Eo+MqZ4AV
	 ffoK/75HMMfYQIOEdNKvY69JMV2V8yr2l115+qhF2zH5woBC38gwR93AzJLWTicd/Te4j
	 M2hWsF2j8N4TaDE5WTo11BJsjrH7tsXwLxqWXnU+aXtpwqiHbGY1xQcUxnq6QV0BYcre1
	 i+JQn/SGKsYA1Jt+b5RiN7xe+o4C3VixSsgOaFRBDkNq1KJqDmYB1fhn6Gs4mCvzaTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sf6IV19q;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DDE5606A686;
	Wed,  2 Dec 2026 10:45:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DDE5606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sf6IV19q
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 2764AC2AC48;
	Wed,  2 Dec 2026 10:45:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2EA746075F;
	Wed,  2 Dec 2026 10:45:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CEB3611EA2A35;
	Wed, 02 Dec 2026 11:45:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796208310; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=8NjZ3aHe3Vtwze/wKSGEj4cUHHMWuPHhZVi9RHqviLQ=;
	b=sf6IV19quq4yVkx/OdcutviOMI/V2409fGwKjtHHbUQev8aecP8rC4nrQunHnQf8JEd6zN
	wD/qGB342eICuPv1F+Kk88gZD+JfLIiki6HKRY/oA7NOTMxTlJX2DXnyA7YsThepPEsmdE
	5oEtocMt6a+E75N/m4lK0ktbmIs5U4kJmf5tVO7iHIyLzHGS1B8iaudEMypKHrNLmiFYzY
	F1J4rgPRytlW3r0X9ELne4RW8GQg9zHq1N1Xr9aK1T1ZAiIRYU7JrQbrhUhQzANVkAkOcn
	i+HKcTXr4ri26m/Pk2GrE+RxwisTP4PhrvUCBsfgESwgNZAG73EVbU5amxWFtg==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Christoph Niedermaier <cniedermaier@dh-electronics.com>, 
 Marek Vasut <marex@nabladev.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 Andreas Kemnade <andreas@kemnade.info>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 kernel@dh-electronics.com, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org
In-Reply-To: <20261125-tc3-reset-v2-0-32eefcaf1460@kemnade.info>
References: <20261125-tc3-reset-v2-0-32eefcaf1460@kemnade.info>
Subject: Re: (subset) [PATCH v2 0/2] drm/bridge: tc358762: fix reset
 handling
Message-Id: <179620830136.78550.4139180294964163416.b4-ty@b4>
Date: Wed, 02 Dec 2026 11:45:01 +0100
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
X-Last-TLS-Session-Version: TLSv1.3


On Wed, 25 Nov 2026 12:37:19 +0100, Andreas Kemnade wrote:
> The bridge driver desserts reset after disable and asserts that
> upon enbale. That requires users to workaround that by declaring
> the reset gpio wrongfully active high.
> 
> Fix polarity in the one device tree actually declaring
> a reset line. That patch has to go in after the bridge fix.
> 
> [...]

Applied, thanks!

[1/2] gpio: tc358762: fix reset gpio handling
      commit: 4d6d0a4639a335df10598e6a4373299bc3f167c0

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


