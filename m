Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997426;
	b=DHXH7FXQfCszVt1rHC5td9IaS9eRZ/FeRkmJyql3eMI2KOpV9l7Lbf/ZkDqwfPDiXqEO
	 BltmZI4HNTU9Kz04/IkZGC+trXj+RLFCm3UZ09IhE32l7XdmrKXtrAM4g41ZIHs3DQvl2
	 IrzP9LeU48JM0cMhgfPvoUWBzL32AaKSIePGtEpkzEFfW4tmQiSWOhnQV5CADCBx2naK4
	 Sjky9b9vskkqVuvu9pCLP2XuJJSg+R48ShkoUFfJZPnWtryfQxt008kJ4rtVviPBor+kq
	 SULum4ACuuaAuydx+3Rj9LkwgsJlYAXHjd4LTih7mEOVFuypZhQf7sif0pGhTskzvmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LW9lifzYPsn2LEU/FyElbfcNWK/PdDMs0W9qBvFmM8Q=;
	b=EJiKqGXT/DrXuOtA7qaZq1jz8b+kv6OHQyiFgaMAfr+iBsydtnhoZfu3d1nTDll2HDs+
	 TuPPK4WGixc2z+1MWuJi3HyCpSrIxrPUxju6AUUNNqRnQ/qtRYhrDdAuEqpJ7rPjqZmTT
	 eFLNzRm9oF5Zs864unkLqQYdR//+OsEKx6rsVFIugjsEabJ35SfM8XUCGZ47xkaLoLLyZ
	 ge4kSJoRZFqY3zLzRNtOD9I6aXbYtJcebTIStYYeJz4jO651a8Mr1wktHdngfofkqb0Cb
	 KvCUnDC8mMFLfqPnqYwgzibWwrKemSGr93EHtYoUQ40s5Cnjo5AIWR/k3gKMRy+yamg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=TtvvijrH;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D208B606A330
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 13:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D208B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=TtvvijrH
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c530a7692bcso137946466b.2
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 05:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796997424; x=1797602224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LW9lifzYPsn2LEU/FyElbfcNWK/PdDMs0W9qBvFmM8Q=;
        b=TtvvijrHkqfvOt8VI6972cqQC0q4kIY3xHbQD3OW0uF3X3Hs2gNubTNZRNII0gctU2
         +/a2hEm3IB2BcBywhU4+1hrztyqBJrE26c3NXRjpbxt1KeEVsAf3IhsJPbh6Lv3qlRTS
         zt1q7pl3VKlyMLp8bmKrvSapCqbfcIwtcmgwI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997424; x=1797602224;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LW9lifzYPsn2LEU/FyElbfcNWK/PdDMs0W9qBvFmM8Q=;
        b=abRZxRWN2dB9wDPdL/Ksh3u+NZbCO6WrMLaOyUUX+0856s+Fjrp82YUJC6Uz4iWCdD
         Di8ekIlD7ivtoQAqwxDXTyOhk1VoN2b62psw+eNcnsIjp4LQQcLE5SlMDas8uXy7jtrv
         ot6zvmu38dna8m0vcssJBuOWPlIolxAjCcmr9VpcPku85CxUbmmgM1P3FmykP2Y6/+CC
         Sdc/LCUs8ppVXM6JCHuwKi+8WfPceTz0q+LastvU4DrZYmNZMTFyxZexa/B5zmH+u8eY
         UV9v95QiwX7Y/PfB2uTZS41s9iGfHHFcS51MVMuPKNMpCb6TIqi273/mt73ycxCQV2If
         9Jgg==
X-Forwarded-Encrypted: i=1; AL+hErFdd26r1b6DvF6DNC6eYa0RN0ZilS31qGZD/D5K4mR3gkiWbuILRj/QWj+3UaPdJ2OyuFETF+eTydbY@vger.kernel.org
X-Gm-Message-State: AB4q+uG5t/rqUhynQaupVQTHS1uP1OOSqkxceLUNqGeZX3MtheFjHHVx
	dE1MHQczl3gmqSJtI7rv1khx8ehzfiyPAq2w5CWOypAll3XaZNLzGbgAttpGlGeOHO32Tsc/DG1
	VAPU2
