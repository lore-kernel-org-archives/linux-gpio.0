Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453234;
	b=JgyHDpjoBI6eBqQsdLj6iiLgMCHgcm0PwzM3qKYUzz7l5scDRI7+NBJde/+DBwx/Bznd
	 Gxf79Qd0FO/RSLjGb2rvsC9Gx1/SnU+XDSVbKfFT1YmWY8lQt35x9GJLvyRtUMLt+OAzO
	 aWHej1NNzQgR/hTNb2pkvj1qHnmESllkKgT2IcESj9zTTkwMctLYAgI+ydJa+mJAHGOm8
	 mS1X7u9teAHXnuXM3SuAGoWnG8MimlumjHEWjOFwgE07wA+Wo8f8dnkZmkjc5x5T8unqV
	 R8NhqmtWy6PLBDEXMo3+ohrEPT6LW4WBqcSNDRoDlsRmPzPFo5dHXNtnrceXinZJr/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=riY423gdCeBadZdcEMcMa7ZpQtdPebwAlyGzxh6HCOE=;
	b=wPgTSwaldvf8NU8/kl+7G5e7FocDWm2KO9z5pfgL0dKwYEosNoVr943m4WfjtFaH0VQk
	 g3tjb7ueiMQK76LPvemIivr0odY8T8A/PuvRjb37NyVBAMRirap/rYaI3aNkRclIPEMmk
	 jIP5VTUUMki+sqVD6qIvjZElZyhMVHdt5DymJHILM39SfkeopY/3TmuHqhN31GLpK7xsk
	 CV2UHICvY6rRMC5wztHAGsh/lP61YCvxzIACSnYml7QHA2lFfx/nF89tp4tJYIgWSZnkT
	 tau5Es951kEbutQ9BQXfRqIgEFdMWUjhv8ixqnCxJW7ki27Gyy7RY/79cQ6jV05VrUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=v4uZRS9P;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA70606A68C
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 10:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BA70606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=v4uZRS9P
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so3175109f8f.0
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 02:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798453233; x=1799058033; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=riY423gdCeBadZdcEMcMa7ZpQtdPebwAlyGzxh6HCOE=;
        b=v4uZRS9POqE2fxJFniFR/vA8Bm7KZwcTuO8BM6iHc75l8FK+GzOMPDc6YSBhDzoVqG
         Nq9nve78Sj0fDdk5U72HyhrJzpWcG41yT3X606FfCU2Yh/vmBHGtBIZLlIdQByTcqvDr
         J5dm8Emhq/Woho+ptOQJyy89OH1KBOtGWwXQFR7ySTN1N1DLd6f09fDPcOmlMJTDY/Dw
         kS5had36aqEi9muCkd1hxv15zX2YeVQ/ZSwferSNhJwZmXId7CCj7T934YMrq9MTXIID
         1gup3WzuDOXKBjB/fAEhRfwlQvuggfkO75m2fLwECW4k7lu0HQgVTh/Z/jFxbq2gCDjV
         AfLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453233; x=1799058033;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=riY423gdCeBadZdcEMcMa7ZpQtdPebwAlyGzxh6HCOE=;
        b=jmRa9yoLPC9aUrNyyAvtH026pJZgXCWFWvr4TNWPVVHJW/mQIdBUO7HuKVWx5ZM7Cn
         duqZElaB0ievyyaILWtlJSxLvy6Om33S6PqdlgnWQScmYjE/2NdZkfNvK3TKmfdMT/4x
         BxI3NQYip8ajWWYoFJyNjzkYQcgXZmeNH+4TBI7f3nNnO67C9Bl0TKE9TXx+orU73LZG
         Fj3BBpHDqaJinnw7E/NJDMnavJtNtDX2LHkykGbM3JKcSvsv/ZGNqQ6UyEcyxPOWskUK
         wlCUx667zjBJS+GBrSG8p0mCtCDuE7yPEUPMYxYtv5iOyiv/apW54UPHk1FyVq9VcgiI
         nJHg==
X-Forwarded-Encrypted: i=1; AL+hErFWMrtaX3t4Pi69ZmmyzH96C5zLz99ZZvwCKs4Z2GlHYuGUwDapbkQmw05C+EknqUfKdBN0OECDr7Kw@vger.kernel.org
X-Gm-Message-State: AB4q+uEsoGyyMfUEzYp/EyfWkDtcBs60fegm62tB9vVLkItrDukzJaO+
	QWeJ2hVZQ0MeFlM4i7Ugh0ZDNrN60lxfOmcBuUjJNzQYYf7qcL1d3z69RLW1iwEsx5Y=
