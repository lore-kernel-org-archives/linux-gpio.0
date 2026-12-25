Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207554;
	b=Mz2eX2vPaRCwd0ers5nvvoQrrCpqgt7jWN8C1kC/mayDvAc6+C3Bxm3OXqc3YMV+S09B
	 4ciUcLJaFkjaa9ssOIxmekwdew7UJzI3oQwOArjoj8Jka0//uGDiNEihFMfvComEXqV+w
	 iOhWo9A252a1C4/DEFo1iUM4REVK2dz0dV2yNDehBa/ed+x+ySsehMG41PMju3UNT7OMc
	 l+ducY/AEvgTUltqhMQjLZU/OCeD/j/o4x+ZfgD2A086Ot8b879g+tA2DkNvFdBo0/KBK
	 9mgDyJMSzmvdwdvSA5zlWt76+wGQY3bMQCLI5JmNyB66Pk3cr4db+37IAWpHNdUUbUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XpBZU8EHnjavy7yLOnQZqVUxMnYPzFQ8YIClCw8NI9w=;
	b=tcC/d6KwnPwXR/9VioC7ueLY+nMabEAosdKpRkQz0mxIVC4gBklHalvnr70LCBos8GgT
	 9C5J6aJxyqPP8lfQxMf2P6y31q2npiPqMO7JWYrrgps1kXDyeVAtzLgU8Tbqh5AAog3PZ
	 nIdlCzQ0+7GeC3lBgV26kzS7BbzCKKqGYAqAlNDHsCl3wFT0NqEG3Ces9+Go/2XPHsKj3
	 XBSXOfxCwJRuvfuZKTU5iCtn3+vDl+pdykK+i0mladjKQeQ9360R7wNhSSFU5MpKX5274
	 yH6XfmXU6ZVLL0SMcpurgdvEzf8Wk2FGLg7LayIioKsid9oUCxypxQRvkXbWvF4l8sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PNLWdVe7;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42ACF606A31F
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 14:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42ACF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PNLWdVe7
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efce145bdbso2091325f8f.0
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 06:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798207552; x=1798812352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XpBZU8EHnjavy7yLOnQZqVUxMnYPzFQ8YIClCw8NI9w=;
        b=PNLWdVe7rcZp00cj5lQ19RX6y5/K8QPdkaw+m5ICZ5Tn7zOOY1+mI8g6+G4ZGNV2Gf
         QOTg544/blC2b2I2wvgpYAmtJ+iUX5P/ijxBeJimpFRpGNvR+NJCUZJBfm01heOdjiq1
         tgNQYEN0w/Bl5hp1rWX/sm6l9yYwbyAj8kWSE2Hw6m+hBB3x08dCDLQ56GTWXOMI7QIW
         xWLHtj4Zj1cqtZzYJ3H0h2OC2VXv7GHhvfoBDCalLd/P8haoIOGQiocSsk3ukOfD6XKc
         TRyF8S+Wcij7tzTIcaMujg0biAiUSRSUVaMoubUH0IGLuAf/6awmW0piiqSQia6CPftl
         VENg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798207552; x=1798812352;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XpBZU8EHnjavy7yLOnQZqVUxMnYPzFQ8YIClCw8NI9w=;
        b=J74gmDVktFHSNod0V40zRQd21knMIbD8OkgAmJG9zNFGPkM0Z+1oMYvoOynX3Wrv3b
         okWkOLGXONmoDS/T5gk5Q59qUW/w4c+MLSmfsklKMc5usBT8poktI3Wa4BObj80cG4O2
         TsyDa6joRc9sDhndF9R8Pvh4ezZnp02wyHekq7lXIGVWWzbYSq3qN1XPiXGoEkIXxI9k
         bhxro4G8yj1Q4ZKp1WKoLHEOdZ9e4Rlrx7InuW8CT+/EEbnFDByImrXkakPibz72zlEk
         0BMrcFPemS+s7+bOIA1Jxoathqc+XdJKf23qPwlFaG9IMFhXvuC+ECQ6VFsD1JGWnXnS
         /3LQ==
X-Forwarded-Encrypted: i=1; AL+hErHDKFFpF23qJnq4Imvrugu+DTBz+w4a4cLaI2HPAlo+zORkVvSoESg1awghvHmOuHqwhk8AC6nemMSI@vger.kernel.org
X-Gm-Message-State: AB4q+uHhpu2D3xFXaYL/Bt+uEIyEcDTCH1E/enCHZYTlBmUZIDNF2kIU
	xKJNA6Y2FIINsqGhQGxnShjWcEHVjWa2iqWTrWm+M+c1q/i5ioi5eRgF
