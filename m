Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798318165;
	b=A4jFtN4iVMypwjKCvrBEAiwNkXu5EM/TXD8HuuSDGpFGmnAJF8um9aDv+Ag7omjca/d/
	 MGSfzl4vAH5pGsxJ67phJ2vN09UXpuaYGJG7BabHUrBB3G0H1CQ9h6eaJ/FeIMpGBBZKT
	 ULbdeZVEkn/rRrubU481RsgQtuslkJtMMiG2exVRninUEIB6wMAJY93M2lpBqaXC7FX6L
	 rvANME8l1FU5USwQW0KwxEI5v+TsVb24BXtHqpAMFTkWvlGxIgMnjdmoIc02kA5lgGDoW
	 J9Bs+Uraxraec6rSnlBGMeC/Trv8Y6C05/QQGJss51+silLHlxzy4nhKqRFrKfLaioA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
	b=wNpU9LwPBVDBPGPffKm6nLGxwVFGtppB9Chx/PLqgkKhQybd32NsD4Dkvwk/UumrXvzP
	 lCEILSdE9FxwGzIP9kFjjr65hwc3Fzlx3NtAuxqRQhAbu3vFu5GhoXCn9Lboyw3k8HPTm
	 lid/n7VuCtxvUCQtv936VOKM0mSRLfgWJZT+027Tq8FEpd2djO8eNAFCL4zQnaYLafsf4
	 XpbREma1fch+M9NBLJhG6H9q5/jKzDCvMmzs279ftW7uCDBGPz7YVThfWgxT+oBdb1qAG
	 w8oLKgBJwQUj0iQBOCzLSyYitnFEh1G854pz/nxbSqvHU9UqdQVqpvrRt+txBoDJZpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NvLycdO5;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 022E5606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 20:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 022E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NvLycdO5
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso2295842f8f.3
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 12:49:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798318163; x=1798922963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=NvLycdO5YflFt+N5j/TGgGOn8slAdOiTA7HqtAlhJFl31mbPpf70VzWm43R8SM98g9
         vHZgH7GKgcIGbQBYlHQxQoB3YTrELvCQAjw9lC7m+yzorQ4J3WoKEHumDJiC1YYJBgqg
         bFlM7RFi5xw9UxR8gSaRDy276swO+mRcMdHxPzbdeavTKa5BOCocFFr6asW3k0RGRKxA
         aLOz1Z0H4fang3ZToru/G64LGNKGZUgAi5k32wmfJlVOSoS/ItMo6Hv7t6mqoM1aritn
         oMcT18uOyzH1IHuju3/eCQxWE2l5OReRTljN2uSBCPndCGMbBZL7lCJIVdFUDC6GaUL2
         5AFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798318163; x=1798922963;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=sImbqQzksjLRZ3txKlD8jcdToAVPCP/OcGsijl4wjyzMJU/xjBCiuA1CwotAx5XLTR
         BVVV6k9HXMp2SHK6nDPQ6NYLt+fo6pchbDM3nPymzJIzx60TCON6Twu8y8oqtYuGwG9M
         rg5VI0pDFn4rjyIfy7cpWKA6f6rny6AAesMHqyJ74fVYdVj2KkMaXR2TTmurKaRKGdLj
         9ZV5Fbfj3EnEzqpTdwUid4VdkDy9swxufquAV5JHvBIYf8VdvD3bpvuJI81F+8kuLBn1
         EPrPHdO04wkI5a9QpQLOXP/o8Zk3Nxf4R8sLRrH1DO1A0ABiTCd0ln8fxGxfL2DcU80p
         SUBQ==
X-Forwarded-Encrypted: i=1; AL+hErFy3JRjeZRJiYq6yBZEo+Lr/v8kwcAvp5NDz/sqAoqPTQ+ARgqqnGf5o4C6vtgVFG8o/6FWWhsg68Hm@vger.kernel.org
X-Gm-Message-State: AB4q+uEL8mNDDWrnpK6Shj9SDABWAGzgQBw2aepv7v+xLdgv/ENnKiS+
	DryorAa0eH9Kv8XqaZtzYp/HATJ5oE4VtrB6GspAItYULLpgN+Jf8f1M
X-Gm-Gg: AZFdTZcL+1kdpc+RBoxaH8wSTKckPRnoupRkc4pOQoI00S60MlDiInONGdN4rpRq5BI
	mLYx8w40kUoQcz7jZEATHZvffr+MAXMeIDtnh23Ju2sPhGmzoW3suFaDKdvFtDJJ7MsCM06UzbD
	sNoHd/mM/iEQMy0fEw3bZA41/9rnRoq2Ro5XibOSyfuQ4RzBUCvLP0rWMzmt/R9pgd1z0IrOQ/H
	c0Ew7BOzJfCz6IOKahpfXg+KHiRUaM+5NBwvHScZGVSJFamZPC67vU0oungf93EylCw2xC5vfzr
	S3rL10YsLmU+7Ejxb3Z4ednDqCY9DI3qUsIi32rIXfpyVVC6f2wtZrdLw5b5Kh48Q4edtG08B8L
	Hr0m98X9ClV2avHI0cALxXPJ2PJ5Q9AfuOqY/mOQsVsbOUYb59QVKUmCWMB+UmosNAmMcEli85P
	0/fkVgvMYmTw8+4iccoelfUcSssfQJLq628aZXhAS4rLHbMoVsJJxDUke+Bb4980uTXKz+VF/OE
	8lV9bi7iEsKz9Z25GkrFY07oIwXm4rGzoA+kuim4ei3pxMWZu8aa/YbfBJHxrbjqJA3M28jlmo2
	XhQXD+IE3JtndnXIt40u7jjx4sbAnlqlBtz9mkdniRmqlA5VdsjsZEgl59BU0Dp30IvRYA+2Evg
	Kxh4TYbW4guq4iypgPm5RejOVyKmtpZnmtW4=
X-Received: by 2002:a05:6000:2881:b0:4ef:b417:8a8f with SMTP id ffacd0b85a97d-4f00dbfa333mr21629835f8f.56.1798318163366;
        Sat, 26 Dec 2026 12:49:23 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm34200606f8f.47.2026.12.26.12.49.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:49:23 -0800 (PST)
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
Subject: [PATCH v19 01/12] ASoC: core: Allow workers to check for completed card bind
Date: Sat, 26 Dec 2026 21:49:03 +0100
Message-ID: <20261226204914.1546866-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226204914.1546866-1-mauriziocasciano7@gmail.com>
References: <20261226204914.1546866-1-mauriziocasciano7@gmail.com>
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
index c8d0cacbee731952f4d2f9d76d06a2b351c2b358..cabab99c4208f803ff2a02b9a69cc69e4656733e 100644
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
index b8703e4ee66bfe283f95b2a7446e4650cbc27813..c4ea38e4727f63f6aaacec31363208615c2d3599 100644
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
index 5cb6d11ce60ca8ecf3ba202ade4b403ac2e721a3..ec79e51b6641db4feedbe17c2de1b299b52dce6d 100644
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
