Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976767;
	b=gF5IQypKfGp9OPcaKlH8z3thfkGDlzKgHds+16KztgQsvwEqDMdwPGFJdj8Kwe2eCcGM
	 UCco1Z+MtPUdNZ/glTvftgOwa4BvnZVVCrOXhFiFIai+NuJZX5Ljon1hYkkNkHFkcI+Ro
	 O66AHYYzj+pAbSTBe1MQ6j2PFDD/vnvOhNP/iahbD1Pn67ekzlWmNazzu2I/atAlqp0NY
	 4VlONSisJntJYK68+Gc3GwcBT/kUd2UV7dUI9FG46UZpvpuAXzYX88FiqRAsnz2KY6VZD
	 wpgFwiqEzCcvFgnbqB4zceA7PU2dqTz5avb/P4AtpgSt5oQP/zy97peH2I+hVKOc7xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976767;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=fxH4w0HJ3iQNSbA+QvZIG5mwJpctBymqPMKbjgFSHCs=;
	b=C1fZB1Fa603WudfcWYAKbljgYT6d5IKvgj0ah49R85hJS6cL7IGMnrvRnUW6drvdPELT
	 HPpc4+RBpEWS5/TzadaLxLC8/713g2ZDBVvV3C5BH4groH5d1Cm0ymqZth4UEGWcBwn/T
	 l9ZxnpOnsVwOtpl5eRnUcPg4MHzk63iTEwWb9OktjoJ9Ceo6/dfDIb3Xt4D7jdsCiyZDc
	 qj+540Wz+hFfXtnh8WwtjITjWsb4iJMFsFZweL7xqvCU1AYglOnDLMZIbAmSs66dexCJ0
	 jMrV7T7m/q9jO0ZAM1/RuZ/PdIwJTtimbTANrNh78gvqfk3k0270tLsU96pXkshNVzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=QHWTMiUs;
	arc=none smtp.remote-ip=212.77.101.9
Received: from mx3.wp.pl (mx3.wp.pl [212.77.101.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0B9606A31A
	for <linux-gpio@vger.kernel.org>; Tue, 22 Dec 2026 21:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE0B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=QHWTMiUs
Received: (wp-smtpd smtp.wp.pl 24325 invoked from network); 22 Dec 2026 22:59:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1797976759; bh=fxH4w0HJ3iQNSbA+QvZIG5mwJpctBymqPMKbjgFSHCs=;
          h=From:To:Subject;
          b=QHWTMiUsXDeEUfUO7sDj7QRaVDQRy3hh6JZTb79TA6OOPNoAtRXUUD3gGcwFBAabi
           JL3cTNUQqPBbvtRPojePDUHi+M9AKVLQUF84LEXP3wsACrdcQOcRbmFurrjzWK+FIf
           DAvPNLsWuQ5oqltZwr79Lui9N/l7emkBfjAv2NTT6SoQrfXXXcDdfoTTRaZR1P2U/C
           +6f3V5EvCs2Y0Y6XmKZ58iS8+6OKydvFSticXGyOwhmVtc1rXo1IgbScHFIocBgZjX
           NNkx7+hdmOkVs6/i0imEkdBZ5G+dynMePLLcgfRBIUS0PNBNn1mxnqeGg0fzA1uI2X
           UWDCtaka2kWsg==
Received: from abajkowski.lan (83.5.166.210.ipv4.supernova.orange.pl [83.5.166.210])
          (envelope-sender <olek2@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP; 22 Dec 2026 22:59:19 +0100
From: Aleksander Jan Bajkowski <olek2@wp.pl>
To: linusw@kernel.org,
	brgl@kernel.org,
	gregd72002@gmail.com,
	olek2@wp.pl,
	linux-gpio@vger.kernel.org
Subject: [PATCH v3 2/3] gpio: stp-xway: properly mask reserved gpio on ar10 and grx390
Date: Tue, 22 Dec 2026 22:57:16 +0100
Message-ID: <20261222215913.244626-2-olek2@wp.pl>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-WP-MailID: 2a93be2729a316e294331aebfc496ebb
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000A [EVN0]                               

Expand the reserved gpio mask to u32. In the ar10 and grx390 families, bits
8–10 and 17–19 may also be masked. u8 is not sufficient here.

Fixes: 329afb94e005 ("gpio: stp-xway: automatically drive GPHY leds on ar10 and grx390")
Signed-off-by: Aleksander Jan Bajkowski <olek2@wp.pl>
---
v3:
- add fixes tag
---
 drivers/gpio/gpio-stp-xway.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-stp-xway.c b/drivers/gpio/gpio-stp-xway.c
index 0d6c17a933c8..6da4ef5c9f79 100644
--- a/drivers/gpio/gpio-stp-xway.c
+++ b/drivers/gpio/gpio-stp-xway.c
@@ -88,7 +88,7 @@ struct xway_stp {
 	u8 phy2;	/* 3 bits can be driven by phy2 */
 	u8 phy3;	/* 3 bits can be driven by phy3 */
 	u8 phy4;	/* 3 bits can be driven by phy4 */
-	u8 reserved;	/* mask out the hw driven bits in gpio_request */
+	u32 reserved;	/* mask out the hw driven bits in gpio_request */
 };
 
 /**
@@ -152,7 +152,7 @@ static int xway_stp_request(struct gpio_chip *gc, unsigned int gpio)
 {
 	struct xway_stp *chip = gpiochip_get_data(gc);
 
-	if ((gpio < 8) && (chip->reserved & BIT(gpio))) {
+	if (chip->reserved & BIT(gpio)) {
 		dev_err(gc->parent, "GPIO %d is driven by hardware\n", gpio);
 		return -ENODEV;
 	}
-- 
2.55.0

