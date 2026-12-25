Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798238247;
	b=jwygK2gGjzbmTlwbQr0hvwlXvQSj8aWiTslz6lIqvi5GRJ4gYu0r3OBRKPagpRaF5U8y
	 1vHH+cg3tuiChglZ58VdVcYPpySzfP2SyS177npqqNVkGEXSwMHdKZV3D80lyhkrAHWo2
	 LrIJ2KdyOsFcFPgO2EVnBJM2oVDyVfVxKDVDTXNfrni0c5IrZtCVm49PAd9486pKPy7De
	 icRMm+t0YkTUrpPqdsGe9F1YiSqQ6TCyO+e45akPkDlbQqSvuzYATf8cCpij+mmxp1CMk
	 /+5sbSPwe8cE9iH7uHVG4N9/PMZ5vcd+uU5MUfhhSZCtj2VprfqgeiQv8CZcewc83Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798238247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nhndOUz/a/m6sbQtnzrW22T6wCOfxs+VCeZHVK9NdJo=;
	b=y12RaYOjO0qmXmikvpsqPqG5mtg5GkVcry6rMFH/kjViV8DikN7IjRRM+KiXMAJKmPgZ
	 sd0upH4vN9xMgyMMHIqUUTK0uhR8oMvpYpVd/FnOPV2x1dlGXaNNQbgqCog6q6cMxcclN
	 ii9TQfodtfCPhL20AKGN0i5JhNLN5J/JWONAEFzKFQvvgfYMSWFV2eqVSFMHM+4UYlmik
	 RdOS3zsBVdzE9XO6/U23djHzBoe6dRaF5X3FKAZUaE/P6UEAycc9r68rHGfz4xPzaPwAN
	 Nv6F8QrdAx0KjhCqchz/e++09bNScDIuu4tWNkkurJfIYeit0bDkjxm2XdlqtdhHBpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAG+MTOS;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0DB0606A31F
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 22:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0DB0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAG+MTOS
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so20053165e9.1
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 14:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798238245; x=1798843045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nhndOUz/a/m6sbQtnzrW22T6wCOfxs+VCeZHVK9NdJo=;
        b=OAG+MTOSkYR7ei9D90WWxwp0sHqGgocfT2WUVP61lFgbUBIrlu/1TwcNC98OhmbbdL
         UqfIKf65jNGaOucxmxcJ3c4sDVnp1qWsR6EulKUJui8PDmVL8EkWjXZ3LBDvAWXkVfKE
         DbIj1K83gOVf7cVtOZnSy5KCWnqF25bauyTNEEyuM8qBxb2Y8uyh179dlF01n5D2fRam
         vJVMxZMfyrPRnYaN+8XhwWAKxn8BzZbKwwU0OLQCQFI210pe3HJTVaOzrrs0nnoWL98u
         6AUkiFuP6yAp2smMXSoPSk0bPbgd7sWad7YcHWykyd4oc+xjazLHCNjory4qKYE8SD3V
         BviA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798238245; x=1798843045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nhndOUz/a/m6sbQtnzrW22T6wCOfxs+VCeZHVK9NdJo=;
        b=MiC2tPQAc9umkSJzZ8x+yltn9GUCecBX+Be7rJLWS+dqwWxZPM8MA31u0feNRdpWEA
         l+4AzBCJCOQ/Mz3ppXZrunWkMF4mScdjljRwtOk8yIwOSqsdSRmdLjbft+gQIoS5iznJ
         mcEhgCbDnXqYu9HVwfbnX7a+X2VDNEGXVW7zv/Qf7hzmoUoqfuNT3ay+OSxjpJ++vxWv
         J8uEwul3HvNHD8zsAcBuuLwkAQ0XpSDxREuuT9bDU0NAaNfl3ikJwwyey94QJ6DOf7kL
         ulJspd8o7el3D9H5YMz3TrUKTppQ/Wtg7J3mhDAD63ePjHr/dK/HSSVT2jnMuCeOiC+Y
         jFgw==
X-Forwarded-Encrypted: i=1; AL+hErG+2VivlRX2n0ENZOyw4OMnczbXtmKYDs4WYQk8bh2MmJc0waUNqPG8FgYFQJycP6S9MbDTZKVskaTA@vger.kernel.org
X-Gm-Message-State: AB4q+uE1aExjsLbgn3Of68W4rWzV4WCqcAonJyBaPGlMOf5TABMt5StM
	jiFxeEqVvmCPB6V0Hue42eb0g414qE6qfMyEVxVNYh/mG7MkOeWZe7+g
