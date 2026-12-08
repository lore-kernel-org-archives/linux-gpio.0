Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739854;
	b=jdrD1YCK+WelQUfY9EwSBwrU22YY18CgEPjEtvQYud1O6AjnTgfTz6GaLjqUOImgT5hM
	 DOfTRscYUafz6a4OExZHcUrGESgO2vKBshSAhOdIA9pMlSp7kApvmTBU24xTjd1mB1/NB
	 D0At+YHfbxwkrnl3RBXbIhpK83QA0sr+4ASc9ShJ7JkP+WSwFMxbinydN0i5u24KYPN03
	 M+dehsTQh3N+iUyRbNdrq5yonSwRDtPPbsGsFAN3uIVR+Hbu/Y2F6Vj0gG86KfHL5/6HP
	 oQezqJms763PxTDTZjaJESdUkfgDunFSeve/wM9yHTw7Y/6Cki0QXAZrT9IDD0sYv+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=z2wCW2TznEr2hKQ6/D8LQzPudwB+Q3NlBOTdsjiFXJA=;
	b=kPnpKubPW2GvP9lllD6YhQPYK6LEb1EvvvQYvzTpvgILAc76ZX1o9VM87Tux4wZU5c9m
	 Rpie8NnoE5wdwMyYjsLGpZ/KfkPTJDmyYGNA2o2TO3jduHzS5nsikfU4pCAq/5ibo0S68
	 bBUWNntnFEIsnb7ujylMpER2aAOUTpTS1mrHFSfO8TD9sr0GnYIgjBp/63jeN0ISQpOOE
	 rx5/utSX90fV9H/CPwOXqoaWeU48KLlpWEC42cJktwosr6lbSCo42XIgbRds1qqar3OrP
	 Q7Zn4UYn+WjIL2GN6yYTfw15mE4JJcFAGYqNFfuwG9iweWMJavYJ+ZxVYiyJvZ9EgQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RUDizzh+;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D8A6606A682
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 14:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D8A6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RUDizzh+
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so2766002f8f.0
        for <linux-gpio@vger.kernel.org>; Tue, 08 Dec 2026 06:24:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796739852; x=1797344652; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z2wCW2TznEr2hKQ6/D8LQzPudwB+Q3NlBOTdsjiFXJA=;
        b=RUDizzh+BXv3FSMsmShL1rtuCfLXv1TuST4q5Hn7/sSQ7fPdLDDCdm4V1Khz01q4LI
         PZKJsj8/RwtyHfmvnztMjJjqKS/hNk5l+BkXcQSHs8ZkCxoDLv7HXqZCAg9hcuRXjC4c
         xqQt9HmBUk5b8+26HAGtX2WrhmadkvfxYF+ztzxyhFw7iudwSoLTbQQWxUQJYg+Lfapw
         mG+Pn7Y+q9z1wpbX/18sA+udTj7ux5hN/ehPSJFzStpa4bjY48L52YC3pYlnn7b/FLp+
         HvG1YpXwwNByNi2HdthSOQXu4BGCbS9lLlBF1rYA6KZRmkB4DRzOK1ggCAA8FI+0ARHZ
         i5Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739852; x=1797344652;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z2wCW2TznEr2hKQ6/D8LQzPudwB+Q3NlBOTdsjiFXJA=;
        b=Z1sla039J9odKSDFORmh1dUFz/PBcZY7ek6n6GLWNz4wcBRbMjCgT7pwgPI0A1TljD
         FJj+nR4BLWaLquN4twy2Mgw1NSjPPkoLHw0pXFa5p81RHMpoa9V2GUQGVntaGN3wll01
         3/XxQOZysMdKWYGjFS27akEMs8wPs2DQYpaOzUkAszprpWvM2eJpmyij3JThWUOZxUsL
         chorP5MEoE1YSHfgfGiraF4w7p+ycRCo5HA0ZnUSQvf1y8TTF68RYMnqQyU+fnMnpjmd
         spiC+2AVNubSIAp4I6SFCIAtCok4SJDwTIVrutQu0KfWsQHc0moXf2Nx9VTKwPzKbtJl
         0dZg==
X-Forwarded-Encrypted: i=1; AL+hErEoemEoI4OfpsEUiIkFCs3zZ/N2ecr0V1sB5LuBwaVRwXYD05nVnBT6/RoaxJUdEmuwKq5POJZ90nNI@vger.kernel.org
X-Gm-Message-State: AB4q+uEskKxGa/GG1JJ/eE5cyrBOK/4UcGGsUwSG8NVD1Q/DLJjNAbYE
	Y2qN32XhHK9J6Hn5MocBpR+rj5UGVkXP6OgG2C43J8T0hU7aHQvyjzJ3NSW/q9huh78=
