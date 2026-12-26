Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286701;
	b=BuO/laKaBQkSquGATvMt3H/agMgxslf9Fb1Xx6s7A0bfHLMdy4RZiqrxkR5PnPfjEaUM
	 tt3lTnZyPXzIZnOXav6Fqk2De+xLUuXblJfNqHkl3G07sN3pYQLdZHGa4VjxkdZBuk4de
	 IK/mJIErB//3fzd1n2ITAxdbMWqaAke9ZB5t35lQxtawcwGtBC9jqgaDbL+yYrruyZ0th
	 p2Z7nVuRkMSy/rXKSzhH6t7uvP7+2Sfan/+4rrZYj6xHKZfRWNwrh+jhlcUKkBiaRyqp6
	 AHx6ay5tMmHBn0B4EfQcdTBOgBSIhaqEld/C7UAWX/po1m70okN6S+Z29Wb13I9V6+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
	b=c8JabyJoS528aiUpX+QA/13jG6x6yjywQkJ9RcMjvBASyXCq5w0ooBwyezOTtM0SHoZN
	 lY2HnrZib+6TNZzYaqgQwuiP9N9qXD/+19OU1XDMBD7uegerJe3Z7i6LuS/kd0DAFiK71
	 8MZ83wik2NDkO75+Mam671V1qoqs4JPokpsy3NBo0oP0R7JTeDAj3kZ24/V654TEfx6L6
	 +1uD0htbE5nMmoMs5DX1Lw027BEh+7puK+RDPQJ2ufbpLZSId96oT5+1n2+RIv2Iw+AVS
	 w8wIH0ueW3F+likVuPJgf0cs1Tv4BicXomu72SPTeWLN9StIYkZWea419owx0F2GuRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N5Zgt3yK;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 028F6606A31F
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 12:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 028F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N5Zgt3yK
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so29036435e9.2
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 04:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798286699; x=1798891499; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=N5Zgt3yKyR8f2J4Bp8S7ZgFJeMtYj1vwSWZrZ3cyeEToQRGtx3IuNFrsMnErtYhSUF
         5AfMfIltgwvkbkMVIpwd1GSN8qLWpLIXx5LlpFHxJt4BbzmSosRDTeDEVQcewxoO/Lmk
         ghGNsP6vpju35NZzUaeG3nTIMrZ45m+/ffRqMGh1st1QTrEN0hWBAnDTCAKgvE3c0OMl
         IZzwLBD5Ke9VAAdwn+eDYpNpPiNlaQHIHvFmT47w8ChNv4rJf1VktI+7wQ/aYmbOrm0W
         JJZexd1G5LKULSdN+ZR6uZCUoLy/W2Qfw0B5pvxB7syYrckBtZbk3rwODo2/P861ObYE
         oZiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798286699; x=1798891499;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=R2ZPkCHmMGy2NpNN4VKp2j6VybYcJ7FdRDwaH6C/+ZePSG2fLTm8QDbW23skJvx/5u
         CAWrJokjQYtUPk5UyZjAlQC8yzg1P3cQU2VNP1TgXottTbA48/KmcJc314ao0TEWr28V
         gu/xREU7GrhQPps3sfSo2OZnt71NixR/hyie1y/YqJktxlE4oSZCzw2I+OLtA/cesF4S
         Abv1W2BEPsl8uzgPdfBRgOvNfHY8+PkuRjKjUQYdccccKkwjuk+rXfcpWhIDXdSfkHS9
         3cEPlMHVJAneiuse8VKnJ+ZE+9YHrwLMplr8CnQ8zMUt+p17k/xToTVek6raWI/xw5Ac
         Y9Rw==
X-Forwarded-Encrypted: i=1; AL+hErERq1f7SJHBu+IVkqcFb7o5IFroGcKSTJ3i+EgI9UiyEn93h4NG2s7j229fEMQOGe0dZqCmut5A9JSj@vger.kernel.org
X-Gm-Message-State: AB4q+uF3o6e4wJ1VXTCtoRUsEmjDZTNVQamToW/Z1v2YANP78eXV4Swz
	zry1gq2OBeJLeWS22BcnbPE1PDfNgcHENjgIQmX4TmRtqzTFJ84SaAQx
X-Gm-Gg: AZFdTZdL3Qn1oBwCQZp0JRUAIQjr0jQquMx8HgSpS1qAi2g12vXmixk/72oQ+wWC3p6
	jeAtMfnKvnWmOpnbjV0DMlsRV1T9pKKDKbeEeoyWZmI9+D16JE15rPkHQt/5WgVpdoSwv9Iuevo
	AvA2lVEd6ZzfvnyifO8GAYnxo7MqbwOxvy7NLCePUnECRZVJGSzeMIWCDK9zgQBrnhsefRF7l7Y
	wxSw+XbbvKQWnQJL/lqOd3w/tDlK2QwB5ztvj4/Bpz5D2y1h+hS/x+GqhwKhaaw9iuhKkhOcpTR
	vlCEVTGmClTc+IEExa+u+ivj5cp2cetqsDQGg+nzDf5Nnn/8qutx2iq+bqYbbzA4aExbdu1iyrQ
	s32EpNlj4TE24HZ37L8M81by/jdiFOV50dj8YhjbaMjyDgL1Tyr784OjLTbdfeLnQFpApOHPAXR
	qxEcR9L/rsk4CcD5JYXwo5Fp9Ov1CB4ahna/+P1kQsahx0YbQM7zhuYXMVhrCnjGRjq+P0oGtzg
	nqDZbMsgwj9LfibpkYmgBENX9q4sW2Du5h8ClHxJwpjX6NF7E46DpDeTdRhLIITeHWDP3jWisEQ
	KqHUd2at70v/86ihGJFT2JAWxtpjleONxpjfDN4aO2qrr8Qze6FavBp6qdZPzBf1Y9PxEAANVXk
	51cpYZfYXQ9Z6MS9WIcTvP98KrG4F5l/0OA==
X-Received: by 2002:a05:600c:4747:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdcf8c089emr240519875e9.34.1798286699297;
        Sat, 26 Dec 2026 04:04:59 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:bb0:fa3f:683c:dd55:aa6f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm235401805e9.4.2026.12.26.04.04.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 04:04:58 -0800 (PST)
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
Subject: [PATCH v14 01/11] ASoC: core: Allow workers to check for completed card bind
Date: Sat, 26 Dec 2026 13:04:00 +0100
Message-ID: <20261226120410.773986-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226120410.773986-1-mauriziocasciano7@gmail.com>
References: <20261226120410.773986-1-mauriziocasciano7@gmail.com>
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
