Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993000;
	b=Yqp5tfFG0bxo9yotJfto9ArFX62fCZt4p7NbyTqK56d4PsXuvk5b+X9MuHJwiZrDRKbo
	 Ei7B3N+QWzQusJ5rBBSlsA2nvSXjIaV+iOOBwgL1XhBxoeEhyIzWciiDvtKJh6er6ufk/
	 eKSaXE9XtsgFYWoYwbxb+vbBiZk11WmqhDejLyiiAmambbJh2w2iXgY3uuL9QiWjv+yCf
	 H6JABuMh8rHtObPrSHok+lb1eLZB7257+bxfLakF/K1tuLth6NcTixOdm+1YbP21oXHeO
	 SleVy3FN0KE5OnvGHiC0kyNvthytEeXaNkx2OBBKvhyx8oKvX/NG1QyKVhYKH2xpP4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993000;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=oRD1jZStim68Sc7TLb1gx6CCbCL/d6Gh3/ObGjsd3To=;
	b=jPQF8pQ1zgS7JOWxBoMxCzYVacjuWf4XBcycsAZha/4Sls0BxZie3va3rQ/zQd+mIRuQ
	 CtJwYJejteVNurMqblOhZKv384MbN2BMdqLBu6cLUxPP7AbMLCp0kvVUyDrfpc5JZaG++
	 sN/7KI3StAgNeg1jFkhxT5f3Zwx4HwquFIqOCbK3v25ET85+KH7cv93uUJLCRskPYPUdZ
	 OvpU2OIHvtHzN0Ji0Js4Ope3/8tNcbMF3xaEw3iTOIT5sUjLa+6mRBQIWw4nya/kbhahP
	 iZBcPHoLMh7Coo1fqlrVHjkDIUxOKh2j9CTro9QSbCGWkzO10lNv0idqIg6BQqN9/AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=GmeF64zG;
	arc=none smtp.remote-ip=162.62.57.49
