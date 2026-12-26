Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294632;
	b=ttxvPc3SB2GvizRyj9fKFblOahLC9jEAMHgujnNfIr8wWIUnXbCrrBbraa9rvYz0hXho
	 ioBPsremmImhugpNVfHU2nHEP0Gd3ycE5pcg7Hxb9YAe8XTvz+5pzEOxIyZqdq0pIRXOf
	 xLYSOmANwhkdun2tdCg90B+qh7bzc6uirMW8ZUnsyzm34qWiQmkBagT6X9sHj3c5Q4QYV
	 EuJRsIlfXyfXaghwUB0/HuanIIGZSOjceCbJLNHPArFGu92JpafCm4AYwNA6geUXCH6cu
	 RQbTNqJgUQezmb14FulebVP0xjKf39GPBcFvL30iWdyALR9C6VIVbPcOYNXmYMzw2+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZCuZxZNqfeErlUWp8iZVwmRXsVx5TeEWjPtSG1jTWkI=;
	b=wpiB5RkATBSX/0vhlFJsjm2yRVE9lA5wHKVnd03IDt7WgOtkXbIGmqlQG2Wwcqh/8GTa
	 HM2WHX7wK+cnthNpYkJ7Qm4ZtSh3NLKvGiT+qYDIMfG7+lbphnMP9Zy8N9p8tJqGJiK8U
	 dSTkRw/cy9XMNKHGf0gWylyW+ZExX9gzv+/g96ikhPtSgYosxsNe5V/Yyuf+hfgv0Cp1d
	 3aw6h5rNyecnImsLM0Nol0isazyVlq6eFcMmTI/RuPxnqEvxnPTGwMrmmjGsj8gfUGjRx
	 bQ6xQgfBIKDJ4EulhRjv+OGc6mk90cA4Jq2X1gqmQoTLiqbalTd7y42hAAWteQWLx6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f3WdNF2/";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72EFF606A323
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 14:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72EFF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3WdNF2/
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so25311285e9.2
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 06:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798294631; x=1798899431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZCuZxZNqfeErlUWp8iZVwmRXsVx5TeEWjPtSG1jTWkI=;
        b=f3WdNF2/bFQ4UdgntwZrebEUwCTl3DlCg18PCUovIQJUx10Smv+JrYs7q0kBfDy4TM
         8VKVVkURxAMdVBxUwfBlJt1wK+1/C5JOt91KqjSoeLofSVZkErx83Lok1F6uEyNxp/XM
         PTmJqX9pqFTqTjiV53y7ENsSJHQ60xD8eqzAa3vnfNfzHldfRe3R9WbhjHWJU6Jgbjry
         l8ZOlgF00CKg1bIJp1ANQ0UJfCZbs8apBG7dhaJLzMMKQQ8ckR9K8SL4eLXOv2QDRk90
         NH4LcOq6FBI6yHXuMZkcEQXcKc0WvG6NsYyvZhcAO1IiO7sBpacPdQs3EQX6QG8rperC
         glzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294631; x=1798899431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCuZxZNqfeErlUWp8iZVwmRXsVx5TeEWjPtSG1jTWkI=;
        b=bgWZRqfkVoW5KuwGKJpri8KKQ8uBIXKigbul7IsrlUwHdvcO4EkgPLj2Oc8pUY/lLH
         xfH+pkhDES0b/u7c05Vcf7jNmO11vzyeOnk0ZraN8zq5wDQVehfRcdv/evoPLSIMl3fW
         zfW4byuKWb0+HUj2C2r1AaOIAYPn2qDHZgMf+ZoIijtGJmAOTEq+Vt4z41GqeAdAqpVb
         eDG/4w20NiyMwKpOLDNDrUN2B4XvVvobiPCeHrfWWlciKna7uDomS0QE6cGU8EOIhi86
         nC4s1/D6XnKCqAEn2rHS7fN52fkn8E/4DLQzkfq6jH419+Om/aGEXsKfr4WXWDumRzuT
         6EdQ==
X-Forwarded-Encrypted: i=1; AL+hErFXY2hHH5CehC2p7Dau3UaQHKxg5k2ZOxxInUDyWSGwlwxztL/BC8UDb7Hytlw2DmStImd2qHx0F4tl@vger.kernel.org
X-Gm-Message-State: AB4q+uHbTjUMmnaIEsJ4as7JrI1I6uPUfsiE5EYi3tlV8+TvvBOrKbpW
	ru0wsyz8E5Zgwjpi5E5hKxwopDwrcBHbGXAI4m7e3LrTULDTgP0kehY/
