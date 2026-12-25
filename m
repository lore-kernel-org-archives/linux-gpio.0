Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163252;
	b=ZXMl/uFcmliCOy/l+MiyJ7Rko+YohiHZnmXZL71LeViiAuPBL9NDUZ1uX8X4ZbztkUus
	 e3FO986fzDApoT4cyBJMbbfNlwzz8AqT5Rswls3G3ZFtbBfUXJ02S9AVrtpL23/2kIBoL
	 oh2iVkYDc9X+rt2NP7LdORmdJh1dNfrf2uBDLJNh5w6DajiN1qUnJzegdOpRLsSdgo2cu
	 2OqzsOsT4B/IwBtgpUtgMotp6TAJ9GHv3J/IfLx843mQjgToXHXz42TTLTrpm1VcJm8Ii
	 speTu63Ob9GY0iJdx0ZWCri/Z1tnhz9ny/2B+mOolI5THbRT2JnLmGkCs+tmgxuc9Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163252;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mi5ut6RWu7pLVYCYdzXGECIRaf5xVFgO/AApeNRJOqQ=;
	b=LsA4hQValzg4JTOXSJwffEj2V2Gob+WD9O821A8p/qVNllnq+DW3zou6OiVHwEf59i3L
	 uXsUPIhebxLR/AXiZukO02CVRMKVPDre54wYr8U+V4dMR3gweynovpWEH8+UHRIFbCwo2
	 SBFx8V8M++E6ZXocEtUq61AFZ08+i1UdleSqpEVhvTDhWsYBkJ1gyFixU5Jd1aC0CwxfA
	 joomzYTHHDlhK8ZocepAdQxNqfE2mNjEpJiRp5jioA/DU1nRwEYoradxCMo9vpi1YzDs+
	 5EoLa4g/kDWCon7l27XOBCmyo//jASXDw5OA/cmhpAdCJcnxmloNEv00QfxX92n0QiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=GXtmG5nW;
	arc=none smtp.remote-ip=203.205.221.202
Received: from out203-205-221-202.mail.qq.com (out203-205-221-202.mail.qq.com [203.205.221.202])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA256606A31A;
	Fri, 25 Dec 2026 01:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA256606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=GXtmG5nW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798163223; bh=Mi5ut6RWu7pLVYCYdzXGECIRaf5xVFgO/AApeNRJOqQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GXtmG5nWStve5AavvUIC9M1WAAHcHs+3/t5Idp5spqm16Ze3WHtV6JqCMJHeoK/DR
	 CF5o6qjwg+3/QnWPmb1Nlbdl6W/rFAj2uZ+cvJtH1Qc1JfLG/7WCmXsy0Vmu82B3dd
	 1Hfnj5GsWDTM7/gvi2g3LKpXL/K023iGOmi4j58M=
Received: from DESKTOP-LIN ([240e:3ba:30cf:c1b0:f82e:11f1:afff:47eb])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id BAFADC21; Fri, 25 Dec 2026 09:46:47 +0800
X-QQ-mid: xmsmtpt1798163219t258uhx9e
Message-ID: <tencent_925DC0435B5FEAAD0E23B57CD4B2F9D9AD05@qq.com>
X-QQ-XMAILINFO: NXA7szr/eDh1DbWvTCLMQeHmQbKzOqB0RUTd9M+nZ2pBKNMxFSY9VRTZ/J9AR0
	 +TwLR0n+AHD88gh+JYWcHzW6LtLvVXJqdeSA4fxIiO4Etwdi1FWHAiddCP9kgt4dmeuyyeVQ6Fuu
	 VQnUu4QOxQXd4oLxcI7AXg8Oa85JlV6/EiuBlQiP5yLTaHkbTMX7e0gO6/N3/BsDoqghsFODprBn
	 fvmaT9jaN2azO0rM/3HF3f5BcynSR5AWv5zKEfOPlI+z82mp+MuICZddExDRRXhR3OLmudLZ57Ea
	 OuufT/EkBMyQpsnEf1EpihHVH2IwbEvrc/QiWG3kEUUjPblKV+UKbs3UmhyB+uz6/vKg9rdDjTwW
	 n3dETr5ZtsfN5aSSH4sWKXtcsXkdf/zOOy3rG2MVF/ctmji7e6fj51noCH7k38btjQ/OTPqlqoTx
	 t0LYwdLS/oZBJ0UzE3GIEQmVPeJxzqsjx40/4adQt6z5M793kbSGVZXz8s5DBWa0O53UQp/s5ykE
	 bRhxYw6liM6+0LVNPsVpqsl24Pnv3LfWpocqMuGG/NLXlFNFpgbmnyMnfTJjkN2O6AItNyke9V+q
	 I9tL3DeGVaAdDn+3en2FHFS7qfNr53OZGiEmTa9j1sch/fS2w4PZKrXKKR9y1wiCfAP9bi/0hD0a
	 viIOdhFgC/BvqeItM4HMG2gb1UqdLb5ef0qfqyxwfqvXDae08a2UdV1AQEi+LqcuYKFtLcyngoBQ
	 Q+FkxgN0o+b+0Ij34nWnAAUitwxKpFAnZhIPMPyI7yEJ1ZUX5rwk35lDVLeZQcUYlu0CQDiSRo4a
	 XE+Dj9en1+NbtnjAmedddeTJPvjgW4p2JM2+tvKjaKDhCrMqrKn/a3Em4RtNYpxqHJ6Tc7Cdyw0+
	 szk0Bu6sCzsGG1sCHEPhvjWcr+M0/CUzdth29n+Zaa5oUZ7HcPO4hMSXEASG5JCcxhzPXBBv+XWm
	 Abddx5D/8r0x36hV2vTC936XVsLvjgh2z9jc/gU/DJrDA5rsLs0WyOBKeRF8Qipj7zw904UVIKMA
	 KQTY6xdzJV1WE74wx1MXmcXW9FlYFl3VakxIYJ0J0EyVv0zjMs12gQA5vVnPpy1wsHRBaNEKL7OD
	 GfHe1cD0M7ENxAGTKlcqZwSgMTQ0nlgrx1WOqtcaQ+kN4QERBzbs5H0wTO7rT+Qz+IWKDc9dyYAV
	 0L5l0PkRSxh2Rw39vhCZJP92Xc4wvwBiXSjwuA2zSjDjp9BcqdlTEQq0ei
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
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
Subject: [PATCH v2 5/6] dt-bindings: display: panel: Add Freenove EK79007 panel
Date: Fri, 25 Dec 2026 09:46:27 +0800
X-OQ-MSGID: <20261225014629.197-5-173039613@qq.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <tencent_DE2C9B9ED1DA7F3C68F4DDDFD630CCCAD909@qq.com>
References: <tencent_DE2C9B9ED1DA7F3C68F4DDDFD630CCCAD909@qq.com>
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

