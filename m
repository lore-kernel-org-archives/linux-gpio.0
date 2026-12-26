Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244035;
	b=gFnQBMB13u7leLXAsnv0hzQt2x5QevveWIp4sHUpT1WMhVpmypUh3KKRLiAQsCNMZaeK
	 n5cZwAVJ/huF62JL9fgZGfCrPuBD3wQVf8icCcHMa+hLHdobOIywyRe2D8Bf4fve1b9J6
	 Nzd+ISM718d3SeGKL16A/VFFH8oYkf9uoZfl4yrEmzAZUe6TO2HRKZAzU5m69Hzr+7N15
	 pLP7Gl9VvEVslxXPLhAnE2X+K3Z7m0TCcVVIWTmrePeHQ8H6jOxJU+OXGW/OCGNWB4pnQ
	 as/WIybcX0R6QMPweZiAnBJjEOSbbU0MRc8tDybEId9GSEjZKHoL2/KxoJ0K1UCgn+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
	b=qvLY2BEHkmYhhRFHA4CTtr9s/jtlytSXw+IxXvPJjboDwCKdEJ4gXTvf9Caj4V0syQLc
	 ekeQkuFJ6bbm9vkS6Fj/LKZvYK2tneIq1lfXj2fJn/R2iWjgykZK55C2Z/ZIe9ZYKVbJd
	 HF1Q7NzhowWQQ9PHCNA8kAebDvEc+0a7vJuf2mqNEiaCCe64zaskccX1enGOKPSb9SDkA
	 C+aOsTDiqnHSHUpxqYr4aNBgWR8wVeDYm9aG05neKbll/PAFIjd4jAZNo6vXYeoVLWsjL
	 3CZxVawSfsDtZaRMeE19YJfCJXeGcjxQc+auFmaYaR7ZiFnHyGDqXSaNQb8bcvCZdTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IWbjglOh;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1543D606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 00:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1543D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IWbjglOh
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso532859f8f.3
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 16:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244033; x=1798848833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
        b=IWbjglOhe1qdt9XFxs1r3zQhncO8WM+fhu8HdHz/xlgKZl5MWftM8d+gF5W7FdtYu+
         VpD116YqGVCQeLA29OQU+X1HriZAB5VVryD7oc1wSMqhD9Gb6vLRgpGsPsW+H22MFdzE
         iGzhJw1rTl9ENc8WunS1uLZ6GTDLfoOe18nRQoO05BGkk26xi7y8esK/l8Q6svB0F7Du
         BFLs6BDJV1yNjME1vqXDRqndNwIyn4cIhAIoI+hFlSbunw1cP4FMfmGVK46esA4WvKY3
         J4eDpCuIYWq5PzZWTrffLvIFf+rnGJQbMHfl+/r/wbJtoeZ5vEZzQOogEMWeGhI8khnP
         6FNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244033; x=1798848833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
        b=pB8a4/ImBGh1gjAULy+jOy8Z6ZJli7IZbMf7zFMQW/iSoMcCmJo+7cGCjRluuVnaoI
         uYj924Ux1O8oDRxc8+LsERVnFE15VoXjEK0t4BcNYn1ZZ6UVvIbDCHm+UOmkyBU4hYd7
         U0xVOEA8k7RYYf3dGu2qQilmJgI/FX67NrbERkpokRUW+/pz7R70pPkfibU3L+AVXop2
         vd05oAZIYC8EbCtRYNeitfFxka8DmBQihFdh2u5rmRwegyvgOk+rCdSLvnIFibFOz9Qn
         g2wtHmhvpYbR2BhdVbxT58N4RQjQMOhdaNRGZnOoWQs0yvpx2CH5N8VHz74i+fnXNxZq
         dkTQ==
X-Forwarded-Encrypted: i=1; AL+hErETgStTVgcNWpRehzwvcnJIcUnxLQTo5Gl1JcirRj5QqM+1myAPtUcJe6Ft3rH0ThNSXOCp9I4sQomE@vger.kernel.org
X-Gm-Message-State: AB4q+uHZ7QBkt8ycLGL/wZMRKM4uk+WGPu0EKLzSvJ5IaUUohST+cfAI
	jGG7BdRvXmWL89fZbvBqnelTi8mSOLNDVrXDfK8f1rh8ZdNXbYerylPa
X-Gm-Gg: AZFdTZeZbZomh1f9HUra67E09ffGDZ0ivXAhJgdFDH29olofZPw8RYUrSLdS4U7mRdp
	VnZqfTVNpPj2qwoNHa1ZXUPq6KJGmH+oSqTkMDrUnd/yoSigSlfbdx6zlfnOGHJi87ozllxRZow
	p8BDi1j/Eu5/j1kvqj52ElRDBgeiUUsODSNizqxlrPQzHj+bjrv2Qy5BPi2En3NsUtnOQsPEcbK
	01pNT/0jZGplSfF5qrBYZ1+rTuNdLSkAELO/6tZP9MChb7VsQeWxJjFymPLxMLfOR/BkovfUls2
	7QnJnoW1TxzS+8MqtLWEr0CAGXPmrRXwPndfjQh7VxDapiVIFWD7PCRiBb9Wy2QqX+5bX5rTwjX
	o32xvCF1JJaUg9bJH4CrfrwiIqZ3RygC4995HPTWm9hTiaknJdUzVRyviwNTdharVfkpor3HV0g
	0kozvCXUs5KQGo46LvmnDWokIrRzO0kh5RiA+h+4vvMIZRqrdNBGmtOPzJNMub8pjjdVSMKVb/T
	Y69IGSHgqrwg38fGwSIJmxXq4JUoozrp4rNNoKPF5Uy9xel46N2UIlwLiBwy2omy2uZE/HoPGop
	6rKRaHOVz/udVnIOWrwsOpsqWW56ANxLzGqIrfUSvosIm7ldNyaimLsWt68vRVuTRAbwgrAY5Tb
	rqJ/CjsspEC+Sq6JkyjKhTrZLd68qbH5uOvg=
X-Received: by 2002:a05:6000:4912:b0:4f0:1654:4cbb with SMTP id ffacd0b85a97d-4f016544d5fmr23056443f8f.50.1798244033379;
        Fri, 25 Dec 2026 16:13:53 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:d183:fc11:6285:4ac7:4685])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm41887584f8f.58.2026.12.25.16.13.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:13:52 -0800 (PST)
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
Subject: [PATCH v13 01/10] ASoC: core: Allow workers to check for completed card bind
Date: Sat, 26 Dec 2026 01:13:32 +0100
Message-ID: <20261226001341.211005-2-mauriziocasciano7@gmail.com>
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
index c8d0cacbee731..cabab99c4208f 100644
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
index b8703e4ee66bf..c4ea38e4727f6 100644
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
index 5cb6d11ce60ca..ec79e51b6641d 100644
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
