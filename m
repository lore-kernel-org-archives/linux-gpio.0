Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.128.194.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633230;
	b=4nfDS4Vr3P4y12U0hqsCzgwi1iVsJXHd5d0azT30/TYEkOMvC0s89YpOk+Y7mY1HrR/Z
	 P39iJyQtPGRgI99BDTJ5SV1q4nBc37Zno24hNLwCDOacK+42hcM99mGG8ZF5lwq7B8w7W
	 4zXM4iF4pdRpb92pLnDPZhVYoRsMw6LnY0kFQg9aJd/oskooGbL4jtMLv7+mSWxe8ZGg+
	 GU8J4NLSrrdH5D1gqhoGkLBS1sGoEr5vMKi6gtm1nF6YcoRBR4hh3SljEc8MyMrPS6YAu
	 p5yugvKNXhrqGweFOMoRqAieCTNXdP7RurUf5Atli8n2Ii2i0m7E4ZrR5lSmHGLcqqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633230;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lCkEfaebvHPJ68j5YzCmls4rL25HA3QZNBvzXTVsGHI=;
	b=MYzivNe+YlSI2vHMvf1YaRIi/POixtMw5alo7FwPT/eWfEHEH9R28ml9ox0ygW3DkRRX
	 bXCOvZ7SyNppla0vqaLuOscQCM34TGhowVuGp1tzviJT9LJG9C1Gp4G17nvV3X/SGkUXr
	 KCyq/ItHoQRkXJFgxqqZc6o5lGW6a8CMArBnBgytEDAQrBCyzvXcAm0pDGBoWg08q+J1l
	 SILzHsatefOWGkQRu+0Oqyo1v9/EsZz3zMcQjQO6yHIiZYfCmDXtf43QEVVU0UPCGJeoN
	 yVIfhddipFxuPbpuLODLC7O78+TIy1czunJ+ib9mOp2OpeoLN4xpLg3f5i7Rv2OYQ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ucgroup.io;
	spf=pass smtp.mailfrom=ucgroup.io;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=s3lyHfAh;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=MBAEZntF;
	arc=none smtp.remote-ip=49.128.194.67
Received: from starwalt.ucgroup.io (starwalt.ucgroup.io [49.128.194.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1117606A31F;
	Wed, 30 Dec 2026 12:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1117606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=s3lyHfAh;
	dkim=pass (2048-bit key, unprotected) header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=MBAEZntF
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798633208; bh=lCkEfaebvHPJ68j5YzCmls4
	rL25HA3QZNBvzXTVsGHI=; b=s3lyHfAh7Dd8N40VjMVnGo26qQzIvmO+7DjYzckRzMybEHn2iO
	7if9xjM9IJUld0EgUDZQMOoqZ2jMYPmOdMDw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798633208; bh=lCkEfaebvHPJ68j5YzCmls4
	rL25HA3QZNBvzXTVsGHI=; b=MBAEZntF+Tst8BV1ZJWp0D3+YsNrpkaatkvn0mwAcajNHI0B4D
	+mG0xR0cL/59UlAER5q+a8+5r2cHzSlfj0APsZt2md6IoDWi4+BzRe37goSY8kkGU6lsL/EjOiY
	0csrwnLojIx9ir4DUX0PWAa+ieKYeFzbhs5llIBAi04+Na+keBxxG/2mZl2of8NuqyGwZO467Jp
	clVNcEgvH1/TP9NX4nbzEgY9JQRBfT8zvvixTPsFyisjZrpH6d9hD3YAf2yprrLacOz/Ar3Hc9a
	/wS8GodwT/cra/qmUnC82wYAE+Anm+7RqkFHhCFmZYX73jkDHbBSYhCXmuAv6WuVmeg==;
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
Date: Wed, 30 Dec 2026 21:19:48 +0900
Message-ID: <20261230121954.968-1-raum.jeong@ucgroup.io>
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

