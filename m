Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305447;
	b=2R1MP+lyu/B9KBowXFGGS2UtW28irCOfXaBqTqsqm6nxfm53MIXRPdhCerJNJDkZ+GSh
	 E6N/+wAh9Dm0pOjx0Ens01iCZ7sm4VpYmZfe9D9WPqjpG6sV4weAqFCe25gm5QDztZdxp
	 wuwT8x7E0a0Hm04cypFwYEtsl87/WHOaf7TpbaXANDjjxuM4e1VdmDflkGw6P5WzOa6ry
	 JWl9SYdNvE6vOjUmB7CN158J2EfxDYepA7ThN3TUllyAjIIAQuehpoaOuXXIjfAcDYsCA
	 glWYQnGQXdu9LG8MJV4vPY3+9hot3kf7sjhDhYAy3C3p6mEAoItiwjDOUz00LJY9vRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
	b=3R+zJ2gSfdKeBuzYH2+SxYCXW546CXBVH8FNdSgVhvGpCuPdXTKlIZJE2T68PjbrFifT
	 Xmcchpv8/lTbMjvFPjWQJdBFMgPa36TYK7UUOqKIw4zUBU8p3r8KNVfbRD4GNEMqMAiX4
	 GmIylqEVm9/YbRqx0+92I7FVlgudUMkwgO+Yr7SeXbEPjK/KOY9EW9c1l30RonfuFxRWV
	 Izu/IgOFMOBY1wnG59l2/TUFESoF0Agub0l/Izzpho3/+uTk7QFYg2i6vRMrVznpD6rbv
	 evbn2x50qEy2ex6nG3VYxF0uFMe7TyxTvvzyB2GPe0A/23xutaVgpvfy4ODuRHSPn4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mq07wTVT;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B35606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 17:17:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B35606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mq07wTVT
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so34263575e9.3
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 09:17:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305445; x=1798910245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=mq07wTVT6Ibt2kiBV/HWuYxg7kwI1GB3B2EshTNiEe9ZbRP1rTHKa8OfXg17HQgkvg
         ikZXrHGu81/FVGhQV5PIUt3DnrmM1c+iD3TOW0nIT05Vdbu4O30GDp4lj1qNmRvjKpTS
         2LKZwAPKthvGK+bKACy2rEjfV2vOmD+R3eG+GRLmoXhcG1ZVRBEt/v3lrNdOcpmtnWcL
         tzIRhV1zBHVkrKAa4jFTtTP6XcN2KAJuxrgcCPEY4KVFzXtEZuZNS0XdWXmcNLqwA0c2
         jYoD3VLjK8NZxFuE7jFvHLYIK/hLh0TwoGeunAhwwq9vNdnxb0k4idJ6s+6wNaA+YNfX
         SKSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305445; x=1798910245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=fd820ogHuOZLTLc8dP8FkQhx2VWFQ1fJxVEgs75SOpVy8eAjRFh33yzISL1bZS3cYN
         R3Bm1CBxDzdtMK3d+3fLxVyUWLKl5tK/BNiKR9xa3HUebkVfTTXUalPNSB7RvLZDbPLq
         Kw/x5liLeA47czSt7an+7ahwa8ZtxD9+IGnHMmO9VAa0siJ2Xt6ywjYpDF2k7USoSlwd
         vMYOGrShSyGPIhHPvcB0klrmzbU0KkZk+nIkP5AW2dy1KallzsD8ZidIvheP3rdJDfmQ
         j8zd8MefYAzydh5k7dQWvvi+iuyVTJXblcAnFJ5xbbsVxH7Tnb+YqOIP2QHxMv/HvHEt
         Ppcw==
X-Forwarded-Encrypted: i=1; AL+hErF6Spxy5/b4XX4Uc4gQyEH266mjFQwX8dZvpq7eB9MkUOFTA5xygUznSQOuuG+iwSmb/QYnJE8IoABH@vger.kernel.org
X-Gm-Message-State: AB4q+uEqVt+MiXCE6fbMePFQzKKYjgG8Tm/+jZCVR+wY6go3VOoid6se
	i6KvEWNshw31fDuTd6cHh39Xlwm71ffwFzYgivf0b9vQXDGh+DLO1BwxpAmt6g==
X-Gm-Gg: AZFdTZc9v1Dfq5/CliM9kIRvFWqZx/gCkgqvb/AbyqsqrrfdhFpViWp1rI6gilrfLYL
	MKSiHyUoKx5bTQFtR1pv2r3W1YN9EGIvWJ8VlHIrEMyj2+bsXdqeYftxHosvM5rM3yEGh88ZBXJ
	Cq3AFaAivjASpXHt/IWj+gNcIsbmY/AlJdknHQxm87xGGu8+2uVb2CSqNy/2qpixdahFsucjmwD
	2c0cKEDyZdT8CO+gehywBuueTmn8fbXJ1YWp8JM81Chctnq2gHIdrB0eccnbgoMYVu6vPRnFwgl
	Rwewctd0rXeMngAmBmFnjl8N8JEbB0pG15uzYsmS7/cFGqO2MlDFWWVf/aBnUv2z02RaYFATFI7
	Xr7vrUVL6gIzWNTLpXgKgdBGDjbcWTeHwWjJKsH+QJDif/+9W5uX4TCZiOvIQYglqQWPQfDp0+a
	shyMq/gOzGZSNzrM4Eed7qFSdC9Yn8kEx+fFzvLDSVKx1J2yhAosaoHcd56G8jKWhctk93Pxgdg
	k9abohtXX6BY+CdpzCyfbLdQT3C/4XqnOvpWJMoMPbWazaSHgI5zgx+1ooHQcBEzrG7B1vavtWJ
	1iAvo+Rn6vzGcwmtS++f0h7YJW7q0mUbOR48LObEyXhARY37GJAX8urK5wqO3axvrzOTTSCXlx7
	Xo0GWF3nG5MI6AnWblW6BLBYwuK9C3FKw+w==
X-Received: by 2002:a05:600c:a06:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bdcf8b5dc6mr229801685e9.24.1798305445300;
        Sat, 26 Dec 2026 09:17:25 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm403242095e9.1.2026.12.26.09.17.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:17:24 -0800 (PST)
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
Subject: [PATCH v17 01/11] ASoC: core: Allow workers to check for completed card bind
Date: Sat, 26 Dec 2026 18:17:07 +0100
Message-ID: <20261226171717.1271512-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226171717.1271512-1-mauriziocasciano7@gmail.com>
References: <20261226171717.1271512-1-mauriziocasciano7@gmail.com>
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
