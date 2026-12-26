Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294636;
	b=Ib4nicK/xhLR8OLkhiLUCgDFQgc1Gt+okJ7w1gUk6YqvEmsZNPMK+8/WsWEVq/DjvCZO
	 Uq6mi91WS4TLMl6J42u0AOOaXMvPQoQbXew24/tw9lyiK+A9SO/pwjJbEIMpVxRTuKkVp
	 Hj6BEF4UIeCdQebG+FOCmTxM6jaF6w1pLLKW/G5bGHWZxxuA9tL/hAagpGNJ1oKjy6FCv
	 aUcWP913ElRqYEijc4emCHzo3CwrMhg2h7wXlnEez2aDaKoaFDe7qOMrO8+7fZ36vzFjM
	 7LSw0HCVYwGTCWdZhTsltu/N4yLjB/TDOyZGNIxfPfcWemt7lfAxMvNj8n9iAT5gm5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=toSkbM2c/M/2dlrJpNfnUta7xDj1aOiW2k5KqjLN5MU=;
	b=kg4yvOopioIm78ZzMr58uQC/RafhzJsS982ArDKoRrbGosi9ZmrVR3x3b9IIN4Iv+RfR
	 hZ/lkqpltdigW2YyXLJgRxDbowcoelwK/xt13rif5CZ8Wv/21q98HvPo9NEL0CmzX/Yhe
	 nRdUQh3jqQ1U1yI5Q1yZoLFNOmc9diBCI+AhlbeOvyN0IMMZ1AuVirqNQem5qdnaUrnhn
	 K8xaEC0aoOtuqg0mViIIVAYf/xZd21ZC33Mrlhn+W/A7ibuF35wkdWooSvpRLt10TIqBE
	 UOQhC8mgotTsWc0yVT9/sNazXy0zgY0hyUpPJiMfd/6Gb5w6Yc5tO8HyMaNd7oH73RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SyUmOyzL;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C9D606A321
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 14:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83C9D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SyUmOyzL
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so3222189f8f.3
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 06:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798294635; x=1798899435; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=toSkbM2c/M/2dlrJpNfnUta7xDj1aOiW2k5KqjLN5MU=;
        b=SyUmOyzLE+VxHy6Kp6+x0i0aspzfCZX1Rhj1mUQ75LogWVbrMfAjavYD4c5FuHAnFR
         8I5MN0gDWiWNc85WAU5hwxy0a7+77YFEztkemPxa9UXBk/g8KQ0l9LwYudFTP933YhAs
         nOzWS5W7WCg7HpSwX1qGCuEF8GpkxEBTKsKfeV3ZGnCBEol6DexWZo5ZUd3RNZutxo8Y
         sCRe1nYxP1qhsnICHtfsIaWY1VKJK9HiKur2pM7BfMNsFLu9kRD3Ps1EyLumfAB4JklK
         6GzIU5ZAsgeb3JV+01decKe2eMyJ0XWmXDvn330Pj6LkRqE/xrc3KNlZBe/9/7xaZKEI
         7ZYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294635; x=1798899435;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=toSkbM2c/M/2dlrJpNfnUta7xDj1aOiW2k5KqjLN5MU=;
        b=CWGsU8S8W+RVlyTBo3FIFhOr5NO5S7rs5w5aEkrYuVTvA34Xv/Z0RAgoGImbb1hue/
         OwzW6MprhO2FLTzAFCulgxmBP6TnaZWl5xpy05RUL2EJ/jYghRRe8s1MWwbTWlMrtQ+Y
         m+V4hziRVCKZ1K9zXizHpIyrVj2HhGPGQ5hqpzsTxp5WnB7gLGjptos8opJdjQDmnA8Q
         queXsjyZx4tVHXXlowzU/i/H6pjJH/a2ftQbfdoJ2t1PGCDGsgUpkaRbqiK65HAOthP4
         oAPd6ZNa9U95g+EX/6z/Ug5gv2hnuLxWvHfzgdiXiqpuKyyhwMWD/7VTixaYDsoTgE3+
         +v5A==
X-Forwarded-Encrypted: i=1; AL+hErG3CAqKHa9xoei34ZSweT/fmuUz5IgJCXs0kEQ0KUDMkQC9V9zHmv6biXLKyqkLSH1Np9bvOpRaiCaV@vger.kernel.org
X-Gm-Message-State: AB4q+uHA8AyLy3ZeGDwTmMMHSkeDqoPKLvvbDkgly7dKuDKufFKpvMOy
	G/sU8DOJZizoXT1kyu9cd0bSPC7bcho+PXG32hpCx6UaWxl4ATdUcOLY
X-Gm-Gg: AZFdTZdDq/s3ZwRTCB5qtYgCQLuYkkAAxkk8klNlH6mRDtRDMXKZrd+YnSI83dZX1bT
	aDdnGT3OwKBL2l+2lr3PqeJt0fU1s+iRHnfQFHbjyaFDINix4+t3kB0h3juZCUDcBzlx3BkifXG
	DY7SHodZ+O1iQ/POKdm7L6FKdfQxlTZWEdGsyx007NyKynXU1bh7NQpwFniJ8CeMogwoXTzr91v
	WHiCydF6Qm8h1EpS7NXxIrJAvLwDzhXwcmwpUMzcGIKX/h/0+GFvyBVo6BDcFfQuYQxakiLcoLA
	rseeOtgQhPzo3uT+hG40Q6fy/QADrwpZbApQ4TmhugzCf/YLwIMFzNHwXKXhoj/YcGpl4OLVC70
	o/0mXS3EVM9p1ztowh72DfKTjmxm9q46IWKeTP0KUZ9BxyRyPUgFTAZC6fhhG/pDb5SOa1VqtxL
	V5Pi6FO0uUw9ZEe0e+i8kdyiX6jJeNtETJZXbEur55WkiSSFkVW2guUFBhLgTh7+TZTL8s2WeC8
	XXnekyOj85esdEujWkYpH/t0AP47asF1TvKkXbaLualfCXc6ou4QsgVbFaMfIAEkLcdlAYXDndN
	te4TTKmYZrY5hXCv6lSRGZr+vry7tShRCDI/4/1MBJHE/tjNff3HqVbJU0lEvkC9RdA3leRRMkW
	UZMTuvrWVnlrjQ7jj63dWgi4Gmu/pabg65g==
X-Received: by 2002:a05:6000:2283:b0:4f1:5064:ea0c with SMTP id ffacd0b85a97d-4f15064ebb5mr11002860f8f.30.1798294634779;
        Sat, 26 Dec 2026 06:17:14 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:bb0:fa3f:683c:dd55:aa6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm23003123f8f.35.2026.12.26.06.17.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:17:14 -0800 (PST)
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
Subject: [PATCH v15 02/11] ASoC: jack: Serialize active jack reports with suspend
Date: Sat, 26 Dec 2026 15:16:55 +0100
Message-ID: <20261226141704.961205-3-mauriziocasciano7@gmail.com>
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
