Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197670;
	b=hYS7JC07IyWxMqvq+e3/mkLjyxucFehWM1k7cNkFWqNhrl3eg4vsnM83dw1NwuN7XhNS
	 k6AYZZba45mOw5IFr7yr9PDLPYVh4tr2cNHaQEs73oncGc80tAwRFm+LND2osW7zovHoX
	 Spffdxb4egEZQRLN9HPI+vR/XlLPWFTzoemMWhXfRMe3zzjmRBI0h/MmvM5ItIre8hD+2
	 cDtVHHJQrWEkTrtouFs2Mp/4Sp4YHOvybJN271tSCXpj4phV/di9ydNm3DopUORZ9vX9m
	 FBMcar+ymNe58CX2loUqIsUGcBdI5E8Jq0Jw2O23NCrQGTMfciVrGsf3Cv0nOVkzf5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197670;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=E5HWscEesn9zE3ki22Yt4YUKEHmDgb+t55T7iczzdzA=;
	b=CEbRhyeFJm3ehs4Pkb5HLTmV1sGE4EdD9su8Ijt22GcDsrGBZfQyZ6t1oNhloxVpfKLI
	 dNxX5UMhkOERpoYZae5TXfFw5HbWrSC/wBUcysDIbuqMr9YRkpESaFaOyYfGpomXeD+VA
	 DjCSB0fJDHIhgoNh+B8eAb7y58Ws2uD3oLHPnelQMcpsn2Jy99vJ9abuyGJN2U0aQylgm
	 Her0F2cD3NQnxVYo0XJBvZu/3kvbcRBsdqUtMgYvLInvydyT9Hk+q8MtBFK+JyLJFlN41
	 64n41hcvu17W8aashTBPR5n1m62nbnZwZu/Cg/9+DCbJ66YWH0Bl9dVCqcQm5nMYCoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=mt6871OH;
	arc=none smtp.remote-ip=212.77.101.11
Received: from mx4.wp.pl (mx4.wp.pl [212.77.101.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6851D606A33B
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 21:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6851D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=mt6871OH
Received: (wp-smtpd smtp.wp.pl 26268 invoked from network); 13 Dec 2026 22:34:27 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1797197667; bh=E5HWscEesn9zE3ki22Yt4YUKEHmDgb+t55T7iczzdzA=;
          h=From:To:Subject;
          b=mt6871OHiPBFyULxv7TH8QaGNm/wLgGYaPPWVXDVyGxl4WnsUkyKjIeqVZuVusv0E
           9ab7WEmeYmBdT2Unb2OzzNTw0jVFnJF581gX8jx2gzVee6WJVqEjRp3rtd9ANKz+dH
           2/m5fAdLa501497HU5kMSeSUlEGE20wd0DKUKJLBHx1Yc17qRCjQntbxCTuCjDVyIu
           dCoY6oQnOEXcWv9jKeiesz9lhlFm9fi8gFFMRz8ehaBzyGaKvVaEMyEatLqlU917N7
           744kSHXk4iSY8IERjQPesAwvhhoEHEk0HafH6AhXtoq7OuaC8y+X82Ipzr2mf5Mm2A
           39P87207CKj8A==
Received: from abajkowski.lan (83.24.124.80.ipv4.supernova.orange.pl [83.24.124.80])
          (envelope-sender <olek2@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP
          for <linusw@kernel.org>; 13 Dec 2026 22:34:27 +0100
From: Aleksander Jan Bajkowski <olek2@wp.pl>
To: linusw@kernel.org,
	brgl@kernel.org,
	gregd72002@gmail.com,
	olek2@wp.pl,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 2/2] gpio: stp-xway: properly mask reserved gpio on ar10 and grx390
Date: Sun, 13 Dec 2026 22:32:38 +0100
Message-ID: <20261213213328.2001127-2-olek2@wp.pl>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213213328.2001127-1-olek2@wp.pl>
References: <20261213213328.2001127-1-olek2@wp.pl>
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
X-WP-MailID: d9ce526533129a7e995202cadad44c91
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000A [YTPE]                               

Expand the reserved gpio mask to u32. In the ar10 and grx390 families, bits
8–10 and 17–19 may also be masked. u8 is not sufficient here.

Fixes: 329afb94e005 ("gpio: stp-xway: automatically drive GPHY leds on ar10 and grx390")
Signed-off-by: Aleksander Jan Bajkowski <olek2@wp.pl>
---
 drivers/gpio/gpio-stp-xway.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-stp-xway.c b/drivers/gpio/gpio-stp-xway.c
index 933d0c8aaeb2..ceab2c050bb8 100644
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

