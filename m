Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244038;
	b=curLXHqO8IYXHE8BAO4nQF52BTVzBUTmyf7qzRtOeX59mEAxkoL5nQbWDKnzamS/ArAG
	 94UrCQKJ5O63S4W9KdaDNTJieDDx46PBgyvipX3P1ipTvOwaqtYAQ3tC/c+fRw/3crXaR
	 /T3+Np5F98HovwE86w/xDIAtpXIsN41VWsJ+7S+ttvjtaWX2enrHDy0Y1UNe9Rv5SK6lY
	 z2NWS6OPrBH3n9o8ESMcx1ihC7C4IQh/GTnaWypvUVqpMvrVWPQlti1v752DMRkW/36PV
	 12hSchsVKOD/wmneJY4aEujn88FRzVbCMH6BXQ49075af4gjy+Ofrm8dJTw0+9ZDVEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=exMvC5tV3SHJZjFZYDD0ZEgsZ0e3aYCC+Xex6h4DVe4=;
	b=VAuwldtaW+/5vYfZvb4IhjYu2dwp4F7fvl0ikCG5lXTXzVU0f49B1/F2g1thcFapvHYN
	 Rs2cb89ku7X1crA/hm9cE5att4xK5Ni/hbcuvkUdoiDlchL3Zp27tleI5TFArDBb65Xr9
	 FVr7yNlGIcKeTXaHCJJ5Nq99ewljfSQG/pEA7LEJRRr/LIgrfuzJRON7RaWZCSfeD8EkY
	 W6DpiQYAANDNON4sHsnIeGL8Y5uEgeVBuAUbGngJOCyhC9k80Qzx5dOG+xxAcM6h2JFO8
	 5wsM7XHzMCWzhI+iuEJ5TecrrNb9iA7wqMimpjEKMskCUht5GQzcJFFLjwvZix1Cgsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jF16jChM;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35964606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 00:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35964606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jF16jChM
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so2111981f8f.0
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 16:13:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244037; x=1798848837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=exMvC5tV3SHJZjFZYDD0ZEgsZ0e3aYCC+Xex6h4DVe4=;
        b=jF16jChMtcCiy2UL67ERkspL1enWphS9ZQUZFSA4dQ42dW3l4N9GjHUDd3nAxOSQFT
         pejFx8dBOkob/mVjqFob062GemTqYaN9uxQWEzO57yM1olmDX5Ku6a1lFY9TNv/yHs6G
         51slMlyZwQOxoSMUz9xtKiZ+VgWk5HkEdBOjg/+3HW7ZC7o/WasTAgLQHBFLl73A3Zz3
         8+5eMzf2uvP4llSpO0X+uEEsQEWLlbvQtDSYcy5TBw7pCyR0rBfC5jOGQtDv5vVBrH3d
         ir2bPczKmbaRqgJf7cqRdQU+YrpcHGnkYyZioRsww/xS0yYRTqolc3EXZN362JOQ/dRH
         NiVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244037; x=1798848837;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=exMvC5tV3SHJZjFZYDD0ZEgsZ0e3aYCC+Xex6h4DVe4=;
        b=u/5aI4nPOY3xhchzQsydTeiOlG8aZPBFYPJqthJ9CpIA0HR2Z+C/rejk2ZgKDr886E
         j4bgJ3pkpY8ACDqDCjbAIRjOLOpoECuGnKaMoNscM4uN8lc4ZSsIgwhIBbj7v3S99MPS
         er+CZ4UY9I2fhS3OR1p1i6QhKYKmt4tgUmvD2T4FNmKn/jxnd6wtrynml0Qmqe2Iwfx7
         Eu8tGXhU6xWxpVzbj9i/7nUKkco/aS6rCuJHAy1aFK0fYeP55FxpQytsNCWXs50l/c4d
         5rimyCmlmMepLFnlj002Nj8ye0ic1lACGt8zP0FQ5zp+RvI7SVsGkiGlwxh9ZJfmTTAS
         tmtQ==
X-Forwarded-Encrypted: i=1; AL+hErE7QwPA026dM6514ilYUVmO5VSQHY+3nuENqdJXFNsbwFvSxTbPMZwXA7AGUHAVzx/Zm5Ib8Uaz2XAp@vger.kernel.org
X-Gm-Message-State: AB4q+uH4o74Vl7gWhM1k5BDRkfcYKLLyRmwHHOho+RQuvCQPJA8QiKR6
	Vu1lwZAvmGHvNZavfzCP9nZZlI6TyY5F3vxs8pebTDHV1nshTq2r1y5Z
X-Gm-Gg: AZFdTZfY8r+d6/iFlzvw1GYW4Wbf+3ezekpulNx+a5T6Y7uz0TC7ecx5i/bFNidb6/R
	3H8MKMJ2jO19UEsJuB68U/K1jE6sQrp2v4tq3bQxeoYWmBqJGv7KRKDcSDQsSf+vJOl15hkLWfs
	F9/mf2lf34uQDQxpjoDEecErwMLKYBxYfX/fKVqflmAQLH3IcUUYutIcLDFYCpi9mZmGrbVs2b8
	R/VzUQ1U557FHdmC+caquu3ivO+h7KU44KjqK+csSOXpU/cVNTWFFKJcMfUP7rWG9NCj+EyjWW3
	gAs4o6YECS52vCg8e/+H8RpYETVY/5qxRbVDdp60bkTzqyjHDijvdCmfmcGr5Fa4pPpHWXd3ex7
	KHXUcbXe3ID9EQkRhU5Myf+l1StKCUUlFrQeWYBnWjvuB4YAKovT3+ROModaw54KelSv1Yfo5qu
	ZjXclmHtPAi8C98V6HoP3/tcnMe+qCyt9G6ag4SQtWVnIiaQd+BsJtSCtR2c74Al+z4JGmKs3DK
	4PwIS3oDoUEwKgG8VncXTtp9Hxhk765tQhodvoHyXYilBvwKAQCF4C+RhviD3jGe2qpu51yOUaT
	FdOU6zgZhej8GaHziL9EqGe1yJ+28dp70veNEiS3pY8+i7yB4bWcaNpBg8dgb8H9EWi+JNB0zC+
	nUrTWQ1IHO37ssXvrycZ11sLyEHMzdlHYS6E=
X-Received: by 2002:a05:6000:2c05:b0:4d1:2eca:5b1a with SMTP id ffacd0b85a97d-4effe7bd083mr22253706f8f.38.1798244036517;
        Fri, 25 Dec 2026 16:13:56 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:d183:fc11:6285:4ac7:4685])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm41887584f8f.58.2026.12.25.16.13.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:13:55 -0800 (PST)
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
Subject: [PATCH v13 02/10] ASoC: jack: Serialize active jack reports with suspend
Date: Sat, 26 Dec 2026 01:13:33 +0100
Message-ID: <20261226001341.211005-3-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226001341.211005-1-mauriziocasciano7@gmail.com>
References: <20261226001341.211005-1-mauriziocasciano7@gmail.com>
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
