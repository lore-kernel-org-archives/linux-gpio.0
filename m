Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798156311;
	b=mQYPonpkNBFGVEXWr4AVRpygIW/3KtFLWXbex0XttJ6rp1Vr/V5i3kKN+qusSUA7wFph
	 oIx8CA6KTRcbaOyzTbdAm+uaYCCynBuqt4YRdENiPusnweljkEAbYVP6aT+Ciml5gkPKE
	 uY2eMwFeLKtVyuTuOTN0Wbw61wBq9/ppsY3ZoqhjH/s9ujnPydbezaoGwDXkn/fGImyBG
	 1eWw3Yeo0jo+gACXkfdpS2jfLSyobUGQgaJWbf3kV6dcq45QwbyfzM/eD0MV15MDvwlB9
	 P/FOT3YFFc8WzEn3v6nBvyVRxY1EGhiFxaJCJ0UeZQ4IWVhH7kkyO1KfHCjmxvpvUFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RkaFqTHQhxETdOyuEOuNoidkt9MzvlaJDH5oRcHDpKc=;
	b=zUHKdEzJzO3H5BZo5hFSjUGSjLZdqBC9pjVhU5OuF3fyt6Hcqj2uiDnuD8Mk6m+NKbRx
	 OhqZhNz+4/YvwtYk8PBuRVF3A9qx4IdpoYVRLVXCEB0VNAAPYFm0001Btlr2tnrxwr6g5
	 TZkQnGfat9SGjFCch9u4y/Tz8JPHLofDIICPLVbwjMuSUKS/btQ5D4xjQ0PDoSlXNz7Fz
	 oGJ5kaIr1JeGCU6oeEKFTHyF+x0ITKINAfA8RIoqYxO777lnBibxnBVNrPIVkEEMqeNfy
	 C3+dV28INQghGWHGtHCGjDa4KcY9TewmYRhSI76oQsHHc+MnwHKUOeFCv2An75Elvpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PUcoOJZc;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E851A606A324
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 23:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E851A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PUcoOJZc
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so2662750f8f.2
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 15:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798156309; x=1798761109; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RkaFqTHQhxETdOyuEOuNoidkt9MzvlaJDH5oRcHDpKc=;
        b=PUcoOJZc7ozH6AUgmfGDvf6+CoiHfWKT5IZg6juiWh7odU1H/Gk6nnLXDzPJpZFaEe
         HiGBBdUL97VzG/SwocRHxlMBDlu9MqfT3/l8qza+H/5v1Tsv/Z5g0VH5vXgopZX6WH52
         ZkG8kJxXgqqRCASCFqb/TpRWQr4HeuXMIdKpABzbUeJYxF9920Pf2mSeZrIFzbkM52X4
         80xbQThDFS0bSWvqM8T0z8vW6Si0Bx+fbzD94H26gFb9La/K4wMBxjkJhrXYmL9mhGoG
         fPpVIhrlssmqG+A7C9ICUBtrLjTMTEEIMBmZo8oGBkLLXrT/9eFXSKBYfEFoJbCdcXwL
         dYIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798156309; x=1798761109;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RkaFqTHQhxETdOyuEOuNoidkt9MzvlaJDH5oRcHDpKc=;
        b=dHMfmG4HMOHOZP/RJjMhu1MP0vQ0nfulgtZhHiiD2TJ+6bpOMFA6HS90zXULr3a/M4
         5I6b1lBJ0cyWeCdEs84yrZS4ha/fonPLH4oPkRUUNdDJxdw71nQvIMOnREFwnEaL1WAn
         YiQyLgg01OpY/m8oenXAPus5FNXqZf2VpOdBz4JdkTfH0yQWMS+ASCNHeHoK9N3TX0SK
         jjTprogV2e/6rpowG2zncKhI5R02hTj3lH4lClF2Vt0Pfzdeie4XsXbe+Z6civmZMd3K
         plCxGaU4szEVxidMI7u1zKsDaSfsawYVXDzP/DH8QSJCTwFRWV+5NGrwqCFDP9vZOAHm
         bxAA==
X-Forwarded-Encrypted: i=1; AL+hErG8Ro1Yjs6tNXbqUdoP6vdCMvQLW/kIFAFOB853C7H3O7KZFTmIg/B6Bih4ddibiET+vkyir4uSntnh@vger.kernel.org
X-Gm-Message-State: AB4q+uEJPx4DyRwERtMh24jwDSGon9iiFbweqXnvmrN/P1d9OyKBg4n2
	YAXC+ZXG8c8oWdhXOEltQJzeuAo++YjIDrzZV3sEAQz8u74JCI+Dm3FO
X-Gm-Gg: AZFdTZdt5JjrG5nALmTJgNWBSFglOkZ3pspytTNjEMbaNYZVz+VXI9y3M0v5bnF/VA6
	0SSyxHc3HVPlo9nLPzRPyZbGn7JegPSGCDVG0atQ+4nSBnz2/DgC+t2IlZaMQfXiSn/T+61z2YD
	1fosF1OjEJu34eNiSOGhCOtGVu8s41anP8xm1L7p8pk02/uCbAMQ7XQYgBDTz3aM39EQHDNzVa5
	AW+uRAfQpD7xY/yseIGnP83Fa2vJawSIn7riCJd1LDUHy9JJ5RaTFWtEq4rYg8xyDw0HvoHDOk2
	gsp04ruYhPRvj2KS9OO4KipbH1O9Kn3SAN0nApZV1lQe6+/clZuzlfE5mYSPOhv9k0ucS0NQZHp
	XC1Wt8vqIJSjiXZXLtv96wmpYVBt6l4rTYZsD9RT/SODXtwL57odH4dUnO/qcVq/OFvAkYTlbir
	76jBTiGkv51qETHjtM+ArfoniEN2KMuYLy4bZVw3DuOPg4KMEy5GgtiN03WWFoBql7B8+5b7S5P
	Suiz1r3UHZ+9rIlpuvgdnD27jGnrLfr5KjE6FL8LXMGSxxA/4l8A/Ll8wFDxgImjNCYcQ1mxU4D
	ohHvd07+eQ31UQClXQFr8aVmN4MWIJq8qMSkzobIsVUKG6Qp4v+P0j/A+7RUOMcK8Q+KyQ4AGpT
	yZoYOYC0noC9s4uUq+Fz9sVGXVbRw9S1JVcY=
X-Received: by 2002:a05:6000:2c05:b0:4ec:ba9e:bce4 with SMTP id ffacd0b85a97d-4f005e129b4mr18147166f8f.14.1798156309366;
        Thu, 24 Dec 2026 15:51:49 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm18208705f8f.10.2026.12.24.15.51.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:51:48 -0800 (PST)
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
Subject: [PATCH v6 04/10] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Fri, 25 Dec 2026 00:51:24 +0100
Message-ID: <20261224235131.607267-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
References: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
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
index 1cb26feec58c4..9b9fbbcd78a17 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -295,10 +295,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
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
 	if (ret)
