Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.128.194.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645133;
	b=f/0azh15982hR8eKCAiMFpEtHHmrrJItOZFirL+I+DMh6+rQUIST2aOZe1/gykiGIy8O
	 KpmZABcLGuiEVf0TJp0hSmVRUBC4LH3ZolAThNs8+jKdhlS2RuOIizOFLDp0qYes2FlE6
	 EhnkwrPboTWkrfoc4TBE2EO3AN+ixiDk9B1Ej5r+3vZt4rz1uBfKxZY2jXBSc7I8G/23O
	 4CTOnk8gZeYiialdNwcypqAqfd/GtMOEUUrzr7O5O9a88i12W5z+NwUu6huS+0ZLbPM7N
	 7ruNrrXQnuhrf2EDxoVFXkRFAQ9ooquQOkmktcR9iGdGu7KqZJGjMAxbfFsqK0ml1qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645133;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lCkEfaebvHPJ68j5YzCmls4rL25HA3QZNBvzXTVsGHI=;
	b=xK5c6NYOfRf8Y3nCJQ0SkaPWZQlDfSuqjpRjWt+g0w/5VPFL6AEiCK1mBtFe270JHYnY
	 sG+mIWACWyCduTNDQPoVHUSyS+nC5S/1zdMev7ufWh6tcoFfb43dlRqSxebvqnwPlhSps
	 HMj1ek8KRzQvoNmeAMeHVWBpuUaOuCNzNscDXabj7xyUG+hILw57KSEyS57desfXcurrR
	 wOt5VvI7/Wwq8Nc7UDQ67muizeK1+Qd8qY5iermKGO29H+slviiVcXjkrp5avQAnVH2n5
	 GDcM6unTk6VZh6dyg/X0NiwWfPug8XEF+qsMhQ39PBSgFqB8HN7Ea7wmIwdKRDePplw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ucgroup.io;
	spf=pass smtp.mailfrom=ucgroup.io;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=WeaKXgUv;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=HldnQP0a;
	arc=none smtp.remote-ip=49.128.194.67
Received: from starwalt.ucgroup.io (starwalt.ucgroup.io [49.128.194.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FC9606A68D;
	Wed, 30 Dec 2026 15:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71FC9606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=WeaKXgUv;
	dkim=pass (2048-bit key) header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=HldnQP0a
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798645120; bh=lCkEfaebvHPJ68j5YzCmls4
	rL25HA3QZNBvzXTVsGHI=; b=WeaKXgUvsF3ZwHPtY+IKjMZFPZcVFP7NBhRgvUdQhCwcPO/584
	AOMtnQpo4aLaPkoeLvDxIpq66aUxNJQPOxDA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798645120; bh=lCkEfaebvHPJ68j5YzCmls4
	rL25HA3QZNBvzXTVsGHI=; b=HldnQP0akNBSVT0DrS32lxi1pL7NL5/shFIbFB3gFlwcBtueF3
	kqR9RlLXk1qFYdni+SNtNApmN6PeVgWvQJqVdRPSU2LplVC9gPYOCWeVuOGEd1VUPmQc+5U5V9G
	6KUOUGgPbqXdjIIH7n6cUVInw6/Lz9efvPs2OZkVW2R61bl+XBvBaEm4u223Wzz0CtRfSqVUcSC
	NO5TatTvTN8hgrVBfh6S4nRTz51GfFJTn27akoMXyj1Y+UDl1AiRJoUUE05Fi+Mn5fDbD51MBMU
	udPNY7WhUetG64BlO3rSofaWv8IOcxK0JmduoOQRi4MRxDWUo+FMddYbUP8MFNgGDsw==;
From: Bongjin Jeong <raum.jeong@ucgroup.io>
To: Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH 0/6] regulator: Fix double put of enable GPIOs, and two adp5055 fixes
Date: Thu, 31 Dec 2026 00:38:12 +0900
Message-ID: <20261230153818.1779-1-raum.jeong@ucgroup.io>
X-Mailer: git-send-email 2.43.0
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

Four drivers get an enable GPIO with a devm_ function and hand it to the
regulator core in config.ena_gpiod. The core takes over the descriptor
and puts it when the regulator is unregistered, and devres then puts it
a second time. This is the problem fixed for max20086 in commit
a88cef7e29dc ("regulator: max20086: Fix double put of the enable GPIO")
in regulator/for-7.5.

Patches 1, 4, 5 and 6 fix it in adp5055, tps65185, bd9576 and bd71815.
Each was reproduced on User Mode Linux with KASAN and an emulated
device on a fake I2C adapter: use-after-free reports after a few
unbind/bind cycles before the patch, none after it. None was tested on
hardware.

Patches 2 and 3 are two more small adp5055 fixes found while reading the
driver.

Bongjin Jeong (6):
  regulator: adp5055: Fix double put of the enable GPIOs
  regulator: adp5055: Read adi,tset-us before the outputs are registered
  regulator: adp5055: Return -EINVAL for a bad dvs-limit-lower value
  regulator: tps65185: Fix double put of the vcom-ctrl GPIO
  regulator: bd9576: Fix double put of the VOUT1 enable GPIO
  regulator: bd71815: Fix double put of the LDO4 enable GPIO

 drivers/regulator/adp5055-regulator.c | 34 ++++++++++++++++-----------
 drivers/regulator/bd71815-regulator.c | 11 +++++++--
 drivers/regulator/bd9576-regulator.c  |  6 +++++
 drivers/regulator/tps65185.c          |  5 ++++
 4 files changed, 40 insertions(+), 16 deletions(-)

-- 
2.43.0

