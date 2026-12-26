Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244032;
	b=C8ZxD/gxqd+ybnSl3T0A/PbzuoHPwEgrbGJVZWCt7Rmd+/soajQxGwLAUTOtq+e7a5gL
	 xFhKi+2dymZxeu4ti/SYEhtwcplZr4+Twf+HZHesw/L8EfUGTlNTnRakbN+ave8UqJOT3
	 eY+3twGul0OP79x0fNZf8Ao1Zsap7FNmwDpsUPlUuESLHA/LHbb4KlaD3DORlbUGI7aUZ
	 v8F2LiPBvHSeGDvu8N/8OimEXhHqP8tUZypNWmNhNCfDQfQ7/Q0HXDy8HjgEJ4f2AB3j/
	 qH+K0jL495lekmgFJQvLHWG+aLlcz2U1wHbsLpDjtCDAB7RmthGmISrGPgXt6cG/Esg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d1WmQj2QDZH5F38e3uz/36kFxD1Io4XL6BWu5BwQllM=;
	b=tzub7kCk3sMV6x1Z5ii8olzR+nAEqPk9if/h0nhTipCVaZFo3V/8n/TnEFE0ZK6oUnPq
	 PKf9ZiV+VUauPlg8OYl0HZbfQsOKiMXTYvJhRl/Ud9+f9ofFNzsfvbGROBoRQ7cYjIJG2
	 R5jUNWRi0cJzmyCYHMnLkGMLmv+Ue/OJQefxNFAEuAe8Vg3B508Bc+Vbl35lafBocrBwk
	 j68IuwQTO2dXDxNLJPwJmoJo0Px1YTfngLJTISFl/s3j+YJpRC7rz+16RLjmdMiiaYI8s
	 X5gGsazevTehRibmqg6kqNrC6ppmhNkqw+xF7v6zWqQ4zYT2TCmnhSZVwl7W0D0ZyAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yj+F8tx2;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4FF606A31F
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 00:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yj+F8tx2
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso26227005e9.1
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 16:13:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244030; x=1798848830; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d1WmQj2QDZH5F38e3uz/36kFxD1Io4XL6BWu5BwQllM=;
        b=yj+F8tx2CNX6lJyiV+dVqMs9U89oG3wrmhHPROG/f04JH1kYQOsClqxqJWIjJz6CGn
         pnOKtS89XaK4pHa1g/d0ZlYQx9WSoHSI49aRkplB2vcC2kX0RAZawpeiNoMOY8jCwEJe
         7hfftETanJs9g/5KUz1++pDtkkdpjfPmecTs6756+ZWzX3aiGVGGk5Jb8YGAePs7yuNV
         hNJ2qpeda2dUE9WuTIWIavTfumFYGgdq66hTcQL6bggptPhggPPTzHoeiYARFnHJxMqa
         BUbllXuugSKxSIMB6oOKJR1wynlfWr4Ed76yqkNnxGKLPI6szj2RBz7A77KfHcK2EFuG
         pZmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244030; x=1798848830;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d1WmQj2QDZH5F38e3uz/36kFxD1Io4XL6BWu5BwQllM=;
        b=gr1jTV34+blEDetrvaeoElZ+oPsuZzQ8LDVXtgBEuQXwVbkhtEbf1XrTTVwBjcMxc7
         9kK3mIyIqCKkMcxzFrl92Vj6zUhICxpOzObsfA/HhysUQnS4dI4tkeD579HghsPLGpax
         Lj7istRhPGI8ucuIIqxwSEGIH4BXC4S2880nwE4PUCbMbzwP9D4o+2LiyIcAay7rj5dP
         0zZWqToIm+hg2EJPKt+p/etdMEjt89gqdOZG1XDP1//OCTWbkbst6LRmCV3TjKK7Qlb4
         LOej8wuRgirX9Qv1aitBA9LRENXh2wI1jAN9JfsFdjWONM5Tqnsl1qXdKNAiorDxWXdj
         5Uyw==
X-Forwarded-Encrypted: i=1; AL+hErHIrRsqFGBmxxWWJvKhH9JG+JKBQsSL9n/Q/Fve3a8+NXslcIFKlN7is+kUPB1QRziMZyEzpCHsF6PW@vger.kernel.org
X-Gm-Message-State: AB4q+uFWARbjAzyAB7YILMOH+9IMW+/bTwDV0g1TfYsIbLa6uX1kUmut
	vehqaWrQtQuqACiG108OKXI1p975c+E4n/Un6cNAn2dzRhsJzYUDFGpH
