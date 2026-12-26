Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322063;
	b=OLs0Go922Ei3uqHUz8nEiDsUc03LnQ0ve2oPkoyT53wUVBQm8dbG/o6wf3XNxPeAm9gi
	 8tf3n4ET7BL8WQ1eOsFtobMMfdhWGBMFzqmR4EKnuFJUZi/ec7EAtR+hoPlHMq55o0+e1
	 8JtvUzh3V11TLeDbQ3oOeR+NZSATTAmE+wDFZR67tV7u6UPgX2HsZoT8QRLDMhTQ5CV1D
	 Gm2VMEDrh6AjP86TOqkCJ+yW9PSXjHxUu50UHDAXXltBxmeS4//Y0E2bx1Lz+sNRkT7TO
	 bT+xr+l25VBDUL1Yl7VWVJXhmgb4D7QnQ3EvTz10a9vEBcm8Fpgm4Se+jUe5KvKUU+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4p0FkA4iqpRFhAmVlNYEeBxidhwtjS3UaJFUe0Hr6O8=;
	b=uQWIaUl26KHfQn/GGL2BYEkld272lXL8TouXtppq7ov2VFR7SJ9Y2dndbRY3pddDRj36
	 bhuLAkIdvvqbWJHiUpD9sAyGIve/O21PpihMu5xqQ8JteZVh/6wyVoT4EFH7gwlTl5HKt
	 KqGLOIApzeb/LUQdd54hsXilOO4KNgOcfo9a1xt0AgfurKJQk73s28Z9czAnedLn1idHP
	 1Rd8xM4BP02qYlGFaJ7k8NOCyqOdn38o9FkDqAhosS/VFOGww6DRutpZYatCWnPHN2iFq
	 4oqKq7oGnMLSzNfIerk9FR+YRicEolgYbZtnWf3gnEDhQJjzA6lbP9dcrZwd7UFCczg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="j/oHJujt";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 784FF606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 21:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 784FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j/oHJujt
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso2736575f8f.3
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 13:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798322062; x=1798926862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4p0FkA4iqpRFhAmVlNYEeBxidhwtjS3UaJFUe0Hr6O8=;
        b=j/oHJujt67/EvXg3n0GO8CmlSM7bGL2tALDi+ZZgshS/c6IbrBef6oxp/1/9yJ/gor
         JFZwVUvcAw8MRPqM/jWoNuXo8HKM3jiQA6zXodbzmN/uUTsnU2h/WZfddmxF4gHh1rzz
         7zf19vVcJcm1yDbyffZmwVjhabWIbqPt5dAwzvLJv3JdflmPxRcGU6jqd8ZsLCPwUkBY
         JMRJeZTdIlgvTTS22jP2lyVwlueBnz7o0R1+xatx3jXnejL9l4mHfJp1YbZOii0Fgmi1
         QfxkvJL2bmYKJXsg7/9Xd/YIA/uDi39jW5ISt1LWHmad5yk9HFoGTitQI7JO+eWfaXAB
         6oHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798322062; x=1798926862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4p0FkA4iqpRFhAmVlNYEeBxidhwtjS3UaJFUe0Hr6O8=;
        b=GOiD8Yu8TX5W7c/8XrBhRF0Tc+EPepSwls4Hdl5j/8XFU1BGkGFZgL6o5pd+wO9u3Z
         /2HU+O7IJ6Sfjn1basWZtg298VCALgvasmdwQSUCQGngeP07qSnWVyiO3z+EteV9jEdJ
         elXZIxtdRt0YFZhzLFoc8uGGbjrUE8Ezht9vdoNuFDeIgcASRH7PkObcR3UYHROBfZBW
         lNgr86jvHHfbq2BKOAaoQ126lIaqpB+U5BjCHtRX2AJqmVdTY8JBGSBI0mJxu9AkI0nx
         VKJmpdiTqRnQKIjwq4Oo6/khT5hUlPgmI4Aidz5H+FmZOk29s4fF9ucGIQoKvDJNaQRc
         YtoQ==
X-Forwarded-Encrypted: i=1; AL+hErG0qrA/jouAp38KgfXPXK9TZmBigCv2JZOsOFtHUokyubVVYqURSLVNB8Szw3b0jPYZV11rFVrNLgFi@vger.kernel.org
X-Gm-Message-State: AB4q+uGTO76mOWN4ZvMEZFzD5VdxCNQWIEFdyON85VWhe+36K96MECDy
	cyoxISG9K//kntSSo5EezNoYCtwAMEbYTHeN7/GHSpb8aBp3mg5ChbOl
