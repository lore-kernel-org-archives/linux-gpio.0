Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798156299;
	b=anapoY5yzhRVvYiBMkguO2eQGJaoHMxvO2dH0frBGqIz3uDqV4LIRa5jI50whhaX8dax
	 6oLuV7vj6W66EDuZwUq3V5eKWlcNxxPnAkaugmxF9eIROrT0TMBRWAHYUNvlk90YAEpQt
	 y4b2HvqHccj5rBzouoZwofzO11A+kdFGI+HOnO5Jf0zSVhNsXathTlh9gZpVCIZV+gJWn
	 EfIbqdY1Konbf/T7Mbkx9psUoBhE/uPWYUdDJasao9X5NSsvSCMCXn+srWZA4Mnj6YrSA
	 xfkKL0/1C1b+1SB5vNVT+RlK/pcp9RWmMEpQQFONYCOLRYVRlh7T35/d6jVFT7v84Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+9l+q2jEwsINOfVAP/d6n3q3Lz5ELSNjPFVNPpAI1mE=;
	b=PTJaS8BWZMgDUHafzyhaYtG3Lq44S4r6/1mnklAB3fSq/mCFRDTaaZKawiirA9/N1jZb
	 Ihhv4SYFAjsemc+RaygvWkIH7R9owd8AJ8zdUIrcV6H2MwmpDUwKOjfj4Fmb1RE7GzJaO
	 YVO7lg0SLu32BijjTgNko6GbHHsNHIIeI0nPvxrfS3I/D14B72P25cEBU/ctK34aC9Fxh
	 YEMLB9TltXpm+qRVQNJNg/iOjcwphOGh5e55m1f8KumFRiWiSJLaQblRo4dXspWwhVB55
	 nRtQKHrOXEbVQto0qwAk+FWKhHjAzB33d1j8SNB310f/u2xMy4QCAj0l3T8ZsJDI6XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wxkEXIHI;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C92B9606A31A
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 23:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C92B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wxkEXIHI
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f137ad46d4so1243656f8f.2
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 15:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798156297; x=1798761097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+9l+q2jEwsINOfVAP/d6n3q3Lz5ELSNjPFVNPpAI1mE=;
        b=wxkEXIHIx3AQOz5YuQpSIXpYT9ECKwzKFpOUAHgLBJp//RDN2885ZtFAnp2VMWpc0p
         oeyxgXAvee78o7pkyf00o7qRtwmncR+zyEsKO0Jj3x3G8q1c5nT5vPYkV2V28bHuixpa
         ZBjgCNqc36tj+9XGldYXVmQg9Pbormxayfi3nIzislmIkoX65upG4LlgUJNtSN2E0mFT
         prJxdC2u8ZDqpsMAWpDd/x5H9KW51hxwTOsHhyFv5oKCSC2VkcL/CsFPOqYhWHP6IPJi
         L0wqv84rMkP5882eT0nHVywGfbzdxbdFA1ZMRwhTPLIds1hTq4H2bp1k3w0OpdZSobZn
         GFeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798156297; x=1798761097;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+9l+q2jEwsINOfVAP/d6n3q3Lz5ELSNjPFVNPpAI1mE=;
        b=AvCw1WOMAd56Jwg3x4Za16GUA8A7WWGYWhL30IVqRmMjfW4r+kLLKYXpqdfFoenvgv
         jvn9QApLC2t12Ee2cHMEgETxI9r/4D+LunrW/JMCCBeYrLkd+ov4IGNYMto9GyYoQEwA
         F4EZeFrN9wP/OLuqEK4qITP23tivn/P6W62mO1V22iWPKskTWBx1/kTJREyoGmrzuIcn
         glV7EspWYepkDJ1Voh2yZx0bSf3I+jRbsf64E2YLONHikfmwqh4Dii4RNezCxHBS1+98
         abZyzPQBGEb4tf12rJclo9EgaL9oHAjglWGj/lxAjij6jR7aAZf86SVEQVeLjN6SkwcH
         xlbw==
X-Forwarded-Encrypted: i=1; AL+hErEEyWfpjO2B7HDXEuhhGaOIlqWTKrBpoJq2etYISJpSuV0iP92HvZ/BXHfJg3WkUwIu0vD0rnmRJbkM@vger.kernel.org
X-Gm-Message-State: AB4q+uGUcXZIt1caCPHTbHSovHYCERo/ZTHqPo4PS4dh1k6jC6Xif3Hp
	aJYK0fTFizPLduzY6Bo6897dYKT5aKHOG+CjClJvGZ+p79uop+d/6LJg