X-Gm-Gg: AZFdTZdQP/Owwxz4ZYjPuFaefWi8+Aquy956rbaBJ0fxmr0J8K4TR3jdFCChaerVEhS
	dMlGRjoSCE7BflHMr5L90FZnUbAwKWBPtT+A859Aklgn1QrC82hCIv5py+tCW3hIKw4vsQPkxhk
	yive+VW6f6aMFxhLD9s2peKyk3HsYZCMYtVm7QbJYiV04FSx6+x8VfAHM6JikKIpdbwlfIQnWG8
	YkwBTgt2jh9Pcyl1BaaPXQFaQhKJAd0ERPC8OOEWUW3tSCUguWM+Y+9xdz3kg0EAuFPI5JfJPs9
	t46DPXs3lgzTYNvtOE6DSsrmh3Hw6V1iG5QwdMNa1L4KUXeNadKryOMp7hwB293353B9W8nINgX
	ODqpNAIyMAsRBfEJWaG0uSDyjKelsjayFMfBw6BYZ2o4tw3L/H9XVdLbX48/9GF4d8IO0600mXG
	rSZTmTkFiVHHdeYPb5tB4EldfLpGhoKTNfCFnicgjNyFQh+eZ1HxYK1/gHokv6TtwHFyhkKGcMG
	bTEJAohUPlFRQLcfww7SKuAtae4FSpx/FyXwCHMS7WL7r4zATm/AEq5Jp5nUUe+h2vgCDfgwZ/Q
	HDOGtseiVbVDV8weWVTjTw34zHE8qDTy+YhTS5UYt51SZRRUlHBKULbr+lO7tA==
X-Received: by 2002:adf:f384:0:b0:4ef:8dee:8ae5 with SMTP id ffacd0b85a97d-4f00deeded2mr23807235f8f.40.1798453232661;
        Mon, 28 Dec 2026 02:20:32 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm62533836f8f.53.2026.12.28.02.20.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:20:32 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 11:19:43 +0100
Subject: [PATCH 6/9] pinctrl: qcom: spmi-mpp: Fix DTEST selector decoding
 and validation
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
Message-Id: <20261228-spmi-mpp-fixes-v1-6-6892b3a73c69@linaro.org>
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

DTEST1-4 are encoded as values 4-7 of the selector field in MODE_CTL.
pmic_mpp_write_mode_ctl() encodes them correctly, but pmic_mpp_populate()
decodes selector n as DTEST(n + 1). An MPP left on DTEST1-4 by the
bootloader is incorrectly read back as DTEST5-8. The next write of MODE_CTL
will then use selector 8-11, which does not fit into the field. The
overflow sets the lowest bit of the mode, which turns digital input into
digital output (0 to 1), analog input into analog output (4 to 5), etc.

No pin configuration is needed for this: requesting such an input MPP as
GPIO input turns it into a driving output.

"qcom,dtest" is not validated either, so values above 4 can overflow the
field in the same way.

Invert the encoding correctly and reject DTEST numbers above 4.

Cc: stable@vger.kernel.org
Fixes: eb5c144cbbc0 ("pinctrl: qcom: spmi-mpp: Transpose pinmux function")
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 drivers/pinctrl/qcom/pinctrl-spmi-mpp.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index d36bdbf9728b..7cb83dc79742 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -100,6 +100,7 @@
 #define PMIC_MPP_SELECTOR_NORMAL		0
 #define PMIC_MPP_SELECTOR_PAIRED		1
 #define PMIC_MPP_SELECTOR_DTEST_FIRST		4
+#define PMIC_MPP_DTEST_MAX			4
 
 #define PMIC_MPP_PHYSICAL_OFFSET		1
 
@@ -466,6 +467,8 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
 			pad->out_value = arg;
 			break;
 		case PMIC_MPP_CONF_DTEST_SELECTOR:
+			if (arg > PMIC_MPP_DTEST_MAX)
+				return -EINVAL;
 			pad->dtest = arg;
 			break;
 		case PIN_CONFIG_DRIVE_STRENGTH:
@@ -763,7 +766,7 @@ static int pmic_mpp_populate(struct pmic_mpp_state *state,
 	sel &= PMIC_MPP_REG_MODE_FUNCTION_MASK;
 
 	if (sel >= PMIC_MPP_SELECTOR_DTEST_FIRST)
-		pad->dtest = sel + 1;
+		pad->dtest = sel - PMIC_MPP_SELECTOR_DTEST_FIRST + 1;
 	else if (sel == PMIC_MPP_SELECTOR_PAIRED)
 		pad->paired = true;
 

-- 
2.56.1

