Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298439;
	b=cw/VbSjESeJ/j/H4CwfdsD6QyTOLLlSrymk837zeJ49q52aVe/1gaX+CUIDS8y4EDf5J
	 u9DkN/oCD2VtY9YcUR0v7EEDim17V+Ud02/nRu7UdDFTRgrcRfD35NI0bLj81a71AOLlh
	 ufBZIk7WK9L/JtIcaRGYlI3ghPGthgA0k5uKL+35JeC+FN8noDfC/N84zfjPmJpKplvq1
	 R0pgJQrvlpMs5/fpOOnD2Pw66GBboe6B8zMCWLiypRQ/Iy1+OGMBuf08wlBVil67Cr8m+
	 UVBx503MjXSloNN1qVcyp9PhcdzeAaiJMzbRflQ5EBsTlLFqtegaT8cX9IDUe3rdpqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=toSkbM2c/M/2dlrJpNfnUta7xDj1aOiW2k5KqjLN5MU=;
	b=NQlmOrCMxYslqTDHLrLmyfOEx6x5EPw3TiRJpn7d6RY9pFNQMGfgfmDgzR09c3aISnIC
	 lcRIhFfbHcV3FSdC7ZLY1D4C+8qA6RFu/MoUnxkBe/nR41XKeG9nWQJ+d/oDCwF68QC7a
	 JzBfWU4yEVuIbM7vHTK+IJV3MJkS2+7if6JBrPpNNYZzPusD1VI7Gak0BFlUNMc2PiP8z
	 HUAN4U5Y8+N5bfd9ZmuWA1QR/FPO+dPmVTLMCC3drfzh93mh4phiQ3pmQU/QiLlP6mTWo
	 Te/EqljCObgvnvJApizq6uELIGkCvc5wreRSZWJyYttcD7e/10WqFjlzyeje0T2udnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0BpMzzb;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C354606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 15:20:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C354606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0BpMzzb
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd84544573so28320535e9.0
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 07:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298437; x=1798903237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=toSkbM2c/M/2dlrJpNfnUta7xDj1aOiW2k5KqjLN5MU=;
        b=n0BpMzzbGRi7X5Ky0OVR77GCMRTuEnooZV+jLh40NGzB+uGYZA4LNyAQrDgPvL/MZc
         jQyhm819F5IY3GKKwyIlrC0AOm+VDoEnIBaakWhyUBemNAbi+8f9AObo2kmDUSVbamnT
         V5Pc715rSueeGPmiewh39BQbGb0+oByaT9GJ2/QSpBG/BUjHerBjoW6N9PGHqR++AgvS
         b500YIn3je3bBZJtIoFAekrgdL/bNzQHmrurmefSw4o4agIG6ZYeYJq8V9GkiU8b8S4P
         nJWBkEWew5UmWc9vNtC0e3Yi6D87NWRhA6/iw1Uy7JIJkIosJh5l08aH/CXaGImrPDuw
         oY7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298437; x=1798903237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=toSkbM2c/M/2dlrJpNfnUta7xDj1aOiW2k5KqjLN5MU=;
        b=oFDS9lxyrgreKwpZze/gMPGK1biAf24zl1y419gSU8lm4161GKsqe0UMcaxcVWwHqs
         WqfCbfmav2x+CRv9HT2LivauahgmpsKkxVfAobNusZWrYD8jUamedIf0JEFYXrCrXepo
         WRI6drGdmR/2cQ8MveBb56qqiDeEw5MErEgB0XWjx1zdgRpa4lWYaj7AvDTJiEXCWmG8
         euQ4SYjiauI+3zaHViZPDrxTDOs4quFUzn36TUGb4Ne1yFkDJTtHca2CDiEek16eedqT
         9fS6AJD5sO1eRfBHUNvd9tqsY44Rchl1QFeLdbpKThbkoPh8hwIDaj3vUCFSfv78Sn0f
         Ne6Q==
X-Forwarded-Encrypted: i=1; AL+hErHVtH519sMA+tL12GUXtufzVAZAplAz9srRU1NekWgn7ZNivu7fJbjcVg0D0QGw6UfwL1iS3fdkP1By@vger.kernel.org
X-Gm-Message-State: AB4q+uFGvM4Z+vjkQdHGPUFNJ3CRSSLBqSfKTe7kNtc7HCSCAZvuBwqj
	cYRu8T6VIrhrMsLZvPpfZLSnhNNG/tg22D/SVF+UltyAjcFqE1xhISw7
X-Gm-Gg: AZFdTZeR8lfMs1gvFBIjmuv25OlP8jnkuKWVdCH4S+PKUYAcLi1qiq8gmbwYf5X+Gni
	aUGofsI/2CLr9XVVt/gM27MOWAj25l1JCduRPLXmukYTFZI01/M6ZlPH0y8/anVOa4xUh9X1GJN
	OudGDymnZ0HELqllktbKmilJR3DFtDpa1CILLuMMbe3XVf0ZQ3S2eQJFiNWRDlgvc1rsy12SQwd
	Ce/fNW40A0VE86Jq8QX7UgQBwrtqBXJGsTpVCkduUtcKqpZTdQALZJczIjyxKAWB+vXZEia6z3G
	rt2rX6y2zwnAkqQLpZJ9WS2eQx631XZA6a5PjBIAVQAHm9OH6C6S/9RNRoYG0vUWy06ThuVEFNy
	aNVrgY8+pqHTNorqXixWYHSFFT91KZisev0Ut/VHk8xt4EavrU7VncIIOCqL9u2w95x7QbIFWb1
	jqPg0A/w4aoiuOGTwlanagpuWRaIwRFx+q/o0oCqVJfbHH0D60VDF6COtFljYvv9gKucjlXaJD8
	hAZ2UeAvkYtTrIqbwFQa/DbTLb9wlUz2kf4eyLEmteBZtUZmWLcGppT3ZpX2bsppLawwFXGXLMk
	nhjT0DDRYKYSbbrAvjd/Xii3o0KwdTW2lky0AVZkFdLE5EZRJKjxkkakjODeuM/bhCES+lulS5P
	ohn1Rf6VfqR61oxQ3fhv4/QSuQeEWSGyNEQ==
X-Received: by 2002:a05:600c:3e0b:b0:4bd:d16d:70c0 with SMTP id 5b1f17b1804b1-4bdd16d74d2mr241791215e9.1.1798298437202;
        Sat, 26 Dec 2026 07:20:37 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm583017355e9.7.2026.12.26.07.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:20:36 -0800 (PST)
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
Subject: [PATCH v16 02/11] ASoC: jack: Serialize active jack reports with suspend
Date: Sat, 26 Dec 2026 16:20:18 +0100
Message-ID: <20261226152027.1039334-3-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
References: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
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
index ec79e51b6641db4feedbe17c2de1b299b52dce6d..4fb7f264ae68d096fd4c8f09c191bf990e6548ad 100644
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
