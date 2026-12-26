Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286699;
	b=GWiPqZlVDAnGJPEYacogbn7TwVMHud0lJLSR/lBVTNdpERoWpAwEELH4ShlgmnbDYpJb
	 T3LWIJY3KnbO3jeOkvCnmKSZYEVzCnnfSmp9rTqOGNb+gLgLedvB/67Cf4+YQP+75wOC3
	 ztpmpah3rPDjDGE/JCSKT+/Zy7Ek+7IqPAfaCp/8O5g9FbZLsV17+9/0LgqYWHRh2p4VM
	 rQmzcWUMEczx4RJunNrv+pr6O1B1924cYYvwywz6csOkskwyHsViwejocAmLn9ujq5cyP
	 a7p4Ts2MfTNvXihsBjrQ29rVCERhD0w/4trloSmWl30I/uluL7pFLFhoPLqQzLKGUuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t8nfJEASAeCK3JQ3vLYuxLWKMuhjWpo2AxIL7GqEltk=;
	b=qdcF677UEV3TXYAJnaA4TaZC4y2qoOp440o5mRVMSIZKSAxS0+LpR26GCHWHOkpaRyrU
	 YDsqDiBsiUVDRX79o6LXoKUPAq7prHPn83kOqmuAIgAj2brwr80RlxteNIyg4YxzvYV68
	 nmeHNr8vbD/hHJYXJkAk8zKVYtInyTElfBT+5rc7xX8SR6MwawnKiT8BUrzPjN1447k72
	 iyCJGcyI+c9TKinmCS3R4wQv0NIrtV8zXNzw8DJRG7EcZCkwaPOT4zsxfKbyLLnebt2oO
	 QbJ4XiONWNBlM8zBZVmZltomxSLhA78uOABuZp3yWYgEoWhxfLdpnHf+s3TzJmx3sMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xleAKdEV;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C4F606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 12:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22C4F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xleAKdEV
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso36585325e9.3
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 04:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798286697; x=1798891497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t8nfJEASAeCK3JQ3vLYuxLWKMuhjWpo2AxIL7GqEltk=;
        b=xleAKdEVDZk4hKcDQVi0z4woidWrGnyOGto6lIxq1K3QY+5iwRjJ4iufWkGCIREqTn
         psePvPG+GXlMrsLk8ri4aZO4ETYah+9vm5CIcKGsaffg/BYtsnRFcgKft+rbhBse6UOK
         Yd9LxuqO2cbnlb5+U+aMxus72OHeBSOwpfXJJpv8m+RGTXEtYk0wR2gimpkjpVSJ+Al+
         WedyCnaR0prNdZqAn6y2kJJEpZGErI50PuGoEdHkDE/lQyLq2xLuNIGugKiBtuWiM2ty
         uTCDJv/NMBwlzujC0cnmP8WwGZJPqkD2hi4BaOBEzCWfkh9jhaT7Ym1Qpdg7xPcvCDIr
         msUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798286697; x=1798891497;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t8nfJEASAeCK3JQ3vLYuxLWKMuhjWpo2AxIL7GqEltk=;
        b=dpmoqrrBG/LKR6GEad7LtSpdVl7I3MdWP2j+ZniViOkVP9qBBmdRmf6GcB55ZeSIT5
         hcQ5zdjq9nN7rbjFze6tEfAomMjdDUq2XmXuiMisUclHOT89Lxzulp8Vbu1IPvMvS2as
         e4rmHK81z5X1MMn2GWjMaoxJOczgfwX90RkWwhwgA5fsh2omU9n0i/+jD6PbQrD8E9lE
         id3A85lRCKGF57iIW3hbJuxyqO2RLSSzEV2f4SfODy/YNfEXPdhE/NsNeX70YeCY6+J+
         nw1gC1FqWKKwq3jMR+H/8sMFtGDl3vVhE8lyExPRUkVj/zL6Ltn3w7OlGElBEuqDGd6e
         xfrw==
X-Forwarded-Encrypted: i=1; AL+hErG4on9ALA9/eE0NtZ6KPzbxCQjUdJQoUFY8ID0mnRLYWcCFnRsVkH14lon7l7nZ4NlUfpRzfUzn49ej@vger.kernel.org
X-Gm-Message-State: AB4q+uFoLvPMd9NjpuzJ4XqvtOxYnryd36BiScmthK/BNirdJLyXhjtf
	6C2fPLieY27b5qZ7er8IePgvkHeoN2Z1WhG7X5zXwghBSPbtE2fhMMJ/