X-Gm-Gg: AZFdTZcPipkmXS77Q5JRGV+x61Q3r8bc6Ud+a9mQUua+PPH8cQS2iuZ1YfjG2fFduK8
	otwJBYmCbmEB4rd850AyJb140Si0Kjpjw/iw8XKZylFWRkiC7UfVh6qWxf7wEQHE/4lP49Eeuco
	jLjrpZvRo0FiGQsBW4hPRSq+z/XweqPUqAVdpibPg6C2QmHty81tRPBobS/MNIHpw0sKyiLrnet
	gjRX8W3AFvflOdq4d6VRbsORISiO94yQuNK1DmzDxeVsm0xGziSdWYLfBhUPds1psIfLQeIBHWH
	7/M48VPgQbjxk9BH1MnIv9E5L1ap+byGJv9PY805obJCoVnMjB2+tidvD/50qVjzoPOPtXaknce
	QSUcSs/j9eLHUucV/JskNJcEIRnppFFVTZsWRgKeBrfOLt4KQTtTo0y28oRx7/UHLNCy2OBPKBR
	oWDrMp8tYXJ62NW/k+M+j0H9GKmP4GxjHVPOMcKtwkwF1PdfEFMpnEaujl6UuzpSEP+B9MfmYTR
	Bl8IqJipON0zwHuZDWxYwppJVqVKsvciFzSF+sepq9NJd2skgBp1M1fsJE6D543vvRSiNer2ohp
	KbFiiWgFKAWTwGX5zvAnX8P+8wugbNP2F1aD94dPGi/WgoIpxoTGcARBab5Y5vuXy3kSjPbB3u2
	XYn7z2WReOnArMDKJWjgo6dPOo3OsvjI=
X-Received: by 2002:a05:6000:2409:b0:4f1:51d6:938f with SMTP id ffacd0b85a97d-4f151d6964amr7243120f8f.12.1798207552383;
        Fri, 25 Dec 2026 06:05:52 -0800 (PST)
Received: from 1Z10 ([151.57.166.249])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm20778736f8f.18.2026.12.25.06.05.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:05:51 -0800 (PST)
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
Subject: [PATCH v9 00/10] ASoC: Yoga Book headset buttons and GPIO handling
Date: Fri, 25 Dec 2026 15:05:35 +0100
Message-ID: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The Lenovo Yoga Book YB1-X91F/L uses RT5677 microphone bias for
TS3A227E headset buttons. Restore detection after a headset swap
during suspend and restore the amplifier outputs after codec reset.
The companion platform series instantiates the headset detector.
https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/

Please supersede v8.
https://lore.kernel.org/r/20261225024641.786815-1-mauriziocasciano7@gmail.com/

Changes since v8

- Reuse the card's instantiation state and try the card mutex
  without blocking. This preserves the final DAPM sync ordering
  without a second card flag or a new exported symbol.
- Restore the retry budget when the card leaves D0 after both
  interrupt latches have been read. Bound recovery during bias
  settling and restart detection after an aborted suspend.
- Preserve bias during key disable retries and report a confirmed
  removal if those retries run out.
- Check for an active headset button supply before DSP startup.
  Unwind boot failures and notify waiters only after release.
- Restore codec power on component rebind. Propagate GPIO chip
  registration failures on the Yoga Book. Shut down both speaker
  stages independently and avoid replaying a failed amplifier
  shutdown after reset. Retry transient GPIO restore errors.

Built the affected objects at each step on sound/for-next with
W=1 and Sparse on x86. Cross-built the core and codec objects
on ARM and arm64. Also built a Linux 7.4 integration kernel
with the Yoga Book platform changes.

Linux 7.4 QEMU checks with mock I/O covered jack registration,
suspend and resume, read failures, late attachment and removal.
Separate userspace tests with mocked transfers exercised retry
exhaustion, DSP ownership and failed GPIO shutdown and restore.
The YB1-X91L headset checks were on v8. The v9 changes have
not yet been tested on the physical tablet.

Sashiko reported issues in v8. OpenAI Codex assisted with
analysis, implementation, testing and patch descriptions.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
