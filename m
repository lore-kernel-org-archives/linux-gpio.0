Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207559;
	b=PMr1C5oHJu6XOaNHfxThV8mKTpuOa4BWpfgSWUEr1YSHZ6ZWbYZPwkV/ngPRCOmP3DdY
	 W29lAtS+c3uiWE5MmDItZjWePWzkiPYPRYjtfnL/kBkCLR8efg4lx+1ZeQ5PnOPc0Ohge
	 xTx/t0Z/5btDFrSqLuixa1go0B4YpgkjGqrXjNpvYkckFFnYxKj7auvLIcPdmg2Qm6sz+
	 08AUbT2tR4hbU2IP12nOW6vlQqLjfGlTP1QO8WAgaHnjLd9C4tmI3pFbmOpxwvwp7SSkd
	 Nydg9fiQltntqpMTUBBMwg2NZv+CsV+ASoxxWV6O9sWCWwkMbO8xiAjfukfPKKWHL1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=llariSyQwpQquJPGJhYwiajL01zrxAz4EzE3ZNUqgYU=;
	b=oho4Npg/iH8miz7QurkhuWnyBiKD8sw3bVzj38y3t+lb3Dx20431UgFUNriR6ya/UwMS
	 xWUkmkXPQKLBeRJvHEXsUWEHVsirt3kZDivIZbBsNWWeUDxjhpfqejNOolbsu9b7Oir1C
	 BzUFczRti0NEey4yQv7VFrkUC8W+EEAWWGiUY7chXTa2BMJsFr1B6UK6pW8dWzjZ3Vujs
	 RMXHzEpDiKBMrcZta6D+zZZu9ov68+K3kGdshsD8AYC8W3I5mNeTY7mjP31nBrO1dZirh
	 H3H5ynA6uI5+lxlyoDPZizIQpRrjBQ7jOnf50aaf7prbVDLek5atTVGF7iXMWKpdWeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gX8y+6Wj;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3703C606A31F
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 14:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3703C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gX8y+6Wj
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso32725145e9.3
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 06:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798207557; x=1798812357; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=llariSyQwpQquJPGJhYwiajL01zrxAz4EzE3ZNUqgYU=;
        b=gX8y+6Wj7thha4R0QN+I3RydfNLChY0oIcr7s0TqVeZ//z1215CTkiPu0mCo12NxbP
         jgWjZeIB5NR7CqB1TbDPiwn5lFeoqBdw/fBsFwfZkx4UkjeAVc8dG40C/8cq9HSGvZNT
         jLaXKKFtZxD4mbgbsPDKg/DxpYVIbV3zge8MaF6QqerwH0+ORpWMmkMSzKMNjRGV4rFG
         66wdKaSdaRKil4Noq5MnO2lv39TwzZMqD42m+Ia+lDfafSH8lhHHuR/gkZSHO3+X2n33
         XPwniSME/cBtpaDwehTFwlEbMbx7/xd6siYGyOtnoft3wRIpVw4KUdKxWvQ3q61kCyOH
         M+0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798207557; x=1798812357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=llariSyQwpQquJPGJhYwiajL01zrxAz4EzE3ZNUqgYU=;
        b=YdCa9QVd1IJMTo8tDW7wmGCYHQiY0M5U4bCHIqIZ57C9N7ya/hByudnfQYiCwYDgOW
         5LWf7WxmDmx7IViZzKDsHbMcQV1OCUNLWHeLF265AbiP+nOKISLuNf+AUXpDp1VuhVAk
         53Uj4Y5RLA6fiov8st0wAOaSzsyQQR5/C6AteWGaLjzVgZFCJkfcpyWjDdB3p7JtHgMK
         8J89e7uD/s/ufZ/twN4DrG1LdmsU5tb88FhRKX8jgpMAX8jnNZX8zXXiYd/ekkPgwVXJ
         dsI8EdqpIWhnExsis/RX2FQ77tMyWvvQqoQi8v1tLvO4epNrREyW28Nf8YSAC/8PsSs2
         pJTA==
X-Forwarded-Encrypted: i=1; AL+hErFIoTGXe/p/LG93k2v33HiwwvJyoXNc94birl/pFS0GExQgYkNXm5fN8JWJYs2OtFZlI3+IPrYJuy69@vger.kernel.org
X-Gm-Message-State: AB4q+uH/RAF/DU1G4jYxO35osuBc+nRhbOyKFB16/gAndKCUp2dY+gFQ
	w+RPHSMqqszkg/js8iz5cOogrzpRNryltoSuSN7IKFSgm99Re0anbvOW
X-Gm-Gg: AZFdTZfZiKxJ3ed5yaufVH/SPx6Amp6/cfCOdu0t92rZwCEumZWaMILOhPpMsnSppI4
	mkxtb1WxAUEtSKXZSNJwPfmyAjo/AC7tOqqpjO1U8dLZfmw+4loPC5k2Nw29VPXH4LRtwbwuXih
	089lRqa0TJp+KWurhKZ84Dh8wMyguQcVcomIgH02gpg1wrjIh+hqLenReOYcjeqAlsLVErjvgx9
	IFt+xmpL2ASh03kFCz2uKLVLT+MLVXelCEk7ZftQ0+FTJyQiFlQTu+ldA0TMRujTwk8IxVv9Mab
	DL3Ot8zqSj8N8G16GdPRktX5JeUPGuYPzRn4EWKmf6uMBsKkKz+b2gnNLGZ7oy5A/B77/bh3QPJ
	QaCsdAF1R8yLAyow2eVgPS45NT9i0ahZ+RvCkal+mbD2ftl3YPaE5YEFiP8x4V9Ck+gbvEhbTr/
	4seqvmcvXuW0ukgVLbn3DPK+0PgYwjHceeS5WViJngoxF/ku2ukvG/NS8BEOUQXgNYXFJ0rXLyC
	GwL3+QmloxB4KzxPlrolixDEaJ54ruDz9eJ6Pg9twmdJqay6/muUXfx5BvYSey6WJvpA3+cX2ml
	RgBwW6S/EvONNhY7Q/Rp1CsCDBjKOM78+GCMLFcnf0vKiyl+FGZ1s+4F0/Rh7tJPwPd487sO4fO
	744vjRo/GXWV0UpemaWkYOfD2xorZ/m0=
X-Received: by 2002:a05:600c:4f4e:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bdcf8bd431mr185786435e9.9.1798207557008;
        Fri, 25 Dec 2026 06:05:57 -0800 (PST)
Received: from 1Z10 ([151.57.166.249])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm20778736f8f.18.2026.12.25.06.05.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:05:56 -0800 (PST)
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
Subject: [PATCH v9 02/10] ASoC: jack: Serialize active jack reports with suspend
Date: Fri, 25 Dec 2026 15:05:37 +0100
Message-ID: <20261225140546.445667-3-mauriziocasciano7@gmail.com>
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
index 9d1e99e8440be..991635c4ac538 100644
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
index 1a0888fc6ea2c..94ce2faf30342 100644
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
@@ -1303,6 +1304,7 @@ int snd_soc_register_card(struct snd_soc_card *card)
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
