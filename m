Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197614;
	b=xIKD3luqSkNU3788G6vqZDJnOTnheoayGLpNScT5dRw5sSVifm/WzaHumpyXUcrIruAQ
	 2q+/a6/uRINiy1ueZ432azV+t/M2WvgqlgNnX5Z70bfR2G3Sms+0Ja/r1Hl4goABr6+eO
	 JGbPC5MuIMQgrHpqXB1xr581hLB0UNSctgpogSY0opIa/010rwjy4XTwJESepuC/tVJFS
	 iY5qU1EwpIeA5CO6UcR7IidLYQAaygF0pE8VgnPhkw/XkoSm7THi6H5/p9TxpY1zvtHsV
	 14xBwQ/eUA4sLWLyUqf/zsRGZ0yYnOmYdfZIUFqkDoPIjnO2Qmq0dsCw4LzjD60O57A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197614;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=uANIRA0XNb9ydgwbPPOllGigfrX6CB7nhttws6KlQsg=;
	b=Dcf0puwCkl046KCML7DRs9ANXJXpVscmUizvQW8V5XDs1adb6+tw1AA5wMVyGMsR+1JE
	 aj2EazAEzeLDRKd2Jlg6lVm+bkGjAWBDK+B2qL5S1ncZ6724zrUYfYkmOu1WhYZ0kxiRq
	 KCssTOLdeJ75Q0Wu7vIvN8dfdszbrN3R0iWa83zvLXkcBC4kCWEJSu/WZL/+zNlZ9rk1O
	 UiulZZMoehBh+pKyBoyA9LGhjhMnn2uVRhnOXfZqSEVdivAtYuVj5UXDT8dcVvK7qOajU
	 sk1fc4Go7QiCgvn6ltZM1Fc14O3PSFTDPlezAx7klGa85JEYBcqeHoOyixdKmSic+gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=XcqKnlXW;
	arc=none smtp.remote-ip=212.77.101.11
Received: from mx4.wp.pl (mx4.wp.pl [212.77.101.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D3B606A31D
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 21:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D3B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=XcqKnlXW
Received: (wp-smtpd smtp.wp.pl 40582 invoked from network); 13 Dec 2026 22:33:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1797197610; bh=uANIRA0XNb9ydgwbPPOllGigfrX6CB7nhttws6KlQsg=;
          h=From:To:Subject;
          b=XcqKnlXWbKlc4MXOqVhYT+sVzk0BABTO9LRIPD6yZzhghhBvRXK609njfS4L9dojL
           ASUXBfa9ouTemCJq2+gdvHs/6bw4iA/iKqQN01ciRtFw5Jp1aWHc6GV0F950ZSy1h3
           uXfdXrUvoPdx94rFYiXjg33PXE7f1VcFlv+H7rijR02mB51V1GYbVlvtsg5Nl940oW
           SUCJQW1aD4RVZFLczaIrnqKt92Om7pXsgHgOM0toWHuRlaraRJDyHlZMdWeGkRR0Pt
           uHk0cX9B/9GmHBE72uUtdlwzDyJ2h6kRMtZOPubpFBgLL8g1jmI730dlAfzyLPCHlY
           HVQuWkdt5nuWg==
Received: from abajkowski.lan (83.24.124.80.ipv4.supernova.orange.pl [83.24.124.80])
          (envelope-sender <olek2@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP
          for <linusw@kernel.org>; 13 Dec 2026 22:33:30 +0100
From: Aleksander Jan Bajkowski <olek2@wp.pl>
To: linusw@kernel.org,
	brgl@kernel.org,
	gregd72002@gmail.com,
	olek2@wp.pl,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 1/2] gpio: stp-xway: fix phy4 gpio mask offset
Date: Sun, 13 Dec 2026 22:32:37 +0100
Message-ID: <20261213213328.2001127-1-olek2@wp.pl>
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
X-WP-MailID: 3a10831087934ecea149a9838061b0f3
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 0000001 [kQJX]                               

PHY4 reserves pins 17–19. I've tested this on a D-Link DWR-966, and Greg
confirmed it on a Draytek Vigor 2862. The previous incorrect value came
from GPL sources for the DWR-966.

CC: Gregory Dymarek <gregd72002@gmail.com>
Signed-off-by: Aleksander Jan Bajkowski <olek2@wp.pl>
---
v2:
- introduce patch
---
 drivers/gpio/gpio-stp-xway.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-stp-xway.c b/drivers/gpio/gpio-stp-xway.c
index 477f956844eb..933d0c8aaeb2 100644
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

