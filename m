Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161430;
	b=MAoxoVlGQ9acaQquQsHlsOJN1gvMzeGS8u+agRLojn+EfZxFYJqlrdb214c77NlLxKAr
	 nQ4u2+t45/QTzzv/uGLFXEhP0s3gFHA1NZtAnjMLnFmNwEFJF+1Uj4iQnL3wJHWE3G42y
	 P3uJEZdOGstV7k/JEBcklhqrv2Gf79vlQ59X3UjKg6D9vLaw404AHgRCkkYaultfXqEpI
	 kaDgAfEiAmur2URoyNfg+Ihzes4kh/nxOEUV2pTpXQP0EuokvgMX3uyGPGtPGaTS0xfKF
	 rKDOLcKOgUsamSs6zJmAl3Y+3bdCF45F423sf6llVgnGl0+MUXWcpR+8OTrjmTaTuHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
	b=RF+9dYIC87VJRARFq3k2y/SQiL/lDY6ACXt7VGNrDHkCAZ9XhD0vQZT5nRS5z0CUFQfk
	 5dgABrdp5tKy9V4TYzV0EbN4Mezzfkd4HZdURErPPkBBPdcMBw/BV1dTEmflPJ2pbw7kl
	 GJta/VC/O6dyMmD/8QbaEqpjaILmdnFr7v3UQhYgGjKol96B2w/GGzCqwZnu9NGk+MvL9
	 DItWSbSDffXQRjMuKKWhbxcDRvmZT/e0kkOptTKHQ6NPC1mpR83tA+/iNXLW9gYzIMCqW
	 1JnmMoFYngAG3vCNSQsjM7cPxAYIpz9rIpA1nSEkysiMy+rwNpvUpm0WUqrHARyb85w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0hjaJ29;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F21606A31F
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 01:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F21606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0hjaJ29
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso20256275e9.3
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 17:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798161428; x=1798766228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
        b=k0hjaJ29DMjhJivZcXCOdL3Pb8A4dOg6R8/bG01q1NW/ip55JA4D+0jkpngmIjNCs9
         75v92owMVf31/jLPUrCjHQ8nHlXhh/c50JT/UddAVSxfSVJdEDRklAskqbVg5h7GKo7i
         QqV8qIJ8yMSexpPo11Q6diGFANV/ldkimy+oFyWjXYOTqFJWHeoDls4OPlv40QRz/4rm
         IS2AKoeAeTIH5GnivEnNq1o439Oi4ItcIjjJSLY53LBv8+KKYYXlgZaJvwDww8xqboqB
         ULeYsXAg8r9gurrRuJxFG/dskukk5pHBwClOE7hRGP2IfB19T6lfHLDwM99jLWb8oRtm
         zfjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798161428; x=1798766228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
        b=CUcapdug8Ep5HzkXU9DyTFPbkrCZmm/V7uFfroyc2kDQAKrawiqHU6aRddGeOaBKMA
         4dGY5xPFGNRwIXwJYJaS6itrA+Zo2aMLTTy28+ELy9szEiOxhFcGk7lw+dKY6b89Oyce
         zt1B1//+kGx+AOJEEJ3o+d35JBWlykIVXvB/kdUAqzcpksbEWIgFhLF4koJmpEeqaatf
         zLm4KiSGyUvAWSQOJuAHz5sbZLHBHyoATgdcq+cjhgAsIKIu7KStmozyNHbeNs6HTqDV
         j7RmtuVzqx0g5UKFCo1URXLucpK5QqGUKkGcXedV8mj79HE+aEOJpfBbZ7JImDJ2sdU4
         ZKDA==
X-Forwarded-Encrypted: i=1; AL+hErH8gLZapNfe/gkGcg30XlqhOOxsRqRwNfl9F7mzg6HxWl/Sikq2k11M5dRfw3DqdhmsiQcJvbFiSlTz@vger.kernel.org
X-Gm-Message-State: AB4q+uGzP0Zp+D/eWd95o3fmwLNbvU6jcTrBJB79e9Kok0q2XhpEUN10
	vI/mM84+EjMJWKfYIZVDrt/e++AwekMN9Rr9IR+fH79S6tc+CuaGZZKW
X-Gm-Gg: AZFdTZdbg0m9HDSRCut5WpzAejFwXXlbDu3bU3OXi6ZgY48qKf93+hhSF3vkD+7Eqp1
	KhHiWaS8I5Y6gHNcD7N1/qQaleYH/BmNGumjwA9O1V+T5DGp9eScrJ8j37h0IKc4NILLDFNHh0l
	yuOynN1z+rBBIm5r9ehEffZVcO8VQtMcF/7326RHMzmdPvibZ6pDOuiLBPPA5+Hp1bv+RA4klZK
	hOSVg9SGTbg+HSnt9nSgQxnpnFNXB1nymHWQCF4Oz8rkY94CsgT92tgUvawWFlVS8/EPdeakjTZ
	YBPs269aMLRWNtfsL6JOK5WXRkAwwAwPxV4iQ5s2IT7cLpGzBiAtB9X98HcWm157cOFGplVHVU8
	IKXYxoY2rNbGFL8UnUFrKGv8U6VJ1HJ+mXEFu3Mfi4T9xauzYcB3MWcG1xaOO15zE9wSPj+zRbx
	07uNKl9hzskR6CxrG/15fOY/rcv1iJMRsPQku3DeYhxcMhZmnkVEGAfHyB/lX18YlUtqa7BvQmE
	xhkzfrRRkzQ/WFTclYSrvFCG/agIfnoD+/5wwbAVObqyq3VDB/+WcAOQRRF+GWML/kTCPLfbGmt
	90hHb1fRH9zJlEgiyf9xVkbUqRarwgmDOzwZQN+23DXbWowu/1Y/ZZjJ5+Xvbg4nwhe1Qxajjv/
	Vq8J1/yHbzHvBQ4hFCX5ThHEbUAtO1t3Nox8=
