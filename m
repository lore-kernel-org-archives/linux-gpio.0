Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798318167;
	b=LHu3R/QvkKqLHGsSUiowx5csFqSVLWK9WImTjQR16OiOo3NaGu1niir/HIRHhUTP/iPG
	 3tSYaDjGMRcKqqf6LHVosqbrvQvc+JvCj5tgZ48gt5La8stVTXTR4QugMLdhOCLAXZekS
	 0p07nFzF4xFDGfgxQAD5wYcmc6n6s/BICfxYBgXpaXZqnhWX9f0XMLkThZ8eaeK6+TSkZ
	 YHQNlUR644JRChwb/DYza9TBLuiymFCen6mXkePig8PIVp1pTsAZmJShKS6QvDIu9d9Vm
	 SSr8sMT7lLk3FHsmh2UPSYeMH+AMDfsXdSO5cD4HF0qC2mi0fq9QdFIE5NCPzU79hLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vMnootoWIKQPiAwsh5zn6E7Ovz83vgvS8qjZLa3Cw68=;
	b=KkeokUV1v0FJZc//SKvdt/S5nDXfP5rYGxQF+A4a+vcFmaLXHvoS0EIHP6fXJOtSQg89
	 dSLsgahhhpGkDMxCOrp9btPhwFy2G8d+MdHNYy2kXw6TVdQlRQV3ezx1Lefm8l6vvYTU9
	 M60avqZ9i82dPb/66NR9XIcnxMVRxcFxGXqleC5UJxxVCY8G/NME8Gz/F0T08EN5AL+dT
	 F8Z53KW8hvhTzdrGw28rSN2AO6Q8RTYUHL4NCfpo+y/TxM2Fl5xT0CDd1v0yY0nv/i12h
	 KsLfnWQW7N7JpXTVZK7GWpmT8x6wNMRLqagRhCTKI0pr6O9/6XnMJ1IsrHbHmwCTLEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bJ16JgBs;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50DE5606A31F
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 20:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50DE5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bJ16JgBs
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so39389955e9.0
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 12:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798318166; x=1798922966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vMnootoWIKQPiAwsh5zn6E7Ovz83vgvS8qjZLa3Cw68=;
        b=bJ16JgBsKL/uGAhHhoH+ymoLrMg7n1FmSMJp7AoqNEY3CoAw6MTskV+ajsthtuode0
         94mJmp9G3PGPRHoyY9UetYIqVh85004bp8kiOOef+h6EGl2364V178uAnBHlvABRMCC5
         vWPIvCLX8q1DQO+SlTauQE59oi3N8n3AbHG2d4iGEJ/lASOJNMAcmsAuIB7Et+rkm9Fv
         lVYbYH5ZOUKGFfeeyZIKjbM4ncpnRCvufum5JZJQudJGtHeLz7aonpz5HcGyA38wiFk1
         UbJHdCBopeUt1lruYnbLqGdvCO2yVWOy2DauQ6TQ8i3KJDeqVuWnfU+ewswoOJddps4m
         ZWgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798318166; x=1798922966;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vMnootoWIKQPiAwsh5zn6E7Ovz83vgvS8qjZLa3Cw68=;
        b=oQQpokujRK1iNGzKiou7YH3Vdvnci6fZj3WWYwwjDL7Kk/pCEx1oIBCyiYQSeUDe8m
         RUXhO0C6IyLh9Bs2YwBsoBmE6bw4yKfb3jc9/yCvy87Q5FQaxLjDLzbfz4k4DoaQa1m2
         0TBFubkcTaUKjJGn07pLw3TL+EapjVZTZRQHG9bMuyfn8nhkZwK5OcdqcBR5XXWAj7mA
         Rdxpjf01Dhq0Oa2I80BACgsFzcWVdMDdiRrEeg+e2NoXzRqOa7NpeY/5xLs4d/waVjzH
         Rog2vNWTgUIUifeIadqQjryUBwivRKqax05WTBXVnY0Qy0pfkxbiFcVHROcMsYa9UfgO
         yetQ==
X-Forwarded-Encrypted: i=1; AL+hErGCF5q3JdBJ9zgR9nR4yd3OZQVx8ZIjoRaVZ0l9BH0p4LOpZZdhY/lX+9ZXeYGm+gexrA4iR+vQ/k8d@vger.kernel.org
X-Gm-Message-State: AB4q+uGF3EXOOGCt4JSSrJ0YaymtO0TbOvN5WbUyIphGf2xCqPXZz9Ye
	MlMlmFYX02xSgxfdtE2SKsdaO21tYp6Zo3T/aycJxkpqP7sn/u6au4cN
