Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161433;
	b=4ffcx14gCPJDtPiSfjS8ZXQmQkP9f99PeuMoVRb6lpPcBeeLh0Zma6Wzyb/zXmoejaNR
	 1lwKD3x21mUpFkEpxKleTKQ2RT7qJHYkSCYqS/y8R/MfoQW7+GsKk8M5cZygemlUTL4q/
	 1FkubBstq4QP303Kfre+pwfDgDEv3uvgn7hZqvdV8S3EJi+Uwpy6ZrxeH8U+WOVYMuZLk
	 rp22f9bwYS6pP3W8ebODGanuyteF60yN+JRBUaNvZG7O1Enm+gq7V1zzeIRDb4/uO+roK
	 g7SbX6i3W/GX9NLbnV+XzXoIUd0Rcg8dMcuK7THzojhFysExjh2sEDn3RzYmxabDQjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=78mVFXebcRVkCn3ESKSkzPlIqVNhsh/CojsC0XlsXWY=;
	b=hSX2CMC/H4+x+JAuQulbf2mKJxQJf6vEpmUfURyvweZhVhbGGyhskVQWfu85FK2tIz2Q
	 EDaEFQpmugQ+l4wOfKo9Q+NqouI6TNTC+gn3MmFjwpEkrANdMW9VmCkxqtsypjPxlS/IB
	 0dFKYWEzMMpQkBSmQbUMjaqVbQz4xcFEFxmWprWNyyvK1CUYc5NpkFmqvP2qRiH8quPPL
	 Fz+xmUCUkbWCiq9+Rs064+AbwRJe6awCm9mo+XIpmHzRZG6yRfns0sJAFZhDedBhq/njZ
	 AgzmrzHvnKc0XyCkK/1+PKsAdwjLXNDnp2J67xQUH6/0U11pGqLmjtuu4jP05Wqm5uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2bG26Re;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 916E3606A31F
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 01:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 916E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2bG26Re
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eff4679153so2547692f8f.2
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 17:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798161431; x=1798766231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=78mVFXebcRVkCn3ESKSkzPlIqVNhsh/CojsC0XlsXWY=;
        b=X2bG26Rey6N3QLZIsBctzronfwYEqgSMaxUcA2THcGBmYysSIyhONjv8nH6YpoAxtr
         tgwb3R/1aAmMI6g6BoMV5b0Qr8Jbb49eUE4XOZxIkS4wgsRt11x3/RfJ/ebnDn6zEnZs
         lipbDFpt3qWOaRE0R4NM8uEyQIz0uDbNaufAF6nFczkKN2G+D8ZEZzjbGxqZdAZ8GFMz
         UN5XpxpSWO9qFxlEdnH/EQh2PnsJhxDa5tzopsff2OmvFxp/KXjbS25l2bgIt/CtehIx
         OkjSd5MeRlWEmk9nQWWoSAA6fjFMP1Xyug7qHzYJEHRnMhJdUyKZHA73dNeMtM1f1iCj
         frog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798161431; x=1798766231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=78mVFXebcRVkCn3ESKSkzPlIqVNhsh/CojsC0XlsXWY=;
        b=C9nxNqLHyd5sNouvMNK6J0MFTZmS6zmpdYJAx+LmpFheF3CB8Ktdz72SuoxZMofemK
         JPYOr1O24Goho7zPwhHrHT0w0jnSiKSwv/TLWEhBp17uNq7HHq6MR67oNbWwyAjqjelJ
         Q7EporYR0TrYYGDr9a+xNYJu1acUS7J1WYXE002viotCvCNBWzjf/H5XsqnPkP9GIlGT
         4KY34HnK1INvGOdARX/VgEWagoBhkuvWHoaMc6fhSWwqqN/9n3QnLXW18Jxn0BCaCdUi
         oGJso1ts4ezZbKNp5eBbWsToTIW2tfgYRLXtVBWPNHBJhW8GY92fQxiGmPCnO7b3fGOl
         hBmQ==
X-Forwarded-Encrypted: i=1; AL+hErEGfiNk0hlqVkxrDstsaRZknizq+NkUSWHH/ueDmeaRYeczna3irMP/i2Y+oyijEt+5Tlwgpcaix6z1@vger.kernel.org
X-Gm-Message-State: AB4q+uEwLhGaNEOWxNG012ImRkmS2QMl712lhdaRmO184h2VYSmF7wta
	kBrZPtuY0R5Q3rLBMhtIiewDTvVp/4a1eR53iiaJh8UFm4M8amt8/I5B
