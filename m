Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207557;
	b=StpOkeO8QNSBNudWdX/0P0F6TRh53pNM/PrIj5GZ3cLxACgo6rKBZHVxumjlJB8FCD1Z
	 Fc4ZnPF04i5nF1XIjzBow50UQ3udnW6r+4l/pYc+A+Oelq1fVrKwF5AqleC5703pvXgR+
	 sSXErfEJ5+L/bTQfQqgZ7hjQKoWsuaa72mIRRao0SKGbPI88iRhQEveNyzhsgvQ5FW8ke
	 A8M1ucYllAggbHW0nRHj0BxJXr77c6gb3hIglfjPNaaBRILWQg/JnoxkC88fAszAfswCA
	 XtBiOv4EQ9BwGFFabCvkvLODlqm/7TMPwdlOhf4K68gxbqhhOfP2/cuk5sZI5qzNFeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a8zcNEgLFI665K0EPLsCAuTz1KUXc8dqTBp/KKK55NI=;
	b=jtLL0aPDmRFzSmJL2Jj2FKO5Xobf3G55GiKgysO8PEYmpMS/CZIPERsUc7MftatPBP78
	 stKgPCapG8gq+lP2cVpQgS41QqYfP5ZfMtLCIsBXw1asX2Um0sbdz7qe6N0U/rMPeeS+b
	 NlgytSXWFIlpsdpf2CjHKDOTDJr82PNBGqiwXAu3UQDysrknULaw6WMAxa5PNUiKvRR1e
	 24Wy68BWHnr2xUoLF2W2xRcuA0o4xGyx6fz+LZwRRT86WSJx3Qb8o9Nme/JHQrq1scQNJ
	 tT1w/hw/xNqPAPPF3Pexig5Uo8WwERXPm5hr4zGetyZAWQ6kWXNeOMCP0mC3LWyo49A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P70b54C2;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEECF606A31F
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 14:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEECF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P70b54C2
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f1579078b9so453773f8f.1
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 06:05:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798207555; x=1798812355; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a8zcNEgLFI665K0EPLsCAuTz1KUXc8dqTBp/KKK55NI=;
        b=P70b54C2t5LHaGCmjVwIcQoj/pXursUhbV8qOlRlTxfeSbmCMVAkWYXmr6wjo+5zp1
         oiXlj/t42Tijss4gr2k0K6nyJP3VzpeqMwTjjvLbsxuGGZZDqWwFe6QyPxriqNO24VkO
         AM6T2+RpiG/HxW3NADcqW0tktkrweF4/tUhkgNoX8mWi3EiK5RNcuiJ+k63NBpOyEenh
         TXn31/rE+6NDhN3DoUegsfAbn6+d7G7fRjyKGjsrsvgRI9E5gFtA7F4t3uNbe8ap5qUp
         IL2J1JWygcmImqGKrbnzICDB+4gK3tHNQkyIxCugz7nFVFZ3iZQYLpqe5O7u9otBoVp5
         OuWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798207555; x=1798812355;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a8zcNEgLFI665K0EPLsCAuTz1KUXc8dqTBp/KKK55NI=;
        b=zrwMpfpwV24Lt4Emr2/BaFEzzDrp8CrJDHauEJYTHt6wpI7wSO/6+J8u+pwr9r1/WT
         jdsMF9E5DvRAIBD8trHfm5/OQzQj0vTvvzQP+8Nm8R7aVN3oWVh4oqlDvXnPME7eW8Pb
         0rVQ9nwgEnkOUo+bMkTHngbcuO1EP3Qj5wVcRjSYxAWnSqk+KEpT6enXk0wXGb88kkba
         FqgyAnRf5rjbMbybb888e3npWEAKTf5t6rhijFrRRczPMNuUAt7U4PreVMjJskjXQpgY
         ogBLlaUTXwYSdCnfTYZS0dicIKmgHcDsc1alQsMauCcAUtHEgHxpuFchh94gugS6Ad/t
         iICw==
X-Forwarded-Encrypted: i=1; AL+hErH5Wew3ay6XUXQL07oO4cn2llOibOlsWOjtSPRA+980OyfeCrsncGMNWtauHDJwnUsZJpB7AY/vmw4T@vger.kernel.org
X-Gm-Message-State: AB4q+uF+Z0mN5YJkgIYAYDB9xdnKA+rUgF/mq5yDiPNUq91Nnkmt8hJn
	feAxim63mnCWHn5MrQPZPK0StDmEUMHB5nbCapoyZIDMLxlMZoVMhnUw
X-Gm-Gg: AZFdTZePrmu4Hh5zqF9J6DRMkoxUkhYN29TVyGdRiqJ/+c7xICJdQiS7x+PdZEUH6as
	LxDsSr4XCV3rogzeIf5I36bbd6qxN969IE/A72+yAgxgUVMFmDRlcoL395b0Lbu720u+jpvNRow
	y/GL0PU8F4AkAUIJDQpN6jB3C6RyLro/iPlHNw6RieOy2iWyA02kCssQeRI5uFP2E4ayqAir5lI
	3gShvJkbmFXjK+e9HdAQW81VFBN0bowr2iWli8yIH1y7LspRsOOkfroDHznrWolf+AQfGHTFceI
	zuFvwxv4r1myKhb2IfQpDwq7mRPeMMaCi/Runuhc0f29zZGorEqpxK+wLhFc0DPks6ahqc7OqHb
	A9+YdRatso1MbyG+fjEvXllFT0RNLqt2krqCxY8VNgVHAGs5Nuj7vRnSiznLWbCAZM+507Bvepk
	qVa+JeALzpCMShhtxZgS5AIGkl1L7UhSfwpuAJ5BISGIL99+cozSKTd1qBsLIMlXZBNAjTtqD7Y
	ynz5YLMtRIty+cigYYwhOza9HoVD/ROMoxmgupsntdLq1C528SEbAiB6C5pCklKSq8HWbN9mj+N
	BjflFkoOzfQjZaxuFl1cY1T2C921zCCTOevnodRrwnvQzX8zS4ZR92hEAfUxQtTn8Eess0e+81D
	AKGlDc9/Pe9ktrxl3PoB7lXGDGH2Mgfg7yO3WaBilSyxnfZx7dGIm
