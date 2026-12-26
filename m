Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313577;
	b=QjA0ucNnxK7eyTtGncBrqPUR0ZN2gbdK3JKtF0g1wbyZ7jgk5uhCKxnEC0gds4t0KL4L
	 EboaiKZNLY2Oa2uS0NRsX6/eTpvfVgMudMKoY3aWJFeFjaheLW+LQQrcOw+xFvW9M36uJ
	 JpdS56jfL/RYPlX5YEyCP9YEf5tEUNF1WoM5ahMw1QJJ/D6xef70OeirqEZPrRLX3Zueu
	 A1xUZGrxeBGAw92BbUD6Uc9U8auP4PCT1aMJWA6zzbuPJWdEVu8JGeHc8BrgQQWQFVphk
	 KYavSw23qIpDVYP/ymMk9YzhGfWHaX5yUcjlAbaWYdXdGsbQA4Rmgd3hqsmlL5ZK9ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
	b=nyDLdQKewj/HypjOptBCkv76kKwX1OTTIHjYiN+2Frv8To/4szoYKmaxAbBrtGHqxhSS
	 RRovLXoOMTgU6zfqcD2AU4ZMJj5zo9+Z7WXtAwdA3cof2+pJ+5c+UBbkiWM9gW4NGYqYn
	 OGZkiHlmZL6w73vgeM2lWYzXk16/lLyngZSIIWjM5BPry1SH712yGGBA/pk/vSV7y36Rt
	 7RZEpKH5hDP42vn1WwtQgPSA69uA0OJ8UEA6Uk052eW/akQnsyKx8WvoqggF+5IMdVpuh
	 DyGJ/klcNhBWirc435NsIa0YHFvLpkpLHzxX3TqWC8SEk54tRS7X9rFpm7YmTTOPOSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I1sdjUSg;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1BFB606A31F
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 19:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1BFB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I1sdjUSg
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso3787628f8f.1
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 11:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798313575; x=1798918375; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=I1sdjUSgNCLI7dPlE5ZI9y5awhZa7qK5KWiK2M4rqNJYFdjyOE2Wzu347wruDs9RpA
         UyuKeHxh9iS8RvmcD39qJf0TmchITT2LHKb9GjG0g0VzAZ4Ou074Xc76jVsrZb+CfnX4
         3Dxpb0YsfCgvhNh6Ip/cHLJ37ca2KgIjSmwSVfZZwunpap7chXWrJkcj+iSDPXh+0GQw
         muRw8n9CJAdhltVZHzNbBRwi2531QnUCWBUsdRBb8F7SpEFgVTZwHn8BFTmg61gHjqv2
         NHJbCSzHnis384P71AadNTYUojYI9eA0gjaj8VcWuC0FaEF5clpFhLFfV/xbBTSpBH1K
         X23A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313575; x=1798918375;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=PWlzDivxQA/l4lrG0WI4PO7f7x8vvrSXvDFd20knZY8k9CJKwn56A2zHsaqGViTepE
         hG+Me87ER6pVrv0x5qD1zDMrSuJXGD++EXMQAbfM1CtkXNQVv2kXxOsGEtCBFl/kgPYl
         SXKXfC+FmK70kcIA2QBPD5W8FRrzNUmdz6BLXraTm0kMKrnND+aYPBQKQprKqQeBmpvm
         v2TQIDNWmPRWZiKq2HexGjEtB2q9Txhq07K9v9NUHFvlZo6b3jcHTADAzEv013seimdv
         CfV3D0RcvoONgNArDlfEVKi5CngDNmvfR40OpRm4bdngKJU+pbykjwU0haNSVzJbGQrE
         ThdQ==
X-Forwarded-Encrypted: i=1; AL+hErEr3tgCds9+IfzIIitNKEDSxd8D+GgsY5Bhm82PJ5PJ9cDAXBqEFcDfGRsedku0yaCRFiN9iINFv0lY@vger.kernel.org
X-Gm-Message-State: AB4q+uFAPZxlmQLS6deAyEDClbQ4Rrr3Og7ziap+cXcjxagGY6m3uo5X
	NLd0pfcSFWMlwRwzQjIjTZc4bSlTg6LNHfCXJovq7qykdpWWo9rgPYFOgJHezg==
X-Gm-Gg: AZFdTZcMCGv8p6+kkWQSew0PkMnjgz//GDdnFlhwCE5v1QymBa66gl/1EBUod7cjBDq
	Gt7jfe/hxKR5LjL16ed0XipyWdNoWEYWR8S1LGXmZCouxTC8H3+8bo0mHUdRuaBrYUiY970yIAk
	YuK+VkRrDwtE/nTXpuZ8IwYprBgUiLYYsjH1F1Mseyr0msffGU1A5COxiEPXEDy7krEEFMuwk/L
	WLI8YNN7UG2XscGfvXmmOU4wyzY8BwGkkKl74tHiiSYX+Z54AawD7L91f5resa5ys8dU1npixYo
	bwDW29ceTdMpG6kYr1khT+egh6jvmlUYE4M9IrysY22jyuXynVQCiBsIKOGUJUTNrAC3VaeB+UT
	Z0sgygp37bk8GrmOt/GZiKc0ZvVkIRKPMkGYEvfGgrD7zluzsuf46Z3qvrJ44BIeInkm+HJ+Fgh
	f3fv9cN7iFNB6eseMDxVosBW3SNla8omiQ08KIuIsk3xTZMmPNq2Dt46UnD22miw01WY2UEmMss
	8kZTSwEUvT6bx2mbVRYH+ZKqMqgRKKXsvQHwC14SU4oUiwS289/rGT0onqsKtBX72Zgg+io66YT
	PsYPfjkKBr/Oh2/jexxYJGFmjTF3t05WyuEOtUpryxprHJoGtdasOKlGpWW+6cVGXjJkj88yB0b
	VD1ylRhojyNosBKwIaLMn9Uca4mCOaTD4Jog=
X-Received: by 2002:a05:6000:430b:b0:4f1:4c59:10dc with SMTP id ffacd0b85a97d-4f14c591143mr13500886f8f.29.1798313574935;
        Sat, 26 Dec 2026 11:32:54 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm23235207f8f.29.2026.12.26.11.32.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:32:54 -0800 (PST)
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
Subject: [PATCH v18 01/11] ASoC: core: Allow workers to check for completed card bind
Date: Sat, 26 Dec 2026 20:31:14 +0100
Message-ID: <20261226193124.1454905-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226193124.1454905-1-mauriziocasciano7@gmail.com>
References: <20261226193124.1454905-1-mauriziocasciano7@gmail.com>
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