Document the Freenove FNK0118C panel, a 7-inch 1024x600 panel based on
the EK79007 controller. The panel is powered from two supplies and reset
through a GPIO provided by the on-board MCU.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Co-developed-by: SuhaylZhao <895761900@qq.com>
Signed-off-by: SuhaylZhao <895761900@qq.com>
Signed-off-by: Zhentao Lin <173039613@qq.com>
---
 .../panel/freenove,ek79007-7inch-c.yaml       | 70 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 75 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/panel/freenove,ek79007-7inch-c.yaml

diff --git a/Documentation/devicetree/bindings/display/panel/freenove,ek79007-7inch-c.yaml b/Documentation/devicetree/bindings/display/panel/freenove,ek79007-7inch-c.yaml
new file mode 100644
index 000000000..a584c3e7a
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/freenove,ek79007-7inch-c.yaml
@@ -0,0 +1,70 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/panel/freenove,ek79007-7inch-c.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Freenove FNK0118C 7-inch 1024x600 DSI panel (EK79007)
+
+maintainers:
+  - Zhentao Lin <173039613@qq.com>
+
+description:
+  The Freenove FNK0118C is a 7-inch 1024x600 panel based on the EK79007
+  controller, connected through a 2-lane MIPI DSI link in video mode.
+
+allOf:
+  - $ref: panel-common.yaml#
+
+properties:
+  compatible:
+    const: freenove,ek79007-7inch-c
+
+  reg:
+    maxItems: 1
+
+  vdd-supply:
+    description: 3.3V logic supply of the panel
+
+  avdd-supply:
+    description: Analog supply generating AVDD, VGH, VGL and VCOM
+
+  reset-gpios: true
+  backlight: true
+  rotation: true
+  port: true
+
+required:
+  - compatible
+  - reg
+  - vdd-supply
+  - avdd-supply
+  - reset-gpios
+  - port
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    dsi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel@0 {
+            compatible = "freenove,ek79007-7inch-c";
+            reg = <0>;
+            vdd-supply = <&panel_vdd>;
+            avdd-supply = <&panel_avdd>;
+            reset-gpios = <&panel_mcu 1 GPIO_ACTIVE_LOW>;
+            backlight = <&panel_mcu>;
+
+            port {
+                panel_in: endpoint {
+                    remote-endpoint = <&dsi_out>;
+                };
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index ebe2983ea..ac0dcfbde 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8336,6 +8336,11 @@ F:	include/linux/aperture.h
 F:	include/linux/sysfb.h
 F:	include/video/nomodeset.h
 
+DRM DRIVER FOR FREENOVE EK79007 PANELS
+M:	Zhentao Lin <173039613@qq.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/display/panel/freenove,ek79007-7inch-c.yaml
+
 DRM DRIVER FOR GENERIC EDP PANELS
 R:	Douglas Anderson <dianders@chromium.org>
 F:	Documentation/devicetree/bindings/display/panel/panel-edp.yaml
-- 
2.56.1.windows.1

