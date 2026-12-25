Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798238236;
	b=2sc+TGMz9g9aZF5HRElHJhRoL3J+lUB7dcTJj1DZSpYgzr4HTUipFvoTvcCSIvRNU7Am
	 MP0tdAqTG5pj44cmRtnYsrRbDdQzNbIvo4g55JJhBwGGgiDauTV6VUSf1S9/D29MoHp/6
	 Cj5gTZ23V8KjxVNHpI4q9op3sGwaijLofbHXuY0UItfVG1cObkbw7tuIZSvn09JeXDeH+
	 K5PWleAzLBOa8MkIaaS0GC3sAjdWh8PHSEtmfzAvqOrw37oEA0qGo1ycwex31hoiFijSY
	 8F05qRw5W3G67hU2y0WWJqbfFFeb/lFQuK6C3aq8IeajLekL1xZvtCk4oWoV/J/cT/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798238236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vWe7KkGBTEH+yenA4CetBVw9l4Nr+9CveMMHnSCEXlo=;
	b=JeicpDspJM0N0N2DjLJ8Ir/1PVirXZSCVkiJctts/Ul6ssNPomaLtva5OVSRlJuv1yhs
	 NA2DDX5Anm5lxocqO7HZKrUleLGGIolDrmfb/7MFvRRj6PNMywbS/iHEBrTVVQkCFgL7e
	 ejqEBd/wJN4OiGR1HnrBaFsZl0m37YR23Retft6fkDonEkLlei/5fs4ykNLE+XH8T8FR3
	 Lrirgfw2O0jMMBDiyqZDHy5FXvi2MJSq2CPeXE03o+A+wohxLlEXPQIuZM3G0QDtNqbx9
	 s0MbZb5hl+iOS2cjk5uSaSNHaUQWIzKplQ1bZ5qFGbQhI9ozSlU1+YL/pEPkfoBXSrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eB71j63B;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21EB606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 22:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E21EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eB71j63B
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so34113575e9.3
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 14:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798238234; x=1798843034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vWe7KkGBTEH+yenA4CetBVw9l4Nr+9CveMMHnSCEXlo=;
        b=eB71j63BI3y2np/Qn4NVBLRz5MvfgHt4zqEFKVAf9caq0PvL5MF1z5nJOUILPt+utf
         6WWRuS3pXKlUMnGw9ZtP/Yn3c78RbVAa/WFh25ACnjVOkf1dlOlY/6f1fUIRcz1XXdZ6
         iz4n+JGIy+kl9WNaJWJRLIkj/48j9x2nftsrXMXyDVlBQK+zhv2S3EZhFIwofgBNEM3l
         Ps8sEuPE/euf+uBRsBGdGw2TNgAsgbJ1X8UKJ7D736+RGsrQA99bqZrytZBr2V1qTTjQ
         xF2xUcoNNfeeQfr2DzAfca3ajeV/B2Zv+AZ/1oXOZutfv080vAnWCTyvKzTMI/CbFPzK
         oyXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798238234; x=1798843034;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vWe7KkGBTEH+yenA4CetBVw9l4Nr+9CveMMHnSCEXlo=;
        b=KLe6kkAk9FULdGkJKGYeQUWe8EMkIlqnqkkDUs4rg+R/6xEEqoka2tFvbEQeqfFWl9
         abcQMfEkOohGNxknK0FXWwBPg1GYTvzXZIm2XxxQ+X3IqUJfYeeEINNG/eXfM0sjIoGW
         MqeQRkr40Evtuh/hdHV6LO8/hjVWpKP96tgtBl5CbQVpDcAD4HqjDJyRVkRnwFNpvc+f
         bepjIY04Hvyv6ikLltIOLfsGeDvAnQ8hyjVyhSrB6hdLRai+reUvKId8yHVW67JoAYHt
         I+yvWxKY04EAeFqNFWR9F8keRI3H6hIKPAdKlJKkbhvWFAPndOXQWVjNr4zrV+ihw4pg
         WQMA==
X-Forwarded-Encrypted: i=1; AL+hErGWl0m25d66om3jORzhBJr6HbmaTyiPW8emDjAgN2vOto6f1jFkafgAeecewTa44ycYeB1ohvIWRuAx@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ5Je/eB/G4Ri7519QBY7dhPs8KabpWhNbBz98n3MCJ8bWWxCS
	ujYBpaEQQmiijj0YWr+zBo/Sxe/xuKDHE1iZwEqFPW6yAdIN8TReNrtq