Received: from out162-62-57-49.mail.qq.com (out162-62-57-49.mail.qq.com [162.62.57.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4295606A31A;
	Wed, 23 Dec 2026 02:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4295606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=GmeF64zG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797992993; bh=oRD1jZStim68Sc7TLb1gx6CCbCL/d6Gh3/ObGjsd3To=;
	h=From:To:Cc:Subject:Date;
	b=GmeF64zGWcOFXqv1VbbNDJbWBm/aJFNX1HYRi/Hi3osN/yLr1u+4tKQe/EzbMZhix
	 dBVzaoSXGngJoBc87twjdqF5JxTRVd3D05sGuwRy0HTX1uo/8PwlnLj/YGlzMgRkzB
	 WCMJL6g71gr42yyj/0I5fdzJKPlL7qrepQ0MKC7Y=
Received: from DESKTOP-LIN ([240e:3ba:30cf:4f60:600b:bb6a:ad05:c327])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 771946BC; Wed, 23 Dec 2026 10:29:49 +0800
X-QQ-mid: xmsmtpt1797992989tgp4rzggo
Message-ID: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
X-QQ-XMAILINFO: NHtaiulBEB3Grj2WPNHkgQFz0T1JnwE6k9d0F0+jQpOIv0r/BoudY71EdHzblm
	 DUBFDdiEuJHZsKRHJ/W6i5KYkX3gsKpUGD4NmJf2Xe1Zv9iSkwb51P9KiWRfLo6Pd0l1tphfbim0
	 vUrA+4bQtdEUHS1XTlL33OJFmRQzZF4cpfghSa21HyoWYPsSw67knu3H/1piyiaiZlkCKyBmw/jn
	 kdB4V6ZuGZG0sZH8e6hfTuYeCXoaM6P+b/6ioDsG1kP/ELWDSh8+mJC8aXgGGr5y448U6oJjy/ii
	 DRbrFos4YSc6aJr6414WemmYsBvezadDMTFJxR6WR4yjxH/IfYrXiEcajuRW5cZtO8w2EZCRmawS
	 1T1BqywCkdsVKSfECy/X8GThLLtGq5Akd8SSmXT/6sx87WlVSrkpUx5fJJPqnh3EhVZmM19MFPX8
	 XAqipzFwvLbY9LCYf7e95SMlNAis/4qNWhf+ZQTnatbcarG+Tkbgom6FUs50sdJiViYVe/P2iqa3
	 2JTqZ54X2xLMHouvPR4/DxRWX+sVJ1rJiH+4GfCEACa7FSP3e3ECgFv6wEglNF8F02zSVBTGCNkp
	 Lytz2fCZ/rV9UvjSdj9V9gtJQemWI+pEVblf6WxOAwlqGKCsDHQqui/c/Y6gbLPlj4oXGLMcpzPV
	 sMDDGJZxcIdbqCX9pLQvBVxbJqtYTGDmJBEb8uwjJa7FvYxWWNEmOk1OoeyVKow2gLtj+xBuTS97
	 +C2VbLNDosMZBP7pt2igIe0vm3M4TdZG9nHk8z4FqPXWWwey7l9zsTxY3UvTw8LCII4qiZMYJeVS
	 HfC/5Zbq8KrDyOTI6/7cWtaaZ0NJL0ptd99ZQSG44Q8Q9ymC24k1OG/qHCrJLxGjgd68eNsxNLLA
	 sQ3C3nPx2JvIXWoMcBn945KnCIqszFrUmf1L0fbS2yVD0ZE01Pw+JgVP6uNld7uCTYQlU81RIG2e
	 Fi4L6Zi8zPzNdwd3B9G7vEKmcz6+isAMiY6a/DvSx19hAdlSRPU+2ve30mQ9FVI0ICkq+UUIKI7V
	 VT3ZL2aBffCuVhNuSSVGLJ3u4A23p16vwsbqky4b9MXTQam59aEov5leTnh+x53czL0oC70KzyS6
	 5shMR4F/R48uuepF+ebE6qqsw1JW3JyWVlZ9rIWWsbfmaNGPqZLqojJNRvgXA8fLPkPon1YcB592
	 UGr4Re6alFrmGrEZG+otnKfCFvhi3FiBKQPiA=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Zhentao Lin <173039613@qq.com>
To: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Cc: dmitry.baryshkov@oss.qualcomm.com,
	895761900@qq.com,
	dave.stevenson@raspberrypi.com,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	173039613@qq.com
Subject: [PATCH 0/6] Add support for the Freenove FNK0118C DSI panel
Date: Wed, 23 Dec 2026 10:29:39 +0800
X-OQ-MSGID: <20261223022940.266-1-173039613@qq.com>
X-Mailer: git-send-email 2.56.1.windows.1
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

The Freenove FNK0118C is a 7-inch 1024x600 MIPI-DSI touch panel based on
the EK79007 controller. An on-board MCU drives the panel supplies, reset
and backlight, and implements the same register map as the Waveshare DSI
TOUCH GPIO controller.

Patches 1-4 add the vendor prefix and support for the MCU in
gpio-waveshare-dsi. Patches 5-6 add the panel binding and driver; they
depend on patch 1 for the vendor prefix.

panel-lxd-m9189a also drives an EK79007 panel. This panel has its own
driver because it uses two data lanes instead of four, has separate vdd
and avdd supplies, has no standby GPIO, and is not sent the display on
command.

Testing: the same driver code was tested on a Raspberry Pi 5 running the
Raspberry Pi OS kernel 6.18.65+rpt-rpi-2712, with the modules built out of
tree: cold boot, reboot, power-off/power-on, display off/on, backlight,
touch and panel rotation. Two source changes were made after that test:
the rename to drm_of_get_panel_orientation() and a check for missing
match data in the GPIO driver. The series has not been run on a mainline
kernel.

On gpio/for-next (7744d7b5c), arm64 defconfig, both drivers build with
W=1 without warnings, and dt_binding_check passes for the changed
bindings.

AI assistance disclosure
(Documentation/process/generated-content.rst)

An AI coding assistant (Cursor agent) was used interactively to rework our
downstream driver after review on
https://github.com/raspberrypi/linux/pull/7870 (now continued in
https://github.com/raspberrypi/linux/pull/7900) and to prepare this series.
It drafted the Freenove match data and shutdown handler in
gpio-waveshare-dsi, rewrote the panel driver around the current DRM panel
helpers, drafted the DT binding changes and commit messages, and ported the
patches to this base. The display mode, init table and power sequencing
come from our earlier driver. As raised in review, the sleep-out delay was
reduced to 5 ms and display on was removed; display off was removed with
it. The hardware facts come from our schematic and MCU firmware. I have
reviewed and tested the changes and take responsibility for them.

SuhaylZhao (1):
  dt-bindings: Add freenove vendor prefix

Zhentao Lin (5):
  dt-bindings: gpio: waveshare,dsi-touch-gpio: Add Freenove panel MCU
  gpio: waveshare-dsi: Add support for the Freenove panel MCU
  gpio: waveshare-dsi: Power off the Freenove panel on shutdown
  dt-bindings: display: panel: Add Freenove EK79007 panel
  drm/panel: Add Freenove EK79007 panel driver

 .../panel/freenove,ek79007-7inch-c.yaml       |  70 +++++
 .../gpio/waveshare,dsi-touch-gpio.yaml        |   9 +-
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 MAINTAINERS                                   |   6 +
 drivers/gpio/Kconfig                          |   4 +-
 drivers/gpio/gpio-waveshare-dsi.c             | 116 +++++++--
 drivers/gpu/drm/panel/Kconfig                 |  10 +
 drivers/gpu/drm/panel/Makefile                |   1 +
 .../gpu/drm/panel/panel-freenove-ek79007.c    | 242 ++++++++++++++++++
 9 files changed, 433 insertions(+), 27 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/display/panel/freenove,ek79007-7inch-c.yaml
 create mode 100644 drivers/gpu/drm/panel/panel-freenove-ek79007.c


base-commit: 7744d7b5ca3e2db8d51101af766cf5dcffb75028
-- 
2.56.1.windows.1

