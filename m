Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294643;
	b=28ZQhZ5alNHJH6z4lfj/SHyRL9CuOe0lttZiCNXLKL57YzD55gBg/ksc8tZNUJOGgkVh
	 aPXSd0VP+Xih0bnjO7C4y35Zud2llFAOi4Suo4bpMOK4daOIVQ2yNgrhHUbhJKHrHUGxi
	 ZrIdKZqs7yXxWPfAj9fgdBCrkOIY16knq+NXokb3sg5gBKjhB96VzTVM6+Lh/Vh9yhOtu
	 SYhISaqqApjCSlqN0FjBQFQs5/ydvejMPfr7ToRXz06v12WVhpKx/CHjNjpnc50vmXCYp
	 82xux22sY6faLR+FL+sVHehMFSHws7S4HdSBPmA0ZBmtAqe5v9c48FOmKZlFaFPlR5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QMKtsPdGbIEr19JOpWx6sxBH/qVwOfmWWfmvV+YSdws=;
	b=qyrYIPae1JN4vqQ1OVkwLaZUS/WSsYjQ8RSGmlbF+yfiTGA4i0prwgoBwcFIewtu8fiy
	 KETBoRQdtkjJKzCmWGFKBX687AXK2MHw+4V9CABAxSEjlSBG+I2WPRPBIexSf4ynRZrbM
	 a2oq75/ZP2Pl70J/aOgnizUyrVkxa1sBbcLeLgFufazC1wLUAWVfGVRCoUMCgE6UIwXFi
	 dbM49d1Tp+EhRHxSUyQE7xkyf5SL+b2yB1dOPphQucqq5pfPjlTo64zwxKO2pUm9CpOug
	 W3qIOzdz87sfSNRYViL565rrXBdDOPNzDdUyQUARPPyCHk3V3r8STRwQwSJcaoX6KOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOk0RqmY;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB8AF606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 14:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB8AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOk0RqmY
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso37921615e9.0
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 06:17:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798294641; x=1798899441; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QMKtsPdGbIEr19JOpWx6sxBH/qVwOfmWWfmvV+YSdws=;
        b=DOk0RqmY2/oRbTb9t3iwPXNKtjY8VnKzALCCuhKEm2un6B8hMPYQlfxO23V84LHh9J
         eixJF6PXMoaHlY5GUdPWNJ7K/PevxciagzTqWiRjQqvkKPuMtY0A49sV2CP+VD4Pewsz
         jXI53QWf++a7ecT+C4SS9m5yyIwBN83ddvKa1BzJORSNLdP7eCuujqBlC2VdAZ4Iafam
         J1Xw9UkZhOQebMFUkZl8h/8qXFp5DifYtsY5zL49r3O1dsIhkJ/c4BtCtgE4KxFh71rs
         8tTkO4VTBLhzEb+f2XVNe0py9s7g2wStElw3pqVXP3b53QtpDQPBpJ+/6bZEgGRNPF0l
         kx/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294641; x=1798899441;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QMKtsPdGbIEr19JOpWx6sxBH/qVwOfmWWfmvV+YSdws=;
        b=DccevkNKvNIZ0RwWq2qdkraB2ZQBaGPMgc3ALeSlWdEmyiGe0P3PI7ObOm58Su2tQw
         9ZGWjC0gd52nQfQtB5Ah2j/tTi85PkBcS+vkqv5mYgLSkcKEc+RwK01Gx5NtT8HRvTlw
         LTKU6CJH2oZ3zQQppg6OdgyUffHGDAkM9zVQc00gNpIdMzFKPKIKCM9FzjR2ihsvDjIR
         DIHobtq5hrlo8fZsn2Oo0guL5La1NVGxRHlrdVITjOhTm/jYQrmT3gFk0ze98k4Mmfr9
         k+wFyryCIkfBUVC6IMLWHfZmBdV7s2qxmQiCfzstIoUTH1P3oU1JEOs0MkeLi2OQeRSI
         /YhA==
X-Forwarded-Encrypted: i=1; AL+hErFiv7VVPg7R2tg/OoO5rkvavhLPjSdF9e/UzsLubHxGuWvc2VGfnBDUMsiPVoGuLSg30TW+oXWKbQ/J@vger.kernel.org
X-Gm-Message-State: AB4q+uFSLMZvDUwTJC2ktpRzxX1ps0R6nq58XxvxuZwfrubL5ba492Uy
	I4P8TLTTjdl6Zv0fTamEGVCH6uy4CmZYm51NEMRQAF+iQD+qmPTGjL7z
X-Gm-Gg: AZFdTZeQvTH0k+2YpifZ5SLPxwnjhYtuTbkwpmdI/B++aB/TuCTqkMyv6znnDpPHiVb
	PYW712RAjW/DJFSNXY5mjOW7bLd0CXEhEo0j7KfoGFUaIptABbpkzuGmSq5INUvBKEkVgOgnOoN
	gWgVJeIJ5npUO+rcqsXlitqjG3qM1f3Av1gYAt4RhUO4FRZvXWtCZ4py0Wu3QRLayytJvmuRZBJ
	XwZVsCZenWZeGwBTRu6OTcFjupBqeKzLW4/BOb1wRt/C4L1c/ao+c8RAsnxdHxOgxLUrKzQTtT2
	SC95BpllkIavHr8UOX3LYPM2aTkCQbQQuzu/nKpuVhNQnSSyrpjYdexaVfv+NvMiIWUxrMoh20g
	wC2F1CPqkqwBVrFGkEnPi7oRv4weNFNZsx55bqv4zje3sYg4oIRdSa250nPDp9IKxScyHYdh1iY
	jXwOMdfDyK4GWBnvPDWsZN3Qv/EU9R/wrZnLbVC3O42eVQD/OhSkRnhPb6r8RNxiRxG79rRX6M+
	cHhoUbDG9AvjcSu0tQHu2SPnFriQkIM6zzrze+KOgCsx3qAa/eEDEJQN7xrZTC9xiV9YcnKIzv9
	8lMweOuksFtGuMgsbAIUkjjhUaukCm4AhORHiegQQ9jnVOQzni4J/SyqCU7NPcvqDYjCPDuYOHr
	CIqNlW1veArCNFjmJqeiL/36Pk8UeHiy2vvFGOHzuDbJp7QWzCebGJ08=
X-Received: by 2002:a05:600c:3b01:b0:4bd:ca2d:63f9 with SMTP id 5b1f17b1804b1-4bdcf8b92c1mr236886875e9.11.1798294641086;
        Sat, 26 Dec 2026 06:17:21 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:bb0:fa3f:683c:dd55:aa6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm23003123f8f.35.2026.12.26.06.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:17:20 -0800 (PST)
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
Subject: [PATCH v15 04/11] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Sat, 26 Dec 2026 15:16:57 +0100
Message-ID: <20261226141704.961205-5-mauriziocasciano7@gmail.com>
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
index 7567182846a1ae30f08fe684988eac29c44de3dc..ec1ee8699723cce7666d8ab4e33bff049f8a7e49 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -347,10 +347,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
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
 