X-Gm-Gg: AZFdTZc7oMlD1WadqKxhFThtYNSxghyE1Z0frpgw0+wnBbR83Iz7a+sXBEx6wELlZ+C
	eJT0rPOjOo7KsPN9ebrDToiRx90F/5eThwjE6y1FRTOMq7gSbuKRTUKGPh8kkw/+MAWJCkOsvlb
	Hkf+sNs7x/FD5Snfsf7YTlohCxGfRtABZxB40aSVieQZMT7yh+o00detiyz7Ne3E74jbrJlJBDQ
	2y077F8jB+lbFSGYxIzDaUUNfBkSftn8bdzVJHnPSS0UuhVg7bp/LyCuhoeX+uuKQsqtjT4DzZH
	VxB1jszh0o2kUX+YL0QvF+PEzipjZdCahjrN1eLAZKJDCKbL2Xf1Yh/jQEnBoNYBPnWzd2STBqf
	0Tnyt+RsfPFgAB77LOQLkxMY7FEtUqJuj8rvpRiTzW6iZigiPQOLg6FvdzCbZS6HQUNNvMcnI4B
	DQoMkT6cg+bHgay652+ZqUSZOcEE7e0O7Vdhfi8YlQO+d1H0iBgzxmT97t8ysvLmklbP7TNhOam
	Z58N+X15q5Jl/Npkw54IfXAKtIilJWMqFvJO+tgVj25v+K6nHwzRnN/aIWpyS1gbiVhT4uSU8Ek
	05VCNaxm5QS2bdEbHB3TZy+92lhmUOR+JRbWEUmj6MWpbXYU8UfeO8aA62Cs4Gc+a4UcjkErhkK
	cFFJgUnQIqHXPlchmTirWDUDI2S2lJ4JsZPQuG68uGy3SNLszfoGw9byeVFb8R73c20UWDv0mYB
	eu7vW3s5QeZR2u4lJ9c6vU8ft3hlnrjWZjJrS0YcR6oEGxw5I=
X-Received: by 2002:a17:907:3d44:b0:c55:9359:ee5a with SMTP id a640c23a62f3a-c55d0cc1ec5mr201824666b.4.1796997424055;
        Fri, 11 Dec 2026 05:57:04 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm5867247f8f.33.2026.12.11.05.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:03 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	simon.holesch@bshg.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] drm/panel: synaptics-r63353: Fix the reset polarity
Date: Fri, 11 Dec 2026 14:56:52 +0100
Message-ID: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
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

The reset line of the Synaptics R63353 panel is active low, as in the
example of the binding, but the driver drives it with inverted values
and the only board using it declares the line as active high.

Fix both. The driver patch adds a polarity quirk, so that it keeps
working with the existing device trees. The DT patch must be applied
after it.

The issue was pointed out by Maxime Ripard while reviewing the hw
state readout RFC [1].

Tested on the BSH SMM S2 PRO board, with the old and the new device
tree.

[1] https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/

Changes in v2:
- Add the polarity quirk for the existing device trees
- Drop the Fixes tag. The patch must not be applied without the
  driver fix
- Add the polarity quirk for the existing device trees

Dario Binacchi (2):
  drm/panel: synaptics-r63353: Fix the reset GPIO polarity
  arm64: dts: imx8mn-bsh-smm-s2/pro: Fix the panel reset polarity

 .../boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi     | 2 +-
 drivers/gpio/gpiolib-of.c                                 | 8 ++++++++
 drivers/gpu/drm/panel/panel-synaptics-r63353.c            | 8 ++++----
 3 files changed, 13 insertions(+), 5 deletions(-)

---
base-commit: b95aec41b479cc5e22b450e4fd516e6cb64ee9aa
branch: r63353-reset-polarity

-- 
2.43.0