X-Gm-Gg: AZFdTZfN1MGNBnghjG3RcFade72eaALezBRWH7sc3agSAQqbhFZxq++EN87bPD4z1dJ
	wlHvZmQ7jopwq93Y35mdlfU//Wkr8wXkuA6C+gQPRN5xKDCrqS2k0QxwFgM2ikphugy+Z3SRexp
	DX67uagFTCkcIYLnCqNqHwbcgSaK/iIR4p7daG5DFJko5gLWf2VfQ38VPw0jSD8r1bx0kRPRspt
	4rymTgRNIUVxC/78CCJU/rVmA1fIAGh0mk6eNroQHRXTkwbo9UtGbE8U+nq0J8mKc+GMzZo/fRM
	/zTNb79BpbDDqkJmle7A2HeSX7VIPB4C5JlysNEjE6iVTp9tc8MktDKrEgRKqcpMD5DrcIHCPEL
	g2wUbIxAnPU+hydZ3PXBh0qgDcE+d/ib348E+xyzOzMYxqm9oQsOAjjbcjmfrYfms1BpR2VF1c1
	8W0k8B8AOwmDRGUaHcVy6JeO+WAIf5mEU6qX2QE1MwhUd73MrfS/qiPQDat4PupTK7RLlsReHft
	IruYeUA0fG2gr6UxCAgKuM2bI7oGQ0Ow3F66gCeEo+0YTPbrMgJSaQjTC4d0fcocDyN2HPexwUl
	5d5udrBCk5Z8p4K3DNP2FK4TCHMINV33BQMcCvaeCVVjnefPlytDEEEz8KBMV3BIL6PlWi+Tuqz
	Vuk6/hVWR6YrSxPBh+lyJLP0lu8QSNJUxaEU=
X-Received: by 2002:a05:600d:2:b0:4bd:ca55:7187 with SMTP id 5b1f17b1804b1-4bdcf8b7642mr165833035e9.5.1798244030422;
        Fri, 25 Dec 2026 16:13:50 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:d183:fc11:6285:4ac7:4685])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm41887584f8f.58.2026.12.25.16.13.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:13:49 -0800 (PST)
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
Subject: [PATCH v13 00/10] ASoC: Yoga Book headset buttons and GPIO handling
Date: Sat, 26 Dec 2026 01:13:31 +0100
Message-ID: <20261226001341.211005-1-mauriziocasciano7@gmail.com>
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

This series supersedes v12.
https://lore.kernel.org/r/20261225223707.128843-1-mauriziocasciano7@gmail.com/

Changes since v12

Patches 3 and 7 changed.

- Disconnect detectors before their jacks, including replacement
  jacks created after the detector. Check the current bind state
  on each readiness test.

- Halt the DSP CPU before removing power. Recheck the loading
  state across both SPI lock handoffs and start the CPU only
  after a successful firmware transfer.
- Complete deferred bias shutdown before replaying the cache.
- Notify headset users on cache restoration. The headset path
  reserves bias and cannot start DSP hotword capture.

Built the affected objects at each step on sound/for-next with
W=1 and Sparse on x86. Cross-built the core and codec objects on
ARM and arm64. QEMU covered jack registration and power changes.
Separate tests with mocked transfers covered jack
recovery, failed bias writes, DSP cleanup and amplifier failures.

Tested the revised switch and codec on a YB1-X91L running Linux 7.4 with
SOF. Two silent s2idle cycles with the jack empty completed
successfully. All three amplifier enables stayed low at the
post-resume checks. With a JBL headset connected, microphone
detection survived s2idle. Each play/pause press before and
after suspend produced one press and release. Insertion and
normal removal produced no extra key events. These tests used
no audio playback or capture.

During earlier partial withdrawal tests the TS3A227E sometimes
reported key 4 before removal. Replaying all three traces with
both the base and v13 IRQ handlers produced volume-down followed
by release. This series preserves that mapping.

SPI hotword operation and legacy SST were not tested on hardware.

Sashiko reported issues in v12. OpenAI Codex assisted with analysis,
implementation, tests and patch descriptions.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