X-Gm-Gg: AZFdTZfKucGqZJ6qi+2tmaTE4yy8+Qb5c1lywYaMAstPWXVvWhCbQjhYsi4QJcKMiOt
	LSbZ7wYSaBGV03cLCpHkictX7DTVfNairJkjY22bJT7XSuQ8sJkrohxcL6HTklrwyHeUdvMbVOS
	70ayhsEbnnaqx+tfTwvj6mYXE+y0ARvXIF85LvZ+qV1qF4RP0UghE0WlEF2d4CO1j/Yn/LPZT2g
	rmMZv/CdZJKUj0z35GICQY1LRq9k3+0kRAZAl2ZIYBoxth4pIsiSriaY+fbYn8bZVIcpuUAh8X3
	fSkq3bbNMD4B2hiryW7FYNzr0FL0Kr0rpcZmtnoQBnzCmBaUM0x5o6dkh9laGoun05TyxzwuYy8
	yZCpbiouyAWEMn6bTfoog0y3UjEyO9MHktOFejWxZDccYJzAhDjRpLGdAOcn1Jv13Defp+tmEnV
	xN1KoFeKSwoFKvG1zPQP0e+DpJts28h6hFox27aWbwjjVXglA88w/nYOlcbDRcmM55Y6NPmw7CO
	w2mwz4oJOYLOvvI5hzJsmty7oyJV6DOA2WQ1Ddgw7hhAnKhvDLwklwQMzaXUKeL9WI1pVmPmGBJ
	NFWq0Jkiq96uC2MRb0WB79TSPrBu7qKTD8GULVG33lWK4xCGdPf4/0rU6g16dXG6OI89vRwWcgl
	cqIb0mdisZdQump7mawxX1Efh/So1YUQ7dXk=
X-Received: by 2002:a05:6000:2586:b0:4f1:5b9e:925d with SMTP id ffacd0b85a97d-4f15b9e998dmr8028842f8f.29.1798322061637;
        Sat, 26 Dec 2026 13:54:21 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm46787370f8f.21.2026.12.26.13.54.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:54:21 -0800 (PST)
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
Subject: [PATCH v20 03/12] ASoC: jack: Track detector lifetime across bind and resume
Date: Sat, 26 Dec 2026 22:53:55 +0100
Message-ID: <20261226215405.1641970-4-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
References: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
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

Jack detectors need a notification when the card can accept reports.
Run their callbacks outside the jack PM mutex after bind and on return
to D0. Disconnect detectors before the jacks they report to, including
replacement jacks, and drain pending work before stopping the detector.

Validate the entire key map before changing input capabilities. Share
the button count with ALSA and leave registered input devices alone.
Unwind a failed late registration without recursing into the caller's
detector lock.

Sashiko suggested separating detector management from the switch fix.
OpenAI Codex assisted with the code, tests and commit message.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 include/sound/core.h     |   1 +
 include/sound/jack.h     |   8 ++-
 include/sound/soc-jack.h |  16 +++++
 include/sound/soc.h      |   1 +
 sound/soc/soc-card.c     |  13 ++++
 sound/soc/soc-jack.c     | 125 +++++++++++++++++++++++++++++++++++++++
 6 files changed, 163 insertions(+), 1 deletion(-)

diff --git a/include/sound/core.h b/include/sound/core.h
index d6584967fd491bc7047ade577e29fe35aa2bf975..04e43d6d31da62585d0a6d50b2ca44d9720170d4 100644
--- a/include/sound/core.h
+++ b/include/sound/core.h
@@ -47,6 +47,7 @@ enum snd_device_type {
 	SNDRV_DEV_SEQUENCER,
 	SNDRV_DEV_HWDEP,
 	SNDRV_DEV_JACK,
+	SNDRV_DEV_JACK_DETECT,	/* Disconnect detectors before their jacks */
 	SNDRV_DEV_CONTROL,	/* NOTE: this must be the last one */
 };
 
