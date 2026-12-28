Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453235;
	b=5CbKyfIMuv3xQ53kCiTih4/ZpmFOIl8bZybP3t7zbGjWHFNr1r0LM+NR16WLTidVnerq
	 9IPE7NcgC8dGU5gUZ2PRgaqntBCPlX1SxLJ3Vz6RFjEiJ+Q8SDCB8sxrhzZEmqC3Sqaxe
	 EJYnjvUw/9C/JsU2sYLb2rbzcRenwtBk9uYd/xKRxNVF+SAegjy97myD0B/3TJZ3gLU4r
	 IpEVDffRXCT8e2oxJj41M+qhXrsXJ0plfaocw0WAPKYgXesioytiswvgMSkZW+yorbXDW
	 RGxLTpQ3jAbH2Ov8EKyIk0dRx5THIfSoSuKMxTAHFimuVCRmfspQg+na1+UAeUbTzZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rv7U4XUVl/CUFLZaFkInHocdvTM5UjC0BFWZqPiCSOo=;
	b=M50F5GjdEZoePd9LVDS+OGFPL7VcjkOta2Hv7R9unjOjLZxmE+bGzP13+ehgnNo+Krbn
	 sdJ7FOAz5cBHsAWVMypnCU20661thqHPwYZE77P1e6BIGOTeb8FJ5wYwX07Rm8v8V4QHi
	 xN2VA+PQq+Jce6KE4x58wKkcC8yBPgg/9siWSRXoA2F2TrwPUQMSG914TNVkTe4e7tZ1T
	 w2S7vezPiHwhkzyx+c/1d+sh0KeYXmXXZ47oXzPk6F8guNBpVfQX/V5ghlorCPNY62Lhr
	 8AgMmrGeMKuPMyeTYVArJEVeucRZXdcPxq/ewMpJpuC2gAJy5Zmj7tVjsSMjTE2H63Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cmFd0Kcu;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2898606A690
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 10:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2898606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cmFd0Kcu
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so2028622f8f.1
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 02:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798453233; x=1799058033; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rv7U4XUVl/CUFLZaFkInHocdvTM5UjC0BFWZqPiCSOo=;
        b=cmFd0Kcu/tfKKgG5GI1D7iCGC3wP/7BOnsjt7OwLAc0By4JUSRzE1o2cptyLLX7+k/
         uBNC1QfbaUe/iay3h9mQIjbGW7TRoH0Dgi8g84QRZtwyFgQyf0rpsTNmA40KO76mJ9yw
         rxNsi9ZVY8GkmoRg/6rGKZnv5Y/o0MyBcyH7/pWX6mhopm8duSPZby3u5Gibc/QHHnjy
         nUIJtZoPFK/omBFYgeiboZrr5rEVxTusKp4wEjPSp4I6cCI2yoLPeCpAP5YThLJisTqa
         woEsBScebKunbOAmnNchR0kvC8SHI9yM5WR4bLuijUGaLPGY3cLrYEJ9bbNigTAR4lcU
         Zqgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453233; x=1799058033;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rv7U4XUVl/CUFLZaFkInHocdvTM5UjC0BFWZqPiCSOo=;
        b=YDBwyNbFKOHkjYRdiMD1a/5yQchNo6hFDStM0d6FpMtzLorvuEIhgUSWgegFps7L/8
         ZMS9EaEsO3br+vQazpkfdhIjYF7FHXn5dZfFwT86Z5z1VUhqacjNr0tsQEmgp2fAHCa1
         vd5pTiGqcRFPMVgFSGUGC9BWP0IecvddffF06IXFg5RLQ8EPNb1amUxeNGqsyhyS5yyh
         acyvANgpglk49Btmoy3AxtXnIahNbPiCUHPKnxDiqu+QtggxpSJz0dXkbOQgTco0WdVm
         f4KcISXvMDejS8KcyyUfZPo4ToziknFXdRZYcrClksHWE6mHVOAqLGkbamR3ZOEMZMo9
         SF4g==
