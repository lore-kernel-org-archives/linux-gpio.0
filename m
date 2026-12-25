Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234035;
	b=Bo0A0arcd9TOdBxzjZ/yJof2PWcPTAuw2b3TLENNsk/x24UpVoKQmKIzxlRv2zNcl2l/
	 sPm3a0hexCMOaWlEw8tGd4HHZsy10bZUeQy8MoHtM5pBL2zs/IbrYAmjozrHadRv7fxyz
	 wvxo8vCLfj10dlrC5cY+ivzlCV6PPiVbYNt6K9Si45NIpabOWOzEhNuhPIVeLlvFPo0oE
	 sej/gxok3pEs23gI5hP2QLDrIX1kXCBhyaSqt7T4biuvbwTDIGtWRiUZfOT64khqYyDA5
	 L4tlgFTRhlUyM7w4zUJQVRWYIVpTrqa28hyWdM7jj8HThi0WVE6bWkeBAYprTxdYvRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7AXuZhvv3Xl8z6kn4K77vQY0+JZhfmeNcKshkVR/arc=;
	b=n+luf34mEcxbSm42LPykipMm7fzPm48facUdooZLQkTmHWefcgedcpJN+KDbPrjCEm8/
	 xcItKlz5X/NACRvcHb3DdBQVF/N49uRyT/I5/oWe0b0WagZshcCFuuAQhJ7VKfLV18sEh
	 HppZ09qCbQESN4ELKgT6PaOogwPVYAfMFL5ihLDRk4l2UGLDhMxjsXm9dfiZNrbbKJYyr
	 yYAGVqO2zSW45yy9IzGzkCR4TEBNtxXUdRBjEs+3OB66SdHGZCoF4l1t3pPz/C+VDUHhg
	 yRiPyWxVws1pngp1dl566vX0745xwLmxEg/Lvbc/LCAmyJrH+uYmnFUrmNmhbTbdLnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ae6OGRmG;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 272EA606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 21:27:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 272EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ae6OGRmG
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f14dee8137so1051881f8f.0
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 13:27:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798234033; x=1798838833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7AXuZhvv3Xl8z6kn4K77vQY0+JZhfmeNcKshkVR/arc=;
        b=ae6OGRmGIBrG5+fjMasnxefYBr7OuTC3SsaDeFmccRESger83EYRNrh6AeNK4xnHtT
         IBCXgAhilBdx+qO9z2OF09ocTpvpgZKJSI612n+tI6pxIhBe+10LMIR0kJTarhGK6AQv
         Cwc1ka3Vbf9w5J6LxMVkDhDWMs9gj/rsj7D67mVa+fX0c2fjOBZt/HDVc+cat4AqR0+e
         xYBLiT9jDF+3Rv4TvXg1tT4ZJua13lr3SrIoP2U1oUtbxLfAKg9WO3DLZMyepHlzQf9V
         D+3/xz3yFl2seb+UAZjq1J1TrxbY43kYWo/OppRY1ttyrO85iCyFwM8A+9oJ+Ieg+kS2
         93tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798234033; x=1798838833;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7AXuZhvv3Xl8z6kn4K77vQY0+JZhfmeNcKshkVR/arc=;
        b=PYVkxeHi41gInMpkrxPpgzuIZtV0vfN4Kjiv0B0UMBJXhnkaGw3ixV2Odo43gRryfB
         S3bIj0ESo+yOB5HFZIHtkSRaiiZGGOBDjMqiZchd7CZiM4vfejYbxUZpY89BBUrjBfd/
         Gkgou63fdUf6XwCS0Yzu/yRMCDdtqNc6KjB+uRL7m9VKkQTXSd4g2CurE0bklYwec9Mf
         FHnMArRpbkjIiT2JSiOSPDEElAGJnwOK2XaakDpz4BE/kzjdecBQzUgfDJdD3gYLon4e
         Ck0BLOqhJpO+oMYV/4yEz/H4N11O8nVajKdg2wqF3/n5B/Wym7UuFil5rhyMxcsIymE7
         x/ww==
X-Forwarded-Encrypted: i=1; AL+hErFpLeme64kmDQbXzGIRYm0T9nY94PG6OL3iw2GjC/X3J7eWAQhTOz+A0Kl/Cy6xf/RuSOOPJGqO5qST@vger.kernel.org
X-Gm-Message-State: AB4q+uFpdXv8NGmfB8ABS6j9p3cuP/gXcFqnIGe5W4Iik2DVKYT1jVur
	RM7E0nAIM54lsBoZZRV+bIKw14kwXCn2IEFjVjdICDwcc0PrFLW9VMUH
