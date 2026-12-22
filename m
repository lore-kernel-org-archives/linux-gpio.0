Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976770;
	b=Q3MkOLS0ug7xM8mKOTT5xT8y0KttKDeyxbpZtqZW7me5siDScM/yfSQFhHm3In6MutR3
	 5fwfsxbCCMToLUOOoakoQSuZG69jJmS3pypmFjSkztCD6Icvz/niapmA4ub/tSkypxOq7
	 9dNjI0LQUkcHy8NLUGMC25/MdrMUyZoAcV8XOCE0apTjuYfbjf06utngsb+DgGk7HPYI7
	 GRY75djkRQ6vmxziSziViRGPeUx2HgdRS5/Fx8czHujALmw95gmsAushKBj+uTMdsGtWB
	 XhoFjvMYLBg6lm/cROlIjeWlNPKykLS6LpUgmkJvQu/44RTAfpI3cBR8d3/oPpdIB1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=y9vKGv3rln9kTJg+0V/wdVgG7Ffq3ozaRYOgoZorJ+4=;
	b=Bu+SS/Mj5gkr0T2TAVVSDFAGebNnIE9WjoFR4x1Kx6Bp52zIk2u42gwnmaqfrQRG+d44
	 LY4rW15R58/larN1yOQLj82zOjoVcHQ6EIXe1v0C25tE1ux+EczdYRqVvE9fhKLvCoM5R
	 yeCAE7boTXv+Bg58zQaxp0URhE+noLl0jfBGo1DkBLK8i2KTs8Vp02umBsR7sO4wrS59E
	 sfpRQb14USBLVhN7gaBGolyXOGgUjDN3TyiYQATXCco2hCQ9yzUZfXZnPlc9qEqwI7Jyn
	 S/lZcPpIkrvTWERYn0mqiy/tiNYUAK/0gfx7Yeos+/8BF3lcXr94qiUqCKjaaXiBi2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=GndNekl7;
	arc=none smtp.remote-ip=212.77.101.9
Received: from mx3.wp.pl (mx3.wp.pl [212.77.101.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4596F606A31A
	for <linux-gpio@vger.kernel.org>; Tue, 22 Dec 2026 21:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4596F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=GndNekl7
Received: (wp-smtpd smtp.wp.pl 26652 invoked from network); 22 Dec 2026 22:59:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1797976760; bh=y9vKGv3rln9kTJg+0V/wdVgG7Ffq3ozaRYOgoZorJ+4=;
          h=From:To:Subject;
          b=GndNekl7AayDk749tW0HvN/bv1c4t/NcSXxZX6h/ViGgJKku5jV7sPRLS1AZIk7OP
           pG1TsJKoCu2CUggDqqo6X9AheIuKl3V5G4JzUC28uHaUDTNMBnmiMhrOFPdyEdbRU2
           6Y18Dqh6oRaA+yYOpH7NlBdCovt+1vbWc5tVRLwbccProg0AkE6zix3f01lQghtklT
           g9Lb8unL9yGV+tkmwZkMASDdXYZxqjIEOOJvS2OagGmIy3jHgLLHNAlhM8qFWpTpFi
           snovRf7l7yI2lqGFWGgFOlHzlDYi4tu1CX9c+HjBL1+7WiglRjyE/T2r/wnQzXrkDO
           4bCbi3OqyTV4A==
Received: from abajkowski.lan (83.5.166.210.ipv4.supernova.orange.pl [83.5.166.210])
          (envelope-sender <olek2@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP; 22 Dec 2026 22:59:20 +0100
From: Aleksander Jan Bajkowski <olek2@wp.pl>
To: linusw@kernel.org,
	brgl@kernel.org,
	gregd72002@gmail.com,
	olek2@wp.pl,
	linux-gpio@vger.kernel.org
Subject: [PATCH v3 3/3] gpio: stp-xway: convert homebrew version of valid_mask to a generic one
Date: Tue, 22 Dec 2026 22:57:17 +0100
Message-ID: <20261222215913.244626-3-olek2@wp.pl>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222215913.244626-1-olek2@wp.pl>
References: <20261222215913.244626-1-olek2@wp.pl>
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
X-WP-MailID: 0d797349622293047832fef8aec14e51
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000A [cTOU]                               

Convert homebrew version of valid_mask to a generic one.

Signed-off-by: Aleksander Jan Bajkowski <olek2@wp.pl>
---
v3:
- introduce patch
---
 drivers/gpio/gpio-stp-xway.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/drivers/gpio/gpio-stp-xway.c b/drivers/gpio/gpio-stp-xway.c
index 6da4ef5c9f79..622e0077d023 100644
--- a/drivers/gpio/gpio-stp-xway.c
+++ b/drivers/gpio/gpio-stp-xway.c
@@ -88,7 +88,7 @@ struct xway_stp {
 	u8 phy2;	/* 3 bits can be driven by phy2 */
 	u8 phy3;	/* 3 bits can be driven by phy3 */
 	u8 phy4;	/* 3 bits can be driven by phy4 */
-	u32 reserved;	/* mask out the hw driven bits in gpio_request */
+	u32 reserved;	/* mask out the hw driven GPIOs */
 };
 
 /**
@@ -142,20 +142,21 @@ static int xway_stp_dir_out(struct gpio_chip *gc, unsigned int gpio, int val)
 }
 
 /**
- * xway_stp_request() - gpio_chip->request
- * @gc:     Pointer to gpio_chip device structure.
- * @gpio:   GPIO signal number.
+ * xway_stp_init_valid_mask() - gpio_chip->init_valid_mask
+ * @gc:         Pointer to gpio_chip device structure.
+ * @valid_mask: Pointer to valid GPIO bitmap.
+ * @ngpios:     Number of GPIOs.
  *
  * We mask out the HW driven pins
  */
-static int xway_stp_request(struct gpio_chip *gc, unsigned int gpio)
+static int xway_stp_init_valid_mask(struct gpio_chip *gc,
+				    unsigned long *valid_mask,
+				    unsigned int ngpios)
 {
 	struct xway_stp *chip = gpiochip_get_data(gc);
+	unsigned long reserved = chip->reserved;
 
-	if (chip->reserved & BIT(gpio)) {
-		dev_err(gc->parent, "GPIO %d is driven by hardware\n", gpio);
-		return -ENODEV;
-	}
+	bitmap_andnot(valid_mask, valid_mask, &reserved, ngpios);
 
 	return 0;
 }
@@ -212,7 +213,7 @@ static void xway_stp_hw_init(struct xway_stp *chip)
 				XWAY_STP_CON1);
 	}
 
-	/* mask out the hw driven bits in gpio_request */
+	/* Record the hardware-driven GPIOs. */
 	chip->reserved = (chip->phy4 << 17) | (chip->phy3 << 8) | (chip->phy2 << 5)
 		| (chip->phy1 << 2) | chip->dsl;
 
@@ -250,7 +251,7 @@ static int xway_stp_probe(struct platform_device *pdev)
 	chip->gc.direction_output = xway_stp_dir_out;
 	chip->gc.get = xway_stp_get;
 	chip->gc.set = xway_stp_set;
-	chip->gc.request = xway_stp_request;
+	chip->gc.init_valid_mask = xway_stp_init_valid_mask;
 	chip->gc.base = -1;
 	chip->gc.owner = THIS_MODULE;
 
-- 
2.55.0

