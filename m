Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798238238;
	b=5s5oWDZjB9xTfw1QxP2hdoLjy4+BFu4U+KHO+XH0rDh7D40AdEkIPImGIwiMhoe/c9IF
	 PYJqXZO+/sNpdcYwJpfFGy95sK6/tUOXgzJoM19E6v3uXUOAQsQXz4Oj1lG7JFGbDxrt6
	 4Wif4ajg9D2z+lUeyx/b8l5wDexH7n8dptJvE/Drbsar6T1n7h23vfBq95V6zW1TDMTji
	 HCRdf6myPMarXOnWwlybEX+vCocGXyIukE7C2a5OpnitzK2UNE7Ty8k5l9mT3vYhCVCz5
	 jiNBp3L0i7T9Dor5HU4ugJcMru4TOaFTkwJAJEsB3dYxjrVqzJjfy5267LlCmhy9Uiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798238238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
	b=EjTCtPSgRaLGwPfoVtNLw9QEacbL6Ody3auBz6gtQn9XeOsb3JmSTsyyCWRmDPWPZUyK
	 53EDEZ1T0xG5BqpH7NqNDgpHgj4JIQZ6d06KJzAX4G6sUPvlOhrn8KNJIsGvo43a5K5cg
	 LODUlk0v/dN7VoKAkv+rCjlFhUCfOMQKiXP1gp/JpH/oHHg4HiB4iH1qS16nnIsilPBYY
	 dhJB/agefiwtsJr8F2HkVtOyaFFbdzt+/CDZir9qMsffWR9uBsO62fLA46lIWzaOnUb59
	 izHGst+1rmGNPKw9nqYoQ51gLmoK3cIKSxQq++fu2HOtm3u9B3G1MRQnkxiz/f7Euhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYuezlo8;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61EE5606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 22:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61EE5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYuezlo8
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so28002875e9.0
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 14:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798238237; x=1798843037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
        b=hYuezlo8JhobZ0BWFmdFpp8HqsFjU9sQS3lUxgsOV9N3GCMlA1OZNVgD/RIhVqoKUl
         KmH23adVKyG6rtnnmJfhB/uhzTbqdk1VfQRCAmEM5Y+bwGLEcbJ97mxMRi5lPABkv1QK
         QZu21B89Ebrvj+8Iia7iDWyOW4qfjswWaTL3afTtUv9E5R8DIzmMnEq77LYwZgLoGsTt
         jLOM4KpXc12oUZSDxDua0LCAEq13x3hLGpt2rPqyxLGcnf5aMtMMMRYiJubAl2rpwfZy
         92VasD9Br6Ew277lBuQxB1X+uYRM5yuHp9TfjQKbxxIukc37s6KR2c8tKut+y3f1U72m
         RC0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798238237; x=1798843037;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
        b=LC1f4dM6G0YxjCRLEpsNKTmFmx5oIFnkWisjSQVh4YmAIhbjXCp7xBr94g6rnMaSTh
         mPWveLxeSChjUTF/hA1brZjo6lpIZiyam4s/eSe+IhWNX5/g+HDkkHYkwYpVkgVLGXl1
         ty0sdayHsITK9pyzq2iqeGT+MkIamyMbvdYYO2uD2B1hOdN/Ker5VU0t0sz3b+mmGGq2
         8/YdJr5Lz14Oqbl4+B5nGq5CDrX+07UQPfGn0lzTKnh9VtsUlOdL2hpnzqiD9j87BohU
         DO5NXOOcjhbh1NPVhyrf/UjvOk0x/GP3+s+63CWdKhMn+/3dm8fH2kWYNokx1VOKUtTh
         tA3A==
X-Forwarded-Encrypted: i=1; AL+hErHUwR2QiMPQmv7jhAdbOzfjAR6/yK7BfofyYzzJNHL7taJ8pu15kwFti55ujFsCyBYiwSsxrsIlW3Ha@vger.kernel.org
X-Gm-Message-State: AB4q+uHds832J+zXFx5/NxMqWUa2uHtyqXbBtWaeG1EHv/agLLlTMk9y
	t5sATfOGiOPeE9qvKfWcSRgsaGafaSRMATEUCh0Q0SQqfDQ5vTyEvQpp
X-Gm-Gg: AZFdTZfGK91TlPKrb3+ATmkp4/QW3mhzN8iTGWIPZx1nWVoRU+2A2P4gTKgN8jyzzda
	3aZkIa5wXA4L0N6ov1aataDGznjAjEvwCPcyDFQQJS0gzk0VFGNbXRa97gXmF6XE/5BeT/ZT4rE
	TH/GBA0HrtBZ8jx/TNJOpPq7iEw1ITHbHtdl8JOXixUbUR3PufXIIkzXV20Q1soB2uVXCTcwoy2
	/A/xTp/EGwfrHz5UWrZdAe2DFAnrOXC9r7gHesZ9RqGFwxPLWBW/6Nx4uU5MKZWNSB7yVmY/KBS
	OMCIc6fxvDFCVeUy5mw+/yI7t+gPk7IHiCN5dJjWh3DvKu3j7ZMuwKeCxgeUHPip/EifrtSABdn
	q4JPCK/+kBdCoudTPSsKHpf+aaD+gxyz3tlOMIIdTf5pTEz7LZ4yUAlpCBua+POoOXTb773tQ7C
	GVvzfH81i+LrUTHAvPjz8suQ7iUyG1CEn3TCKaqNbjT1owld3znz5COJKpJWxE0gLsNSrVDfUsw
	ckT+wVTkFelh8floEEYCPiZb0s/PPXuKqJT8N7/yFUMTha7Si9LodIzgQivBUGEmxJXVn87XYV7
	C0cxiougUP7qFwXj+BbfImBf12ln+6blEUxxleK1Y3mjcLcf+dc0hTPzciGC0zo5McUjlC5uZe4
	R5kQTSqn+/vYmHrhLfNMmgPgXwOME1Fu2yCg=
X-Received: by 2002:a05:600c:3ba1:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bdcf8c956cmr203454745e9.14.1798238236516;
        Fri, 25 Dec 2026 14:37:16 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:746f:d947:3656:4878:f22a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm433222285e9.12.2026.12.25.14.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 14:37:16 -0800 (PST)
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
Subject: [PATCH v12 01/10] ASoC: core: Allow workers to check for completed card bind
Date: Fri, 25 Dec 2026 23:36:58 +0100
Message-ID: <20261225223707.128843-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225223707.128843-1-mauriziocasciano7@gmail.com>
References: <20261225223707.128843-1-mauriziocasciano7@gmail.com>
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
