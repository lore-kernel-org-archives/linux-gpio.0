Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993098;
	b=sAgSdLV4erUi+F2sXXo5K9UWXFXAU92whGluBGiYRcExhYCQy6ncU6f6hnhxRj/tM9EC
	 DUnkTn/xAOzVNHtsLkUzUJHfTe4nt/GSLdMND8l5yOFJ+9vwHj5opQMQTR8zMcwdBqM8s
	 7o4M1cMOOnVK+EykZtkmyt/ozgl8iGcF5Q3Wmw1jCp77QzYJ2KNz0HW6dZj/2FIWnYHoe
	 /AvcPG6hmv6W1SJ1DxONPPsNCkAWR2Gosg3DQzBn/ccRPgHrhAirdQFSl3AEL15dQcj/B
	 II5ZeQdGHU3GkD8GnI0BUUVS60/WgvQ6Yyg3nyZ76zhIYlI1YFg+pA59HQaEOph2Ehg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993098;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KCdPBgAFXoVVCbQWq52UIg6EZzhzjIpaDUd1p5zvQgA=;
	b=olvVNcpYZghUYeI1NL27msSCgePnLi2HC4s4AfjwuD9sD7/FStXpj7er4XKrMm+smfTW
	 U6D2s8+zd6MzaQJZoVZXPlUrRy7XhbNbUsbehmJ3UHdA46LWouXTDT6ASg6ICrNKITddm
	 RyJe0YOwKGuDryzCn/WR9HnoQWv487sf95z498m85frfqaWfPXzeShcQbaMDG83I4wAtp
	 a+8EcIcOU779WxxePKS2C99eZkvZYfu6eTXkCjFFYD0X3w0wiLQGV9AxOkfHlfQT+MEdG
	 E+x7t0YfWPQiYYDJ8GZI9u0fGk/8I3eO77dTB0rL5TxKtPJAfvKYEPqE/HLCwx8pXLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=yEVU1Er1;
	arc=none smtp.remote-ip=162.62.58.216
