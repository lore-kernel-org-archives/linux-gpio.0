Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798318177;
	b=eOyQNu/csmNxl/jbzIsiNAhvXhmtXWTj+Qp83BNYPkNWIuNf3h3eDtOobGQAMRLDOpp9
	 ogzxvS9I1qfEFbYsdWii4n5l8o3wotq78+kSQL2jt0LGm6jmUgWudfvPuYsjPl0BhZlRn
	 0GpD4UzmP1+eqeMjbGF/a21VU3QD2uArS4+wPGkiGVl8cB/7AgInfemi+0hDo9U9lqgio
	 AiVdzyEMhRH04BQVIrntj+uveOYjdiTtO7FOw5hfE+9CyGCuf8NkuTXBOMb2X0EHL7IT1
	 vf/tH51nsRqd+mO4lEpOQzxMG/7qT6G9UJSIB1ZbLEkVGQaBKGK3uqM8o9nwITCu4+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5Nd+uJwizQgC2NbKZNhE1fR6EH615txVWy4hoFy5wds=;
	b=iGG60nr5K0LeBsKv7ue5sbrp4k8trmt7ZQ0QE0M9X9EhasV1rIXE9X4rcT39jiM4jnDH
	 rWoQl0q3YvmD1rBdcy2rDSUtthXPxhvBo4lzuEXdVQCtsUKCD06OCW59TJW8PdZwQv+/Y
	 +2P+qIDeIhbHY8oxG6R61KOZudh9UuRNIh7rRAfDnzpo26XgYbnx+aYdyMO9SJJ7/JVkp
	 VkCWPC1zioU1PHS5jmWOfY0Yydf42jST0fiIstvvsbIMPPbMY2tc5N0QaEIXxZIDQKhk4
	 H8wUTYB4r0livYT2KlSoEN77F1mHlY+Er2t7zfVCrgeTAJ2aqekYscb87HvGCSSVcSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIHxla2Z;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA0D9606A31F
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 20:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA0D9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIHxla2Z
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso1850240f8f.1
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 12:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798318175; x=1798922975; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Nd+uJwizQgC2NbKZNhE1fR6EH615txVWy4hoFy5wds=;
        b=QIHxla2Z78vicA0C1zglUWfF+idfrH9ZLGYB8IlOOj1UcqTcylFLnfp2tCVSfea7zv
         Qo0No0g/tj7NUH6bFhkjb7es0j5DCKQikdux3Wy2v3UHP5e0GdrA/P3fi/jV75ieWQ3w
         bAFKVeF6LaQsOJSJ1Q8wZCiFaAVPVz3VzMb2TWiqidCvnIPEI/Ox7d+saMm7S47M9Ub3
         JSy884f9rGHwd3uIiIhi20zQ781BRQ6ESmLADA6BXow3jZPTussTXx5pfhA0g7/cfAGl
         PmYGjv5Fuy/IqDDUGkU8M3VQSjnxQT1mEfC53izvT58Sp9FnCvEEOdWmDpYPHQPFKqeG
         tK9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798318175; x=1798922975;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Nd+uJwizQgC2NbKZNhE1fR6EH615txVWy4hoFy5wds=;
        b=Y7mmH22lgcwQC3FCE+y/QXhiw0Y5Jr6Ny1ohvfc/ZvaK7CA2lyzQj450Acp9wiY/66
         YbD4PZfyjqSdlk6aqAvfinr0e2YARCftN6KS+sDd6senUCPddpSm/zkOdZRxQUxEy1xt
         3YHpHCf/4nWUV9WrbqQuPpTofE69bTtc8RfhZRLLN2RZcYAwBzEkeWt6boCFCuq6xPjA
         AYJPI6UUjHCyqLZyjPcNWGe9YyxtdZ3osiira783hWOdGLXtpdPUQfKotvTU61nwa/+n
         eDZ2b/dwrs6+KSeW5BHk49jSooU+t2vxPfmWNhId+UjCFtcPsVASxd7ncMysCrLtU84E
         aXqg==
X-Forwarded-Encrypted: i=1; AL+hErES51A0iDuuEfCh64ho/g6+RHiUnBFHqaV3LpRWArD+007rniu2hfYwzkzIM9qCeF4RUvg8foZmGgdY@vger.kernel.org
X-Gm-Message-State: AB4q+uHUcFe0z3p0PbItjforq7/qtIOjkO9+eLBsOZUqu+av/gjDk0Lk
	TbD+PGFASv35Xt2CHhX1iaqvtUNkzPfnvjZY59oQIl9sjpM76LqMtOsY
X-Gm-Gg: AZFdTZdy5vsZzs5DudOM+qkd6m3kAymcC2YNNeAADQzm591uo2I+ido4ZHWudrNUFZq
	10lsAEQ+y+rn8d3VD2fHBG8HsHHzqWh5hrG3/XvKD3OzK/Vr0ocxOn1yVMz+ey3lTzEc+Wtec2y
	owKXct9B5ag37vPyXsxxfeS+eJnuZEnLRDvQ1+Hx9YrleSD9Yf99NeLPD1umJUzAEvhMTHTkjpm
	7IAI1j541OnBnoFYz3anSVsvpDY2FBDjHQQVC7e+LqHsHT3ePKLyTL7MRwwxqK03yo3gzKNhLZd
	2griC0/gca51y9x3r8H3o5TILVWnvefZ4MR2xScpexKOM2b2V4jVzsPqZGR6ZHamcAhrx2pnceb
	ImxdZKhH+qPqkMXprOaDSJ4+iKeC5rWfiV6zU+JnaNSn+jKnDsFbc1a8LjhXH0mml9QPym7TsBa
	dLfKS5w9O0Yzjhq9+4esZfRq375EWGHJVtmXsoM1qNADnRuZu4vd8dKpgBXq4WFxR+/OmZokitv
	jgT4tmCkDoPNDXY9h1hL1Ngi1nSkD/5B/FI4PQM8fQvzjdfn8Y9bia0TpIU2eLwUIwL1akCKj0B
	uHTzvZIYWIrPc/bg0JhuQiN5kex2D5ryZhxgVRhd46GhAvpVOAQS9nYX4tlE4CjEXy6BZw6gWz+
	nawAw0/UoIwC+KbcanChb7zuBExLJ43SLlAk=
X-Received: by 2002:a05:6000:2385:b0:4eb:65e7:b4c6 with SMTP id ffacd0b85a97d-4effe7bd4cfmr25769364f8f.25.1798318175020;
        Sat, 26 Dec 2026 12:49:35 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm34200606f8f.47.2026.12.26.12.49.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:49:34 -0800 (PST)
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
Subject: [PATCH v19 05/12] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Sat, 26 Dec 2026 21:49:07 +0100
Message-ID: <20261226204914.1546866-6-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226204914.1546866-1-mauriziocasciano7@gmail.com>
References: <20261226204914.1546866-1-mauriziocasciano7@gmail.com>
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
index 31608d3bad46efad76066ff0d15a827da55c5554..b4ff3791abe456440f855c54090867e440b16f65 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -357,10 +357,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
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
 
