Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305453;
	b=EWSMn9YImnLTfk5rvRd1PuENsbTEC0BUMtrZGKK/kQk37Nyt8L9OGFVkFQn6d+2SoWOA
	 I7sDu050Fd1xdl6IZEsOwnOkzTXAibzH6q8gZkYhqtbcX90pZqzF0kw5voZI7KiebiDGH
	 pdhX3PgNYqrQHYq16J2a6iZIIp6AjiCBXnbNgzH9QV5PgVZkci/LIy5WGThA7Y/lGkfQw
	 0QDR+vO8UMw3KU1eVHEj4TsfpN4rQ3YX25bIz4SikMBk4p5lQoG0KYWf7L0iaj2flHb0q
	 qlBFa2XWxmdwwHNFQyvst8OBJK/oOxEIcOIBSS1rSblOHmTnbdLUlzxga+OhsUGyLrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5Ohm3n5lYOQurFESPI30+JCZ6wI1mmoI5+7BKWoZNWE=;
	b=3ESYzqlm/NQwd4t2VJX3q6swO21Xckr+ZoR4znihtR6Pj4ljulCh+YrIHK+eZo/rcFq4
	 MQz6mbhsCeWUT++tGaq164SedsX7huO6imJfGxlfgbDjRDPNkSyuvV/8EgeGp7enK8Ogp
	 ABB6lyccKVyjo17OwFsjpH+sllTrDDWy5tWL/0sIxbxbwcE2AqUlt1nOf05aWoWDOEYLE
	 TPV+kxoysgHiZApXxNJpW1u2KVNX4FsjyIxFQ91ME9UyeEGx7nlaxoQ1194rEweRtsghV
	 RJVB2YpfW34hRkPDZC9jr7w8zezsJakW+16/JKdNNS4v/+XD+TcDWgAYcpulO6SKtwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVcmKAK1;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 516E4606A326
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 17:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 516E4606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVcmKAK1
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so37855555e9.3
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 09:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305452; x=1798910252; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Ohm3n5lYOQurFESPI30+JCZ6wI1mmoI5+7BKWoZNWE=;
        b=gVcmKAK1+TBIiaOFON68Ud8sEZD2qZV3XIcdupqwqEPSXaXSHFm8x7YncRm9XSDmYC
         TOZU6Grym34OaRseBaK4w8PRXCY3xW6qZl5rUQzBo5qpV3Oq8QWu6/vGGCtb9oQoCRNV
         Cm/VN7F+nIgeCWj6OfQrB26dwrEHcnC7I1q99zik1JVeLUw6VIFjcSDzirz7JceVS0PZ
         hLtUeDk9rCSZ2Wiv0+q8B1+RWLRzSoOdqGRniF6gd+AMDh3sdQC5JxcygbN7RiRwDx6x
         5t1nloOCHEAjm5GmOfcyExs+OtV6aEVIOMmHKkZ9deWj3uGCbCUzfDJwATmuGj5Fqndm
         LyQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305452; x=1798910252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Ohm3n5lYOQurFESPI30+JCZ6wI1mmoI5+7BKWoZNWE=;
        b=LihWZ81BND+PcdKCmfYU14Ck55RPKADXiyJHeB6Vk2/gvEAFlci9kiLfXRjh4lvvBi
         G/lrgKAX28QAsq3EopotLBVyphQvL6n0s/wv8agrpFfPnHphxPIbNUVwB1dRLuzJ1BGn
         xlf8vN7yr9V6PmSOqUFTdrtQSqRKuHF25Ojp5iveSgQehdadArJaf5ZKF0a0bOd5dNMZ
         uz5OrJQOT4Ss/Wo8Jq6h9ifo0XRquwPkYD6C/JvDuEgoJty7jlZnaRjupX6/hE+WvieE
         c9XnfcqpKfysPR9JR2bgUl0nGPYNWo+B/DI5RzSJ6hpsinyIPQB/8DI4Ohp6bmcNMikX
         C/RA==
X-Forwarded-Encrypted: i=1; AL+hErFu18Fqtd9VFmyQgQgkxcGcU7rAZdjFe7CO61PBkbYDu1XJzaYfzHHcq+DnO0Nw7PwBkgUWBHT5PjxH@vger.kernel.org
X-Gm-Message-State: AB4q+uE6gVJzmga2MTT8+lPZDN4mB51znDdWmK5WXmugIYb5WFchbDRj
	kA1Qwe+JNQmxDFo9tce/ODmeVEmRKImHntho8bcB30dsRToPPQsNpvyR
X-Gm-Gg: AZFdTZdJFfc+8Bg4dKhPKqSzP6PjAxvq6grHajUU7dZoQWHuUgJP4XsGQ3tOlK2pYTY
	H5M62e4WBLBFeRLScg5G0iVW2DloDJwxupVvgaACtcEhZrzZxq/FdprC2pd9P2e00kpraCtSWfq
	0mxLWf1R95zfiuseQVtyEEoVSp27imXXFxUk0/q+S/MaQy1iq5ItGU2GaJmb3DFf0O//DAXKh77
	lB98lnHyndsqthv/UKsz5hbZk3hfmxBMMzVWDqKjytqC9dZq0ewpAlhbQFPvGtKFXQdC+msX+/F
	YTvN4NE0obKlzJE5dtBl7LENf5IBSsid1B7PH8nXwdvwaiKVBjXP1YA0ckDL8lGNnQQmkWGD16O
	NneRun+esW7UUyhmhLfkczmh49wAnoTuHvgIby6WahPjZGGnWUOJBIDHvVChpYSTfG2wrwbP51k
	2xSdpJeIg9gudp8cYQdaNabMF3U8zIYZrwix0V5taONSNEPcPiZPwzEeG187ZLM/6X9/DTOYbSH
	GPy/CaNkfeT7LsGqjUQbwyyFfSQ7YPbLIbc+Ez83iant/v2vc6EIMfVP0jfI2nsiZK9bCtKAA15
	DO6TTcWzAGMqNZne+8HZjL1nMuHpB/1E6xtuifjQ4CTdZ021zgiCPoZW230XAcomNFQmc1opFDm
	TJO7l6BYfI4vOvN8PP6A4QNhSJF1xCplnGA==
X-Received: by 2002:a05:600c:3e87:b0:4bd:945e:e134 with SMTP id 5b1f17b1804b1-4bdcf8cfb56mr233510035e9.25.1798305451591;
        Sat, 26 Dec 2026 09:17:31 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm403242095e9.1.2026.12.26.09.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:17:31 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: Markus.Elfring@web.de,
	lgirdwood@gmail.com,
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
Subject: [PATCH v17 04/11] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Sat, 26 Dec 2026 18:17:10 +0100
Message-ID: <20261226171717.1271512-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226171717.1271512-1-mauriziocasciano7@gmail.com>
References: <20261226171717.1271512-1-mauriziocasciano7@gmail.com>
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
index 0d41e7b8e790b54eb93caa1490b811bdd94036a4..04a7d4fea87ac605bea0365fa38fa3107f640058 100644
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
 
