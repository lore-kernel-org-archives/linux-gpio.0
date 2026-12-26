Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298437;
	b=tvngc2oDd798uUv08o1R1tHXtOrpi5RCnFb4+H6o/0Lm4rhVijUwp5G4F9TAbQXN+NNH
	 2e3vmdwFMILR7vJZvxV0KdcX+gab1kBHPY98F3XA8s6FxMBkjNUzWl9vwpfashgwv5+Vw
	 MReWPs2a/rK8TbwwyYeepRo13iI4cxOgbRgSHEXINIrq9nzaBgpMmaAiXnXLsZKmCuNjI
	 wsOPK6/++aPxMZ72TuR4cE/6gwZArgKpnARmjjOubVyc6PsSBk6zP70vqGH/uYT1TzwE4
	 M8Dnv2T27Ot/ueflBjbINzD/oZzpx5w7fxJPFlnGpW4KONoKSsW7WgBILcPEc8VirOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
	b=RdDWlS0aY5jAoco/292/ecS/ypQEPNKzD+FM7qkw07M3vm2hQEF2nsuh6kyMTby9//i+
	 MWTCY8oR7BTKH+wvwcY47zeAw2iyb7BRAQOlrXxrUaswnhMuTRohBsoGNwwrmuAjH035s
	 cJqkSVBmHuS3WsaOlzafWqTt8NZDttjwfoe4AzBVSZPTR0IrwT5Fgxawty1ic+ITZhxG6
	 yn2LtiMuWBDCGAh+HO62dc+fbyXudfsuaoWhO6x9HbjBqkjdAfi/CtgReHdaDKxRuWZva
	 LqMAzbQzjSM8szQxPah0YNXXmg90+sjQQjd0Xo/afqFCeGdajf8s9dAbMqlEm/8hqlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hRr+QKA2;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0237F606A31F
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 15:20:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0237F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hRr+QKA2
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so33872405e9.3
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 07:20:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298435; x=1798903235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=hRr+QKA257nAE031bpBJMeyyxU2iHndBJzJ/P8MJALiUHyDDpQ/svYjsrOrqOTuTFj
         elmBl5pnrU5vBxKrxrJOl3ZxhqgdY8wdZR1GFkotBdSA3qpU4QGXcnXGkbdAlXgTnNr3
         22WAmnqoWGKvXMW7TTn1DW6NlJYrrVeD6azW0rxDRILPJWv/DUjqs9GIRGfm5jWydLAw
         ZFSLoPJdUQOVyHmPXuqAqyrm7f2nkYVWL11NQzLlMUtG7w6sNxYDlJYoKdKPaQxYoOpr
         CErrUNKCTsqdz2Zfgy4pocPGI2pAGZpVq/RJs8k5tN6W6ZakM7wbIbxxQNIWnpkDU+Mv
         ga0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298435; x=1798903235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=cmazAmfbXY/b1FV3NiMlbA0pnyy4nrNEYGmZHrq2EBWo1KvHMfqr9mIUe1L2ifSqPj
         xVxeuh9w4Mu2NPQMLFD4PZQSVjr92ghQjMMTkOs2W9cEsUDni2zVFisafztCyHokDsgj
         +vqVb7/+/4IxumP1gLnzfQtqpRbk69dBqFxjxNGeIMq7FfrLeAWdj8tARCNkjVWCaH10
         7nnjki/+lTW/D7BohbTkrJojdgnbVJquilFc5SWVTrz75PwPj/9+vakSVHAnZvVgRz7r
         gZhLOS4ikuK1Lx0yaEFRzbBGFo1hkMhxTfpbhgIW3+ktgQDJ3Mcs1/FpBBT3xX3jPHdF
         NWWg==
X-Forwarded-Encrypted: i=1; AL+hErFefhsgwyKl7i4ilWoQq8/B25+8ZhSS9XFiVTOF6aFQyHGJBrNdMgbKnOHnNMQpevz4DlrJ57UioOzt@vger.kernel.org
X-Gm-Message-State: AB4q+uHJoS2QxTYmlKOkvlUiPEZ6hTvupIlYsRSUjYAfqcyuP5nonUTE
	nfWqQneFEwT4/hfl1JoO9mx8/GyTUAQ82JYt6qE1DOwJ59EPWujepx6+
X-Gm-Gg: AZFdTZdiH02QXHinB2A4bggFCWOZz0HEscMAj7p4Om2+AST/WA6jx59L06Cnn6NAKFc
	s1ClZcDFYdhBBUvAc23JgsDuS2MHTI55btTRWWjULkwldQyIpKJWde3bbUdX3NLrYApshTzNbRk
	opm1ORuh774S7OFAtMu2RGVXSAzu2Kox/HRKN/OLRajcRFd3qkCnQ5rvToQSZd+Nyk6uTBl5s0+
	eMceISJuFfur+xliuh8R7uIP4K8oNA1RaoFNs4d9Nh22kIONUc7eW8NXyT3JajZLaujmqrhVwLA
	ns3dkU2B80RtqnDLS5jvRHqW/HsS9K44ivlAHmAlgx/T2O+IyZNizfkqAMRqSA5MsF5eP3BPN2f
	Xwx4p7csCYAsTln1e8OQBsm9/JXsf7bqo0V+R2zAAcETGos8nWEwzRQwT+7MwoehmJgkR2XMujp
	fpYEuuBPzv5+ojN37BE7BL/WDoV9NcNIjXUHNdO9gTtY802uWznt6MNWQz7+bpmmE/WcoLIMw6s
	LxFLzbUMlEspBgF5p3UycAbWMWzDzveuqtq0b6/GAhmMwoNVNAnjEMWvSIzL963cQoTnfoCAd8+
	OwgzPMsaKH+DZGceZtMoBen5ZHiNk0DGneARS7AG2iAQEoNBnTCA/LIzZ2SKzZDjstdAPsvmUeH
	n1IkmShMGrazNjMB8o8CgqzeCqm/ssDQxVw==
X-Received: by 2002:a05:600c:45c3:b0:4bd:ab80:92f5 with SMTP id 5b1f17b1804b1-4bdcf8aa30bmr231104695e9.15.1798298435328;
        Sat, 26 Dec 2026 07:20:35 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm583017355e9.7.2026.12.26.07.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:20:34 -0800 (PST)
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
Subject: [PATCH v16 01/11] ASoC: core: Allow workers to check for completed card bind
Date: Sat, 26 Dec 2026 16:20:17 +0100
Message-ID: <20261226152027.1039334-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
References: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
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
