Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798156301;
	b=LdyqPmTnAfQw3FcWieadAZhAyoooKBIBNz7yV9cauSgqWCxsu+m6tRqcSQuFo2NHccHH
	 ro37shAoifb6IHZkd5nGTD6kHyhzQxcNq1+mT7FlDWOoZJTmo9TStS0MTlT8lBL9HMko8
	 +REUSYTS84L7M/zjHe1bIG0vyhmtbrLD3/OIPeDnw5yMrLSAqX9cYY2QGUfXmznQpHkuv
	 HnLeHWQqChH/OhMUtTEFsDNGtf3glLOZBq50FW4YSSrkSy1ksNQDXnK2Yd1Icv7qjc3sC
	 vJJFuR2fhq/45q+TEwnNzSHc5BLSSHPMbMzhRfC2dJtUIG2BWAyis70xL5Sv8zkhNlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
	b=A1qiGRIfCZ4ZZ7FZLOM3hfrQE7GoTawmt8bIBlrBLhxFHuV96ny+1a1utBTe4Iv/M7Zp
	 /ZiFQhNAFy6cq/mS86K/p5hb1DgiySnvDDRvU3hNT1bQ9061sMGrzwmpEnpoj08ecgrmY
	 YIA1K5Lb+ms6G2cuOS0jjmniAyGM3YN7J+Zp47P3a6I395wLWxZjhZdCbPaXs9Pc2t+zK
	 cKJ28IHbXstTxPMyYRWpf00euFAPIaiLvt07x1Wn9+GMJcFEieM/H390j0hAWP17lAx72
	 afoukU1DAkfWVH0/7s3im5w7o05fw3nprXxyK7ryZIRWQxGB7f0rj3sFs+dWIm0uNxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sdgc5Js4;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E440606A31F
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 23:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E440606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sdgc5Js4
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4eff4679153so2521497f8f.2
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 15:51:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798156300; x=1798761100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
        b=Sdgc5Js4x2nalHycr9gHInUECcazrPilS0o/DsIESRpEruEgANZG5dNF/TzHFe3ONq
         StMFk6vC0YaSk6tf6h2KT08Gsk6VM1q/Q57PkoFG2U+97Mg0qgGCKk4sAZ2BDX8SQN3N
         vO8NhItsU14yz7Tu7QcUsmxjE6CQJfhXkQfxdunIlQq+BQcZodrXRKz62AnwO8WyUzBO
         +MXLnvAGO1+gIHT5FvicQEwdg8ff5hulx2e4Yqn+lNhL6ESnMhzm2HU96P7FUIGvmPow
         ATyzEO7ULC5fqq4XKBr2ljGPRyH1vc73tQFKtaAtqPpCggwVY+rEmjV5m2cFyW2f+RTb
         TitA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798156300; x=1798761100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
        b=nQEw0zS/XRDArFkfa0PBW2K43M8SOwSoUshQGnMEOkpcO5lagv/C36SGbnRGMpt7th
         tgSfyeHU64XZKcI04sJba4GdT8f2QulNkTr0flOpJC/zayq7bxeot63YF9aa1BHzp+qc
         8rWvWaP4JWsgj01NHERKI0avzXJRuapLS3ufHgfFkjJTuMzXgnsZe+0z8KoCk09xCzcZ
         W8Z8gV3fsRsYCoZqggIvMuJuNkxqMdCOO2FFqIxXD1BPJVEUrSNqVHJjJvE8ihjMqKY7
         aM23yCe2cigRxO9+RE4sdqI/jYJ320SKFMa/cHwmbB2O/ekJQM0eD3+NIdPiN3TOkQvW
         xfjA==
X-Forwarded-Encrypted: i=1; AL+hErHdByi4aEUnv4qECcM4kYx9X+FutzVauoSwi5TGiaGzYkeI6yKDuo8kffcDGNk5xN/M+w6KFyxP2bXd@vger.kernel.org
X-Gm-Message-State: AB4q+uHaFh55qDGdl9450fI9QlYoslsJT4No81/0OFa4IvVKqPtLt44f
	N/8ltqkVbw9PD/KU2vIE9ZhXdTaXQ2lL7DoqYu6LP8glu8JNkhXzy7do
X-Gm-Gg: AZFdTZcoBv5iJ+tBTRKUF8i2hpKCNIQIS/rm8tJ0dzFws6WM4SaP2l27+U4Oixpbekc
	H3Nb0XXZ7PjobTYDJJ23WjRmXqErlW6slNBX4nRLJfHfUcvX+79/4pRfJLQWR+f76si8PWxDpGQ
	PEUDnlI4lhWd1gdemMi6krACkcSxHUb70/kpbCz30xRgbUmucP9lcfObcm2PD0dYbi2BjoAon9E
	vr1f/469PrTf6mfNzdMVOxFfw3aDKZYh0kV46qJUY6bwDeLKW2xI6NN+GosJ060hOCEmcQvezgz
	jxeskR6kk/5UDnoD6axP2O54FhIMd81EoCpk2akp+2F1tlsm41L/ZnymPviETai5i6p0D5HVZLJ
	Eejb29ngBEGsVWf8PmFWKmlY+Ke/ZdvHnpGqYY3urOJkB8uXBbCNYZRM5rrRPcYB75JoNv2XX00
	+LHm99MuYwcP8sfPhHqvzAPKE+AC75KYXA49w6oTu0wsPdBmb/lASC/kSAxBx3IjRzYCEAVGFJa
	MESeNfNaVDENK7Q4cMxsfex0CXJKN9d9pbIgCeRXlgN5rg1yka5kyVG9QLwwO2VUmU+D4CXjxOg
	8cwPjsokizbwYsSwE43nlKd5+y0UAn74eGdKiSl4wk47JvPHdnYewB97F6VOAd/N4KpfrcezgGK
	+xP97B/9upjjq1f5JeuA43zi8DfEfxzTyLRc=
X-Received: by 2002:a05:6000:29db:b0:4ec:fa6:2944 with SMTP id ffacd0b85a97d-4f00def08femr12574620f8f.42.1798156299764;
        Thu, 24 Dec 2026 15:51:39 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm18208705f8f.10.2026.12.24.15.51.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:51:39 -0800 (PST)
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
Subject: [PATCH v6 01/10] ASoC: core: Allow workers to check for completed card bind
Date: Fri, 25 Dec 2026 00:51:21 +0100
Message-ID: <20261224235131.607267-2-mauriziocasciano7@gmail.com>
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