X-Gm-Gg: AZFdTZdQySBOLzIGlmEoqjtABfkjHk5U8MAhEKSs7+WfWSKvBjG3J8hGMl+UlkZEt9z
	5myQksZbD4nuD8SICNy+mP/pXZhpGZntolyJfZyWkdBS2HRClivtU13zaxaa8SPeT8iWy4BQ4I9
	Orj0F6dmvaX/VAqiAjgq1SMsIE5Up7BJXhPFG6l3y3pBHEwxooc1350VVPdiiofOZGXw4SLArBh
	uQOnIT/HZrXy+lZ7DY7Op4eUHeRZIAKjT0eix6lSsXia0bPv30U6rz+0tnirsAJ0SkrJmzWu9kH
	3kpSmV9DMsnXzddQakgLMeexD6VYRKKCqxFoUC7LzEjP1vZepITXcQRCviwqZrRYzNt0WtaZk39
	hNZPWUag4AffyBsY4B/pz1OMQH06uuxztSvZ9uuoAqMtZUk6GD4H2k68C1wCDnXuNofK77WcPmY
	YP7EpvFCgHyvIAqn/LfOZxDzrPs2ZX2nqRoa5CM9njSvnJL4/gn/GOk6gm+ADdNysupzLZWOnIu
	YN6g0am31I7yl3jMRvxLMoLJVvkBl1NIVwn0oxCoIftPRKpODZeFhiK7vtJuAxeVZdIIqY+O2KC
	+lHJnztuDIZSFirzh8CKG0LrPcrB9/wTXHiWdsA18r5KEvDTnnKqqWRUNxR7G7joVRhCOLj+LBl
	RCFrmve8rYQMOLsVYXAJ1ro6EAOXsgrpZOgE=
X-Received: by 2002:a05:6000:2886:b0:4f1:515c:6e8b with SMTP id ffacd0b85a97d-4f1515c7304mr5094481f8f.41.1798161430947;
        Thu, 24 Dec 2026 17:17:10 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm9005009f8f.2.2026.12.24.17.17.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:17:09 -0800 (PST)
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
Subject: [PATCH v7 02/10] ASoC: jack: Serialize active jack reports with suspend
Date: Fri, 25 Dec 2026 02:16:51 +0100
Message-ID: <20261225011659.702203-3-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
References: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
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

A button held across suspend needs a release even if the machine
driver has already suspended the card. Reporting the full jack
state also runs board notifiers, which can power up the microphone
bias and synchronize DAPM again.

Allow a driver to clear its button bits under the jack lock and
report the resulting state to ALSA without repeating plug events.
Trace these releases just like full reports.

An IRQ thread can pass a D0 check and then sleep on a register
read while the card suspends. Add an opt-in report helper that
checks D0 under a per-card mutex and holds it through the notifier
and DAPM sync. Drop the mutex before calling driver PM callbacks
so they can drain IRQ work without lock inversion. Existing users
of snd_soc_jack_report() are unaffected.

Sashiko identified the suspend ordering issue. OpenAI Codex assisted
with implementation and testing.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 include/sound/soc-jack.h |  2 ++
 include/sound/soc.h      |  3 +++
 sound/soc/soc-card.c     |  4 +++-
 sound/soc/soc-core.c     |  3 ++-
 sound/soc/soc-jack.c     | 51 ++++++++++++++++++++++++++++++++++++++++
 5 files changed, 61 insertions(+), 2 deletions(-)

