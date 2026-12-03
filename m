Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280420;
	b=jUWwWRwik+duWH7036+Exo+D6+S1NXSFSQapD4c7CFjk0870qOJlYPFpr3lXzO7VABze
	 sNyjy24ECqT4+JMKNuujk5O2mdvSF0x1gNAw2xkrmaj3GIWYxE/P7izY/0Xqauko2nNfK
	 umBDPCtXGAt/ZHS7DFxXpTWzpdjJnWCFhXHBdINA8w+sU5kA2Y9Ldw7FXHXcTQiNqfIzB
	 kym7jOMXYkwqs4JrIuJOddQzzj9w0pb8JGdf+8RRBFuqVOVHj8VKhg+XBbRmT1116nLB+
	 9A1YHdoVjEc4FcpD91m1FOwmIVbhmUgHCvL1WWIrtLbc5Ut3prSXMXd+j7ZwLB1uQIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=FqRiRS7IiOfs//4EoXsgh2DNdhOSvxsjxexPH0c/Z74=;
	b=mm6Mjk0xw86H77mk36SCjAPVQ6O1fvYfX5QqAmcxVfsltpDhyFMiydCo/jtpYTDhXtwp
	 SPlSB16bfjDb8oBkm7DGiweenJzhYSB899/oCSJthTF1LSC6A7T3mAbrA0CRLRj6p7foD
	 TQmaUCEXw4tZaIfB8bWHCZgv26S6JMfGoSJF715RNDSOKDhAx+1nD+AINBroJtXQ86H0R
	 8VQGSsBASXVuS6ej4JCV8a4HIlWiiCFDCWeUTshY1AdK4wK0CLy/CHjatq6ysw/wd/FFB
	 tTrODnGxEbQhSIETqiu21CncrNoaUYoj1OqMMXzK1h8ACf2OFz8IHMzlQH46Mn9usxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D/weiiWx";
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F586606A32F
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 06:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F586606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D/weiiWx
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so8874861a91.0
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 22:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280419; x=1796885219; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FqRiRS7IiOfs//4EoXsgh2DNdhOSvxsjxexPH0c/Z74=;
        b=D/weiiWxjMvlascatZWaZfzWaLfOwTKBiEErowmraXwgv2Dk6vKbqeRS/2hoOAe+ON
         L9ym/oHUhUZ/h/erFUrfsn47WgLPXLVgVk4ZgxWFrhfLnqvI3eVfEv1Kuwsw36+0HKXs
         d3UH9ES8AwTKlfAoFJ7TDG0oDcE2y3RIwniuiuoA1Dy2i1plw58VjEb7JFQ1Kx6mWpP7
         W0fMnRKU21hgG2A5SqrHlkcbvXiRnx+/anO5A070PNk1haSSOi+VBUZMAA4wMMK6N3Xc
         AS8OZBYssST0WJ1XnEUjxF7/GaGh0K58rBZDe0WpfDIhHVPZiZjN5Hr4Et0Rn2thD3rc
         X/rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280419; x=1796885219;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FqRiRS7IiOfs//4EoXsgh2DNdhOSvxsjxexPH0c/Z74=;
        b=ZIzNLfmh5VnE+p8NXRJIhDsC3d5azr2LT4u9Ck10PBl22ag+Ln0BAvBAjrDUhgvBbH
         X5F9oWexrhMcX2wx8RHrIzDh5P8u46QmtiWOY8+DY/zVrfkg3cw/0p8PIH6JeOVs++Gc
         8N5/q7qJJkZWVnLTpP2QSQ/pFhqenweaVzeWUXUDcVQj7tSB5ZtqKyh5HorunJKccWaf
         HWsAXBMk2hREbVNOjUbr3oBQGzncCuQY+Av9Zu+kL9usKOlw6DrU9qXor5ETd58IyVMQ
         zwYyHs+nrsapkjYhd1sTh3+DbGU6RPiOCzL8ktbRjYhxc+xnhWWsTsRALQnj4NyuftPy
         dOIQ==
X-Forwarded-Encrypted: i=1; AL+hErH+KOmiPMgEG4/kKGIf2QyK1MyhhwApOBlGLfdIMHcQGooIpkFw/iUh3EFFCSjvV6LfNBwwaLgLSRlj@vger.kernel.org
X-Gm-Message-State: APuU4Z8V6mB6R0QYhadfc3UBQ+APjH9uUWjxEXWrI8y2PK0DkVFP6Bv3
	GQfUkVrutXyycNA3kpm27tdPhfinJ0nrc7f2FNP9iFmjTOnq/gs/OAj9