X-Gm-Gg: AZFdTZeABbsD9LRS3cf3ovcugHlkVHTnWdj3XAj8/yvHwYpqB1Uk0CwHHa7brY/J4Rg
	30mUvDxVzC1c9DRv5UQAu0q2Zxlukcy/mi9o/DkYgistHri3UXjwcbjtX4RRb+Ls7XGLvZpzRsH
	re07U7HQSZ0IJtzUZPOKsl+Rk6zYA8pY74a9d1s5DN21ONtGB2UzBBeCeRQJR5vboJ2+o95JX8g
	+H+0aKU7htP39C5NXTqUQU3zvSIr+NlvgDDDeXimHdBOBuFneWln3YnvZEWgjXND2fwjtdSbyMN
	77+TI8EpuL7Vz9X6QeCGrWREhv4t2wSE6komT77YiSo0HDa3dPR6MuAreP37Ais6zgfv1aYt+qZ
	fb07n+lVQPPiCxD3/VVL6Dde45CPp9BWN1mJc4BRvPLKxKXSL3lZ3iqO9vx6sl8U45pjrktBoxP
	qb7f/14MzA8skQvHdOlUk7MPgSVsXfiN66xO0ZPY1Mk+i0fNhlWxGagU/6EYx03NFAEbKQIgY4m
	XFrvIeG1WjMUhT+dG7t3AoHfbtf9OOOuq2TJFV3DxyHNhhDmph/QSsq/7DMkDGp5xLaysGIDU8p
	SeJBi/YQj6RKy16bOqOmwOuxEEnwLoKDa/tgBQUFQ024pbqIQ7ONSZdrDdXcOuB3Z9kdiLNrIEK
	8SCrl+DCq0OtJHGiFspVIg9LGkOymTNuiIg==
X-Received: by 2002:a05:600c:198b:b0:4bd:d50f:5342 with SMTP id 5b1f17b1804b1-4bdd50f5b43mr273088835e9.15.1798294630680;
        Sat, 26 Dec 2026 06:17:10 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:bb0:fa3f:683c:dd55:aa6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm23003123f8f.35.2026.12.26.06.17.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:17:09 -0800 (PST)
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
Subject: [PATCH v15 00/11] ASoC: Yoga Book headset buttons and GPIO handling
Date: Sat, 26 Dec 2026 15:16:53 +0100
Message-ID: <20261226141704.961205-1-mauriziocasciano7@gmail.com>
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
swap during suspend and restore the amplifier GPIOs after codec
reset. The companion platform series instantiates the detector.
https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/

This series supersedes v14.
https://lore.kernel.org/r/20261226120410.773986-1-mauriziocasciano7@gmail.com/

Changes since v14

- 07 retries an interrupted DSP shutdown in PREPARE even when no
  bias shutdown is pending. Propagate VAD setup errors through SPI
  prepare before resetting the offsets. Clarify when the headset
  bias path excludes VAD.
- 09 serializes resume scheduling with card unbind and drains
  deferred resume before teardown. Cancel both codec work items
  on removal. Recover pending state on RT5677 rebind on all boards
  and mark the component resumed through ASoC after success.
- 10 keeps the GPIO direction sampled at request time until a
  failed write, reset or release invalidates it. Check hardware
  after reset and return an error if a requested output is still
  an input, so the next value write can repair the direction.

Patches 01-06, 08 and 11 are unchanged.

Validation

Built the affected objects at each step on sound/for-next with
W=1 and Sparse on x86. Cross-built core and codec objects on ARM
and arm64. QEMU exercised card bind, rebind and power transitions.
Mocked transfers covered DSP cleanup, SPI prepare failures, GPIO
recovery and amplifier rollback.

Tested a Linux 7.4 integration with the card hooks adapted for 7.4
on a Yoga Book YB1-X91L with SOF. Suspend and resume passed with
the jack empty and with a JBL headset connected. The microphone
was detected before and after suspend. Each play/pause press
produced one press and release. Tests were silent with the codec
outputs disabled. SPI hotword operation, legacy SST and physical
volume buttons were not tested on hardware.

Known limitation

Unplugging the one-button JBL during the v15 test produced a
volume-down press about 42 ms before disconnect. The key was
released at disconnect and microphone bias switched off. Earlier
register traces and a separate v10 test showed the TS3A227E
reporting key 4 before removal, sometimes seconds earlier.
Replaying those register sequences with the base and v15 IRQ
handlers gave the same result. This series preserves the key
mapping because the observed press can look like a real button
press while the jack is still reported as connected.

Sashiko reported issues in v14. OpenAI Codex assisted with the
code, tests and patch descriptions. I used review-prompts for
two independent functional reviews of the changes, following
Dmitry Torokhov's suggestion.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
