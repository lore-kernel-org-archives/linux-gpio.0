Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556218;
	b=WhKx+0XwsPJZP8jA61rL+TZ70H/z0wm2W/4Da6sms/ZqkAyS+UkYyXJ+88AMi+cneLBp
	 rgQMz5yAikupfT8eqIDWMRFdJrDK9+CRAIbCleIFMJURLUG6b0drMrAjGkztRVsebOytv
	 dzKaoO2O/bQFi+XmTt2Bkx8m+GyobyCcoAM52RN+3fi7BBm6ox8d0utIXjO9HedZF+tOf
	 cjx5skWpCP4B2HFtj1BQGnz9qWKoDZhOcmxCTAQCKciP4JVZIHvYBn0TMD0mnUtF+Zlbw
	 6AGfhlxkhJC/PEdsA0B/m32Ruk4zc3z8cJ2tzBb7/NvY/ClF0pIutt49T6LiDZQk5Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556218;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QdGIxl60HPbgevLZNFfXPmoFgFTcizd7pi605Xf1/SU=;
	b=VjvoOYEIVndXmpNCSvV8HxJzhE2KuqlFsLrRP8amnsKmcuQSUAf01gkyBhTNABMkQrcG
	 +65be/Qdqthi14+Q00Um58Kj9v3qNPoxKLp8tKMNUYdotiYEaPvojoCIUSB4rIIFRVkpR
	 AtIl2rhAlyJN5IcS92zXczssAmGF0JESmo0koEqGjsrYYyhCFNM1eWMSScpEIyyj/ovta
	 1oUU+HVW3h3hsuj2OHPI3FXWkz98JLV7Lc1gEYodJP4Llns2hZ6eM9LJwBQB16uB9cm1O
	 Eq961/LAEEvm+mcL5EUQYt/wx4hDiuyh4/2i6rLSYfV5z+s+2F2gpPUihi3y8ZctNwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j38MjiRS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34DFA606A68F
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 01:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j38MjiRS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 381D71F000DC;
	Fri, 18 Dec 2026 01:10:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797556217;
	bh=QdGIxl60HPbgevLZNFfXPmoFgFTcizd7pi605Xf1/SU=;
	h=From:To:Cc:Subject:Date;
	b=j38MjiRS96C+/4faMz4cfNmItZdr+4znou+/1zrxBTk+GUnUB32pIA+NKo7W41aDm
	 ZLQP3B1mt/1EJTFNOf0Q5iBeiPJp5M2C+1bp956WQzad12iPUOE1voW23Ty7xmb2CN
	 oCzk6oRorQMSVYb2f5Y7Al+sZn91m9Pd4Rg0Lz1C7y80udiy54Wv/bwXn7ibz3D+mC
	 66Jcy3xJTd5Eo2aTBkvdLTjJF2J4zrctNZcsv2rTEqc3wwinoYEUP5UfoEE+SONZV4
	 Bc47Pwa9QRLnT+/uhizphO3m7TVc7R9DvP7vK5KLxjKLJ05ZcTb15Z0Rhe6rgxO86C
	 4jxBp/PpRgC6A==
From: Sasha Levin <sashal@kernel.org>
To: Thomas Richard <thomas.richard@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
	linux-gpio@vger.kernel.org
Subject: [PATCH] gpio: cgbc: mark the chip as sleeping
Date: Thu, 17 Dec 2026 20:10:16 -0500
Message-ID: <20261218011016.1669155-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The value and direction callbacks of gpio-cgbc take the driver's mutex
and then send a command to the board controller with cgbc_command(),
which takes the controller's mutex. The chip does not set can_sleep, so
gpiod_cansleep() is false for its lines and consumers may use them in
atomic context.

The GPIO aggregator does: when none of the lines of a forwarder can
sleep, it calls gpiod_get_array_value() and gpiod_set_array_value()
under a spinlock with interrupts disabled. Reading or setting the lines
of an aggregator built over gpio-cgbc lines through its character device
then takes both mutexes in atomic context. The *_atomic attributes of
gpio-virtuser call the line accessors from hard interrupt context in the
same way.

Set can_sleep. The aggregator then makes its forwarder a sleeping chip
and uses its mutex, gpio-virtuser refuses the atomic attributes, and the
character device and sysfs interfaces already use the sleeping
accessors. No in-tree driver consumes these lines.

Found while looking for other instances of a report from slockdep.

Fixes: 4342bf63b64b ("gpio: Congatec Board Controller gpio driver")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-cgbc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/gpio-cgbc.c b/drivers/gpio/gpio-cgbc.c
index 488dc8212a822..1a2263bff0d73 100644
--- a/drivers/gpio/gpio-cgbc.c
+++ b/drivers/gpio/gpio-cgbc.c
@@ -167,6 +167,7 @@ static int cgbc_gpio_probe(struct platform_device *pdev)
 	chip->owner = THIS_MODULE;
 	chip->parent = dev;
 	chip->base = -1;
+	chip->can_sleep = true;
 	chip->direction_input = cgbc_gpio_direction_input;
 	chip->direction_output = cgbc_gpio_direction_output;
 	chip->get_direction = cgbc_gpio_get_direction;
-- 
2.53.0

