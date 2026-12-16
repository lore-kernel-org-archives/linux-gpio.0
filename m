Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430356;
	b=uHjIBfMQ8W88pvL2SDV+OHsJJ1hoyq4jCYyMVb7n0gcVnUDCWYIZKGVGb/0C4rbwdgmt
	 UOUxMG1ieNG1g87CNTg25ghMjaolhw3aLCtJWRH6muAs5T7j0jwAWm+6ZD5/A+iqjZAoH
	 a7OQCd8cEMGsAwXym7Pk3llelmPvpE8LRGuCkYheD6z3oqsUMGVlhoAMAjeJzgD9D6FFE
	 8tKmtmrd5/nOoyIpTKu5mFzC2B2aO7p9ib7bctHRExciqmLqiwKMCCC9/eYjJVFLuO6xG
	 xhVuFYlt+xRy2MPrZcFw1/FCLIOaJaSaBBr6NuuFgCVgNIWlb3OIZw2uyGJKd+xizKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430356;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YM5DyPVElOFt5kpntWJ0jnTmJqAOwV870Yub5y+Pjkw=;
	b=GIqVW8jtlqLFHM/MhpoWY4WpjWXUBKg6gG/56WlajJR39i3JTN4g6d77VbHQIDBjKrTo
	 Zs3kTbn0sOREyH+OGBcYwTNIYy4LkeW2D5qPbmXXJ/u0mA06zQEi3cZcB7SP9kolv0a8D
	 04LDIehkyT21Ls/EKyPJgEW1wIOp6GCiq8o9dHtrCrWcvIdtOWlnJ38wE3QDvPijPj9dE
	 8zOR4lCoi8bCBaHwYwMcBnvayC1UzAZfLVkURJgNaw/MsUsUL2vsYm2kuTv1nTtrTtlZX
	 nUG1dcvsXRB26dSGMlcpTlyWcKPYB7txqk2dJQGeRIKFNCvFz/gc2rl3MKFHcz1OCYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCl12Jx9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EFCC606A31D;
	Wed, 16 Dec 2026 14:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCl12Jx9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17E571F00936;
	Wed, 16 Dec 2026 14:12:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430355;
	bh=YM5DyPVElOFt5kpntWJ0jnTmJqAOwV870Yub5y+Pjkw=;
	h=From:To:Cc:Subject:Date;
	b=eCl12Jx9bfB5kLd+5LFeU+kPFT50ZoJr/zHE1JnQjCKBrOv3VpVsDb4lmeKY3Q3gN
	 uUeuIaYNU6843eFCtK+81OgHC7QNL1AqOiO9mP/dZR1O0K5jyE/CzBPY5kOF68bO1r
	 PLnercdQac6HMBDrwWQwkWHA7pptccC6xC16uiaVcSDFZ82kranB5+yUxBGv4XqoFV
	 vsiTm26lZF9RzgrQJfyu9cKKwrcxhK/VwBYK4cDvXBuuzBWATuAmFq4oTtzDDLZSG3
	 GvLwz+59YqvpH/DqP7vrMhj45TAjeHCflMUFgD7/M23hFhnb01//rx1KmwNkgRmpJ0
	 bJtZLxhE6GhJg==
From: Jisheng Zhang <jszhang@kernel.org>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	David Laight <david.laight.linux@gmail.com>
Subject: [PATCH v5 0/4] pinctrl: berlin: add Synaptics SL2610 support
Date: Wed, 16 Dec 2026 21:52:02 +0800
Message-ID: <20261216135207.18344-1-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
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

This series adds Synaptics SL2610 pinctrl support. It is a subset of
the thread "arm64: add Synaptics SL2610 SoCs and RDK boards".

Hi Rob, Krzysztof, Conor,

Due to MFD_CELL_NAME() usage, this series doesn't rely on dt-binding
ABIs, IMHO, even the compatbile string is for the mfd driver rather
than pinctrl driver.
However, I still want to get your ack to see whether we still have
chance to let the pinctrl driver in 7.4-rc.

Could you plz review?

Thanks

NOTE: the dt node will look like below, it follows Conor's one "gbl"
node for clock, reset and pinctrl suggestion:


     syscon@f7e10000 {
         compatible = "syna,sl2610-soc-syscon", "syscon";
         reg = <0xf7e10000 0x10000>;
         #clock-cells = <1>;
         #reset-cells = <1>;
         clocks = <&osc>;

         i2c2-pmux {
             function = "tw2";
             groups = "GPIO23", "GPIO24";
             bias-pull-up;
         };


since v4:
 - make berlin_pinconf_group_get()'s PIN_CONFIG_SLEW_RATE set
   enabled = true unconditionally

since v3:
 - make PIN_CONFIG_SLEW_RATE reject arg > 1 with -EINVAL
 - pass dev_fwnode(dev->parent) through struct pinctrl_desc.fwnode
 - check platform_get_device_id() return value

since v2:
 - add comments to describe DS/IE/PE/PD/PU/SPU/PS/SL/ST meaning
 - convert the 8 bit form to the 10 bit
 - Rebased onto pinctrl/for-next (which includes "pinctrl: berlin: use
   u16 instead of u8 for the offset")

since v1:
 - remove "pinctrl: berlin: use u16 instead of u8 for the offset" since
   it's merged now.
 - remove link_consumers patch
 - add suppress_bind_attrs patch to address the unbind issue per Linus
   Walleij suggestion
 - fix sashiko issues of v1
 - check 'enabled' before updating *configs
 - address David's comments about PIN_CONFIG_DRIVE_STRENGTH_UA
   implementation.
 - swap drive_strengths_ua and num_drive_strengths to reduce padding

Since the v4 of the above thread:
 - split as Linus Walleij suggested
 - address sashiko reported issues which are related with pinctrl


Jisheng Zhang (4):
  pinctrl: berlin: enable module build support
  pinctrl: berlin: add optional pinconf support
  pinctrl: berlin: suppress sysfs bind and unbind
  pinctrl: berlin: add Synaptics SL2610 pin controller support

 drivers/pinctrl/berlin/Kconfig          |  18 +-
 drivers/pinctrl/berlin/Makefile         |   3 +-
 drivers/pinctrl/berlin/berlin-bg2.c     |   1 +
 drivers/pinctrl/berlin/berlin-bg2cd.c   |   1 +
 drivers/pinctrl/berlin/berlin-bg2q.c    |   1 +
 drivers/pinctrl/berlin/berlin-bg4ct.c   |   3 +-
 drivers/pinctrl/berlin/berlin.c         | 317 +++++++---
 drivers/pinctrl/berlin/berlin.h         |  23 +-
 drivers/pinctrl/berlin/pinctrl-as370.c  |   3 +-
 drivers/pinctrl/berlin/pinctrl-sl2610.c | 769 ++++++++++++++++++++++++
 10 files changed, 1065 insertions(+), 74 deletions(-)
 create mode 100644 drivers/pinctrl/berlin/pinctrl-sl2610.c


base-commit: a0987aa7885d85c73e85e509507f029d971af1c1
-- 
2.55.0

