Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201435;
	b=eOBdGledTsMs8gn3nCnZe33QnCpi5SZTPoKCO3BQqgsAlUwJxsFO8johCg8z0nPjNXNl
	 P7xKRP0nNMItXZfmlb8UFJssGaedRqBnyLjmiZjgA0eJiIbjQsSs5QTdTLsuO+mfqx+CE
	 qI+VyWBThN4vAQnlwSM9lYBozEmddemVu0ubKNS6AEXwrrMT5X0+nUaHSDwrnnKYSPEpr
	 69FDODqOt8jHZ22dzbwWq0Eo+s2m+TWVi/nBvA9yoYipWFe21n8P8uT1ABFhYdkhpPPtQ
	 Qgd5KFpxSt6ePHMIGxXZok1Q9nO9Z+jpEYN8HKYxydMGyREtb1RVmNXTj/bcy9q/IMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201435;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=/VcBHO9qHGP4CPfXudqxRRmJjvr3XFXuePo2ywFnEHc=;
	b=r2A/RaHb0vXHMWIvgLJA0GoP8EGW2T9eYO2/hj8WXfhqAP0AzrdQMTM5N5hTmtCINK/s
	 BsbnZflXp+TebKlXWDWBRo++S1vwzZ7WhBhwegmNemK5zyW3dqNyu6zFjsM31gJ/+o7K3
	 I2gukFmjL0W5AHgxTu4hDAiSkOc/ebfrK0AUPd1yk6tUSTyQpygq0H+cS9TUzl2JkhfiQ
	 72SBnqS+p9KineF//yPInLZXL+UBoLRiZ4iroWOmqHvFPhqZkQn9XnJhV53LBBh7JSlP/
	 5pmNPiZbi3KjBsrZueOWip+ETckAw2lxDkbBHqeFxamDA7k8Z076iwU3WxTMRsUy00A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=C88mkE5g;
	arc=none smtp.remote-ip=212.77.101.11
Received: from mx4.wp.pl (mx4.wp.pl [212.77.101.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F8C606A31D
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 22:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7F8C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=C88mkE5g
Received: (wp-smtpd smtp.wp.pl 34304 invoked from network); 13 Dec 2026 23:37:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1797201430; bh=/VcBHO9qHGP4CPfXudqxRRmJjvr3XFXuePo2ywFnEHc=;
          h=From:To:Subject;
          b=C88mkE5gJKT44VkeQJqG49hvJuFPn7bgCCWFELAsw+MGeuj+OVBIkOM6oECCOOcw7
           kJHS+U7yF5mJdbOLGvfdIu3WB1tsM4UYZRUXXpHrh/6ilzbmlzA9JsXiqnjq78nJWz
           /md1IbUWrFm3m52ZNoRuOqA9N9ngNpi59vUe+7pP9c/lVI5apQi9Q2jn6ANa2xSkWg
           fIyqBCZk+biJy+YFwMVlXESOnjV9gt8Yj0S9jaSSKuUBo3X0Pr0w3pIWJTIx5SEqan
           EbX2mJkEu/ckI8ufMWGtqg8KwCECPLstOmDNiPqKzpW/HRWWANg2aYGkPE7o5GkLBs
           mUDaeAinfw5pw==
Received: from abajkowski.lan (83.24.124.80.ipv4.supernova.orange.pl [83.24.124.80])
          (envelope-sender <olek2@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP
          for <linusw@kernel.org>; 13 Dec 2026 23:37:10 +0100
From: Aleksander Jan Bajkowski <olek2@wp.pl>
To: linusw@kernel.org,
	brgl@kernel.org,
	gregd72002@gmail.com,
	olek2@wp.pl,
	linux-gpio@vger.kernel.org
Subject: [PATCH] gpio: stp-xway: replace unsigned with unsigned int
Date: Sun, 13 Dec 2026 23:37:00 +0100
Message-ID: <20261213223709.2025129-1-olek2@wp.pl>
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
Content-Transfer-Encoding: 8bit
X-WP-MailID: 559621d121040d35f5f80d6d09bf86e0
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 0000001 [odLX]                               

Fixes following checkpatch warnings:
WARNING: Prefer 'unsigned int' to bare use of 'unsigned'
+static int xway_stp_dir_out(struct gpio_chip *gc, unsigned gpio, int val)

WARNING: Prefer 'unsigned int' to bare use of 'unsigned'
+static int xway_stp_request(struct gpio_chip *gc, unsigned gpio)

Signed-off-by: Aleksander Jan Bajkowski <olek2@wp.pl>
---
 drivers/gpio/gpio-stp-xway.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-stp-xway.c b/drivers/gpio/gpio-stp-xway.c
index 477f956844eb..954e5efb0955 100644
--- a/drivers/gpio/gpio-stp-xway.c
+++ b/drivers/gpio/gpio-stp-xway.c
@@ -136,7 +136,7 @@ static int xway_stp_set(struct gpio_chip *gc, unsigned int gpio, int val)
  *
  * Same as xway_stp_set, always returns 0.
  */
-static int xway_stp_dir_out(struct gpio_chip *gc, unsigned gpio, int val)
+static int xway_stp_dir_out(struct gpio_chip *gc, unsigned int gpio, int val)
 {
 	return xway_stp_set(gc, gpio, val);
 }
@@ -148,7 +148,7 @@ static int xway_stp_dir_out(struct gpio_chip *gc, unsigned gpio, int val)
  *
  * We mask out the HW driven pins
  */
-static int xway_stp_request(struct gpio_chip *gc, unsigned gpio)
+static int xway_stp_request(struct gpio_chip *gc, unsigned int gpio)
 {
 	struct xway_stp *chip = gpiochip_get_data(gc);
 
-- 
2.55.0

