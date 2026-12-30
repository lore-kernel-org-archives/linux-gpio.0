Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.128.194.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645133;
	b=egBNnDWHhK3Pva9+o0nrjPf7O2+mT9VdYvj/3KFlx/+vbQj8hrs+LCoilEU4EuD86hbt
	 j4yaVin2Jm9gCIEHW1NwKc/48//TwcS2StLW2w0HcepoVF+tOE00YnapITFdK3BYt7eXT
	 OeT56o/WE07ShlH/GyGSJMUDeD4uufvbae9Q8bbYzaFa2UtT999+Kqyo9Zc+WBBrB7zuE
	 ljltmOxQFnP3w8dOgwuW09uwRSbGaZzYR8EFcWJrs6HTPGW5Uo3YOhbR7QaLGyIKCMm8d
	 Oqa+AQpZG0bU69MvNdIUJA9aR/9z9qhQhWop63y+tEy3CO4QgSXfPQCLuY5IEvSXirg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645133;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7heQhHX/f9dkpGWfM09P0NWqb89mCgMvpDpwVI6OSEE=;
	b=jNq3GUV2vW3tIL7e0r0Qg6yQbutzkQT8hFBh2lhQjTa8vPYh4tUTTXdg5uuNw3DBo1of
	 4iw7zwmm2gDsgETjQD42Qwk1lFJ4/+9L/m7/8s5U0gLLCCOG5QA4wcFpV/M0P+Z9Kl5ZS
	 g6Aiiq2+6nhw8GNyZimV4WowFXU2DU6TREMZTupqF1EATW/Wo9/6E0yEkb3G9pgXB93HZ
	 T3oleNpnEmiWvG4HhKdFmRW0dPSSymtMb+4ohe81dDK0U504QKd8xHNXatw4VHmIP5f+7
	 tsDWn2Mn5o0eODeyN0MZ5SxvNa58Ww1AcZSMfa1Kokh5AxLht+AxeIuofIAKcEfzGtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ucgroup.io;
	spf=pass smtp.mailfrom=ucgroup.io;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=lXSxtxur;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=BipbNSf2;
	arc=none smtp.remote-ip=49.128.194.67
Received: from starwalt.ucgroup.io (starwalt.ucgroup.io [49.128.194.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA73E606A692;
	Wed, 30 Dec 2026 15:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA73E606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=lXSxtxur;
	dkim=pass (2048-bit key) header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=BipbNSf2
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798645131; bh=7heQhHX/f9dkpGWfM09P0NW
	qb89mCgMvpDpwVI6OSEE=; b=lXSxtxurtXuSwCbApCqEQ4yoZti8Lqj+GnCkjffKgyD9FLQKJJ
	qac6CPLsXSsBH6h9rtcBSNhS8AvVGUWY1sAg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798645131; bh=7heQhHX/f9dkpGWfM09P0NW
	qb89mCgMvpDpwVI6OSEE=; b=BipbNSf2rHLCRqKNuXHQ/AKPvqx04Q8eInQ7BzbkJFSSVa4Yel
	t39vr0YzmOFkhjx14rdilVtFXod+qDvfkqFbDM56m2mHEoIPfiE5JceZLId/ggd8X9OrCSbmsmE
	PH4HrXmvPif8YHQFgBe/28Floo2pVq29vDPdLBO+uMhJTt6byPMafX+lKlPmKiDHf7PCH/jB5eX
	4vhOOfDsB/cCzrOsShUiOelpO/2XN7XGD4kLTJetyx3oLhDA5sLgTv5R/ekjOj/DJ74nso2DcAO
	am8trZBOemrlM4iztiGPMP3YrXP6wud0M24UGBY0f+t/wP/aGlBuxR5of9R+lblH7Cw==;
From: Bongjin Jeong <raum.jeong@ucgroup.io>
To: Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH 6/6] regulator: bd71815: Fix double put of the LDO4 enable GPIO
Date: Thu, 31 Dec 2026 00:38:18 +0900
Message-ID: <20261230153818.1779-7-raum.jeong@ucgroup.io>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230153818.1779-1-raum.jeong@ucgroup.io>
References: <20261230153818.1779-1-raum.jeong@ucgroup.io>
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

The driver gets the LDO4 enable GPIO with
devm_fwnode_gpiod_get_optional() and hands it to the regulator core in
config.ena_gpiod. The core takes over the descriptor and puts it when
the regulator is unregistered, and devres then puts it a second time.
Each unbind drops one reference too many on the GPIO device.

With the GPIO on a gpio-sim chip, KASAN reports the freed device after
a few unbind/bind cycles:

  BUG: KASAN: slab-use-after-free in gpio_device_get_desc+0x4a/0xb5

Take the descriptor out of devres before it is handed over.

Reproduced and tested on User Mode Linux with an emulated BD71815, not
on hardware.

Fixes: 1aad39001e85 ("regulator: Support ROHM BD71815 regulators")
Signed-off-by: Bongjin Jeong <raum.jeong@ucgroup.io>
---
 drivers/regulator/bd71815-regulator.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/regulator/bd71815-regulator.c b/drivers/regulator/bd71815-regulator.c
index 4c2b20d1b..9cc501b67 100644
--- a/drivers/regulator/bd71815-regulator.c
+++ b/drivers/regulator/bd71815-regulator.c
@@ -592,10 +592,17 @@ static int bd7181x_probe(struct platform_device *pdev)
 
 		desc = &bd71815_regulators[i].desc;
 
-		if (i == BD71815_LDO4)
+		if (i == BD71815_LDO4) {
+			/*
+			 * The regulator core takes over the lifecycle
+			 * management of the GPIO descriptor, so take it
+			 * out of devres.
+			 */
+			devm_gpiod_unhinge(&pdev->dev, ldo4_en);
 			config.ena_gpiod = ldo4_en;
-		else
+		} else {
 			config.ena_gpiod = NULL;
+		}
 
 		rdev = devm_regulator_register(&pdev->dev, desc, &config);
 		if (IS_ERR(rdev))
-- 
2.43.0

