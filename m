Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.128.194.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654603;
	b=3cYMhqH8HjeIg9BU5SuE3pS6jq94PK5rX4JJgW+FsHytOCK/Y4KrFLweFPOAPeS84l/z
	 D0sBMzLdx6S3NakLHEvIVpnCWv0+ox8eu4yFdihqFIwn14Jj/D0vsyGom+Ttk1mZu+sV1
	 72bQRapfKaPNgNknQ/C3UCa0WspLMTqbVE+rV8SfkAYSw6J1E6UZQVPesDHH1wbo/kNLW
	 NQ8ZphOobbv0CjM/fib+mVUd82/wOX5Mt2tZNa+DhmlpogRZnFZLllYBm+bypJzZm9w6l
	 SXv0hMO/VbZnXK1nPEnDlkcm35wgjH7uvdd6ycQebAA6GsHuCgq1Y766CSpkiDzuB+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654603;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TUlmURwwpl2Zdz24DWEF3D5rVPnF11CQtNLwpmYqoKE=;
	b=gCHJoXWtMrsz0yw0O+DHx2sAX8pGAp6CQi61f+3fRhB6gZs+JVaNrPfd1iiWC8zTPAmo
	 VQ1czLRjfOj0bmxQSEQYgrHkfYsOU87i7z/V7LTKaMYFhsbakezTI8zxrVldGsweg4cwu
	 UP9eyKQFf/XIbRfdvdXbWRbg+yQ0EqEs8AJ+g/qNym4eNgwJQnLqYYnY1KC1Eqlqzhg4j
	 6A17Dr8obB0SYmgWD2pUp4i3G0vqxaCV4AOYgVsrPcC8UcoAkJLbem8b8XaWytWKDR9Po
	 CBKW1fp5JdKQjStU3esN+TZ6gOsvAOU6wsd/gCa8BoLeGRF6ex/qnd6Z1jYRg2cQoiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ucgroup.io;
	spf=pass smtp.mailfrom=ucgroup.io;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=2cFZHS8Y;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=XBNATOpw;
	arc=none smtp.remote-ip=49.128.194.67
Received: from starwalt.ucgroup.io (starwalt.ucgroup.io [49.128.194.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3DC9606A31F;
	Wed, 30 Dec 2026 18:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3DC9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=2cFZHS8Y;
	dkim=pass (2048-bit key) header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=XBNATOpw
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798654597; bh=TUlmURwwpl2Zdz24DWEF3D5
	rVPnF11CQtNLwpmYqoKE=; b=2cFZHS8YeAi/VthWxNeTVxURv0mKymthHy/8fhk5emR8wUByQA
	XD7a7iN5Y6+vpN4Kut9XwGwlADOdJqq8w3Ag==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798654597; bh=TUlmURwwpl2Zdz24DWEF3D5
	rVPnF11CQtNLwpmYqoKE=; b=XBNATOpwhzfb2rUD1qSE96Fsdtq0RFZcvZ2ANntGHxymZ6Tg+8
	LSS095uNLA3dFAe2dIQNKl/jL4AV/EWkFct+DzXnXIaj/gn7bLzGMA+dUql+lGfi1zSHE4Sdwtd
	SkusoBoIWVixMFhlS0Mzfej81daOka7dynoX7sJAD5me0u6lAB5B6rZgfnyG+l19yN8p3ETtjLh
	22tgIUuHDxRuSxaecS1YpsU4Jf1FfIMEia6sQhrkG8zpzULnTHd6rf0bMbFUehMPAjxzs6fyk3+
	nyyPATLCIy04crXhK5NalfBfy/hH0RCu1MHxgqgiabP04+kArkqDb4g+OEYq7Mr4HHA==;
From: Bongjin Jeong <raum.jeong@ucgroup.io>
To: Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 3/7] regulator: adp5055: Read adi,tset-us before the outputs are registered
Date: Thu, 31 Dec 2026 03:16:07 +0900
Message-ID: <20261230181612.669-4-raum.jeong@ucgroup.io>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230181612.669-1-raum.jeong@ucgroup.io>
References: <20261230181612.669-1-raum.jeong@ucgroup.io>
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

Notes:
    Changes in v2:
    - Rebased on the new patch 2/7, so that a device with adi,tset-us =
      <20800> does not change the descriptors of another device. No other
      change.
    - Also tested with two devices that have different adi,tset-us values.

 drivers/regulator/adp5055-regulator.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/regulator/adp5055-regulator.c b/drivers/regulator/adp5055-regulator.c
index d4deb35c3..9f4b359e1 100644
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
@@ -375,6 +365,17 @@ static int adp5055_probe(struct i2c_client *client)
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

