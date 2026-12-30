Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.128.194.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645130;
	b=sGi0j0+jyl+YfQ4aeqbOFIvQ2atfKN9/l+1wsKDKU/cOIwo5Bqxqk4uAAuiC3uQbE5JW
	 VsvJT7qiaES4qV1HYLR0HDrPliZDF8X061Rd2cW7xWJmU7xfBPWb2RcH3W1dwUV/jO5iC
	 Q2HKxU4IXhNJRK1kYU/wGELxSTVSbW5vRFo3o5nuh2T+8UN5PSQVZIsCtiJPd3SNNJa1/
	 hxN4SpLhUUyluXynl6YSc85srv2ItG/H/7zKbwB7QZ4hmrVON7Id2zyYynG9n7oxiIx/v
	 Wa5UJelCDr7mMdwnbluhDIV7JxxTGq8OQpKPE0dCQc+GOFRn/WDG5pX739EhXkou8tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645130;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yuzy72msBisyUhlDUNg9KvM6uSfpKIgm7lNfchp6Qm8=;
	b=ZabPEPISupJn5YzNMCMQzToETo1XYijH5nBzo1j12CXhjxWMdBbQDiwGNvxodn24GpFU
	 lNzuE3tjSmab68FQm0yQ+kce3GFVmZBGKA/LAD+THTUAkD8JCs6pb0n4I1UUcPKxAYLxO
	 nAIjZ6WlEgtfcEJFVqVc2V9CnGfrWL/84HVm9svFdHdGzlMM1MNgtnwguayTdAT8Cir9a
	 jM/AGTZXSPCjRMPQj/6SMDvwW3Nk6HMvS/g6LEEq7fq/yenMFXWV+wVUXWCkTleD+9jZ+
	 mjRVP/HmPbNauAk/ZL37Z4eRiVR5Hdf+xazsZ3OGRzkw9W5p679F45eBmpX0om6l5dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ucgroup.io;
	spf=pass smtp.mailfrom=ucgroup.io;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=5QW1i5gk;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b="L/M5o4mf";
	arc=none smtp.remote-ip=49.128.194.67
Received: from starwalt.ucgroup.io (starwalt.ucgroup.io [49.128.194.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52450606A683;
	Wed, 30 Dec 2026 15:38:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52450606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=5QW1i5gk;
	dkim=pass (2048-bit key, unprotected) header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=L/M5o4mf
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798645127; bh=Yuzy72msBisyUhlDUNg9KvM
	6uSfpKIgm7lNfchp6Qm8=; b=5QW1i5gkhRPYi8FILCr4K9W8tbZn3fUEdXCvOV2Jfl5mYUHlYH
	mYxninv6vL4kUybjCkKZ9OiPJg9Acvbnn1CA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798645127; bh=Yuzy72msBisyUhlDUNg9KvM
	6uSfpKIgm7lNfchp6Qm8=; b=L/M5o4mf87RGn86hr+eeXNiJubzU7eT/82tbGltWxLwI+M0IMu
	uf/hcCKYYuY+Ubowis88aJwWXK0F4ZUitPcn+8Lni/QhDhaMvpPy040W9NMnutXN5NRImrKbT1p
	8aPiZRSgj7Z8b13JyTyIHxfQFBtsziH/KEsHp7+SZrwDqnQ0OQXnpp+6VZ7vdEG1HLv4SIEq3ZK
	uGX0djTb8Q4Xu1F2SmfH2+mm72pEObbz2T8sgo1wiNzzhhBQTRH9TueLiNvmKf8pmERGqDHstO9
	QsTrwg5hftY1m/lg4V7TQD0rDkLDan/MpkGXzgZhtKXV1pG8Bu5CQf1Nm/+iS7djzpg==;
From: Bongjin Jeong <raum.jeong@ucgroup.io>
To: Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH 2/6] regulator: adp5055: Read adi,tset-us before the outputs are registered
Date: Thu, 31 Dec 2026 00:38:14 +0900
Message-ID: <20261230153818.1779-3-raum.jeong@ucgroup.io>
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

adp5055_probe() picks the enable delay table of each output from
adp5055->tset, but the property is only read in adp5055_parse_fw(),
after the outputs have been registered. The 20.8 ms table is never
used: with adi,tset-us = <20800> the delays are still taken from the
2.6 ms table, and a delay that only the 20.8 ms table has is refused:

  regulator regulator.3: Can't set ramp-delay 41600, setting 18200

Read the property before the outputs are registered.

Tested on User Mode Linux with an emulated ADP5055, not on hardware:
with adi,tset-us = <20800> and regulator-ramp-delay = <41600>, the
enable delay field of DLY2 is now 2 instead of 7.

Fixes: 147b2a96f24e ("regulator: adp5055: Add driver for adp5055")
Signed-off-by: Bongjin Jeong <raum.jeong@ucgroup.io>
---
 drivers/regulator/adp5055-regulator.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/regulator/adp5055-regulator.c b/drivers/regulator/adp5055-regulator.c
index 2f3036255..d73f534d9 100644
--- a/drivers/regulator/adp5055-regulator.c
+++ b/drivers/regulator/adp5055-regulator.c
@@ -141,16 +141,6 @@ static int adp5055_parse_fw(struct device *dev, struct  adp5055 *adp5055)
 	bool ocp_blanking;
 	bool delay_power_good;
 
-	ret = device_property_read_u32(dev, "adi,tset-us", &adp5055->tset);
-	if (!ret) {
-		ret = adp5055_get_prop_index(adp5055_tset_vals,
-					ARRAY_SIZE(adp5055_tset_vals), adp5055->tset);
-		if (ret < 0)
-			return dev_err_probe(dev, ret,
-				"Failed to initialize tset.");
-		adp5055->tset = adp5055_tset_vals[ret];
-	}
-
 	ocp_blanking = device_property_read_bool(dev, "adi,ocp-blanking");
 
 	delay_power_good = device_property_read_bool(dev,
@@ -366,6 +356,17 @@ static int adp5055_probe(struct i2c_client *client)
 	adp5055->tset = 2600;
 	adp5055->en_mode_software = false;
 
+	/* The enable delay table of the outputs depends on it. */
+	ret = device_property_read_u32(dev, "adi,tset-us", &adp5055->tset);
+	if (!ret) {
+		ret = adp5055_get_prop_index(adp5055_tset_vals,
+					     ARRAY_SIZE(adp5055_tset_vals),
+					     adp5055->tset);
+		if (ret < 0)
+			return dev_err_probe(dev, ret,
+					     "Failed to initialize tset.");
+	}
+
 	adp5055->regmap = devm_regmap_init_i2c(client, &adp5055_regmap_config);
 	if (IS_ERR(adp5055->regmap))
 		return dev_err_probe(dev, PTR_ERR(adp5055->regmap), "Failed to allocate reg map");
-- 
2.43.0