diff --git a/include/sound/jack.h b/include/sound/jack.h
index cf19c333e2eb5c0f4f307b7c1f38fd972fa0f30b..69cf2a74593cc3fb8da592a5cbfa2be2d2af8ec9 100644
--- a/include/sound/jack.h
+++ b/include/sound/jack.h
@@ -57,6 +57,7 @@ enum snd_jack_types {
 
 /* Keep in sync with definitions above */
 #define SND_JACK_SWITCH_TYPES 7
+#define SND_JACK_BUTTONS 6
 
 struct snd_jack {
 	struct list_head kctl_list;
@@ -68,13 +69,18 @@ struct snd_jack {
 	struct mutex input_dev_lock;
 	int type;
 	char name[100];
-	unsigned int key[6];   /* Keep in sync with definitions above */
+	unsigned int key[SND_JACK_BUTTONS];
 #endif /* CONFIG_SND_JACK_INPUT_DEV */
 	int hw_status_cache;
 	void *private_data;
 	void (*private_free)(struct snd_jack *);
 };
 
+static inline bool snd_jack_is_registered(const struct snd_jack *jack)
+{
+	return jack->registered;
+}
+
 #ifdef CONFIG_SND_JACK
 
 int snd_jack_new(struct snd_card *card, const char *id, int type,
diff --git a/include/sound/soc-jack.h b/include/sound/soc-jack.h
index afcf464278615d3319ba91f34de805dc8d8b48b5..ec41231b6550aa0447f8e122f7392fab75f98979 100644
--- a/include/sound/soc-jack.h
+++ b/include/sound/soc-jack.h
@@ -87,6 +87,22 @@ struct snd_soc_jack {
 	struct list_head jack_zones;
 };
 
+/* Embedded in the detector driver. ASoC owns the registration state. */
+struct snd_soc_jack_detector {
+	void (*ready)(struct snd_soc_jack_detector *detector);
+	int (*stop)(struct snd_soc_jack_detector *detector);
+
+	/* private */
+	struct snd_soc_card *card;
+	struct list_head list;
+	struct work_struct work;
+};
+
+int snd_soc_jack_add_detector(struct snd_soc_jack *jack,
+			      struct snd_soc_jack_detector *detector,
+			      const unsigned int *keys, size_t count);
+void snd_soc_jack_remove_detector(struct snd_soc_jack_detector *detector);
+
 /* Jack reporting */
 void snd_soc_jack_report(struct snd_soc_jack *jack, int status, int mask);
 bool snd_soc_jack_report_if_active(struct snd_soc_jack *jack, int status, int mask);
diff --git a/include/sound/soc.h b/include/sound/soc.h
index a45f34a41cdf948df9cd7e5985aa4145763941c1..9ab76d87062bdcdd2536d1ae0c60573a2f64deab 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -968,6 +968,7 @@ struct snd_soc_card {
 
 	/* Serialize opt-in jack reports with the D0 boundary. */
 	struct mutex jack_pm_mutex;
+	struct list_head jack_detectors;
 
 	int (*probe)(struct snd_soc_card *card);
 	int (*late_probe)(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 1f4b7a6d114b5e2b151b0b0f9c2805fa8c32628d..4122a23b7f1fbfacc8c31453d594c905f1225a12 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -19,6 +19,16 @@
 
 static LIST_HEAD(unbound_list_head);
 
+/* Never take a detector lock under jack_pm_mutex. */
+static void snd_soc_card_wake_detectors(struct snd_soc_card *card)
+{
+	struct snd_soc_jack_detector *detector;
+
+	guard(mutex)(&card->jack_pm_mutex);
+	list_for_each_entry(detector, &card->jack_detectors, list)
+		queue_work(system_freezable_wq, &detector->work);
+}
+
 #define soc_card_ret(dai, ret) _soc_card_ret(dai, __func__, ret)
 static inline int _soc_card_ret(struct snd_soc_card *card,
 				const char *func, int ret)
@@ -125,6 +135,7 @@ static void snd_soc_card_resume_deferred(struct work_struct *work)
 	/* userspace can access us now we are back as we were before */
 	scoped_guard(mutex, &card->jack_pm_mutex)
 		snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D0);
+	snd_soc_card_wake_detectors(card);
 }
 
 static void snd_soc_card_resume_init(struct snd_soc_card *card)
@@ -1112,6 +1123,7 @@ static int snd_soc_card_bind(struct snd_soc_card *card)
 
 	/* Publish bind-time setup to workers in snd_soc_card_is_bound(). */
 	smp_store_release(&card->bind_complete, true);
+	snd_soc_card_wake_detectors(card);
 
 probe_end:
 	if (ret < 0) {
@@ -1330,6 +1342,7 @@ int snd_soc_register_card(struct snd_soc_card *card)
 	mutex_init(&card->dapm_mutex);
 	mutex_init(&card->pcm_mutex);
 	mutex_init(&card->jack_pm_mutex);
+	INIT_LIST_HEAD(&card->jack_detectors);
 
 	guard(mutex)(&client_mutex);
 
diff --git a/sound/soc/soc-jack.c b/sound/soc/soc-jack.c
index 78910c634300919c2a8ac187b04182245802bb8d..b0db695dd2e7ed6fbd7312892e45b2d0e76b4267 100644
--- a/sound/soc/soc-jack.c
+++ b/sound/soc/soc-jack.c
@@ -9,6 +9,7 @@
 #include <sound/jack.h>
 #include <sound/soc.h>
 #include <linux/gpio/consumer.h>
+#include <linux/input-event-codes.h>
 #include <linux/interrupt.h>
 #include <linux/workqueue.h>
 #include <linux/delay.h>
@@ -16,6 +17,130 @@
 #include <linux/suspend.h>
 #include <trace/events/asoc.h>
 
+static void detector_work(struct work_struct *work)
+{
+	struct snd_soc_jack_detector *detector;
+
+	detector = container_of(work, struct snd_soc_jack_detector, work);
+	detector->ready(detector);
+}
+
+static int detector_register(struct snd_device *dev)
+{
+	struct snd_soc_jack_detector *detector = dev->device_data;
+	struct snd_soc_card *card = detector->card;
+
+	guard(mutex)(&card->jack_pm_mutex);
+	list_add_tail(&detector->list, &card->jack_detectors);
+	if (snd_soc_card_is_bound(card))
+		queue_work(system_freezable_wq, &detector->work);
+	return 0;
+}
+
+static int detector_disconnect(struct snd_device *dev)
+{
+	struct snd_soc_jack_detector *detector = dev->device_data;
+
+	scoped_guard(mutex, &detector->card->jack_pm_mutex)
+		list_del_init(&detector->list);
+
+	cancel_work_sync(&detector->work);
+	return detector->stop(detector);
+}
+
+static int detector_free(struct snd_device *dev)
+{
+	struct snd_soc_jack_detector *detector = dev->device_data;
+
+	/* A failed late add never transferred ownership to the card. */
+	if (!detector->card)
+		return 0;
+
+	/* Registration may have failed before disconnect was possible. */
+	detector->card = NULL;
+	return dev->state == SNDRV_DEV_BUILD ? detector->stop(detector) : 0;
+}
+
+static const struct snd_device_ops detector_ops = {
+	.dev_register = detector_register,
+	.dev_disconnect = detector_disconnect,
+	.dev_free = detector_free,
+};
+
+/**
+ * snd_soc_jack_add_detector - Track a jack detector across bind and resume
+ * @jack: Jack to configure
+ * @detector: Zero-initialized storage with ready and stop callbacks
+ * @keys: Nonzero input key codes in descending ALSA button bit order
+ * @count: Number of key codes
+ *
+ * Serialize attachment and removal with card setup and teardown. A detector
+ * can be reused for another jack on the same card. Its ready callback runs
+ * asynchronously and must recheck card power before reporting. Stop runs
+ * synchronously before jack disconnect or on failed card setup.
+ *
+ * Context: Sleepable context. Serialize with detector removal and card
+ * teardown. Registration can take the card's jack_pm_mutex, so take any
+ * detector lock outside it. Do not register from a jack notifier.
+ *
+ * Return: Zero on success or a negative error code.
+ */
+int snd_soc_jack_add_detector(struct snd_soc_jack *jack,
+			      struct snd_soc_jack_detector *detector,
+			      const unsigned int *keys, size_t count)
+{
+	struct snd_card *card = jack->card->snd_card;
+	size_t i;
+	int ret;
+
+	if (count > SND_JACK_BUTTONS || (count && !keys) || !detector->ready || !detector->stop)
+		return -EINVAL;
+	if (detector->card && detector->card != jack->card)
+		return -EINVAL;
+
+	/* Validate the whole map before registering or changing any keys. */
+	for (i = 0; i < count; i++)
+		if (!keys[i] || keys[i] > KEY_MAX)
+			return -EINVAL;
+
+	if (!detector->card) {
+		ret = snd_device_new(card, SNDRV_DEV_JACK_DETECT, detector, &detector_ops);
+		if (ret)
+			return ret;
+		detector->card = jack->card;
+		INIT_WORK(&detector->work, detector_work);
+		if (card->registered) {
+			ret = snd_device_register(card, detector);
+			if (ret) {
+				/* Do not call stop under the caller's detector lock. */
+				detector->card = NULL;
+				snd_device_free(card, detector);
+				return ret;
+			}
+		}
+	}
+
+	/* A late attachment must keep the registered input capabilities. */
+	if (jack->jack && !snd_jack_is_registered(jack->jack))
+		for (i = 0; i < count; i++)
+			snd_jack_set_key(jack->jack, SND_JACK_BTN_0 >> i, keys[i]);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_jack_add_detector);
+
+/**
+ * snd_soc_jack_remove_detector - Disconnect and release a jack detector
+ * @detector: Detector passed to snd_soc_jack_add_detector()
+ *
+ * Call during component removal without holding locks needed by callbacks.
+ */
+void snd_soc_jack_remove_detector(struct snd_soc_jack_detector *detector)
+{
+	if (detector->card)
+		snd_device_free(detector->card->snd_card, detector);
+}
+EXPORT_SYMBOL_GPL(snd_soc_jack_remove_detector);
+
 /**
  * snd_soc_jack_report - Report the current status for a jack
  *