X-Gm-Gg: AZFdTZezk5Y8Mt161ODoyI96vfaPdUevicmAnyZcCHQrEm6ksoiJaVTtHVL2TEZ54hi
	JNW6OPwAgPoCrAof1cY//OuGW0nu4NyiCYxlxdZqr2KaQ5MrrNEXodzolEDaXlh9GwSceVNL1la
	AokUr2Xw2baHsISgzgEaJT1tqLyc6jCrseV7jegYH04Do9SMsRYCW6BHRFceMOB3aCfu4Fivw2G
	rGkIr8ut6OoW2yVWuc/itThPMoX3l+jSAgQsGN5mzICXZHR3gYwlBPn+TDFxOY1zgaTOH94SUCA
	RFppMaBVODnl/V+UPBNHWXLENm6Sjq/Sx8e5obB2x3KDV+2fvR7300499lAjzTAIQWE34o2kCbi
	dXWjiQM7yMtdGoJ9mpy35MHWSzYTO+gSkhC3alif7Ix9JW0QGbBe2pgEcLqvKp4tyZWQeaPrVlC
	TYhg1vZoVzZ6s5A1jbv1nS6SB0NmyxI0991ZBGCPRFnMulO1IFOeRlDQwK3wgO7gweuLzKWLGPK
	UKh6Wg3k3ku+PdchC3PkSRAAbgT6wK99e4DT0S7cYwjjXpKnD8/RaG5ynshCr+Nhj7h/fUnE/Oo
	YAkhGPBb1px80UgCV9lLHgv8OOiaRUPnkHpx4VY8x851vEds+A==
X-Received: by 2002:a05:6000:2c13:b0:4ae:f6b2:9fa4 with SMTP id ffacd0b85a97d-4d1ec634b55mr27331506f8f.47.1796739852098;
        Tue, 08 Dec 2026 06:24:12 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm32228167f8f.7.2026.12.08.06.24.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:24:11 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Tue, 08 Dec 2026 15:24:05 +0100
Subject: [PATCH v3 2/2] pinctrl: qcom: lpass-lpi: attach all the power
 domains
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
Message-Id: <20261208-topic-sm8650-el2-pinctrl-v3-2-e48a2a7ac84a@linaro.org>
References: <20261208-topic-sm8650-el2-pinctrl-v3-0-e48a2a7ac84a@linaro.org>
In-Reply-To: <20261208-topic-sm8650-el2-pinctrl-v3-0-e48a2a7ac84a@linaro.org>
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1672;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=zmp4vn3X04bE7pD2IGrBeIQaELOOnUf0zlQOX83mFQU=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGBMGi3AKptI5oxA9jN6J9DnOsQ3kcu2PRBXeZqsA
 DlZWj7SJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxgTBgAKCRB33NvayMhJ0aucD/
 4hhDLJmIZufCP+WMCZjiprVIacr0stE2A2TqG82Vgq52oZNsvpnhdHn/Y0MhZbZjaDnNKxUIOOMuZ3
 p4BqF1DXcmW77mA4hL2OeMbeqHHKr7RDLFCNLcN/Gc2DefwPr933+JDZG9RXBCiaJt4cc5JtJyIpW2
 pHnd4Zz5s6oFCgBwxIyOUSxqnYug5evuRy1VsMUCT0yaj7d3d6RtKKrw8WxVAWZ8Dpa7oDBtMUnsHq
 tKOFY3k+MauzWUjYuSZaodscikv3pG0C48BlrIZ7JvkK3S5rcAAmXAdbR38Dj4wqw7jLVngHRsAoGE
 BpPNTmf268Q6UiVNeW4IxnSQDzpn/EXONBXL3waeExxi0pkCtq5+wok5pEySlICI4D+bPcrN7QvLkP
 6DDPNDxFYUYaRYgrL4ZDjtZ6bRs3fWDQR8UopgAmVHoHLJS2EO9+9X92A8rVC1HC5s95c6HSlNjVVK
 hr+Kl4bB/LSbfbqpJvDuREDIggxe/aBF0vvJU92XM2vnhUn8kj+9k7cd0TJs0U8+R7y7NtQeYR7dvX
 p3Q3BDNEQkWvT0ZMFX+Z0QB+QPJIzLppy5Zf48plgsnH8p3PNrOAXv5RlEg9FSjcC0QW906IH7PXdL
 gbgxxnlgxmO+WKdU6R9egvf06PI2O+0z2CnCTjhXwqlJs26voIokbyKRMf4A==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

When the LPASS is not handled by the ADSP firmware, the LPASS TLMM
block lies in the LPASS core and audio power domains, but the
driver core won't attach a device to multiple power domains.

Attach all the power domains with devm_pm_domain_attach_list() so
they get powered on when the TLMM registers are accessed.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
index 02f678fa75b1..1b1d0f4bddb5 100644
--- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
+++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
@@ -17,6 +17,7 @@
 #include <linux/pinctrl/pinconf.h>
 #include <linux/pinctrl/pinmux.h>
 #include <linux/pm_clock.h>
+#include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
 
 #include "../pinctrl-utils.h"
@@ -37,6 +38,7 @@ struct lpi_pinctrl {
 	struct mutex lock;
 	DECLARE_BITMAP(ever_gpio, MAX_NR_GPIO);
 	const struct lpi_pinctrl_variant_data *data;
+	struct dev_pm_domain_list *pd_list;
 };
 
 static void __iomem *lpi_gpio_reg(struct lpi_pinctrl *state,
@@ -543,6 +545,13 @@ int lpi_pinctrl_probe(struct platform_device *pdev)
 					     "Slew resource not provided\n");
 	}
 
+	/* Attach all the power domains when the LPASS is not handled by the ADSP */
+	if (!dev->pm_domain) {
+		ret = devm_pm_domain_attach_list(dev, NULL, &pctrl->pd_list);
+		if (ret < 0)
+			return dev_err_probe(dev, ret, "failed to attach power domains\n");
+	}
+
 	ret = devm_pm_clk_create(dev);
 	if (ret)
 		return ret;

-- 
2.34.1