X-Gm-Gg: AZFdTZf/ZVo14uQ7OVcGODUtf718vUeC83F4UDlJ+hUE4rXsiDMmxQFSEDUCDLgXezi
	DAWyHBlwzzwRIiXkPX7EMIiHTt+lH04yu8E+nwjUafXIOmuMq4KLL8UXBW1X4OyNkodEaPxuKXW
	31Zz1g/o9Q2T/DZyNQhyQXoKkJtTDDHGXADtjooHH/Ko0I1ZnFgp6uVHn0Wch97kXkDSURAAJdM
	RjkYOvgCQwIU8OuaQRWea2q3oe8zwFSomHG+wPx2Dn2n5w0MuvCeS0PuqXHK1sMNs6N+Ap1dKq+
	cihZO82p33zKs3rQ2KOekkTiwjgF/PDiz0cS8zAmBMllPMEXnaE1PNOJdMKIKpbcNKLc5Yzzzz7
	qp52u1SmcLPIMOwt5VXUTkys+WIDBcHq+dioeEjfDprZxW7Euft9K1FxsI70ldKsvNj0eKXib0a
	Wx67h19fr5nZCfNATai/TzF7BhvYb+xgG3i8Cam8LkWkZZowLczsaCccdd8vUi32/XxRJUuTK40
	vyqZjISLDSKO6pl31phSqpcJZg7ZORUs8wk+WPP3qy7c9LjHxtOg2d6RxBmCJ0L8f+wGi4eIv3Q
	Mh9o9XlKkbZUVN0s6PewFvrwzvXGlsXrAu6CDV0nXDoBvfnGMbBpccwFS5yVPSFxV80BGxv2k8e
	kDh0uUJFSDhhHK6GG
X-Received: by 2002:a17:90b:3c11:b0:3b4:1336:4f6b with SMTP id 98e67ed59e1d1-3b41c905a49mr43640783a91.33.1796280418824;
        Wed, 02 Dec 2026 22:46:58 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c799ced0sm2761147a91.15.2026.12.02.22.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:46:57 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 02 Dec 2026 22:45:50 -0800
Subject: [PATCH 5/6] gpio: wm831x: Fix firmware node reference count
 underflow
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-gpio-arizona-fwnode-fix-v1-5-3899179bf9d1@gmail.com>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
In-Reply-To: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, 
 Stephen Boyd <swboyd@chromium.org>
Cc: patches@opensource.cirrus.com, linux-gpio@vger.kernel.org, 
 chrome-platform@lists.linux.dev, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

wm831x_gpio_probe() attaches the parent MFD device's firmware node to
the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() drops a firmware node
reference and removes any attached software node, underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Pass the parent device's firmware node directly via gpio_chip.fwnode
while keeping the platform device as the GPIO chip parent. This avoids
mutating the registered platform device during probe, preventing
re-probe reference leaks and platform_device_set_fwnode() warnings on
software or secondary nodes while remaining backportable to older stable
kernels.

Fixes: 6dbe6c07f94f ("gpio: Propagate firmware node from a parent device")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/gpio/gpio-wm831x.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-wm831x.c b/drivers/gpio/gpio-wm831x.c
index 8bc406510a0a..730a2c05f301 100644
--- a/drivers/gpio/gpio-wm831x.c
+++ b/drivers/gpio/gpio-wm831x.c
@@ -265,8 +265,6 @@ static int wm831x_gpio_probe(struct platform_device *pdev)
 	struct wm831x_pdata *pdata = &wm831x->pdata;
 	struct wm831x_gpio *wm831x_gpio;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	wm831x_gpio = devm_kzalloc_obj(&pdev->dev, *wm831x_gpio);
 	if (wm831x_gpio == NULL)
 		return -ENOMEM;
@@ -275,6 +273,7 @@ static int wm831x_gpio_probe(struct platform_device *pdev)
 	wm831x_gpio->gpio_chip = template_chip;
 	wm831x_gpio->gpio_chip.ngpio = wm831x->num_gpio;
 	wm831x_gpio->gpio_chip.parent = &pdev->dev;
+	wm831x_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 	if (pdata && pdata->gpio_base)
 		wm831x_gpio->gpio_chip.base = pdata->gpio_base;
 	else

-- 
2.56.1.915.g69d5ec7298-goog

