Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163224;
	b=pfo1oGghJpY3GinhtbNGWDmNHMlH7TEk/DvnOxxHB7VXvlNsJR36R8nH9nOZDUEbD11n
	 YEHwxufh3xBnSFshsoEZCxRG/8Ct/kEkE9bTyq3lKz9V24f6Mju3ZlHXCWhp9ICx9yiyj
	 McFsw83jxvZFFdav5cegn/1AzkCu0N5qjakUe9brlVDK75gUti/pVZ43vY6emcDEXyDQ/
	 GPnm1Ija8MYvqtsPezCneGHVnHbT9QTKcmFoKlWgfHjB8Q4sOD1Ttc+4uAC+QZuTrjQEY
	 4iIMas7yzmeofOMxnO4VbhEajSirwQZxfqVtbiFDPQPUm+7HAfyrVEGaGQvXrAnMEZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163224;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IA0wE6dUqe6qmz/roQcPOpRAYjkBonDQKhIsAGMzOVk=;
	b=09ExvUI5t7GtQ19sgJXcfqrtVO+IkE4PXKI7tMXTJpcHpwIny8wEJUkWlSa0BU/subF2
	 q3kh7OC0SuWwpg6UoC8G21iNk2o8cxnhxK8x1fIrOxMYiOoNMGpS/zlf8332PxFaC+pHg
	 VOLgjqv5xTmS0a+DBhoWMAw8/14Ut0eTnBW7me8pOwyk18upEvD54xzI0CXXWLks5FmxL
	 je9MwRpcaeKpjQJ48uQgHq4txjBSiuySwSumAfThBBeZ6Tmb3mcNs6PNSKAKgLorvRCJ3
	 xOXMzrc/cX4vOl6peNUtg0sxQlEZUPHU8BYobzZBd4o5Dnx+vtEh0rV3UEmQo5TVoCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=UiRtOL1f;
	arc=none smtp.remote-ip=43.163.128.43
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.43])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFDA606A31A;
	Fri, 25 Dec 2026 01:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FFDA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=UiRtOL1f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798163214; bh=IA0wE6dUqe6qmz/roQcPOpRAYjkBonDQKhIsAGMzOVk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UiRtOL1f8nsU8EwmJtOMLRrTNXT7MC+u/HNmqHWY6pBNVnlYBzLQpL9Gyv3xaGktI
	 dgc1wMNtdvZRUTtC/3fKV9DmTyrrUpFAvRQ49vzoLSBlJOabiDwWBbWsMkJ6nkyglX
	 bpU4u3lQAZCcuKsKenQ1hEkPHvBs8IMrEZs+t/p0=
Received: from DESKTOP-LIN ([240e:3ba:30cf:c1b0:f82e:11f1:afff:47eb])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id BAFADC21; Fri, 25 Dec 2026 09:46:47 +0800
X-QQ-mid: xmsmtpt1798163210t69re605e
Message-ID: <tencent_49BD7960DC94E7590A3D93B7637850EBBF0A@qq.com>
X-QQ-XMAILINFO: NnVZKku05JqLb8ujuSRH9KLmyAUSU6jIDyrjF4x9eWVcdEokGVL41uc8qHtQ8b
	 Z1tIa9JKnmJbCxqRc6Pz3xjL5HkhjvIqkRknFYnI9BVyTSpZrbPK3MI/HmxOEjI8evZXOPdqGLX6
	 /yHjvzn3p3N557nIXgSIn2KHZTHhYxJHFXkJVxeSFYBO/eELyBu6XKJA8r7M1t8rHqariho2XSEp
	 9q8fWMd5IYyRb7O4AAfTGHQLR9JvAzb/zwvTsNHn812GuoiRGfVgeEzXuPaOuRGr4Ur81lyfIawi
	 oiruRKvGCWTcMJpwop5OGKfPG3T9YVMq/DUq/FV5O6kvQSqp47mYj/KckRYg4AKOvOl7JkBYlLOi
	 A0KwF6yHcHW+bTLvkFVH1KgLiAeNAMVDT6V82OB8vbkn6VxexU6Y7I36GtfZIfu+BGrGWUzevL9R
	 wSsPbaR/5ELXG/s1Tsf+xfYlwvDevKeyDbwrD4kXmUC2Gd6RzQR8QTXXgMbx1f7p2wNAvLw4584y
	 WGrR/AySELVdiTgoclTSRL4KKmgHEXbGQbAefP9XYTVQUs17VOmF2WaRJhaSlv/FI3J9STcBDg1L
	 MN+W0H3K4u1lN7H3nK9921e2JLIMNyPIg2D3TPk8Gbiqmc5234Z1xnOLJqTga4JC/XgEUEY92L5N
	 dHb/0O4P50gPF5uRzFz6fEsP/MznvUsuUc28j4r4GEh9ITe9iIJ6LsP8FaIJx57V54pwDy3JXAx9
	 E5CHbVw2SycHjssOP0XQlAxYYzq4SCT14d/z4eQ5WdXR0h4XhmFNxz9VSXEhLVlYXVGME7XLmLU1
	 O0YPPcIaisiHi8DbJ+q11R7KW8vLB8Xwmjom8fZ8I309x409RAy/fLTEBhkaJQqxzGmmQFzoso4A
	 sVvG6oCEVPqIq6gsoAMUvoETnZ5NbpBFQRz3oneDYJQI9LQuN4m42YheyEnJ2GPNgd1SJThK5R1n
	 UlPJFu/gDvI2P8RkWtPt2iVegLfKBPi9E7AR2IDhFZb43Ustr+1lkM+nz90GERFD5NNohn2CPbMu
	 Hktwx2RIq1/lUP/BdcR7t2nnnHt0aIK99ucjZDt38tkxOdZ9yrAqiiWuvxE1/HVX/tSkxHkMnZ2p
	 c7fJjVMAEeDrXDoiXFXULim9+nvC2ejhtm60SdwOfBjA6k12tvgQSfolNlcxT5QHPrdXt2WAu1X/
	 CU7oXC5G8FlgxUbpzNlM5GQJqujqXi59ZnI/YU/D6I46ZH1fl97zQIzurX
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
Subject: [PATCH v2 2/6] dt-bindings: gpio: waveshare,dsi-touch-gpio: Add Freenove panel MCU
Date: Fri, 25 Dec 2026 09:46:24 +0800
X-OQ-MSGID: <20261225014629.197-2-173039613@qq.com>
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
index 091e1fffc..7423094c5 100644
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
+      - freenove,fnk0118c
+      - waveshare,dsi-touch-gpio
 
   reg:
     maxItems: 1
-- 
2.56.1.windows.1

