Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322058;
	b=ZISGcpy2T9GLNAbxluSJgswmW7tCNmwLb5Mei/vaMi+c+QG9e+MaYOP4NmBwG7ADwg/t
	 eprrWB8Kb1az8eT6895fTeAGDHN8wv6ejCIdSun/RXU58IKXF1nkZL2V0M2iP5+sGEMoP
	 VjI0mHIPeNarcxD4wEfSKlrDvJmRs+TMeLF4fwYBBsd1grl1BwG+orMX5AhKCtRvxweoz
	 nRCTGRB6K6DBWI/HDB+sBKGmpidEpkLrp3RXAKwNZLciEkTTR6hNZA7EroVRr1RHp0TM1
	 SpB8lWmbH0IhWFzux88mbJpERYjgyrXgm0RUSVdpzP4ZzFivnnh0oyQY/dvmpLJ71Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
	b=U6BVg74sE3ERnzYEsED2d2tDNg2lF4fKasF6109Dac/rOOl8WRnIhnyYA4OgrlR24s0e
	 ACbG9rZPW83QrVR9ARZzsCV/bSkP5r8TueOSJPbjwiHmLcYo2v85dctRmx3d4FvGWJ5aD
	 NDBLmOn7dWpkV3/nyBlVR9ur2QxI75i5pF2pxmDBPyIHTJzimyyZ6FKLE3680fq7y5FRC
	 DQtUT2npr/G1/4z3AH2XyZdCuITVEf9Qq666f+trGj3Ja1CNDTlWpDt+w4L6j2n/i9kfr
	 moGRcSrlmA2vaJgRxm4ihEpOCYDIRv3Xzd5Qp6nmpax/x0d29RXUgusRSqGXU9/RrLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0fHzHTg;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA028606A31F
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 21:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA028606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0fHzHTg
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so30733105e9.0
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 13:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798322056; x=1798926856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=G0fHzHTglHaixfzJ1ARNK37h28hAJzdwMyuQg/wtqWWNqFm0MGoV6TZk9iiraqC2IO
         LktGqvd1SYKomF6B0emU72ylmT3dElWf6EDwfJnquW95tKL03UhsclzFj4JouRDciubB
         5SoOcXNTlQMkN8TUFrpOiI4ThZx26ZWE+KXOOOMacYHPR9nIjFo/KarlQz9jWaEM4Qwn
         nzXFbxyxoTqiRio0lo/MlOwY1HJqWC6nw+2mZn0E407lumYVyjRpumOUViQnt+eXWt67
         /+pOMow1SqfxbAULQzf/dHw3zuBW56ScYXnd2OlAV5eXb7AeWonw2WTamkeQcVtt0bQ/
         3Kmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798322056; x=1798926856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=GzhGgXDIPB6to44npKmjl2rQl59SV3PKwUIucbrbqdnm4Y3PylmumYQA0Ed8uDw4OI
         PfVmw/p91QkT8F9wwpkdKqzCX+3I5iADi/3KwKJKKkREAeWAdZI12Cxl3cPtpjFC30qm
         BAFQdeL9HFF8QhzM+u8M4ZffyHDmsQfgJgdxZchpORmrxaNkdxy126QjYClBHvq7GXuE
         Ym8tgnjnzr8VvOgeCtVrPxgCPm4gpud7/Q2egqZUW2kVIDfVf9dObKRPZykPnXMHSKcH
         pMrhafhtq0TAuGaXHpbJ+nZHAnoTi26gu/LktWWTsHmp4uPVgy2OGFRuc6Y+MXa4tDyr
         BdGw==
X-Forwarded-Encrypted: i=1; AL+hErF8Ht7vxn3goMyiCqsY5GQ2p/C4Ny5yrB2RZ9OdSjGPo2xz/dej87emPn69bWyOCl3n7ruqE89XeMu4@vger.kernel.org
X-Gm-Message-State: AB4q+uFX71b1/T/ZCDA64tOuISAGSF8mUY80Fm8mDMCAMs/wKadYIzy+
	h8SCrApY/LjgMNO1o2H/mOMe8D6/MqzmHw1Sj55Qm59psW08SGAnD6gV
X-Gm-Gg: AZFdTZfhYR50EOC3YoOhbqVZjpgLEPc7J6ekxE3QDwO2aEIJNLXw7nVtwG3pVkJPSIv
	ymiwBaUazfFI2P8umfg0yV4O0mTBestU9yJMYkHOUpo5fk9nFMCfdIFyPoYkCrkpviy+MVcACe/
	J90LhDudZ4UjrFi8OAC+o+trkSmvG/tspluH9SY+v7HQTEfieZbuktQ3vMVoc+xFILq8XtYmwjA
	JVcN8knakX2pBEdIXXRwoCkA7qK/g1jmL0xN6xMtfX+SHtmIhyuE8RdV9QdWRYb85iJ/ipsE4uV
	/x+tAYWdKUMTC4qMZY1wH6G9zWZQ2i/Zpk3Zs0ELav6ldmmJBfvNU5IhZjlHGxY0h+VMhE+cvvk
	yyFbfEEL9TT+2GlNuCMXq9zaqboo27Wtux+RMtRMcznJtfXrBCNFf0g3wG4wJTeMtrLXYWb8zO+
	gdDtHG6xNXFNspFwtOOtz9hgYwAO0/wk4K1oZwwm9dlzBCwLYPPl07yxYAh663+WyhNfccQJb64
	NABvXlrKs+hgvia9dBtj8r2Rg1YyWQtVwMir8KGnrqAF7NiAbmOb8Gkr1qLWrATODvFhp15YzAS
	Ff9ZTu05OUlIkcGU2+rH9R9YGgkN2MU2V3+2ypPtGV+PA8XnWnJ3jXx8gnLFcOb1yxzJ3n3lddg
	gIuRVBOO2kCNI+IA6xAdDDPf3ryyPrT9mMuI=
X-Received: by 2002:a05:600c:1515:b0:4bd:c066:d4e with SMTP id 5b1f17b1804b1-4bdccf63629mr181180255e9.17.1798322055960;
        Sat, 26 Dec 2026 13:54:15 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm46787370f8f.21.2026.12.26.13.54.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:54:14 -0800 (PST)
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
Subject: [PATCH v20 01/12] ASoC: core: Allow workers to check for completed card bind
Date: Sat, 26 Dec 2026 22:53:53 +0100
Message-ID: <20261226215405.1641970-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
References: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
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
