Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453229;
	b=GoSJe+gRb/ov2Wm4MD0fDrO9WdnrrqOZnJBxS3OfuAqzgfLeWCZqUdCo451TFLY8FtMl
	 KOsxsmNqyk7X1d3xc8sQli4FKY08iwpPA8h0kgwZ90AWG9KA0g+lwKd4c+z0OkeQsjzqz
	 +fvKHaDXHzfPkNm1Wm/+ntpW01VxQa0i980lM9bcBVjQPQJF+rsFK6VQyJe/63LGfEQaq
	 R3oCnApZcObNwIZ6B1qmf4AD161D7vVcAAVowZVui/XXu8AEwIfljD0v+j/htrjQL1Mcl
	 Yl55Oe4muNgv2NGZt9JsNnhCu5kjG2U51B5R0bMR7l+hOpfvpG5IO1wF5+MFaZNYYtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=UUnmCasigp6H5jQV0WbNANtainx9GBqfwmyxOzdgcDU=;
	b=Vcel0osCmkJ/Rx1HFNjOfn/utwvtJ8zmU3XYlfoOVI6/lBkk+UQe2K8TBKeMUpy8/q5W
	 j07LC8ZwjxGPZELAiZaLD99OrCUgehSU0SovBJbc0qVwlGJnEVpAEAd5cNaVa1fwDViBq
	 //GP1xDsINhRaobDdJK9IP8fJ/R1oYsfqqoluFHvMUp0JTw4UKuRqsWafxgtDHKKqTad4
	 tBEXnUeLmBW9ESK8D+9edO/S4jP+2aXG0j0HXdKfwI6wNM0rnWmmBIJhXHABkfre0uY3/
	 GYd9LoaH8fGd88apTBFQWimTRBanlfwMSltxQR0O8jp/4Ql1AAZrofvJAaPJfpscLgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EbmCUfED;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD77606A682
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 10:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BD77606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EbmCUfED
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f1540b4945so1239784f8f.1
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 02:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798453227; x=1799058027; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UUnmCasigp6H5jQV0WbNANtainx9GBqfwmyxOzdgcDU=;
        b=EbmCUfEDTN2NkperfM4ORfzjHxV82YhfvXfBz794fC2+2MvYp/mubk7sUzSLkZvZpQ
         NX9deXUdBYoEIUYCsVKWyt7yDcF316/t9jcVb1KGqwU6r8uHjZYcHWu9a0gfQf/kMOr3
         qG5noptWZXDG700AB+SkgVFTNY9gOXna0kD6TF42kD7RYf1pYv1+VqeN3dp+6vjewbLG
         +FZ6djbYvP4KAxhM0XaJW9FRfnowFY1mnrUg7g+lp0o++GcaLr269rm8TSYRMav14pOF
         NwQXWwMkSHxjn00aytXM7dwk1vAbI6NQhtbiNI3xmHK5c0IGVP7yT28ezrFSSjlZN4Vi
         01yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453227; x=1799058027;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UUnmCasigp6H5jQV0WbNANtainx9GBqfwmyxOzdgcDU=;
        b=la73IA+dlY63CK0uVoLliDo9wDrfaDvvimFTwIo880E8C3pTnaHo++UV66oHlXCR2H
         p3PVYOvT930UgppVN9XQYFIOIJJT2lf/fSiaHeaZ59plkfW2x6eBGsZDqCWWhKNUS27T
         4GCiFqufAnAEGDtJGlg+3SMbKh7rvN3ZDhHSZI2KkhhYI2SQkh9BZMxz/VrdKhEq07kn
         eDELF2TezQghTPbhnXCRPVq/PabX8E4IM7jH7d6uu2YqpsVwm02UQTCvNxzd1yuy2i9Y
         2hdOvdUxjhLQpIH8mfuDduRtssMk0SzYvRm+NAQHKif4KBjjAGgfeGCxgcbyWg4LdyJr
         ASHQ==
X-Forwarded-Encrypted: i=1; AL+hErGlI+gF+VmDlJw8pk2gUHDKOwtbX7yz1QQOF/BC36MNS3DnFHXLRWOVQEAzRNmlfQQPP1BfiR8jdcMf@vger.kernel.org
X-Gm-Message-State: AB4q+uF0s5FST+zfjeytzj3qNUKTiXgEfBxeMEE2oWH2idU9dE89sIZN
	OgLJNwhUhIR7kiE9wvS+c1OpZiNYHmFJZX+Vl0sl8e8hCptUAQmk1a/YA64jfnerK7I=