X-Gm-Gg: AZFdTZcf2EBV1zpY5WCE/+6E6gYnFsVtOClt5QYc/dNEtT+lq5amkQ16NwUndhnMte7
	zmo6d5ACEqwUUhHhyLgKF1+CPgzfVafNXGTvng9xIjbxEItxhDh+7Xf2aYzy/yhA5k0OMpZldBS
	CdVtlABELKxIm1Maj5P9YLvzwqEeKoTZOBDNZws3pd32+wXOGgqfNiqRu32lkpY5T+b/r/ULMKB
	bm+m0KSOveKlsJ3WWDycyh/fe0F2frzTTzQHC1+mc+VuboRaSIeDvhq8/JM4tSC9fhzha0QGFqE
	AUSekQ9vZTbpYD+Dc2dOYaXNcpsndNbtIHD122smg65D2eVTqthb+AaSyyxgFYtcGH3gi6S0T+y
	G7Uj9eLppTV3loznhFaPHbqc3al5g8s4y7+e+wV9DFnJ/hymAHPyu6SsU7jyeRg5JrbgDNzngU5
	ZoF611cDhAq+fNwgqQ1X6BKSUn5k4n4hnjsVQt4gQ2/8FZuFfl70lWv06be5SfdpZEFZxiCswtr
	e9lbKUZ4aCAmi73QshwPOxnrnsw1ZVQJ1bpCrxpQ9MOM29ot8V+VCuBYZS/JsOsjviUqRsRiSzb
	IkdGYCEpM/AZAYJEcCTpE3NurqNoCCAR5kvo8ts8xETS2r4O6XDrsPfTaklUAtni/6N87uolFIL
	zNEPx8bTpY9GFeSrHYwFbsp6PZ0ea7pPM95Y=
X-Received: by 2002:a05:6000:18a7:b0:4f1:51f8:c48e with SMTP id ffacd0b85a97d-4f151f8c75cmr4575239f8f.14.1798156297204;
        Thu, 24 Dec 2026 15:51:37 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm18208705f8f.10.2026.12.24.15.51.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:51:36 -0800 (PST)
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
Subject: [PATCH v6 00/10] ASoC: Yoga Book headset buttons and GPIO handling
Date: Fri, 25 Dec 2026 00:51:20 +0100
Message-ID: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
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

The Yoga Book needs RT5677 microphone bias for TS3A227E headset
button detection. Restore detection after a headset swap during
suspend and restore the amplifier GPIOs after the codec resets.
The companion platform series instantiates the switch.
https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/

Please supersede v5.
https://lore.kernel.org/r/20261224213427.405117-1-mauriziocasciano7@gmail.com/

Changes since v5

- Move the nonblocking card bind check into ASoC. The instantiated
  flag alone can be visible before the final DAPM sync completes.
  Publish completion per card after that sync so activity on an
  unrelated card cannot delay jack detection.
- Release held buttons during suspend without running machine
  notifiers or DAPM after the card has entered D3hot.
- Return physical and DSP register transfer errors, including errors
  reading either word of a DSP response, in a separate patch.
- Serialize the reference writes with DSP mode transitions.
- Force the initial VREF write and retry once in PREPARE so a
  successful retry also powers the core. Skip the POST transition
  outside PREPARE and while register restore is pending.
  If both writes fail and the codec stays in STANDBY, retry the
  DAPM sync during headset bias repair before taking the DSP lock.
  Complete VREF on the transition to ON if the output widgets
  were already powered and no new POST_PMU event ran.
- Track the existing direction and level on GPIO request, including
  GPIOD_ASIS. Serialize direction reads with reset and reject updates
  to GPIO1-5 while the codec still needs to restore them.

The wait for D0 still uses a freezable worker with the retry delay
capped at 1280 ms. A finite retry limit could leave a headset
undetected if deferred resume completes after the last retry.
An inserted headset need not cause another interrupt.

I tested both series together on a YB1-X91L with SOF and unsigned
modules on Linux 7.4. On that kernel the card lifecycle changes
apply to soc-core.c. With the jack empty, GPIO_CTRL2 read 0x4100
before and after s2idle. Both speaker enables and the headphone
enable remained outputs driven low.

I built the sound changes for x86, arm64 and arm. QEMU tests with
mock devices covered held buttons, delayed card readiness, headset
swaps, suspend ordering and bias failures. After two failed VREF
writes, a DAPM sync with no new output event completed the voltage
reference sequence. I tested GPIO restoration and DSP errors with
simulated registers. I did not repeat the physical headset tests,
playback, capture or power measurements with this revision.

Sashiko flagged issues in the previous revision. OpenAI Codex assisted
with analysis, implementation, testing and patch descriptions.

Base commit f50dfae46db3c0f59e625f8111c42162730b144b

With Best Regards,
Maurizio Casciano
