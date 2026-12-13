Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193470;
	b=LqktipaFb05I3OT6b40HhH1H1zP+yejKd1K60HrFxqtUK82AyU4WKPqFg0y8fmpI+LKt
	 CGZ5/pPf7eKYLaEMYQQZ5tTcMW+PeskMvL0OAqk7BewET0/eHh86+P3+31l56bbSHofPb
	 6/zf7iOwwqYEIF7znfK+jQSji/V9IwyvySSqGMrx86EFnpAcnCaKBnXQeaYIUoLV4Dnv1
	 EGdPGn7zmnA02dPluNdsVau+77nTArZkUZLYMm7WmoEQetDfbGxvJoyBnwhguhRq+T/Bs
	 hAvJdhIpaB52WBR7LVyuS0xldRJGf/ZivPWbSsmBEXwUF2QxLv1/4A8Y/iDWPzEJFPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193470;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=ktjBZ4qabB0I3WXtTaU51I64n/d2aE7/HkXY62DkA8c=;
	b=L0IOgAQOiQGAksy0X/UYetWuULIyAhFsODULBwxR20BfOtnbw/Uf21QhiE/WT4nvvOXG
	 ecmyQkryUzRW1RFpGFIOV7yFDj0dtTX9EYkqiHg8yYGfOsagyh4X9tTWrISQlpH8pn7FO
	 Jn/j2+inY8izADBAtWL880eFGxWC6IoHvzGOspDWrUOEQrsYSOy7X5vx92a05PkTrO2RK
	 s0Y2HN0ZqXbXa5f6fUWFXNLC+gGZDM9ojwe7TlNwzC7SgeLr0hKqY7WUBx5/xjE5pYuG8
	 FTIWNlnz1sVi+JcngIvepFpsgBKvGJKCFXz9Wib0cCDiNjizf4PdZRXihvyWIrzzpTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=Mr2iQ6ZQ;
	arc=none smtp.remote-ip=212.77.101.10
Received: from mx3.wp.pl (mx3.wp.pl [212.77.101.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4F5606A31D
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 20:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=Mr2iQ6ZQ
Received: (wp-smtpd smtp.wp.pl 38478 invoked from network); 13 Dec 2026 21:24:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1797193461; bh=ktjBZ4qabB0I3WXtTaU51I64n/d2aE7/HkXY62DkA8c=;
          h=From:To:Subject;
          b=Mr2iQ6ZQ0/vX9BXa/fPHv1K79cFPPswjGi9R7SyzxBJs+QQWt60Oo0jaO7T+Ws6W3
           uSPq1fU1oqrxdDf5fhEmNLQi1/JL2BtzPJdtWtlQAhEzSVEwLImwarUsMsqawtJfsl
           Ji7XUE/QMpfxpcyy5SGZOkUc5AObl0ZAh7H5PsWVTgLfxa9FBFyV4+x9w879VVbn0W
           1KrGg9dkM//rmDnv6k23GsyQCXN6+y8VykUPrYmphqh83tOd3/ThzvvU1RtO3n1CGe
           CX7TGUFYdjldcH9ijYDcdjULNjqD0+6SprjHTji2Ua3AgyuzupPBIFGV2sIG+DekuT
           q1XppjDBMgDHA==
Received: from abajkowski.lan (83.24.124.80.ipv4.supernova.orange.pl [83.24.124.80])
          (envelope-sender <olek2@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP
          for <linusw@kernel.org>; 13 Dec 2026 21:24:20 +0100
From: Aleksander Jan Bajkowski <olek2@wp.pl>
To: linusw@kernel.org,
	brgl@kernel.org,
	gregd72002@gmail.com,
	olek2@wp.pl,
	linux-gpio@vger.kernel.org
Subject: [PATCH] gpio: stp-xway: properly mask reserved gpio on ar10 and grx390
Date: Sun, 13 Dec 2026 21:20:41 +0100
Message-ID: <20261213202409.1152181-1-olek2@wp.pl>
X-Mailer: git-send-email 2.55.0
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
X-WP-MailID: 9fc9b789cc804a59098ea8d597b11d0a
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 0000001 [QdKX]                               

Expand the reserved gpio mask to u32. In the ar10 and grx390 families, bits
8–10 and 17–19 may also be masked. u8 is not sufficient here.

Fixes: 329afb94e005 ("gpio: stp-xway: automatically drive GPHY leds on ar10 and grx390")
Signed-off-by: Aleksander Jan Bajkowski <olek2@wp.pl>
---
 drivers/gpio/gpio-stp-xway.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-stp-xway.c b/drivers/gpio/gpio-stp-xway.c
index 477f956844eb..02f1e541558a 100644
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
@@ -152,7 +152,7 @@ static int xway_stp_request(struct gpio_chip *gc, unsigned gpio)
 {
 	struct xway_stp *chip = gpiochip_get_data(gc);
 
-	if ((gpio < 8) && (chip->reserved & BIT(gpio))) {
+	if (chip->reserved & BIT(gpio)) {
 		dev_err(gc->parent, "GPIO %d is driven by hardware\n", gpio);
 		return -ENODEV;
 	}
-- 
2.55.0