X-Forwarded-Encrypted: i=1; AL+hErF1ThdW4tbkQuSZXjCP6FBskzniNdKzRYLnY9quBIby+k/ItV4FNxKHJ+fiELMfqT2R5ZhO02MWEBHc@vger.kernel.org
X-Gm-Message-State: AB4q+uFgmIcA8m7JQzwo6tFmuVvsj3KGCm+cPpRcY4VTd4oYUJTgyiCr
	ASgOAAHw3oXRTWLDridnjnjThfmNCvs39MppnAyXvA+Z1Y+ORYgObmHkt5Ftpp5lQZ8=
X-Gm-Gg: AZFdTZdUpcwIaJFMgjI6/VfWBlmoeluGHVf00SyFFBq7uDLCahjqM6JgXQJqhCgEmU3
	jEAMPmp/tbVWJNpIDT3+PRUa52I8AsV1a7ujvOtXUh78zxmfuFBYTbz+e9l+99IVJclMGSJ/oj6
	mo0xlKufCeaaRdZ/1Kg9FjPr1+/34oqJF/RnH02Js4DK79mCKZJQ/e4sE58X4+598EW9uZrcXlw
	9S1jQU2fTp9a+M30QhyBajOGRm0EQjF3Wu1JR9UX3E9oYpl0pzsoJDIGaCA5PRWpmJtsqpeGATP
	kPUbh3Lnb/oEWWngHCojrCJLnlE9ygpoRZVjwPaaLOhpT1io0WsMu0A7p8lxNzt/pEaviGhEo82
	XrMrjNSwiVL269mbrhOQf9G2iQQk07bSUQ9U+L0ivWi5kEDr7l6TeCLiKD9dZX2chALnMbXsrNC
	DjgxqukoOkhhE7UFV4UcjKdCAyOXyjh7+77J4NyfIExVE7f2QyiZ69nYJlBEXuHPd5enecrUCXM
	tOUvtfPv3A8+wpOwgN+kG6SbBXGbVmgt9HDNg1sxgob/noTvLzefQFXHZYxkzZyU4ehqyZkoRkk
	iF/azzKV0aS1H4S8QGq1F/CJZzH3opVFSxrcYhtoTrqqInKo8+ozS5v5ncP+
X-Received: by 2002:a05:6000:420c:b0:4ef:f467:901d with SMTP id ffacd0b85a97d-4f00e1d5d63mr29185636f8f.53.1798453233561;
        Mon, 28 Dec 2026 02:20:33 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm62533836f8f.53.2026.12.28.02.20.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:20:33 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 11:19:44 +0100
Subject: [PATCH 7/9] pinctrl: qcom: spmi-mpp: Allow ABUS4 as AMUX route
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
Message-Id: <20261228-spmi-mpp-fixes-v1-7-6892b3a73c69@linaro.org>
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

PMIC_MPP_AMUX_ROUTE_ABUS4 (7) is the last valid value of
"qcom,amux-route", both in the binding and in the register. The range
check rejects it, so it cannot be selected. Only reject values above it.

Fixes: cfb24f6ebd38 ("pinctrl: Qualcomm SPMI PMIC MPP pin controller driver")
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 drivers/pinctrl/qcom/pinctrl-spmi-mpp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index 7cb83dc79742..9236026430f7 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -479,7 +479,7 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
 			pad->drive_strength = arg / PMIC_MPP_SINK_STEP_MA - 1;
 			break;
 		case PMIC_MPP_CONF_AMUX_ROUTE:
-			if (arg >= PMIC_MPP_AMUX_ROUTE_ABUS4)
+			if (arg > PMIC_MPP_AMUX_ROUTE_ABUS4)
 				return -EINVAL;
 			pad->amux_input = arg;
 			break;

-- 
2.56.1

