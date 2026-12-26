Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322070;
	b=WPckFEUww5dopyTMdhMS1fbZXSQZ0oyw/QXgPEbg8yNmjYmH+W/BoEdvvx5BZk99aDiv
	 0yvoPH4gWkO3fITBr6j/twnduCCZpBiPeJF2SnfUVTc9nWlEKyi/vJV3pgFUiEKlkDgE2
	 7Z/kYQvcRXoNwURAxKsLPIEu+F0oLdCEdos98An6cfcfmOf5ICBGdgkVOhv34v9YQu5Vh
	 0+FaZ6CYkEX7EwaJdM9jYwjnCQF3+qYR0IXIzT0bpHqnDzFy0xKaIShCXqkXR4GBwoi9f
	 Fzp3Zv+pva5b0V1pO5EZiTMEmy6QB/ZXvUifZ/aJcX0BeevayI6rbuCz+I7l2TyR1pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LqK4btJwrWcLHb0SSkb2/JnJxgVX8zAU+svU7crltA4=;
	b=TafW0X/39SWwiMgi28s1cQcdIsZafbCi6ZINrGgpQELFZuh3QcShGhiB+2lFZOmtmfTa
	 SK5bm/m6t3zk93Y1bqv4tkwcQiO2wEtTJdk51+r4PmukFUqDkLQFmYm+2+WsefLYAaMP6
	 3cFehC/boZEm9He4fG2rFfQYUctidKGgjrON0N7SmULBbejIj2X8dwEfVXkQI7/RlAS/Q
	 9GlrHxXnA1xdqdgu8j/yLRHrzjOrwpxHbOFCQ29DrfW8nRxkcc0B1hcl1Fq/d48NYIhzN
	 9qASC8XPzKlJCjnkqXIHsbpc5VXwtg8OKQNx7Sy4QH/piND03Lr/SAdTt9dRJAWxnrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wU4xxqte;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B86BD606A320
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 21:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B86BD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wU4xxqte
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso2480792f8f.2
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 13:54:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798322068; x=1798926868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LqK4btJwrWcLHb0SSkb2/JnJxgVX8zAU+svU7crltA4=;
        b=wU4xxqteTPzOAPT7Rro647ekjZEQwerasQsM7n8kPy2YTimlPbHVnHzVbdrJvRtb4X
         krYuojcqE+yr1yHsQAciF8R1FNlnUUAbaGZn+8jtPqIG/UunTzJp0/9vwzON8znbqCku
         fiH151Ddy9AkyPPf3UVjIBAd3yBJZSpCG5visbLU5CgwrTjQxXMyO5eKnZLta4SNsBfC
         1WYgqwEzqsy3e9h2oh9RyJT8B7bMuIggEWbqxLoFxDjPGOTJ2jaX4fN/a6li3w3F3hKX
         SR7B12oCHMQ5pJ0rYzjeFviaPdH8l6SBIZSA3XME/8VVKyTfI9ykTJleyHlRNm0xhz5G
         jxeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798322068; x=1798926868;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LqK4btJwrWcLHb0SSkb2/JnJxgVX8zAU+svU7crltA4=;
        b=t81OqKC6s+6sKLBrc/CqRFKmjxvmZDHziJd927Oqx4+/T5foN4qDu9HyuesDF6G0I7
         2gUfRrdaY1qfTqWi4B23B71IDnTTcP/qmA7Sz1ENJpCJKS2uC14exTz/SrEuEMTKg9Zu
         qmHN5d8rF+RVaA/nGAJjTTHQE7QYk6jDDTkrwT/DZBwlcfCEYY/XrCWcjwCC6e8kHJox
         ADX2D9d5mr5sEwUACOyP91HlKY09REUrGVVUPmgdnxKaTEwfuFvCBNUwkrjUcVrIFG63
         HNgqDFk3sJs8zkg/BDokLUcA9hyJg799xf+sPwVUZgwwmPtCw6f2K5jxYlLTCrXmIOob
         qd+A==
X-Forwarded-Encrypted: i=1; AL+hErHQx74tWc9oXLq0ridEsIkdKo1PyytIP2gIn8WjgLaSQX/9db8r6g8eNQ5VWbW8IeeUSMwKjYshCiv5@vger.kernel.org
X-Gm-Message-State: AB4q+uEFhmYSYYlX0z32R3kZWC7tsaQNU0JGUkAbTCYhqOMb/9EY56Hw
	YZl9x9yEtj0/p3/ECf9YqsFSh8/wuB2i3sBw01ql64gh86HhrY/g5Di+
X-Gm-Gg: AZFdTZf4Zr43F7MSa7wUC34ZJzVid1zsbcbi5baLGv+HwmFBG5ImcrBrOtmCHecSBGu
	PgoSvKBOS94EVCX9hZlRmrjJRnIc6Nl1z2ZXTu2JcS0/PVIjrcx9rNfok+7VWC4/V0kZUHVnlbo
	nBQxuT5U5mbrg6NVsy5BCwq50ZwXw+igdzKthMldWol1OUya4MZg0fW4kQw1OzyUjtp9ic8nYXE
	7cMdQLTqyV8zA8+A4Mrh6EcR9RFh0dyqwJPIgMtY+JvLnJn5fxy3qli4ix0iqiDvLqaJh/Krwvr
	+c/wz6xIgUl0MqlhP+U3GpI6GCdsWhwR4qCaMAoSF71AIGI/R947NKO9xQDAhMJIa2hdnP8eIPO
	q4fUplBME3VwwKaxOy/5wwFXhkwDBWdvUG2evUEnS/SZI2IJcQo4Eo1BF9gyeYH1hOLy8lxF2oh
	8iu/GtSd4yApFb05cvfjyrYxPDDVXqeebd1nMmcNMC0hdbtAByztd9UCsFjFfKqF57vy7SQOVli
	dE/PQ6EZWN2qGyQvQYzlqOscSQpU+mpFALOwjmNr/gA6uq6e7nYscGLr7qU0WY3YNzWvrvomzct
	8FaDcO5bT7cCfKlPQ9oySTMjMOBTdCRLz7HbEDqnrS2U+YB16dq/4vcOwyp8ERwlu28NbtOUgXs
	xGwzy80hCW2eevOYAAe0czmhj05VhA0FjYKY=
X-Received: by 2002:adf:fad1:0:b0:4ef:a701:8ae5 with SMTP id ffacd0b85a97d-4f00dc04f20mr18528731f8f.29.1798322068183;
        Sat, 26 Dec 2026 13:54:28 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm46787370f8f.21.2026.12.26.13.54.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:54:27 -0800 (PST)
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
Subject: [PATCH v20 05/12] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Sat, 26 Dec 2026 22:53:57 +0100
Message-ID: <20261226215405.1641970-6-mauriziocasciano7@gmail.com>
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
index 943270ebb871c4375aac8c664a35089adb3ed3da..c65fe1a7353bc3cb4743ee95a87dcd5a32b054ed 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -379,10 +379,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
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
 
