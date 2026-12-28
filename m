Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453232;
	b=iS1pI1V95XZ3ssNZIOt2km4PtaCSYyYiPp/FGeuDA9QHb5T5E+jhQ4n5upBheqJZXPvj
	 f0k6gmJ9iu5r4oph4f9VkOh6kktOHJcxqoH62VMAHpXIKHClrcn9SCg7hHdvm2uaZOTGs
	 MFJ/+YZHkJaQlnO7AGnrt+rw0XdWUVStfpy8BQ3vxcP/VC3xAP4kP1miuAwWF//hFiZYP
	 31JHDho1EoU+PQF5KV2thVeSZiwgGtAbNsWdcdnEkmKhXnfUYbhtN0Ij18hA2ZwNY9qw1
	 /dPEeyJ4shexpBzbbrnmYIgJbnSBDysokk3AdXrCRkyUPSkeVxCK/ycl7Gu6C+3/TVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=nGGYjH2eJJT9FHX+QP2S7k+k+oGxSDWSA2KpWcQGzts=;
	b=0b1fVZqya6eVk6mGpD9tb2kUs687GYgSI0cOmHMZ1l9EhH8Gvs/9W2l5VXCGc35L9Po+
	 6bTneAdOGPWJG62StA/+Vu2psjWd+7vXBrTIzM6ZsyFH3m1ITBwXIP0A9NRILK3rOSCh+
	 PbEhGWaOw4Zk4cyc7k0QrrfwJZEbkNM24Qghb3GBBwPQ4DDIverIYWtJHK2oBnSRgFoK/
	 y1QG4EvLvtuZTR4AQw23KKl8f4feQrweD4glP7MsQqlF8uVk5/lP+dhurL44p7sfgsfex
	 5z6JUHVhC27v/BTpFDmL5HW1ZGkcoBDClCd3hPpAxe3RwMylLJ2ZJuYwGyhsH+otd5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="NooFZS/K";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C6D606A68F
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 10:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C6D606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NooFZS/K
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso1368065f8f.1
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 02:20:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798453230; x=1799058030; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nGGYjH2eJJT9FHX+QP2S7k+k+oGxSDWSA2KpWcQGzts=;
        b=NooFZS/K8L5kBfUB7eYKqB0QAgxzBzuQ1yeiFAtQa1jMJVZzr5PDYqIqlIILoU748n
         an0y03+uQPQXFwxXoeaTtXq040F5k6jeCmbMydyEqOVnYwnOnmO9D72ZG9cz9ZzW3S/6
         vTbVbSMWKilwZZXo1Ki4JlOh1KINqJdsSurIoI/Sz/sf3Lp404ezlWJOyAF66spIn1wJ
         0+fa2sI93xkSpYvTZBTZ8lkM5Di0/nJjCk2o9Kh5S9SiJf7yafupHyeF2vNSJ5j81duI
         1q0JuaV8RR0x+2l503vm1ZBSaU71J6WNRVc42jUcGWu/RtuoB48OwC6jUhS2G0puRxbm
         jYVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453230; x=1799058030;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nGGYjH2eJJT9FHX+QP2S7k+k+oGxSDWSA2KpWcQGzts=;
        b=iBiXX8jUSStU0b/DVdvvhYGixaJWvL1lN9CGOC6+FunnkMJmPxUKjbyJ9HF9mpslRP
         9c4r778cF5vuaVFjjkjnMnlAA87pU1RmSEHyJ3n6pzzDdr+75o768+5POLE62fB7CaxA
         cz3QUDn8f92fS9ItgSpfrl3GH9RIIpv/6+ZwWwLvA6JsCjFhoHSvOPM//lFYwCaggZk6
         KHgWlY01tTd2mJZFaYSEysHSIUKodvEiYgYqXnUFKv3RZ/+1QRhgKDwlpR0bvAVYHEgS
         x+SxU6B89K+mT5MNypokOzlYR1+fNGXFh1XvXv8q4JMv8+KyPnXdP9yS/5unYHAezqwT
         5xtQ==
X-Forwarded-Encrypted: i=1; AL+hErEJVqF6Tr/WDl1iBRrukfpLiQzY6UlFSNrK2UJnEw/pfnoo5BQRrkCDvWqZzybGAULC/EG0FXa7ATdg@vger.kernel.org
X-Gm-Message-State: AB4q+uHCNkgZoCEoYqre9TN4QIN4eJSTpV951hAcWCv/LF0fjOz3qPpp
	ysOMVuGFSXcwk3HvYxeQCYx9BuSSC+ym+d/27jMpFzLoRlkHpu3CP9vAnoVPDclgRc2esgNiGDn
	E2gV1/oU=