X-Gm-Gg: AZFdTZf9hJVrHuBZniMgu4dc7wZ+Sep3DFm3EZDXd2BMUSJqAr1/H9l4myhi4G4HQob
	arrmnMrraDK/K1kQmToqXY1N0khk3NeHhizAROkq+3oonhAT3d3bdfwepqakEzYM5uhBSbryT8d
	uXgsl+DhzuvPddleKpS8MBWkJINfqdZHcqcu0aEmmvBh384ng4VB3DUMF2QwXQRic7uBJeM8Mzr
	h81kzrwZyf/XBA4uGQ8S21bk1tps59PUbr5BPVW0ZbTE5LIJ0PAczCR27thkEnqUtrthZrCh+Ng
	UgrHNFlwidJqPGs99MC6z7/V9XNGRRhsApNje26C000DjDrBxYSUy41s+JbjZC8pBDsc/S6KyWS
	jBgs+33cUWE7zZfPnYnHD+IBNZdbcOI7y40N/G4s/VoP+jl996fPONjPl/w/RgnDBHNZWuBRY7+
	0tDIt85Io4aoeu7jaF12YObsDA1grDcyjIsfuLW2C5WrSFY0suO62k5WV9X4ObTN3HnTAXniAvy
	V2GEivWV6dgqnCGb1Au7HmMOLqTNlNfLp0m/lMezb5DwuKnvc2OJ9xrvClKHCqzQidahN8w01hu
	y6k0SbL76XLJuWGcZ6UcDCHBLdyIvNvULSTzesJqk++eWTetfj8/bImFqJTtEDE07e9cH51/fhh
	0tUW+x9lyA/OLb+lxVD8O6WIBlLrF7qv4wXo=
X-Received: by 2002:a05:600c:4ecd:b0:4bd:bb06:c608 with SMTP id 5b1f17b1804b1-4bdcf8b8dfemr213229215e9.27.1798234033318;
        Fri, 25 Dec 2026 13:27:13 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:746f:d947:3656:4878:f22a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm511895535e9.14.2026.12.25.13.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:27:12 -0800 (PST)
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
Subject: [PATCH v11 00/10] ASoC: Yoga Book headset buttons and GPIO handling
Date: Fri, 25 Dec 2026 22:26:55 +0100
Message-ID: <20261225212705.67862-1-mauriziocasciano7@gmail.com>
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

This series supersedes v10.
https://lore.kernel.org/r/20261225183728.805928-1-mauriziocasciano7@gmail.com/

Changes since v10

- Drop stale accessory samples on restart or a new jack event.
  Reserve a bounded retry for failures throughout key arming.
- Check the RT5677 bias and VAD writes. Use a scoped mutex guard
  for the register checks after DAPM sync, as suggested by Markus
  Elfring.
- Serialize the DSP mode change with DAPM, keep firmware lookup
  outside the locks and stop the DSP before removing bias. Cancel
  delayed startup during suspend. Allow jack interrupts while the
  SPI transfer runs.
- Keep the legacy SST jack paused until the PM post notification,
  including late attach and thaw.
- Serialize codec recovery with suspend and resume. Avoid replaying
  uncertain GPIO levels and restore output direction on value writes.

Built the affected objects at each step on sound/for-next with
W=1 and Sparse on x86. Cross-built the core and codec objects on
ARM and arm64. QEMU covered jack registration and power changes.
Separate tests with mocked transfers covered jack
recovery, failed bias writes, DSP cleanup and amplifier failures.

Tested on a YB1-X91L running Linux 7.4 with SOF. The headset
microphone was detected and play/pause worked before and after
s2idle. These were silent tests.

During withdrawal of a one-button headset, the TS3A227E sometimes
reported key 4 before reporting removal. The interval ranged from
55 ms to 3.95 s in three traces. Both the base and patched IRQ
handlers reported volume-down for this input and released it on
removal in a mock replay. This series preserves that mapping.

SPI hotword operation and legacy SST were not tested on hardware.

Sashiko reported issues in v10. OpenAI Codex assisted with analysis,
implementation, tests and patch descriptions.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
