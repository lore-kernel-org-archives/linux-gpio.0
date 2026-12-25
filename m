Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234037;
	b=dx61C1Q2Dh9e6/DCRy/ni3k1e0DUD0p5zOMoXRNSMRmBLMEjeB7rvhQMg46+jv95ZHfk
	 laIY599LLMkkY63dKAykYxzG9xYNBO0knAJqTQdDYRfYuXlfveW9/qoX0M8GuMsOGVFpe
	 DaF3XSDB++I5F/svBStmM+/ZvJ1nWYbidKDLEuIEIGj5bJXN2ZXWevLqRWQ42hNwantR1
	 W2HAm4TLwXeT5bDm2lflBFwQ3jLJf//h9aiwj3xH3W8QI42bdcI5h03aBa8fydUZHm+cz
	 MHmu0cSfl9dDO5gc//46wR9xvCVRI002ookJ9uXfO5veQ+ACcnImZVZV4qNo+OVQGSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
	b=Ip7CpNgAWyacU+8jxnNxrunAasearO3uurQqHbl3zl4R3wtKhKWzhweNMhLx18ZNwhxI
	 IelLzX6I6YI65+/japMKI/BEPiv09FZ1+IicOcYebyTWLzYcTXn18W4L3+8Z/p6uTeunw
	 v4I9F9kbPsJYi27brAE+hHhDBtdVXT9Cl8OOa7Kk+2aLW4StyU4Ye1wTgqcqPc4FM3MsO
	 KcrzfxlQHoYobwJEJ9j+hOEyETmmhOfAw2ccVaRnxpxsB3pAfRaeYbARfLz9Aa8hOHHZF
	 jBLOmqZJOJJdpkIn7E/IThYxIbwlFpq/IcgjQv+14N7Xk0ieLG4QxM4a4rhGs95llfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUXN4dPt;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89957606A31F
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 21:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89957606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUXN4dPt
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso34207565e9.3
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 13:27:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798234036; x=1798838836; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
        b=SUXN4dPt4SLfUgrVcjmCxPQ1OmMTaOlDpSLaFelHIW10En4gmtFKZfOF9KZEVzl8J9
         GEuFYim0hGLfsfToFwd7Zg5NOVrdaSZ33ZXDZzFgsumoVGhePiGZgvR1mw2GLmPw2deK
         TA27uoO49fW5F3ySQWSox1/520bp4a/TZcaXO3LIed7UK3dcy4Qzy5z+vKarRwwW6TrH
         AsadOvws8Q/7v/jqX7wvatmrGG7CZycHgMxlp378MK4Fe6W5FKQcrsZO80xLfuvxrmDf
         kzv0UWJm0m/7x7bi4xKIi80cBIT6wUifla6xqEuWvUKhfoYhoZ6DwQmi+wtU2/0WmDkG
         1BZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798234036; x=1798838836;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
        b=wNCH5ofd0IP7dzfGAPYtiv76/ozVyCvcvuv4dxNSd86DBJKjCnfA9oXdUh4PWkRzD8
         UGHsG6oTyX9XsGwHoE9WTY159LB3fXp/0C683hBQeDo1EOUgHdNGsb+BC0SXZ/DBgS4U
         A+x8D5kzZZPULi3BodSbePx7Ns/6HuD0glhHUMMYjrBwUhwbVgSFw9qaNwJVlMoZC0fI
         vIk4neWHxJyTFxoLBfNHG6ft+aH9keIUAb9k93m6WRX4D7ZeaudGQVWI6u3SLrGs1/bK
         lg7XfRAS+mgV18OcLL7Vl3STxBhT7yHk72W0YitinOuJFkueOTR6pyzpJyRH8rlZ86pX
         rcXA==
X-Forwarded-Encrypted: i=1; AL+hErE8caq664eQtWeMILLcJAw3Z0S/H+oVNr5aLN/++InSJQhAn0JwTjU/9T/OgiKBrvw7L1zrU04PN94s@vger.kernel.org
X-Gm-Message-State: AB4q+uEwCcDPQjB1CHZraw93tRHY5laxHINcELF10NcL7Km1/EGWFgXR
	U0ubDym8VqE7QbZzTran5xLV0eatkZM3txE7tD6OJcRa1ZDCQBcRz8Sw
X-Gm-Gg: AZFdTZePTIuqDe9Otl20jbXbTD3pIVeo9dTW4Dx0srDXVEkPuktGFIgEgCW+hocL71L
	6YM4r9D7gEnraW2rNaNBBKWzdtgwfbaL6n8NyNkEmU+gXACw/XyzyG1+XClxk+kk/m/VSfv/gbm
	mrfRY1PIH90XvYKh1cpvMH59YnMCaRmJ+w5nXnyf0jwseK9kC2d8KkBxv+I0tPvZqfHqvlEVSFu
	2w3hi5QXbPTzohFVo663f+48RJXUtVUEkS7BlmS3jDPGsD0q8yYw1bo1NPYS0Uw/9bjdZuqU7Hi
	kICACcgRi85b5pYbN9HRSpX4eQD0E4rMQ92X2/fCJZbCaHZRXauY0XSHT1KXXAZshe1IF0evJDR
	exmd+5f1fKToNgbvugUiN06eInG3OjvLzhhoOKu9rdukHsl8NaNREqN/PSTKrW7FF8KTr2HhBDA
	6o0UI+UvFNE/av5E3H6wBZ8vXZAM3p32WWY5KcHVql/1A8UKm0fZ74Fjk0TlC+PS7TRcfVy1gHa
	B3xUlcPhdx3Q4pD/J5r9H9iJczNUXbslNhXqf9U1ylK3m5BEmjVI5hN3PYlKaDKjeqSQjO21WmD
	9kyb1E9LE3iO9OuXmkQJzWqdGpiPM0CxaKPLOBg5/dvELMgZXkiyBLoOoOadAAxLcIEE8HW5ihi
	T22M0bMCIdDaLvSYhpLG8h/AajocWwfme9gzKCo2Y11vkH8miuy1eV2lY
X-Received: by 2002:a05:600c:3ba8:b0:4bd:d10f:ff01 with SMTP id 5b1f17b1804b1-4bdd110009emr213162995e9.31.1798234035909;
        Fri, 25 Dec 2026 13:27:15 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:746f:d947:3656:4878:f22a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm511895535e9.14.2026.12.25.13.27.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:27:15 -0800 (PST)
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
Subject: [PATCH v11 01/10] ASoC: core: Allow workers to check for completed card bind
Date: Fri, 25 Dec 2026 22:26:56 +0100
Message-ID: <20261225212705.67862-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225212705.67862-1-mauriziocasciano7@gmail.com>
References: <20261225212705.67862-1-mauriziocasciano7@gmail.com>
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
