Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294634;
	b=AuWtKHyd9Ega2X5Su5F/bWMH58evcSqCzWm8kX9tzwRIg8OHNssya1QwHV0xsf68dY6Q
	 GGyo2Ejo8guOWO5EGUDLJX/ayC3bIomPzcuObNwg1xR928jI5yRxA7abrMv9Tl3L4hnR+
	 vfQEGGt38aTZ/OWMpeXVTqUxHyCmP6pK0pr1ej813dk7uLy15+iZKYihnxtcsSh3l6icl
	 T0Q4rhtrUmAp1vMZp4wZtYNDJTFHlX0YDkI95XHDCJFmyv0LIpdfgQSRr57F7Nze2pB4Q
	 YSLhaVYebXXM/yNTNpNsoq2IaDl10c517IQkO4izaU3cw1NWmc6QHGzE8rvwlCOji4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
	b=ys3VZp6mV9T2zFpe0WdTSueUA3o/ln/uQbNUyjAAnpmgI8Io4+qdrR3NlJtAb05dEjte
	 L9MsBhgosIWomj4qfvIrW+L+4amVDynhaJlcoLayt7vrDTldSiWYTUEBz1QpuvNuS9h/l
	 SXKd1KBNGbvxudT1Xy3fwTg1e/NjOVXem6Ka4DqTJihngatlp9n0vxfmbL4qh4yAvsPwn
	 +ZRvGkgw3LMV/NEpvmhObILT/VfORBYhkjJHufj9f3VizHMhP4YN5mMh8RdjC1EJMZ4AK
	 cdUYA1cugoMuT+trwj6XUyz3B+lhPTNFr+/GS5XJgazCYTamlZsId61W30XiTu5fQjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KLWZWqEU;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A80C606A33D
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 14:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A80C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KLWZWqEU
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso31148905e9.0
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 06:17:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798294633; x=1798899433; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=KLWZWqEUqdWl9aCBwpf3AMr/uMyhL9ab9UfHReszjvbdx+YXW3vAXHouw2VmKnYUWf
         IMi6r/CEJGwUvz0Ek6ZqZ7u9WUCOGFd/CeRZn2S5cpizSWYyAfgq1/W3i5wB2AWqfyXC
         1hB+RcLT8M6NbnefoRFjERGOXHwUrIvEbaGlwtnzRsuoZLDIfb5/zUV5XoMnr8U/n9X8
         O/6PTaOHW+RFTYUhdr2FQb51TBRTa//k5k+BITah417ThEFrr9bCEKlbHU33zadIersr
         DCckTbhy5OZ8kkX3gbZwc0ILF8qMH9RZBsiEaJ8eQ7j63qsWvHcK538GI0Oei1ASY2Kd
         4drg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294633; x=1798899433;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=OB7utbBVuJs0RvzpVPTpluwzRVXWwhyp2kA7mKjPBNHRzvddYsJnRBQFUVbo9mNSlY
         bX5crcnXdk9h8vZmVzX1UvK0bDIxDdZp6Zahy+W1sYZkDy7Pj5Dpg4eMhPXewcS78A5G
         ImoV3Bv3HNz6/LAQJVReStUuIlBqRtvGS1C/UtWSn0vKOCEdLNITWuh/A3vk65Gk5xh1
         k5DwwQV7g/Z4r9391MCfBu3R9iOfxpgJtumJ//OQxQWogessI96qREuUJLZ59zBQhfCc
         B8FvGtScQTepUWq4y7FJfDulFwcPAhBBHy4p/jaQb5u3Qcclcjt3BYPs8eWhEk8G1kkp
         Eb4A==
X-Forwarded-Encrypted: i=1; AL+hErG/zNoCxiwUlmR/s6jGWsuC7J4rGCdK2UV/84Um0S4POEGVfm+1+JQ27Qvqe8VCbyCQyyIm2/usnM3U@vger.kernel.org
X-Gm-Message-State: AB4q+uEY1pRK6ZvrQKgDSUQ+9dOwibtrEo0Mqeuiz/O/iMnG1xmV9r63
	P0xO8S0Znrndd1sXb2hmNmOVxbenCJUz9WX5Amt+EWcXckm82JF6duRb
X-Gm-Gg: AZFdTZcW0YzeBXLxYU8AnGmegJWpcONbxWpyukYCXbfra1NTBqzsoRAFWfaFGSH3Ko8
	IDuEuvJyI5scOJEhFIlK0JY64VAt+N4DuYU04+lSk1OpH8AbfG9niu7IdTU80f36pevNG+WMO7c
	+3Y/U9ZMYMWvdnTqJr4bsds5lSeM3iuN8kom2XQkGGqTOesxfBgK9EE8ebtxOaMrzcXc74cEAVW
	OqjL8d3KVcYG2ELH58Fjn3ZwjEceq8H4l5Rwr2oTp1j2/b9icegdmoYLr2raT5swHE9mg6Up/gC
	+1Ha/CeW1HANsAZhtdxDVWJNVZS4rKhEgznR7Hb46GPbqU7BQZh54W/8saqMXN9R+MSm0NCZBRc
	hsIP1T0exCEpBAoH17Lk+aKgeGuf0umQ/YRnvlIa1Bx5Dl5UNypQH8RS3dxIGV/uYew3bZFCEsa
	q5ZsdQqM6i3LYPb02w6eexEqOPQEomFtiEhWGDzmHoXKp4RE6xh/Pti/XYW62umTvpS2Q11dmmK
	cVKWwENa/9EY7NPZNtyEL1l4ExpTTn0K1CxgWeDAx3t6CD/BUvXAUigoYuTWodGkFcKrFKwjkaQ
	/f/iotKscU/Wjz3pn6a8ShWmCDtxRHSSvV51di2rHsSJh5WJwemmkko9I15y/U3K1k82Bs5OGYQ
	XzmjcZZGkWfF2ppzkrToQJU5QkOhsqtjrutDHXpjms+OnJswCck8xmiw=
X-Received: by 2002:a05:600c:5246:b0:4bd:c0ee:2050 with SMTP id 5b1f17b1804b1-4bdcf8e35ffmr233104475e9.28.1798294632648;
        Sat, 26 Dec 2026 06:17:12 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:bb0:fa3f:683c:dd55:aa6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm23003123f8f.35.2026.12.26.06.17.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:17:12 -0800 (PST)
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
Subject: [PATCH v15 01/11] ASoC: core: Allow workers to check for completed card bind
Date: Sat, 26 Dec 2026 15:16:54 +0100
Message-ID: <20261226141704.961205-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226141704.961205-1-mauriziocasciano7@gmail.com>
References: <20261226141704.961205-1-mauriziocasciano7@gmail.com>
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
