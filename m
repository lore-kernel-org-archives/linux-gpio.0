Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244045;
	b=2aOtqkFhAXmRQUBNclAHYaKMTSbVF8FIIhcPAcGUNwoLSG6ds2VBEb9I2h0gPap6H/Dz
	 o4qy8o8Obd6XoQdSVNhINlzRuxwm+UeYaVWhcdoqbKEavzvNHCozkNzA0SWJBf+VZwI3L
	 lFzw4OTxoaa4TTlP9DPNcMFRSr7juuRuQ2vOcENHLxT3pgeuKx5H8lWMQUVz7PfO0iid1
	 qYqtsqlwd+ZcOtH3o9IsIvcpM9lKEbwv9MZ7lUjThha3gewLys9l870yWk2W1HZB0mfYy
	 UcK49v0aUZ4HDbVimc622PWbA1fYLj/6FAr5CZ4o10ZnC3dNC1TcA8DIOplWW3lY+1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uMhIjyi0hJiOlIXlNM9ANhN9YFkSueymui7w22p6TLQ=;
	b=pGu7YC7Rt3zsdqVSW/DWp9Z4OT6WwrxSccerhXS0quNRIAnvOPuL8tlWqy3kQtu65umF
	 KqasmnRJQygZ7daioBYWL+BdEHX0zqmbk5Zil1KMj2ylz7uovwxLtlCF8PlnqagWYc7TP
	 2hy8pF+a3I2/2egf7prbvtH+j8Nli1bJX9xL9V5NnP5Gy8KmtHyps4nO2ORyKnm3xYTPH
	 0JlZiuB1MW2dGtrD2PGHOSBHvstnfbXcqNLAP7/phOIk+5eWZE/3JD5QjTCz+5q3BrtID
	 gFUNd5lkcX6muD/fP0OBxTiAoO6nwgazttCRtE7lxovUs4Jvve+M7405TTiS5F6lIsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eMZoCNSS;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99826606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 00:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99826606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eMZoCNSS
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so1440244f8f.3
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 16:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244043; x=1798848843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uMhIjyi0hJiOlIXlNM9ANhN9YFkSueymui7w22p6TLQ=;
        b=eMZoCNSSZXarIm+Xp2d2Eobt2J5UaRbQObRNX+7MB+/lGjgNon5ru+bf3MHozovrRu
         zV7Yf/Sy/3kO0T9U/3q8SvPWF6mbDEe4I3MMRcisZiBqrkeGqhLiVHtaJiQdSbvfj9Eg
         cF5p0vRWRpIuLl05ruworIwtuPHHXk33tJGASuBLaXSiFpY7a5ANoG2QMqYU5LnLH8Lw
         xDhbboNZOzWyq/p+/gRaFZD9CEy5EycjgBLj3+QYonxBrZploj4yVOfRYs2gv3EVnuds
         I0TO61893VuEqE/Z0nfGCo4F+zy+0T6GfOcuxmN+P1ZkYYdYiqDBUI0FbYeyaETkvUlJ
         epZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244043; x=1798848843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uMhIjyi0hJiOlIXlNM9ANhN9YFkSueymui7w22p6TLQ=;
        b=ELWrTxzgdzTtfufCaj7pOGTYBwvAdvWECId5+I9LnVasOsFzd/s3C45cIoFShZEBPM
         0mrDq6voySoSb3tMXuLL/B0NYkuoT5sOfik4oZbugNMGX9hXsUbiUPY/A8R020dUTYQC
         eLk1kyDFlto+mGTejLrOD8MsBv7OjWYo4VsZfJEKTL0GczurnQuoG+i+mxXO/pk+dw2p
         QwhiymZ5y7CceTRK0d9PbK6y243Jj3YAR6RAwMpHy63m+iQ8IDegQ/ujg+MDwqzDj7/x
         UIjDsh9SeYq2Xpz9Zt7e2lbZonQwZLA2CA3DN4y2kym2HzgE6ILFHpD0mIqQ6ldtwl5O
         Pkbg==
X-Forwarded-Encrypted: i=1; AL+hErHkruGpfDtq5RGic6FTnGt73BG85N2SXi7quaZwJwo73SoUCXdfRV97h1UliMqbJ6eRs1vERLSU1mJW@vger.kernel.org
X-Gm-Message-State: AB4q+uFUWSVlVtr3TcMGsFFN8cN4kHogR+mejlZMUihbJ1dGkxBJxqXm
	tLqqwsR83d0rdZkdRSCVeqR95zg+bqswTHtdKCqIQrykco5wJgrUIJC+
