Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166813;
	b=xIGV6t0yKVRaYh5+pFjltm/9VFDRWfxlCnLzTK348ds8WCVLU70nn2cAdwdCnhtzBKVg
	 8Ewd3vXqpKQeYuidILjKviiMivQKhj7tXtuoY87nnx+Nstw7lZtEDv/+/0wW8QtQ6CHjJ
	 4O0CydL3DmLtwMshLu+tQ3SRL0n40L7zJa0AzHsfRKcwZ78n1lwPAr2t5iasZAiI9kL5t
	 IQB1iJ2api4ZYXBa/3NV4+NuTZ2V/7j4NuVMAgCbYggdfjEJ+J98BXEVkneBkSl4JQpGN
	 UfZ1wLJ072tLb6zsLu8zoomm9Z46khKOleAfKN4MofkcnUHkiIsie2+UYGeLkxUzEOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
	b=XoMmdGGQaN2wzzUBKH6i9QjQCgjwVgNTQMcbQzkTLWCaqKYkvL4VheldhTa/X78lz07j
	 DoYR0g9Xu4o+czqDI+kqyTOUU76GOUGkUCkMsZGGftojbDQQ+oi/u0tVpJxbI+fc/LCQV
	 QFPoPDS4gaU20f3DXaluy84cEVf5jpIeM3c5ks8Ab1s8/UM9CtQJ2AJi5p2+n/aCL6OiQ
	 fhE0FxzefzHHp/fP2YddcaWTZP5rXXN0uK0d6JY8fCKmqr938vwpysyu/oVf3wahuje2d
	 872k3w9BDBkaBNqAF/4pD14ekX32+GrALknRs0HzCOcOKgKhX2x33s7RE8AmpH54vrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBQUJn0L;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95246606A31F
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 02:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95246606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBQUJn0L
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so2034029f8f.1
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 18:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166812; x=1798771612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
        b=nBQUJn0LfxiyK7pCQTblBLVwteLyrgUIS/08Be7iXvAqpcSx7Z/sBvVzakaNf89Yrq
         gb52uncnDUGPVvxlyCGb8iUhyxtbkTCluWkTmlfoM5H/DFgirmex0UvUsgS+ZeVUDn3M
         LKSLqpCwHL567YDc9VXK6//4p3lVosYdy8leoAFKr69jYdf9uVM1BEoywnJoHD7Qpyfg
         uxiqC6ZuVjRvHm7FXG8fNUDH5BbrbFoM6KwfpbGFqMT/HBAD6IZ8rLjddiVEyykvQb9c
         2B1WonCO4IaHXEY7LDB6Wg2MlPRPSX7VdBZwqSUI4KLDfzR9SlGYTBV2dSPqg/1PnDk5
         5x7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166812; x=1798771612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
        b=c8ZVkKx4mPocrES7B3zt8Y9yRhsDJm1dO+cCczTh2/n7rybboYrAmYf4ChKKi9Q6At
         m8Y0T46qaNQgLT6sIjOkR0tfOmm5nZKSKw87knHdDkrNHDivUZvUMByY29GOEoR80TRr
         HRXzHzo5ejvlGA2f2qbyrhRB6SKAbYhBrccMForkwvzpgKaE2EUh7H3dAcqQyznnipPu
         KLYSdtIHYHGY7Jjec/J2D3sY+EaSRm9uhRUzahfTCgM25Jc5g2W2h24hMDC39hHRMaw8
         sNqN4XNSZfns/GdDT4BA4j6gRnq+GDK/n5zSuhdV5F5o4ey2eoqpDZrizgx8+nAGjZEs
         Qe+A==
X-Forwarded-Encrypted: i=1; AL+hErECuCl4F6cE3V78Rx0EVjH7G3r9O1UyuYkljjz/Twbz9BIEBnM+/ACZnObp9hFTjr5OxnHGaeOgfRsA@vger.kernel.org
X-Gm-Message-State: AB4q+uGiX3UnurptVQO26CNNb2q7zJRLTSZxmCcWy26cbUcaroHWHuhe
	MdIyV7fYsWZ7WBAjbXTLUq6JZYkKs592WLnoSrqMxMWu3hri2BnKmr2I
X-Gm-Gg: AZFdTZeBT/VFboql66PBIw6EZxDie0oHgV+BX633Vrsnp87qRWwxubEh7L++LdS1pnF
	SBm7QWumhKDYlXAM9eFy6FlhSl+ycnAS7DX7ll1Ey1Q3592NCN4dMvzCL/72iLwj1c1P3iDgbmr
	j8fnwS0jlSU3hmbY2Rc1K6y+P+ijdM4jJNaSK5duZUpsypqHvN6KCOzK+YdTHqW8YpChzb07bM1
	vl6neZzT+nIgwNMWe9zEz39pJT2JfDwPqrXYpaGaspZOweA+kA6r8A69nVv5QFzTVoosg4xzVrE
	YHXU06+uJ7pDAm2d3ATDJFHOiLt+U6f6SoofZgO9QkDYiJ58dGDtQwBRwgp3oXWYvIRRij7d44n
	C0q6iHi+9dO/al5W+0PNWI68YBwJCeW9Tl654g2rm62b8ke8KylqWa92aeUKOXFXswW+2StoAyz
	YDs1wo/0MC1Vzp3lsUFsZvWx61FexJy+lX16FPmQtCQnX8DV7XOFzU53aGNNw9JTKm1OqLtbU7n
	TikrBnaZlK4pOKUtUIFKFPunpZKgWyD9PBYVuxidwLJyOPeWyCQESI8vizz5xY6E+EkGOfSUvJ4
	WPMogWFuAmmZk2Pto/yAqgRnKonBEYU8d17dQiMi/Oer/fYmcbGXVqkySa+jrgPYBYEOVfjaoYN
	zmfvF4dby8miIAHnJuRseL4Vk9wEP5D6ECGiGrOcp0/mNhComnl3z8C0r
X-Received: by 2002:a05:6000:1a86:b0:4ee:1de7:eb66 with SMTP id ffacd0b85a97d-4effbcc8690mr18825182f8f.27.1798166811791;
        Thu, 24 Dec 2026 18:46:51 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm41488697f8f.56.2026.12.24.18.46.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:46:50 -0800 (PST)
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
Subject: [PATCH v8 01/10] ASoC: core: Allow workers to check for completed card bind
Date: Fri, 25 Dec 2026 03:46:32 +0100
Message-ID: <20261225024641.786815-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225024641.786815-1-mauriziocasciano7@gmail.com>
References: <20261225024641.786815-1-mauriziocasciano7@gmail.com>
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