diff --git a/include/sound/soc-jack.h b/include/sound/soc-jack.h
index 3a81d4b8ca8a2..afcf464278615 100644
--- a/include/sound/soc-jack.h
+++ b/include/sound/soc-jack.h
@@ -89,6 +89,8 @@ struct snd_soc_jack {
 
 /* Jack reporting */
 void snd_soc_jack_report(struct snd_soc_jack *jack, int status, int mask);
+bool snd_soc_jack_report_if_active(struct snd_soc_jack *jack, int status, int mask);
+void snd_soc_jack_release_buttons(struct snd_soc_jack *jack, int mask);
 int snd_soc_jack_add_pins(struct snd_soc_jack *jack, int count,
 			  struct snd_soc_jack_pin *pins);
 void snd_soc_jack_notifier_register(struct snd_soc_jack *jack,
diff --git a/include/sound/soc.h b/include/sound/soc.h
index c4ea38e4727f6..a45f34a41cdf9 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -966,6 +966,9 @@ struct snd_soc_card {
 	/* Mutex for PCM operations */
 	struct mutex pcm_mutex;
 
+	/* Serialize opt-in jack reports with the D0 boundary. */
+	struct mutex jack_pm_mutex;
+
 	int (*probe)(struct snd_soc_card *card);
 	int (*late_probe)(struct snd_soc_card *card);
 	void (*fixup_controls)(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index ec79e51b6641d..4fb7f264ae68d 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -122,7 +122,8 @@ static void snd_soc_card_resume_deferred(struct work_struct *work)
 	snd_soc_dapm_sync(snd_soc_card_to_dapm(card));
 
 	/* userspace can access us now we are back as we were before */
-	snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D0);
+	scoped_guard(mutex, &card->jack_pm_mutex)
+		snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D0);
 }
 
 static void snd_soc_card_resume_init(struct snd_soc_card *card)
@@ -1327,6 +1328,7 @@ int snd_soc_register_card(struct snd_soc_card *card)
 	mutex_init(&card->mutex);
 	mutex_init(&card->dapm_mutex);
 	mutex_init(&card->pcm_mutex);
+	mutex_init(&card->jack_pm_mutex);
 
 	guard(mutex)(&client_mutex);
 
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 3f1330e9749ac..a7df004511869 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -462,7 +462,8 @@ int snd_soc_suspend(struct device *dev)
 	snd_power_wait(card->snd_card);
 
 	/* we're going to block userspace touching us until resume completes */
-	snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D3hot);
+	scoped_guard(mutex, &card->jack_pm_mutex)
+		snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D3hot);
 
 	/* mute any active DACs */
 	snd_soc_playback_digital_mute(card, 1);
diff --git a/sound/soc/soc-jack.c b/sound/soc/soc-jack.c
index 05985ccec571a..78910c6343009 100644
--- a/sound/soc/soc-jack.c
+++ b/sound/soc/soc-jack.c
@@ -76,6 +76,57 @@ void snd_soc_jack_report(struct snd_soc_jack *jack, int status, int mask)
 }
 EXPORT_SYMBOL_GPL(snd_soc_jack_report);
 
+/**
+ * snd_soc_jack_report_if_active - Report only while the card is in D0
+ * @jack: Jack on a registered card
+ * @status: Detected jack state
+ * @mask: Bits to update
+ *
+ * Serialize the entire report, including notifiers and DAPM, with the
+ * transition out of D0. Suspend drops the lock before driver callbacks.
+ *
+ * Context: Sleepable. Do not call from a jack notifier.
+ * Return: true if reported, false if the caller must resample on resume.
+ */
+bool snd_soc_jack_report_if_active(struct snd_soc_jack *jack, int status, int mask)
+{
+	guard(mutex)(&jack->card->jack_pm_mutex);
+	if (snd_power_get_state(jack->card->snd_card) != SNDRV_CTL_POWER_D0)
+		return false;
+
+	snd_soc_jack_report(jack, status, mask);
+	return true;
+}
+EXPORT_SYMBOL_GPL(snd_soc_jack_report_if_active);
+
+/**
+ * snd_soc_jack_release_buttons - Release held buttons during suspend
+ * @jack: Jack whose button detection is stopping
+ * @mask: Button bits owned by the caller
+ *
+ * The card may already be suspended. Keep the jack and input state in
+ * sync without running machine notifiers or powering DAPM widgets.
+ *
+ * Context: Sleepable. Takes jack->mutex, so callers must not hold that
+ * mutex or invoke this helper from a jack notifier.
+ */
+void snd_soc_jack_release_buttons(struct snd_soc_jack *jack, int mask)
+{
+	if (!jack || !jack->jack)
+		return;
+
+	mask &= SND_JACK_BTN_0 | SND_JACK_BTN_1 | SND_JACK_BTN_2 |
+		SND_JACK_BTN_3 | SND_JACK_BTN_4 | SND_JACK_BTN_5;
+
+	guard(mutex)(&jack->mutex);
+	if (jack->status & mask) {
+		trace_snd_soc_jack_report(jack, mask, 0);
+		jack->status &= ~mask;
+		snd_jack_report(jack->jack, jack->status);
+	}
+}
+EXPORT_SYMBOL_GPL(snd_soc_jack_release_buttons);
+
 /**
  * snd_soc_jack_add_zones - Associate voltage zones with jack
  *