X-Received: by 2002:a05:600c:3e0b:b0:4bd:ca55:7194 with SMTP id 5b1f17b1804b1-4bdcf8e81ecmr177640205e9.33.1798161427740;
        Thu, 24 Dec 2026 17:17:07 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm9005009f8f.2.2026.12.24.17.17.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:17:07 -0800 (PST)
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
Subject: [PATCH v7 01/10] ASoC: core: Allow workers to check for completed card bind
Date: Fri, 25 Dec 2026 02:16:50 +0100
Message-ID: <20261225011659.702203-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
References: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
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

A jack worker started during ALSA registration can see an instantiated
card before the last bind-time DAPM sync. Waiting for the registration
lock while holding the jack driver's lock can block disconnect.
Trying the global lock also delays jack detection during activity
on an unrelated card.

Publish completion on the card after the last bind-time DAPM sync.
Pair the release with an acquire in the worker and clear the flag
when unbinding. Callers must still serialize with disconnect and
keep the card alive while checking it.

Sashiko flagged direct use of the card mutex by a codec driver.
OpenAI Codex assisted with the implementation and tests.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 include/sound/soc-card.h |  1 +
 include/sound/soc.h      |  3 +++
 sound/soc/soc-card.c     | 24 ++++++++++++++++++++++++
 3 files changed, 28 insertions(+)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index c8d0cacbee731..cabab99c4208f 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -91,6 +91,7 @@ void snd_soc_card_dapm_mutex_unlock(struct snd_soc_card *card);
 void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card);
 
 int snd_soc_card_is_instantiated(struct snd_soc_card *card);
+bool snd_soc_card_is_bound(struct snd_soc_card *card);
 struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card);
 void *snd_soc_card_to_priv(struct snd_soc_card *card);
 void snd_soc_card_set_priv(struct snd_soc_card *card, void *data);
diff --git a/include/sound/soc.h b/include/sound/soc.h
index b8703e4ee66bf..c4ea38e4727f6 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1049,6 +1049,9 @@ struct snd_soc_card {
 #ifdef CONFIG_PM_SLEEP
 	struct work_struct deferred_resume_work;
 #endif
+	/* Published after the last bind-time DAPM sync. */
+	bool bind_complete;
+
 	/* bit field */
 	unsigned int instantiated:1;
 	unsigned int fully_routed:1;
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 5cb6d11ce60ca..ec79e51b6641d 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -924,6 +924,7 @@ static void snd_soc_remove_device_links(struct snd_soc_card *card)
 void snd_soc_card_unbind(struct snd_soc_card *card, bool reuse)
 {
 	if (snd_soc_card_is_instantiated(card)) {
+		WRITE_ONCE(card->bind_complete, false);
 		card->instantiated = false;
 
 		snd_soc_remove_device_links(card);
@@ -1107,6 +1108,9 @@ static int snd_soc_card_bind(struct snd_soc_card *card)
 		if (!snd_soc_component_active(component))
 			pinctrl_pm_select_sleep_state(component->dev);
 
+	/* Publish bind-time setup to workers in snd_soc_card_is_bound(). */
+	smp_store_release(&card->bind_complete, true);
+
 probe_end:
 	if (ret < 0) {
 		snd_soc_remove_device_links(card);
@@ -1225,6 +1229,25 @@ int snd_soc_card_is_instantiated(struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_is_instantiated);
 
+/**
+ * snd_soc_card_is_bound - Try to observe a completed card bind
+ * @card: Card whose registration triggered asynchronous work
+ *
+ * Registration callbacks run before the final DAPM sync. Workers
+ * scheduled there cannot wait for the registration lock if disconnect
+ * needs a lock held by the worker. The caller must protect the card
+ * lifetime and serialize with disconnect independently.
+ *
+ * Return: true once bind has completed, false otherwise. This does
+ * not pin the registration.
+ */
+bool snd_soc_card_is_bound(struct snd_soc_card *card)
+{
+	/* Pair with the release after the final DAPM sync in snd_soc_card_bind(). */
+	return smp_load_acquire(&card->bind_complete);
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_is_bound);
+
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
 			       unsigned short vendor,
@@ -1299,6 +1322,7 @@ int snd_soc_register_card(struct snd_soc_card *card)
 	INIT_LIST_HEAD(&card->unbound_list);
 	INIT_LIST_HEAD(&card->rtd_list_head);
 
+	WRITE_ONCE(card->bind_complete, false);
 	card->instantiated = 0;
 	mutex_init(&card->mutex);
 	mutex_init(&card->dapm_mutex);