X-Gm-Gg: AZFdTZetm8lcJD+4zNw9KnGJRYuUEohsyFTbcTqmoGOIsKskxtFgU4O/QEOSu3/HupV
	dF7tQRJHD4dqfx9+/EoRgiGoWkxJqSwM8WNZXbLKK18MKMMk9BiRk65TgqPRkd1dHVxqHP5S3n6
	+ZSCne/iqoM3bURSGC9xw7Q9JW4x2DCSqd2CHHxVpQvMAci+MUTKThpV/Ysa3zs8HSsy6+wkaAJ
	WJE7u3bd5JILZgbCOlCKjLjpP6NradG+hdHXSUFPjdbrfkFD6JEWg/tPwr2mZeI0M/b/cDxFRtl
	vPdCIFayZD6n1f1tpp50UK1W00XstrdwQNnGEEpqPWZWYo69umnndGBx9G72bkSat7kAPvleOuy
	fHTy/Ufc6uDQdI0WvJV5HSu7NxOsiu1chGfnVkiB+HM5ED3AN4V1jtYCqyUYC3Y+3Ur2OYWkVV6
	nKHnmWso8Se+VJJ6ptVfHn58mwP9fuLx1i4jQiB/41gwrwSQAdgFyoZlYJNwT5/6b8y8I0tVYZ0
	bnf10GXXKP+NlkkiDhjOyVTGIWaVRjtayy/AMnqQck0jZpxBK/B5qSlOPdqzG0ssvwwLpt8ann4
	8zedD2jBfBca1bObCiU0UE2OwhaxBdl+6Q6JC+PKF/tBQEjk4ecnpMgL1jzns2eyRXz01RNMXye
	QTRMyJUUtEgyo45VNtTr3D4MzErbwn13tTnE=
X-Received: by 2002:a05:600c:4e08:b0:4bc:3399:c9bb with SMTP id 5b1f17b1804b1-4bdcf8c05ebmr199189255e9.14.1798238234093;
        Fri, 25 Dec 2026 14:37:14 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:746f:d947:3656:4878:f22a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm433222285e9.12.2026.12.25.14.37.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 14:37:13 -0800 (PST)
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
Subject: [PATCH v12 00/10] ASoC: Yoga Book headset buttons and GPIO handling
Date: Fri, 25 Dec 2026 23:36:57 +0100
Message-ID: <20261225223707.128843-1-mauriziocasciano7@gmail.com>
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
TS3A227E headset buttons. Restore button detection after a headset
swap during suspend and restore the amplifier outputs after codec
reset. The companion platform series instantiates the detector.
https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/

This series supersedes v11.
https://lore.kernel.org/r/20261225212705.67862-1-mauriziocasciano7@gmail.com/

Changes since v11

- Patch 7 forces masked VAD writes on retry, clears failed startup
  requests and respects the MCLK delay across bias changes. Drop
  the DAPM lock during SPI transfer. Retry incomplete DSP shutdown
  before restoring cached registers on resume.
- Patch 10 preserves GPIO state when suspend blocks a transfer
  and ends cache restoration under the GPIO lock.
- All other patches are unchanged. Patch 3 retains the existing
  bind and D0 checks. Replacing them with lifecycle callbacks
  would require a wider change to the ASoC core.

Built the affected objects at each step on sound/for-next with
W=1 and Sparse on x86. Cross-built the core and codec objects on
ARM and arm64. QEMU covered jack registration and power changes.
Separate tests with mocked transfers covered jack
recovery, failed bias writes, DSP cleanup and amplifier failures.

Tested on a YB1-X91L running Linux 7.4 with SOF. The headset
microphone was detected and play/pause worked before and after
s2idle. Both empty-jack and headset suspend tests passed. These
were silent checks.

During earlier partial withdrawal tests the TS3A227E sometimes
reported key 4 before removal. Replaying all three traces with
both the base and v12 IRQ handlers produced volume-down followed
by release. This series preserves that mapping.

SPI hotword operation and legacy SST were not tested on hardware.

Sashiko reported issues in v11. OpenAI Codex assisted with analysis,
implementation, tests and patch descriptions.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