X-Gm-Gg: AZFdTZfdNXbVp5XD+JUfBm/F+IXjylOZTa9FBH7N8i1RCLdMzXcYpc2JqbElY0G3JUK
	+yKxNyXeZqyv1jMXTEH45C5wuDQaysxcx4/ZfDoWlepoxpBm+syo6FgRMLUg6AKSyuKDt0G0GN9
	272MoVaJnDjRqiVp7JCnuFrxulG1wPtsiI9xd85q9I3+yfybsJ+0jjnOo0MlUbLKUoq37BD8bGc
	5TUdg24IS/oUr2Gr9kmdMVI+/Uosn+SlBlnf++I74MrcAuRvnvx3eQDRX1o1Nm3E+gG/GLN/M/u
	NbuQGr4QHm/xoPyWjxvKgQzKUcfkbed3hGaeLKybVxzFd7AuXKF4lLc0iXmM0ciWyYgk/FmIgx/
	ul+is+NElIrcCQVXM9GVQxIEucjpoaz7pIoOFN0NpbUGiNLtSrg+CL1MR9f+xav9Yc0kdcdWyOR
	WH7GH+4DWp+eNtVKFuRbKYnwYC1b5Xdwp3m7nYBzvsupro5Mn5IND1FEz39VMbS7RgRneW4tnJU
	WdW4gAiu5b6YNU5sJJ4oqik83ti08OSP1Qr7LI3ios40jKk9szTAhpk+ajHMyTWmfQbIls+DdXc
	JKWkbhLDqxAaYCrZmNRJGkEPR/+lq/089paBbGT2w32NwF8ryRJbbfy9AAHgY3qzo88RLD1K5s7
	f6KnwDyaCfCMPfvawj5Rg77zpSh76Tpd8MA==
X-Received: by 2002:a05:600c:1d01:b0:4bc:39de:955 with SMTP id 5b1f17b1804b1-4bdcf8d6685mr242466055e9.23.1798286697206;
        Sat, 26 Dec 2026 04:04:57 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:bb0:fa3f:683c:dd55:aa6f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm235401805e9.4.2026.12.26.04.04.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 04:04:56 -0800 (PST)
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
Subject: [PATCH v14 00/11] ASoC: Yoga Book headset buttons and GPIO handling
Date: Sat, 26 Dec 2026 13:03:59 +0100
Message-ID: <20261226120410.773986-1-mauriziocasciano7@gmail.com>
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

This series supersedes v13.
https://lore.kernel.org/r/20261226001341.211005-1-mauriziocasciano7@gmail.com/

Changes since v13

- 03: Drain any stale key event before re-enabling detection.
      Keep detection off if the read fails. Move detector
      registration and key mapping into ASoC. Validate the whole
      key map before registering the detector. Notify detectors
      after bind and D0 resume instead of polling the card.
- 05: Adapt bias cleanup to the new detector callbacks.
- 07: Retry a deferred shutdown before powering up the codec.
      Serialize register restoration with IRQ mask updates.
      Use a DAPM guard in the VAD and headset bias paths as
      suggested by Markus Elfring.
- 09: Clear the component suspend flag after a successful
      direct resume on rebind.
- 10: Restore GPIO output direction even if a failed transfer
      left the cached direction out of step with the hardware.
- 11: Drive the amplifier enable low if the bus reports an error
      while enabling it. Still attempt to disable speaker boost.

The other five patches are unchanged from v13.

Built the affected objects at each step on sound/for-next with
W=1 and Sparse on x86. Cross-built the core and codec objects on
ARM and arm64. QEMU covered jack registration and power changes.
Separate tests with mocked transfers covered jack
recovery, failed bias writes, DSP cleanup and amplifier failures.

Tested a Linux 7.4 integration on a Yoga Book YB1-X91L with SOF,
using the card hooks adapted for 7.4. Suspend and resume passed
with the jack empty and again with a JBL headset connected.
The microphone was detected before and after suspend. Each
play/pause press produced one press and release. Insertion and
normal removal produced no extra key events. Microphone bias
turned off on removal.

These were silent tests with the codec outputs disabled. Amplifier
rollback was tested with injected transfer failures only. Earlier
partial withdrawal tests sometimes produced a volume-down event
before disconnect. This series retains the existing key mapping.

SPI hotword operation and legacy SST were not tested on hardware.

Sashiko reported issues in v13. OpenAI Codex assisted with analysis,
implementation, tests and patch descriptions. I also used
review-prompts for a focused local review, as Dmitry suggested.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