X-Gm-Gg: AZFdTZcUmpbNHVMMIbKkWpqRybcbRzN4w+xwTuQkRnmxiPshYUdoJ0BZRjqVXWkqdy6
	l0SzxX4R6NyUkeK0dNdUFn2jsddc731V7Je/xygxSgHwyfiNXqMhjHKQOv7kHo1i0Bt6eS0nWmM
	atcPlogSk/6GwUdb9ZsvSqS1idWjH4+FmYX1bi4i9Nh1GD1K2NrZFwRJKoo6QIwPJJXshpNTg27
	ZPvCvqCkZm17pM2PvP+V+3wlVIJmKoajEasQuyhizpqsDld7GyNLfpUB6VmjmsUS0JQ6L9kLXuE
	cbXyVdNavp0pLwcDkTA+LEM+RnulngNvGcycBtCx0VQfbFU+n98RjrjW5Ufdwql4jQFP4Nexg5c
	hLyFLnOHTaB2CG9R/bMlQmeAOM2+HKMx9rL6tEZZQhiQ2pTr70OyrQPA5E1PJwhvxBptnzINbBI
	hmMlG4Bak/h12JJMe/hEbVex7d0dj1CKoGmo1Qas6QqoszcgiUYu8WdK40nSjieN0luuB3Ry4J3
	8RB2yFV8SMJ0gt753ma7whDEC/MAI5YijGjD5pExvZ4IGzsp8PzX4ETzeQKvm9SFdwiplXqFTX9
	lgemJ1jDvw8YJcyZ2ZE8Om6tHX6M4imbiePbuucxdIdIx9MgXKHjYDmDKRvtlzECagHNDrI9gI5
	qnACnKknjngK9OJUFQXwF7/Slmr7ii21zcW4=
X-Received: by 2002:a05:6000:610:b0:4f1:57ff:5aef with SMTP id ffacd0b85a97d-4f157ff5babmr5247681f8f.8.1798244042935;
        Fri, 25 Dec 2026 16:14:02 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:d183:fc11:6285:4ac7:4685])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm41887584f8f.58.2026.12.25.16.14.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:14:01 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	dmitry.torokhov@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v13 04/10] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Sat, 26 Dec 2026 01:13:35 +0100
Message-ID: <20261226001341.211005-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226001341.211005-1-mauriziocasciano7@gmail.com>
References: <20261226001341.211005-1-mauriziocasciano7@gmail.com>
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

Removal clears KP_ENABLE. If a replacement is detected before
the interrupt is serviced, both accessories can have microphones.
Checking microphone presence alone then leaves detection disabled.

Check the volatile enable bit on repeated microphone detection.
Keep held buttons on an unchanged headset. When restoring detection,
clear the old button state and discard pending key bits that may
belong to the previous headset. Use the same recovery path for
failed enable reads and writes as for accessory read errors.

On a Yoga Book YB1-X91L with additional bias handling, a swap in
s2idle left accessory status at 0x0a and KP_ENABLE clear. The
stale key and I/O error cases were exercised in software.

Sashiko flagged the pending key latch after a swap. OpenAI Codex
assisted with the code, regression tests and commit message.

Fixes: 2880fc877971 ("ASoC: add TI ts3a227e headset chip driver")
Link: https://www.ti.com/lit/ds/symlink/ts3a227e.pdf
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index 98e2c32faf9de..77844438c838d 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -347,10 +347,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
 {
 	bool plugged = acc & JACK_INSERTED;
 	bool mic = plugged && (acc & EITHER_MIC_MASK);
+	unsigned int setting;
 	int ret;
 
-	if (mic && ts->mic_present && ts->phase == TS3A227E_ARMED)
-		return 1;
+	if (mic && ts->mic_present && ts->phase == TS3A227E_ARMED) {
+		/* Removal clears KP_ENABLE even for a four-pole to four-pole swap. */
+		ret = ts3a227e_read_state(ts, TS3A227E_REG_SETTING_2, &setting);
+		if (ret)
+			return ret;
+		if (setting & KP_ENABLE)
+			return 1;
+	}
 
 	ret = ts3a227e_disable_keys(ts);
 
