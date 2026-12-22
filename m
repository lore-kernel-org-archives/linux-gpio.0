Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976766;
	b=N3Uk76k3JjNaoKpdAWAqKV4LL+TNrw2wNiYJPQD6sbCee7XguAcOPNHiHsg+rU1BnkDv
	 iB3zxndbmMxapNA8l3MQBMQiLd/zgddUlzDOiQsl2beurlf7XiGfSSET1D4Rl+dM611p9
	 ac8yU2HSawScsGeyYPVLF5GBPlgzemHNCOrwlHJ/nBIgp/IJZ11zcd8BQc4TY9fInzlLX
	 v+2k6s92QYodkG2wm36ueY0PgWeaZVIVj3m98PMw1s7ZBurOS9kRzAsnJSkYS5FdM4hIv
	 /0kYNfNXToVCbmuCRgOML/aJPHKBC41bSpP2i0W5Z6EVl76WG6KBoYAgMJ2mucRfbNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976766;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=Co8RC92m5UDyT3QHD9rgCdlW/YyLcNhG+GbvUDCb4Oo=;
	b=VxgBZZsSgxSb68vIrbkTLeow0onIpnK7pyZh9HDxuwZ9SDsg92ycPShj4SRrqrmJC/We
	 4WZanGze2CU3u2gSWr5gBxsmExy14cxZOcqzFOFMzUGs/e/x0dMBBPQat3kYFzNZzQuBw
	 N7KP0nU/+oRaCGaEzUXf2sO/4UWH7zrX43jkijeYbIk53/Lok2l2qSoHLoE16Eawf2JVx
	 TfxR6QMFZCoZz/bJeBGGsyOTcXuPg9GFGI0U6mQ8WaxBEMdpNj1nC3F8WJg1/PlZ5dt2A
	 jorNcoXYMG+xQoiGu5gwqHz8z1hIWCVfTiISE5SdDXqjvKDodqFbakqMxb3sFyjj8/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=jSJO+s8t;
	arc=none smtp.remote-ip=212.77.101.9
Received: from mx3.wp.pl (mx3.wp.pl [212.77.101.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700DF606A31A
	for <linux-gpio@vger.kernel.org>; Tue, 22 Dec 2026 21:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 700DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=jSJO+s8t
Received: (wp-smtpd smtp.wp.pl 17686 invoked from network); 22 Dec 2026 22:59:16 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1797976756; bh=Co8RC92m5UDyT3QHD9rgCdlW/YyLcNhG+GbvUDCb4Oo=;
          h=From:To:Subject;
          b=jSJO+s8tbBQcifvsa+iAqsQRzRNntZ1Ix19MSkgE5d5cJlT01Lt2Oyw/5gWWvCfX6
           73nB++TxRR1u36XAwEINtGmp9myL+VorIg55dat1R37ZE2QBPl1kX6KMzpSFC833gq
           dgBhmiJ27DQMfCHKdL+sAib+uWsXDizFppwmYtCsT4WykJCnFvjnd/fTtv4LWnnKJB
           LN71oIwiFioIAE9tWFBaxfgZjAwDTVDLTn2/3Jd7EKuzzT6loSgPjVIObjFGeQjeEF
           Aj9rEu8BpJStW4n8gnY34wSzA4XltKCVJQW/J1YTJaIPDyZylJs42uMQohcptJJsRe
           foimojIYDDLOQ==
Received: from abajkowski.lan (83.5.166.210.ipv4.supernova.orange.pl [83.5.166.210])
          (envelope-sender <olek2@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP; 22 Dec 2026 22:59:16 +0100
From: Aleksander Jan Bajkowski <olek2@wp.pl>
To: linusw@kernel.org,
	brgl@kernel.org,
	gregd72002@gmail.com,
	olek2@wp.pl,
	linux-gpio@vger.kernel.org
Subject: [PATCH v3 1/3] gpio: stp-xway: fix phy4 gpio mask offset
Date: Tue, 22 Dec 2026 22:57:15 +0100
Message-ID: <20261222215913.244626-1-olek2@wp.pl>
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
X-WP-MailID: b45402e21915572bef6ff6273cfa0780
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 0000000 [cZO1]                               

PHY4 reserves pins 17–19. I've tested this on a D-Link DWR-966, and Greg
confirmed it on a Draytek Vigor 2862. The previous incorrect value came
from GPL sources for the DWR-966.

Fixes: 329afb94e005 ("gpio: stp-xway: automatically drive GPHY leds on ar10 and grx390")
CC: Gregory Dymarek <gregd72002@gmail.com>
Signed-off-by: Aleksander Jan Bajkowski <olek2@wp.pl>
---
v2:
- introduce patch
---
 drivers/gpio/gpio-stp-xway.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-stp-xway.c b/drivers/gpio/gpio-stp-xway.c
index 5f1259061c42..0d6c17a933c8 100644
--- a/drivers/gpio/gpio-stp-xway.c
+++ b/drivers/gpio/gpio-stp-xway.c
@@ -213,7 +213,7 @@ static void xway_stp_hw_init(struct xway_stp *chip)
 	}
 
 	/* mask out the hw driven bits in gpio_request */
-	chip->reserved = (chip->phy4 << 11) | (chip->phy3 << 8) | (chip->phy2 << 5)
+	chip->reserved = (chip->phy4 << 17) | (chip->phy3 << 8) | (chip->phy2 << 5)
 		| (chip->phy1 << 2) | chip->dsl;
 
 	/*
-- 
2.55.0

