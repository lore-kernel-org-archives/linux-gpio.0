Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163098;
	b=rBAGrT5HD7x4IIVCV0RFFGVJzQ9qot4aTU0Brps5Eswg+DiGyHRfQLRiJMefEA/W0epu
	 W9RpC9YXdskSYhRlWewHVdUhGCLVWZfb8d+/OnQimKk07oA4CUDSYJNjoM7z/JlMU/eiw
	 J16Vb3JrGRymWwU1kL+cQphp9oRGgDOcbcvF1/wMIdZnbD9yUA5W5aS1wj4b921cf94up
	 NuGGmVtNT8ZsQ5ijGxEAQaM/20tytLsqwNqBvHJ8Li84ud8sjYXx6oOLyq006cVq0umvg
	 0x0TVafRcESYv5bYJh7DemN7MFkyJDgDwJhizF4ZR7VgBBQ35hLOTIqCZvOZYSVAbHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163098;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=D5fF4NkpqOTCrF8gC7K7SCGPBGPXe2tX1txGcNiAy2Y=;
	b=pZBwh/eEW+8Bb+D0QsDWT7olAjPIw3CQDGIA+dEVDx29VOdJf4+28e8PPyYSMG5mg8wt
	 6W6QaCnGpmW0C+UPcYG6YtBats9f0i2gVSnUnck1qMsVk3R8C5fyiOvIn8tewUZ5kKn7U
	 h1VIxh3Aekw1W0pfPWfzL3rexdVUE9ykB4zmGPxLDDQnqvtlJ+e7r+nnPKb1fzfQD6ltk
	 +44hAjf+bCT3NcSgdx5yvlideoOVPc4L3Nhmx0UnVqdg+u9nGcxTHckpgSPDAd1Loo2A3
	 rmc1QQXmzS0rAaapFWErIvZdWat+gALh9tpcnX2gKpvWoxSE86yqD7TMu6r3flmLoHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="S/vQUDwe";
	arc=none smtp.remote-ip=43.163.128.48
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47DD606A31A;
	Fri, 25 Dec 2026 01:44:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C47DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=S/vQUDwe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798163087; bh=D5fF4NkpqOTCrF8gC7K7SCGPBGPXe2tX1txGcNiAy2Y=;
	h=From:To:Cc:Subject:Date;
	b=S/vQUDwe5dlCL0aI3g2pyIPd63QtzbWtVU6c2tDKaXcVQUxkkL+AGMNtCqkO+PQJK
	 673aGUL+qxbT/0Kb2EHhoHxZkJjxhLLezKApeyzaIHd8XusznIHJPBo0/+T4NDXE4+
	 4qiXE6odhRgq51avIwvQGC38gUMHAK2ThyEAfr/Y=
