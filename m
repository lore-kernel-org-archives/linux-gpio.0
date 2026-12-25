Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166817;
	b=fqRtBw8QDrAN3yDX/5jDqYQZrIApb/C3MetpvJ7LWYMlugxgsbXjwd1A6UhRtoysma6e
	 8zhQHyEnkbTrTOZCKysumNjK97eGTI1pbW7GC0X2AipZ5+7CRudUeh6nei1r47vAz8t5X
	 u+DIVxFi0Nswh0a2TfNCOC+DpHRnfsayChsUavi/bhegNr2+eH0gulQ/kRAiEDuemaNcX
	 bOZ1qnUP2hy+CJGp+J3j5OHgQMMKhB2ToAPF4OVTwlHf3Mt2JCa2xhfb9kVJgmqh56O0R
	 P8P2m1leNRv8D4TmzyWakBORQr9zAGiZxSv0xhm33hwLgU8TRnkGmCn9SjqGfhvxHWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=exMvC5tV3SHJZjFZYDD0ZEgsZ0e3aYCC+Xex6h4DVe4=;
	b=k5lbz5Pj48dJEZg47D6Yr77xGUJ3jGaMFcreElJBLA/PSmelyRAaz9a5KfM1jSA3KL5s
	 D48gUPeYxFFH66J5S5FmxPGOoRNf0pYVKN3GEaWT41029GnzFIhPUPi9kznWNOCZT3/T4
	 Yde7+PYr9tkVAXO9o1Kh1iGW5u4AS2SxoecPCn/M/KsofzqxqfDYs3hXT/gyapaKYGov+
	 w2cMGaUwLPXIKWoiSWSCqoM/3MvxCUhqerUoisdIZtAK8bwSZ/7TNSoRv7vFoducYs2li
	 ux+FD2tnDb8e2faldGoP7sNpLO9Qs2tHS9bvZ7ARYbnCLPOVEVFuAL1N/D2wkKgyt8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aPmOMMFe;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F50606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 02:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92F50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aPmOMMFe
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f1507310a7so571735f8f.0
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 18:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166815; x=1798771615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=exMvC5tV3SHJZjFZYDD0ZEgsZ0e3aYCC+Xex6h4DVe4=;
        b=aPmOMMFe4UQp2lMhYc9mHf8ejED+KLUnh0vhSbFns0YSpR7t+oPdebY+pgNiBPNhJO
         5yj1nrj3BIOt99416kjkgKpZFO6QDbQLJVPvo5WbfBQRPzVfOIVhq3Saqn6tnwlA738T
         XcXJIgGEpVThHMK/woAtEwViTtVB3HNe0ZLk6/sdkt19ahUQ1erVtGV36XLZ1QHJm2GS
         zwKzjnbZmjgklD3zc8G0/bvl/CCublGTr2celt09G36dxx7R0M9zXwVxaLQjZe1RCS8m
         1mnYPhGczWIKfjgHACE/+hZPamY7YT3ELYBdceZvamw/9VB3AdHA75ud935Dlgjlj2YT
         8/QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166815; x=1798771615;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=exMvC5tV3SHJZjFZYDD0ZEgsZ0e3aYCC+Xex6h4DVe4=;
        b=Seg69zaa0ix0yNaze/axpMwSvwE6ZWGZhHzZ+Ax+5kiWiqHafbqEcTM132cRYqzXJ+
         zP3lDVvyp3YERIMfQI8XRkRakv/oN8LsZV+FXqUj3vRe9HCWYCFi87GpeyboX7QIwdoB
         +SElHiMu7rfOIuTZu7GjB5/JYc8OaGWnA99KsRUA0ulF6Pd0t2ipPc3IULuDOoi7/pTu
         y1z+v6XOaPqJUFvi+1RIWq0EQK1C7WaHIOkPONlifGemozzg2Q+Y+UX/+cB5vbi8oaDc
         musOMOeyox4ju6XMoKCpAyhHzmNL/ofjxRSyp5TjKrA/ivaaODp1szF7U4Bd6FFjzD2j
         DDyw==
X-Forwarded-Encrypted: i=1; AL+hErH/n6utD+wYd36LLUVcJFvRVrR1Dm8ht6C/86VANm/eIcRKk6kwhU64Q84AIQuq17C9BkSLT/geuxxH@vger.kernel.org
X-Gm-Message-State: AB4q+uFFPl9aLpQhdc4KOiVQvvq1YYNWi5EG6Nen69HfatR6sonoVrUa
	0zAoPRLVpk0WsGVuTVB4/dfOhsTt4sd10IK5QXftPyfK6bl26upbDLxL
X-Gm-Gg: AZFdTZfzTymTYIt3KqnAQcacVnzL3ws9p8ckmckgZyKM7dYsOK/AC/u/JX66yCOSMV9
	2ROiKJs0/jRBMsWN34ztejbUglemn9yG5LpKKnKEvrejD0ARbgCNSxC8wNGFH/CQydifAu7Cl/s
	5xnrDWS8899ZsrcezFXCNnjKvVM5TCmjJgosN/mjzTNhXl4ct1RwFUKHgnCXPRR9SxkeLidjRDD
	hSp2ieHhHDBnt787wlix0rgFKlWRtdD5jvUkwa+8/p1/6THRVbp90KVraW7N/43cwZ/AprBKA7+
	tBGcCVZEG30vdB8ExYiDGox/azk3VrO/d0/cAga5QtuikPX9gHBp6NC1jgqwuabYPigdfm+189G
	gxvEZSOuJGoFhenLdDzHJcISFn4VBKsNO2oTNvb4nnBH4OA+AyvtcfEZ0vW2Gd14QiS9O7ksK9f
	0JLrKqoUuGPr7sblpRBAXLmXE5qeQo4Tz3SPYVxBs2XyFMZqhTZvA8c4nraOuZ3lpblv7QYzFtE
	C9uB2abHmKVTeu3p1yQbjkCQyAevwBjN3c0tJL9xY7Ix4D8t7DXylVEDoHfrnRPElcQbUY3t+4d
	p+7VMoWBHUncvTEVtW7wIb1qLhmB3gQVqi4JlKNUIlBuyeLHiYTNixw3t2YRI5mXLyWP944kQbW
	XFuIyo2JOVJYu141pa8828izSO4ZvXE5rGgI=
X-Received: by 2002:a5d:5f46:0:b0:4ef:fa1b:df1c with SMTP id ffacd0b85a97d-4effe8b9780mr19290534f8f.5.1798166814906;
        Thu, 24 Dec 2026 18:46:54 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm41488697f8f.56.2026.12.24.18.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:46:53 -0800 (PST)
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
Subject: [PATCH v8 02/10] ASoC: jack: Serialize active jack reports with suspend
Date: Fri, 25 Dec 2026 03:46:33 +0100
Message-ID: <20261225024641.786815-3-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225024641.786815-1-mauriziocasciano7@gmail.com>
References: <20261225024641.786815-1-mauriziocasciano7@gmail.com>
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
 sound/soc/soc-card.c     |  4 +++-
 sound/soc/soc-core.c     | 14 ++++++++++-
 sound/soc/soc-jack.c     | 51 ++++++++++++++++++++++++++++++++++++++++
 5 files changed, 72 insertions(+), 2 deletions(-)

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
index 3f1330e9749ac..51c70a741ded9 100644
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