X-Gm-Gg: AZFdTZeR8yVw+jObfVWreQczwpoIggZKmGsy8VHEN6KD0MxDo8S/PIMoa+N0vFFQMpI
	gck0lRPyWLGVPK5jvqd5QE6JJ5GVD3RhuNSenlgcdnUnn4DW5AwHTD5isJL/wE3tFJ0GfnjNhYK
	dNPGI4Is9IXkgwa3qctrX/0rjXJvnk6cfkpsikAt/zmpecP0GGjRZGxFGuP2r2SKbo3TbjyNrTw
	iKNGjaTvPpKH4OBhnHmLYt/wZtg9ZUEuIFtP/QapHflb7/dUJvr9upHgirgLTNKwg40GyTMK0oL
	zkFor13SpR5zWobs8YobzbtgeEZD34ILq+N+vkSFVA3351dSALtVE1IuF7fIjqKK+r1SpA448rL
	rlaXKDNkMsSGde5inuIgmmSEVe6ySCeMef3ZYDHY4M5KLxUyeCestgSA1U7QBgzFW9dFQo/NUW+
	nTfz53aDZlMHqnt3zcpWL/lV8WMM5UhUn9ZzEFBALQDNOXMFQqYPCToFM90Z//cp009VQUxczh4
	XYJUGoJNwMfGYgMJqe+RaDbbuyKzIIwd+NIXOWYkeretWLvz5QbmNqxTbivDwuOnfaCepbuBVXy
	44dyFRtlq/0/hgmfA06cNMsy2h+uW+bGBE0WXb6SNuKwG+zrpKKtuxoHEdyP
X-Received: by 2002:a05:600c:46cd:b0:4bd:d4b0:c688 with SMTP id 5b1f17b1804b1-4bdd4b0c6e3mr344304055e9.8.1798453226604;
        Mon, 28 Dec 2026 02:20:26 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm62533836f8f.53.2026.12.28.02.20.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:20:26 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Subject: [PATCH 0/9] pinctrl: qcom: spmi-mpp: Fix IRQ mapping, GPIO
 direction and register values
Date: Mon, 28 Dec 2026 11:19:37 +0100
Message-Id: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM3QpAQBCG4VvRHJti5Ce3IgeLwShsO0jJvVscP
 n293wXKTlihDC5wfIjKunjEYQDtaJaBUTpvoIiymChFtbPgbC32crJikxS56UzGRAn4yDr+Bt9
 U9W/dm4nb7X2B+34ArJYUUXIAAAA=
X-Change-ID: 20261225-spmi-mpp-fixes-b387ada6e223
To: Bjorn Andersson <andersson@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: "Ivan T. Ivanov" <iivanov@mm-sol.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

This series fixes a number of problems in the SPMI PMIC MPP driver. The
most visible ones are:

 - MPP interrupts are mapped to the GPIO peripherals of the PMIC.
 - A digital MPP left as output by the bootloader keeps driving the line
   when it is requested as GPIO input.
 - The pull-up register values are wrong, so "bias-disable" actually
   selects the 30 kOhm pull-up in bidirectional mode.

Several of these problems were fixed in the SPMI GPIO driver before and
apply to the MPP driver as well. The remaining fixes correct register
encodings and range checks. The binding patch documents the sink current
property (drive-strength) that both MPP drivers already accept today.

Tested on a Waveshare SIM7600 4G HAT (MDM9607 + PM8019). MPP interrupts now
arrive, digital GPIO inputs no longer drive the line and the ADC input on
MPP6 still works.

I verified the pull-up register values separately on a DragonBoard 820c
(PM8996) using a multimeter.

Not tested: failing register writes, DTEST2-4, the actual sink current,
ABUS4 routing or PMICs with a slave ID other than 0.

An LLM assisted with the driver review and the preparation of this series.
I reviewed and reworked all the patches separately.

---
Stephan Gerhold (9):
      pinctrl: qcom: spmi-mpp: Correct parent irqspec translation
      pinctrl: qcom: spmi-mpp: Make direction changes exclusive
      pinctrl: qcom: spmi-mpp: Fix pull-up register values
      pinctrl: qcom: spmi-mpp: Don't cache new config until it is applied
      pinctrl: qcom: spmi-mpp: Fix current sink drive strength encoding
      pinctrl: qcom: spmi-mpp: Fix DTEST selector decoding and validation
      pinctrl: qcom: spmi-mpp: Allow ABUS4 as AMUX route
      dt-bindings: pinctrl: qcom,pmic-mpp: Add drive-strength
      pinctrl: qcom: spmi-mpp: Don't add the GPIO pin range twice

 .../devicetree/bindings/pinctrl/qcom,pmic-mpp.yaml |   3 +
 drivers/pinctrl/qcom/pinctrl-spmi-mpp.c            | 110 ++++++++++++++++-----
 2 files changed, 89 insertions(+), 24 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261225-spmi-mpp-fixes-b387ada6e223

Best regards,
--  
Stephan Gerhold <stephan.gerhold@linaro.org>