X-Gm-Gg: AZFdTZexR/7K0HEYi7Wt7iiZJEEfo4870AQkr2UCTwiSCB+SqlDN+guApWwCxV1LNMC
	RMCq7iWsHrbxbrXQC/YUN5rL4A72OZf7lwC666OpVowUxwwm50w81SQ+7JffxAF6haUEESARtHP
	UguAIpY8S3RIJeUqmFefUdGVkEIaKNHsBbqxNAcqgUrgr/LpwketEOmwfb6sqfhPN581WIWlzXA
	1PQdrVog0/kFpl99SXwmpWoKaEPpoqnIDl+Z4q9XrKrWLOuXcmWCVvpC6NNjwLDwtuYVdYuOY/+
	WYUsheAo7U+v2RKnpG4EXL9gzF+U/b6k6vOwJkzvI+/wXblroveYJxRNxTqXCugEhwch9ZstUD9
	XlR/eNa6FdjFmPDfj/LTYnWC5jDplYTww7Qhn/+9dsSbesU51GOWHeu16MbFB0Vj2jT9TLpMdLC
	GMExS7kxpqNLnJicm2CePTdl1uYZOunUI+5l7p2vHST92Z/AKWXpZPyPkqoM167k7mnjvQv9xnq
	NwjSmdDQxJkijG9y/bTkVSGcMwU7en/VkwvpQ9ldR/zY3sU1Q5l3qHgNHlelyCRksiHorbIEDqc
	+h/K+sY8cu5dGHIG1LkFB5ZQPjd/LyDuTaAuzhpzQeO4sUOOCJl6tlboVvYHT6yvXDvwbYOYE3g
	7QOBrI8KVTvlVPTYzDEJXQUTlsaW2KwFs2yw=
X-Received: by 2002:a05:600c:83cf:b0:4bd:d5b5:db50 with SMTP id 5b1f17b1804b1-4bdd5b5e0b5mr194409265e9.10.1798318165512;
        Sat, 26 Dec 2026 12:49:25 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm34200606f8f.47.2026.12.26.12.49.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:49:25 -0800 (PST)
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
Subject: [PATCH v19 02/12] ASoC: jack: Serialize active jack reports with suspend
Date: Sat, 26 Dec 2026 21:49:04 +0100
Message-ID: <20261226204914.1546866-3-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226204914.1546866-1-mauriziocasciano7@gmail.com>
References: <20261226204914.1546866-1-mauriziocasciano7@gmail.com>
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

Serialize entry into D2 as well. A restore callback can run from
D0 without a preceding freeze callback to block jack reports.

Hibernation can go from thaw to poweroff without another
snd_soc_suspend(). Flush deferred resume and leave D0 under the
same lock before shutting down DAPM. Waiting for D0 instead could
block indefinitely if the card is already suspended.

Sashiko identified the suspend ordering issue. OpenAI Codex assisted
with implementation and testing.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 include/sound/soc-jack.h |  2 ++
 include/sound/soc.h      |  3 +++
 sound/soc/soc-card.c     |  7 ++++--
 sound/soc/soc-core.c     | 14 ++++++++++-
 sound/soc/soc-jack.c     | 51 ++++++++++++++++++++++++++++++++++++++++
 5 files changed, 74 insertions(+), 3 deletions(-)

diff --git a/include/sound/soc-jack.h b/include/sound/soc-jack.h
index 3a81d4b8ca8a220c81fe8f31f6730ffc314a6e78..afcf464278615d3319ba91f34de805dc8d8b48b5 100644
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
index c4ea38e4727f63f6aaacec31363208615c2d3599..a45f34a41cdf948df9cd7e5985aa4145763941c1 100644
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
index ec79e51b6641db4feedbe17c2de1b299b52dce6d..1f4b7a6d114b5e2b151b0b0f9c2805fa8c32628d 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -99,7 +99,8 @@ static void snd_soc_card_resume_deferred(struct work_struct *work)
 	dev_dbg(card->dev, "ASoC: starting resume work\n");
 
 	/* Bring us up into D2 so that DAPM starts enabling things */
-	snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D2);
+	scoped_guard(mutex, &card->jack_pm_mutex)
+		snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D2);
 
 	snd_soc_card_resume_pre(card);
 
@@ -122,7 +123,8 @@ static void snd_soc_card_resume_deferred(struct work_struct *work)
 	snd_soc_dapm_sync(snd_soc_card_to_dapm(card));
 
 	/* userspace can access us now we are back as we were before */
-	snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D0);
+	scoped_guard(mutex, &card->jack_pm_mutex)
+		snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D0);
 }
 
 static void snd_soc_card_resume_init(struct snd_soc_card *card)
@@ -1327,6 +1329,7 @@ int snd_soc_register_card(struct snd_soc_card *card)
 	mutex_init(&card->mutex);
 	mutex_init(&card->dapm_mutex);
 	mutex_init(&card->pcm_mutex);
+	mutex_init(&card->jack_pm_mutex);
 
 	guard(mutex)(&client_mutex);
 
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 3f1330e9749ac1695e21b709fd0f69bd883ec12a..51c70a741ded902a0258e1152a79370a2ea3695e 100644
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
@@ -1091,6 +1092,17 @@ int snd_soc_poweroff(struct device *dev)
 	if (!snd_soc_card_is_instantiated(card))
 		return 0;
 
+#ifdef CONFIG_PM_SLEEP
+	/*
+	 * Hibernation can call poweroff directly after thaw. Finish the
+	 * deferred resume before blocking jack reports through shutdown.
+	 * The card may already be suspended, so do not wait for D0.
+	 */
+	flush_work(&card->deferred_resume_work);
+	scoped_guard(mutex, &card->jack_pm_mutex)
+		snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D3hot);
+#endif
+
 	/*
 	 * Flush out pmdown_time work - we actually do want to run it
 	 * now, we're shutting down so no imminent restart.
diff --git a/sound/soc/soc-jack.c b/sound/soc/soc-jack.c
index 05985ccec571af71328a66e5f71652ffd26ca909..78910c634300919c2a8ac187b04182245802bb8d 100644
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