Received: from out162-62-58-216.mail.qq.com (out162-62-58-216.mail.qq.com [162.62.58.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 490F5606A333;
	Wed, 23 Dec 2026 02:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 490F5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=yEVU1Er1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797993092; bh=KCdPBgAFXoVVCbQWq52UIg6EZzhzjIpaDUd1p5zvQgA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yEVU1Er1Kk1ypEfT7O3rUwLwC1BJypkM+55TQIwWUakzsPr3aV9u3PtDq5aiO9iMm
	 C8eZC2Yvs5A4Iy+/RutMzJlCI2J2wEaQkxQhA95OnJBF0yDrTj0bHW8XHECrxOg/y3
	 N2FJ+vwtRyXH/M4tyvzf0o3IkoIB15j4FYH6UewI=
Received: from DESKTOP-LIN ([240e:3ba:30cf:4f60:600b:bb6a:ad05:c327])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 7D98BAF9; Wed, 23 Dec 2026 10:31:25 +0800
X-QQ-mid: xmsmtpt1797993088tesnyo5da
Message-ID: <tencent_7A8CC8724B4BBD67F5765D0F6E7DA0B75307@qq.com>
X-QQ-XMAILINFO: M0bMxVTxTjSYMOEHR5HPEWYznnU5v1QuG/Ls5B8shOyimVEv5T0Ub05ct4qKH0
	 3Pk+M9mRlaoIqj+CFfeBZtgiErIjVRCTz3GXGxNdksz40yXCE3ahBzS7mj8ZRd5TWizCOTIkHwPm
	 6blDIOqkMclnA/HdxUR5sanRPSOcpvikRVwXPO6uC4lLrH54PqJR8ROtLSUT4QlPTBH2aFZOkv58
	 fDKkEDHVE3Xjo45cBh43kGgn2G2YKynFgE6+sOKkYpAV6z3QBU/KzF5rdWV8S9Or+NU/zp8MQKy/
	 CoebF8YaLkylISQ/3AX6PP4nvj/qjuaWzskFEXFkKrprXX9tOoa/kdrE51d1hxWrgws/IFrXfKeN
	 ken5SaTcGfpDHGQxsVAWWvcqqpabrgg7jabYeEhD4PitquoRJEL2eKAC285pLSiXFZyxnGYeZkPY
	 DOvHFYuC0j6Qf49Ig7lwya6UbBvqezWd6KvPlP24+LMz11S1ceYbbY6nF++ZJPANgpiIaWEOfWYi
	 c/Wvfen2ANHj45ZryMbzTwVE6oDAI5ua+Jrf+sK7XPgAPU3fxur1WzFFbJN3xwJMVDTl8E0LQp4R
	 XaH/yW3OGhttuGEhmOY0jVrccXZFuOsuqTTrMYda3exVsZ768gO1JIFRKVp8gIJR5r1qDyL1okd8
	 tETFxjZWBcM4NW4vEUzd7aumcEHiH+wj3mpI1sSuenEiuDsEMhFaEyPil7UJJP74/rqV/QCmzpDP
	 1STJEDLsaPJCVw0NwTBYhEHruqEmN/bge6q1oloz8EbHPKdOkW0rqP5aVkCDXEusH085Q60Xnpef
	 ssdRFvGypgUW9UJgd1SZtk0yQ29G+GEsevw9Q7BOB6em4OzgHHmWJaC94Blm6dPC2f3d+EPuM7VK
	 FjSLuVRqvvEmds761dxU1rBK/+mvDJgU5q3pT+lFbm2YIbqwNZZ4VCgZPjWGGOMHOnndIeOeln4E
	 m0zqEw5nd63y62Wrr+l8snAmEUbZT5AToQu2bcXB6KFbDeVkxDAdhHvxW/T5oYa3CS1PYB8wvJnt
	 7Ms91WrosygzYm++P1Nn/wsgbr5bvRqh0XJjrgfiAF1jqoCp/jRdf3uNkbQYQ+UBCuhd8SWMX3pQ
	 oaixM8icOEtqaYwlH90KMmHJQ5pBaxE6TLV8D5zf6IpQnu2d8hEJYQHDXTYOaOdAViL+yxYkMkXg
	 BPLvFRs9V731Z8/NBDM36ehCzboVjPxA59pQ2GI0uIS520d+B+x0dsMxhy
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
Subject: [PATCH 2/6] dt-bindings: gpio: waveshare,dsi-touch-gpio: Add Freenove panel MCU
Date: Wed, 23 Dec 2026 10:31:01 +0800
X-OQ-MSGID: <20261223023105.694-2-173039613@qq.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
References: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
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

The MCU on the Freenove FNK0118C DSI panel implements the same register
map as the Waveshare DSI TOUCH GPIO controller: a 16-bit output mask in
registers 0x94/0x95 and a backlight PWM duty cycle in register 0x96.
Document its compatible string.

It is not listed with waveshare,dsi-touch-gpio as a fallback because its
I2C protocol differs: it does not support repeated-start reads and needs
at least 1 ms between transfers.

Signed-off-by: Zhentao Lin <173039613@qq.com>
---
 .../bindings/gpio/waveshare,dsi-touch-gpio.yaml          | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/gpio/waveshare,dsi-touch-gpio.yaml b/Documentation/devicetree/bindings/gpio/waveshare,dsi-touch-gpio.yaml
index 091e1fffc..bd57d5f99 100644
--- a/Documentation/devicetree/bindings/gpio/waveshare,dsi-touch-gpio.yaml
+++ b/Documentation/devicetree/bindings/gpio/waveshare,dsi-touch-gpio.yaml
@@ -4,18 +4,21 @@
 $id: http://devicetree.org/schemas/gpio/waveshare,dsi-touch-gpio.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Waveshare GPIO controller on DSI TOUCH panels
+title: Waveshare and compatible GPIO controllers on DSI touch panels
 
 maintainers:
   - Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
 
 description:
   Waveshare DSI TOUCH panel kits contain separate GPIO controller for toggling
-  power supplies and panel / touchscreen resets.
+  power supplies and panel / touchscreen resets. The Freenove FNK0118C panel
+  uses an MCU implementing the same register map.
 
 properties:
   compatible:
-    const: waveshare,dsi-touch-gpio
+    enum:
+      - freenove,panel-mcu
+      - waveshare,dsi-touch-gpio
 
   reg:
     maxItems: 1
-- 
2.56.1.windows.1