X-Gm-Gg: AZFdTZe07SQHFjgDqWAD80J/1pkyOO6r3X7JEaVWxmp9bancH2Od6Nhi+/wPsEFfP3z
	fXQs6lfYmoLP/f2Rza1hNQhPlQ2RwGwnmUCrvoS4rzFclepddRZvz7sR3h3BpHMlqwnz/xrrlow
	Iik39rKVlZbYYisardTBHSOZTu4Kdo5QEmvXhocrYeJNTHDsTeJSBRa3Ly3r50BO5yNtsfud/Ti
	hePbN9qnwcTf9n35R901hb8VmF1tSRUfvJrTTIfN1jth/2aJq8CB7NdCJ8OVN6QP8AgQat7i1aB
	YtI+YUSfpvGa08lZjHRHSFkUb0vAjHTWP3EPnmXDQ8wx4GkM0Tk4nQPsfNxnZSa6+zB0acGod8X
	Nd90NZt+CVFEWlcX8ifgvKeH3aslptjVRw/nx7ioP3CqNkRNYkDm1KoEFmWqjKOwheTQczyeA5g
	plwYdphM8Oj3e35A+RyqMLV3soFzwXcyP1MXJ+hkGLupvYd2w+mGzTDm6P8meX5yPyczy48hK++
	yRF/3p6OCMTzWhAfxVEY4U1QziQM1qSIl3xmFS1aunAJZ81WnB8qpHi82iJtfktQb5THH1tYYCE
	y2hvk0rOqkxd4stssMiRADN0kXleCSnWRguBb/RoJNw9sQixikoCZ+TgPWp3
X-Received: by 2002:a05:6000:188e:b0:4f1:5768:1422 with SMTP id ffacd0b85a97d-4f157681706mr15349300f8f.39.1798453230263;
        Mon, 28 Dec 2026 02:20:30 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm62533836f8f.53.2026.12.28.02.20.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:20:29 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 11:19:41 +0100
Subject: [PATCH 4/9] pinctrl: qcom: spmi-mpp: Don't cache new config until
 it is applied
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
Message-Id: <20261228-spmi-mpp-fixes-v1-4-6892b3a73c69@linaro.org>
References: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
In-Reply-To: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: "Ivan T. Ivanov" <iivanov@mm-sol.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

pmic_mpp_config_set() modifies the cached pad settings while it parses
the new configuration, before writing any register. If a later parameter
is rejected or one of the register writes fails, the cache keeps values
that were never applied. A subsequent configuration change can then
silently apply those values to the hardware.

Work on a local copy of the pad and only update the cache after all
writes have succeeded.

This is similar to commit 21d7ff7d6531 ("pinctrl: qcom: spmi-gpio: don't
cache new config until we know it's applied").

Cc: stable@vger.kernel.org
Fixes: cfb24f6ebd38 ("pinctrl: Qualcomm SPMI PMIC MPP pin controller driver")
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 drivers/pinctrl/qcom/pinctrl-spmi-mpp.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index 98bc53f472c4..bf13689ce77f 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -406,12 +406,14 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
 			       unsigned long *configs, unsigned nconfs)
 {
 	struct pmic_mpp_state *state = pinctrl_dev_get_drvdata(pctldev);
-	struct pmic_mpp_pad *pad;
+	struct pmic_mpp_pad *old, *pad, cpy;
 	unsigned param, arg;
 	unsigned int val;
 	int i, ret;
 
-	pad = pctldev->desc->pins[pin].drv_data;
+	old = pctldev->desc->pins[pin].drv_data;
+	cpy = *old;
+	pad = &cpy;
 
 	/* Make it possible to enable the pin, by not setting high impedance */
 	pad->is_enabled = true;
@@ -514,7 +516,12 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
 
 	val = pad->is_enabled << PMIC_MPP_REG_MASTER_EN_SHIFT;
 
-	return pmic_mpp_write(state, pad, PMIC_MPP_REG_EN_CTL, val);
+	ret = pmic_mpp_write(state, pad, PMIC_MPP_REG_EN_CTL, val);
+	if (ret < 0)
+		return ret;
+
+	*old = cpy;
+	return 0;
 }
 
 static void pmic_mpp_config_dbg_show(struct pinctrl_dev *pctldev,

-- 
2.56.1