X-Gm-Gg: AZFdTZeST5LZVCUPEqtvi/jCVrIYASXJiEACoZyaSfGbiPiNOxwg5j5m2Br3wGR2s2e
	9VXPF6FVThdnuiYBsedgJkPhyX3h9MuNHfFFlSOshmRAoqhacUt+lVv/EEHpcI6E1wclL+sR5j5
	/nLd6wgzrSCDT/a+L6WYYN/HryBOmGJ9/rawWbpbPtntUju3YGPFc/FLrnDs0Eow4pq72yUFBst
	eH056/yS7MunRidN4O7b/wgDAw6aTokam0SgJsMkVHhIVfmMlHa7aRyRqkZSJjjcakEbAZXGeq9
	G0LS7pNz3CTN+bJ73pWvwnC9PCThRDBMzaHJS1H5yUfTjFRHPqmg0PeWWLmAAvgVaUm7V1Dh+kM
	g35V3MosBNc53DlPOFfjVpVa2pgOKvLxKsZZ9ZDA9reV9oRdMp3L0Do0IAPBDM0ec5xD53I4F/a
	nGit1ysSZ/aBAwWiRQloukxMoPq9iiZLEoOn3dNDdsn7oSlnH0AJyR6HuFHtoGylBylJr6sawGj
	Wi7rHfFVXfL1NTZ/0ZqsrQ9Ib7KY96pMkx2+hVPBS/eJw2Hibhwb4tClaLKDMCmOc4GkyJa/L/v
	Xzm5265GcJs6oVO4HvGE6NxaNe7MxZL8Kd7EHDlJmboQ8ZvWRHFHQpMABPI2lC/wqVQnJaGMRTI
	/k2HrW+mE7JYKtRpdzKhgEpb3Vn0Yr1Eb6V8=
X-Received: by 2002:a05:600c:46c9:b0:4bd:c706:71c6 with SMTP id 5b1f17b1804b1-4bdcf895a1dmr224240705e9.7.1798238244708;
        Fri, 25 Dec 2026 14:37:24 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:746f:d947:3656:4878:f22a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm433222285e9.12.2026.12.25.14.37.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 14:37:23 -0800 (PST)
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
Subject: [PATCH v12 04/10] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Fri, 25 Dec 2026 23:37:01 +0100
Message-ID: <20261225223707.128843-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225223707.128843-1-mauriziocasciano7@gmail.com>
References: <20261225223707.128843-1-mauriziocasciano7@gmail.com>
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

Removal clears KP_ENABLE. If a replacement is detected before
the interrupt is serviced, both accessories can have microphones.
Checking microphone presence alone then leaves detection disabled.

Check the volatile enable bit on repeated microphone detection.
Keep held buttons on an unchanged headset. When restoring detection,
clear the old button state and discard pending key bits that may
belong to the previous headset. Use the same recovery path for
failed enable reads and writes as for accessory read errors.

On a Yoga Book YB1-X91L with additional bias handling, a swap in
s2idle left accessory status at 0x0a and KP_ENABLE clear. The
stale key and I/O error cases were exercised in software.

Sashiko flagged the pending key latch after a swap. OpenAI Codex
assisted with the code, regression tests and commit message.

Fixes: 2880fc877971 ("ASoC: add TI ts3a227e headset chip driver")
Link: https://www.ti.com/lit/ds/symlink/ts3a227e.pdf
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index e54320cc4cca5..e1c9f3ca7f296 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -352,10 +352,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
 {
 	bool plugged = acc & JACK_INSERTED;
 	bool mic = plugged && (acc & EITHER_MIC_MASK);
+	unsigned int setting;
 	int ret;
 
-	if (mic && ts->mic_present && ts->phase == TS3A227E_ARMED)
-		return 1;
+	if (mic && ts->mic_present && ts->phase == TS3A227E_ARMED) {
+		/* Removal clears KP_ENABLE even for a four-pole to four-pole swap. */
+		ret = ts3a227e_read_state(ts, TS3A227E_REG_SETTING_2, &setting);
+		if (ret)
+			return ret;
+		if (setting & KP_ENABLE)
+			return 1;
+	}
 
 	ret = ts3a227e_disable_keys(ts);
 