X-Received: by 2002:a05:6000:4a12:b0:4f1:3640:a85b with SMTP id ffacd0b85a97d-4f13640a991mr19351956f8f.39.1798207555010;
        Fri, 25 Dec 2026 06:05:55 -0800 (PST)
Received: from 1Z10 ([151.57.166.249])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm20778736f8f.18.2026.12.25.06.05.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:05:54 -0800 (PST)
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
Subject: [PATCH v9 01/10] ASoC: core: Allow workers to check for completed card bind
Date: Fri, 25 Dec 2026 15:05:36 +0100
Message-ID: <20261225140546.445667-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
References: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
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

A jack worker scheduled by ALSA registration can run before the
final DAPM sync and pinctrl setup. The card is already instantiated
at that point because snd_soc_dapm_sync_unlocked() needs to see it
as such. Moving the publication point would change what component
callbacks see during the final sync.

Use the existing instantiation check and try the card mutex once.
Bind holds that mutex until setup is complete. A worker holding a
driver lock needed by disconnect must not block on it. Contention
with other users of the card mutex can delay the initial check, so
let callers cache success for the duration of a registration.

Keep the check in ASoC and use a standalone bool with READ_ONCE()
and WRITE_ONCE() for the lockless instantiation test. The caller
must still protect the card lifetime and serialize with disconnect.

Sashiko suggested reusing the instantiation state. OpenAI Codex
assisted with the implementation, tests and commit message.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 include/sound/soc-card.h | 26 ++++++++++++++++++++++++++
 include/sound/soc.h      |  3 ++-
 sound/soc/soc-card.c     |  8 ++++----
 3 files changed, 32 insertions(+), 5 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index c8d0cacbee731..8c6b0eee01414 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -91,6 +91,32 @@ void snd_soc_card_dapm_mutex_unlock(struct snd_soc_card *card);
 void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card);
 
 int snd_soc_card_is_instantiated(struct snd_soc_card *card);
+
+/**
+ * snd_soc_card_bind_ready - check whether a card has finished binding
+ * @card: card whose registration started asynchronous work
+ *
+ * The card is instantiated before the final DAPM sync. Bind holds the
+ * card mutex through that sync and the subsequent pinctrl setup. Never
+ * wait for it here, as disconnect may need a lock held by the caller.
+ *
+ * The caller must protect the card lifetime and serialize with disconnect.
+ * Cache success only for the current registration.
+ *
+ * Return: false if the card is not instantiated or its mutex is busy.
+ */
+static inline bool snd_soc_card_bind_ready(struct snd_soc_card *card)
+{
+	if (!snd_soc_card_is_instantiated(card))
+		return false;
+
+	if (!mutex_trylock(&card->mutex))
+		return false;
+	mutex_unlock(&card->mutex);
+
+	return true;
+}
+
 struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card);
 void *snd_soc_card_to_priv(struct snd_soc_card *card);
 void snd_soc_card_set_priv(struct snd_soc_card *card, void *data);
diff --git a/include/sound/soc.h b/include/sound/soc.h
index b8703e4ee66bf..9d1e99e8440be 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1049,8 +1049,9 @@ struct snd_soc_card {
 #ifdef CONFIG_PM_SLEEP
 	struct work_struct deferred_resume_work;
 #endif
+	bool instantiated;
+
 	/* bit field */
-	unsigned int instantiated:1;
 	unsigned int fully_routed:1;
 	unsigned int probed:1;
 	unsigned int component_chaining:1;
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 5cb6d11ce60ca..1a0888fc6ea2c 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -924,7 +924,7 @@ static void snd_soc_remove_device_links(struct snd_soc_card *card)
 void snd_soc_card_unbind(struct snd_soc_card *card, bool reuse)
 {
 	if (snd_soc_card_is_instantiated(card)) {
-		card->instantiated = false;
+		WRITE_ONCE(card->instantiated, false);
 
 		snd_soc_remove_device_links(card);
 
@@ -1098,7 +1098,7 @@ static int snd_soc_card_bind(struct snd_soc_card *card)
 		goto probe_end;
 	}
 
-	card->instantiated = 1;
+	WRITE_ONCE(card->instantiated, true);
 	snd_soc_dapm_mark_endpoints_dirty(card);
 	snd_soc_dapm_sync(dapm);
 
@@ -1221,7 +1221,7 @@ void snd_soc_card_dpcm_mutex_assert_held(struct snd_soc_card *card)
 
 int snd_soc_card_is_instantiated(struct snd_soc_card *card)
 {
-	return card && card->instantiated;
+	return card && READ_ONCE(card->instantiated);
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_is_instantiated);
 
@@ -1299,7 +1299,7 @@ int snd_soc_register_card(struct snd_soc_card *card)
 	INIT_LIST_HEAD(&card->unbound_list);
 	INIT_LIST_HEAD(&card->rtd_list_head);
 
-	card->instantiated = 0;
+	WRITE_ONCE(card->instantiated, false);
 	mutex_init(&card->mutex);
 	mutex_init(&card->dapm_mutex);
 	mutex_init(&card->pcm_mutex);