Received: from DESKTOP-LIN ([240e:3ba:30cf:c1b0:f82e:11f1:afff:47eb])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id B2BA0C8B; Fri, 25 Dec 2026 09:44:43 +0800
X-QQ-mid: xmsmtpt1798163083tfqlsk8jz
Message-ID: <tencent_DE2C9B9ED1DA7F3C68F4DDDFD630CCCAD909@qq.com>
X-QQ-XMAILINFO: N4UdDbI9DICHkm1dn6L54/mEo8Ymlc5f8j3qeZQMZswX42SUX8P3wVjVb77I4c
	 Twe7yD7MfqU5csOhEvlaEZIr10sxViI3xp+EEiFIJTg2XnTHLUitprU7D3yR7pd/HZIO9Hhe8cjJ
	 YK2oNHiWlhhyoubxyLddIntpOkEX6+FroCZ8Wai/XFRN9XJLfzvLt85VBqoplP4id/trPObF8SWU
	 e5IuJHAzoixL75XNxI0t/c+hCu41Anw4VTBTL7Jt8XXEt7RcGH9iOzykXWVe0byU40eoLM57tksO
	 Cy1PqR+fP4OZZB15JeRJQEe8cmFuAkBvGKjDSiJW5CvrhnkLPiNVxwP6NVogwhWx58LjBDJ0otHo
	 BWZnXOCC/qzUj2XHtOJfCo+lOfzQA0K50VEgnvs4rJX8670ctDrxGlfgv6s2fwwSTRugsv86nXvQ
	 aoLXBm+MBbcDpI17JaSwHAcOPsv5iAALgNBQ05SItTnr29Dtc17HWyQzeXoyv/UVVdbNNVqfy+Af
	 KzXlDmTDrb95geJFtqb4Q+utlrX53zyH4eeV7RV9gVNidd4MPwVp+mRDEiTwUVyQ60ugUmPhhA8y
	 4Vk+zFCekIi7pyHh7IzSQStkJOhNB4GafvGfFidWfokFuajoqMcza1VNhqD78MBDiVkPm1hXz1Nm
	 /49PAL3b+Ktl5Vj9F87xxlNRS4fhtk70BYH7P7HqDkM5sFy+A4J+3mEV1X3deS3bxv4tEok6eCrl
	 sdxBpsFsPsi7i80m8q2AMzbKuMJql3Fw3gkSlPhVswAQc9ez+TkXFLVVu0yBbeB+m1KqpYww+swn
	 3nJphHctae0c5eN9zjJIX8M1hFOEcpFQsNpzisl0su16bRFu0AEToAt2b8tAd6kREBqavgAKqF51
	 ppPSbfEsk9fOR/i8XgYNebC6eHKhaRfAwLbFxLfXUmeoeGNti0OxVEUbBCxpgueyCelmnTl0N5dv
	 kitcDP9RG2rT8/nfA3hV0yZ/NLfN3SDihG8rp3/lrCa4qxMrvDM4Y0GgTlKW5L5az75pXwieU44I
	 IQGZuv9apUmC5JccLHbikGjCZBsJND96qm7FDbtAA5WeR/tdF0ft0WfUN4oycWntKfeiI+uIZxWJ
	 74rIuV286kWGmM4lp7CDHkNjT4ruMtn7YEy6aQPlE3aX5M9sVL+Cq//tFifYZCQVjNqZzCN62hQa
	 HKwWaUqokjZsSrj/VdO1HTmPSs5OEgdNC426EHv+tydhURbQ==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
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
Subject: [PATCH v2 0/6] Add support for the Freenove FNK0118C DSI panel
Date: Fri, 25 Dec 2026 09:44:39 +0800
X-OQ-MSGID: <20261225014440.2038-1-173039613@qq.com>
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

Changes in v2:
- Expand the vendor prefix commit message to name Freenove and
  https://www.freenove.com.
- Rename the MCU compatible from freenove,panel-mcu to freenove,fnk0118c.
- Add an I2C ID table and use i2c_get_match_data(), so devices created
  without firmware description still probe.
- Mark all registers of the Freenove MCU as unreadable, so that regmap
  debugfs does not issue repeated-start reads.
- Use drm_connector_helper_get_modes_fixed() and report orientation only
  through .get_orientation.
- Use mipi_dsi_msleep() after sleep-in.
- Add GPIOLIB and DRM_KMS_HELPER to the panel Kconfig dependencies.
- Use devm_drm_panel_add() and devm_mipi_dsi_attach().
- Add Co-developed-by for SuhaylZhao on the panel binding and driver.
- Collect the Reviewed-by tag on the panel binding.

v1: https://lore.kernel.org/all/tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com/

Testing: the same driver code was tested on a Raspberry Pi 5 running the
Raspberry Pi OS kernel 6.18.65+rpt-rpi-2712, with the modules built out of
tree: cold boot, reboot, power-off/power-on, display off/on, backlight,
touch and panel rotation. After the compatible rename to
freenove,fnk0118c, display and touch were checked again on the same
setup. The series has not been run on a mainline kernel.

On gpio/for-next (7744d7b5c), both drivers build with W=1 without
warnings, and dt_binding_check passes for the changed bindings.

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

 .../panel/freenove,ek79007-7inch-c.yaml       |  70 ++++++
 .../gpio/waveshare,dsi-touch-gpio.yaml        |   9 +-
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 MAINTAINERS                                   |   6 +
 drivers/gpio/Kconfig                          |   4 +-
 drivers/gpio/gpio-waveshare-dsi.c             | 147 ++++++++++--
 drivers/gpu/drm/panel/Kconfig                 |  12 +
 drivers/gpu/drm/panel/Makefile                |   1 +
 .../gpu/drm/panel/panel-freenove-ek79007.c    | 217 ++++++++++++++++++
 9 files changed, 440 insertions(+), 28 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/display/panel/freenove,ek79007-7inch-c.yaml
 create mode 100644 drivers/gpu/drm/panel/panel-freenove-ek79007.c


base-commit: 7744d7b5ca3e2db8d51101af766cf5dcffb75028
-- 
2.56.1.windows.1

