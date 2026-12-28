Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453237;
	b=dpjCxjk+fHhmnLW3VK9dEdogkp2j5+HidEq7oCiN5b4VDtmjRb88eDmLfhTk9tm99RdB
	 DZYSEUSjvVNV0gPal9uuj2QGXO/+5WD8sPqhR1/7s/GsxmM7z22Rm6ZxqgfIoV8IophUc
	 Tsq5IOsicVe6QwY+QQLm1GQSGd46S8sHJmA/FjtHSPueCg7uUecXeSz/a4Erwsb8IFCK3
	 Q8bu1sEh5WrQG4jsPpsqrg2LssuzaG3uVy01D+JowDXI9wfU2WUT4uOaZrJJQwuv+vlB6
	 dtn+VWhSjla7/Dg4u4f8Gr2brbe5PoMH995am+3ZBzIC3n7NJ8ciGsEcUeqzO1NtF7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Ip2D1wU+LOWZenQk8hnNUORj6Y9Q487LVDWqha0FWiE=;
	b=ea7+I0qy6Wor4SxyX8Z8LQWXPf+W5NQEMHt+utW4yN94KbxRk45u9/+pJPp81criERsM
	 32re59KWPNsPqgH+EqOURgt7wCPLDm5BrPNglXsX4OdaNHaMQv8ywTUaYQsJt1F4k1i4A
	 wv6a+IqaUVnOJ9ioXEt0zZyeAOL9TZt4KglGhzEqk/eWLiO3ljmDrozM/iIMBvsGQFplA
	 WzNXVl49ARkAp8NtYeC0J5xLPPPN/T1A4A/+aaiGy5KJXETZ8lGlobuWVKcdzEPgyLl6N
	 FG8+rtgHu42j5hxHmDjlJqYkIWQU51KBl+D94dovb0bfrpaJ37ig7rrYkTrYVpZ5naQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s5PTLnSd;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D83E606A68F
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 10:20:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D83E606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s5PTLnSd
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so35986745e9.0
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 02:20:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798453235; x=1799058035; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ip2D1wU+LOWZenQk8hnNUORj6Y9Q487LVDWqha0FWiE=;
        b=s5PTLnSdiePD6QfJrxBHGK9wL9yHcSj42PgqIhrIjSOznSAUI0GHpUIhtgLTtY8sTS
         2nF1F1ejHKZzS7mi+xQj3eWgF1RcN8Yxa4hlWtHwctadnWnOMzNC33iif5le7a0Bdlmw
         b9S7fWh61RgzkjSS3fXfKWY9yNHKMn5dtRKPerCO3kS0iX+SQ8JAxjSF9Mf0qwPvqvmq
         vwjkV/6ivT5iEQyLP3sr/TRp9YRR5waoRny4l7hZMNleZrVwsiqYbRxRYJ2bnvrSnn0S
         FhUHLOdfUaIVdzkXjq3SGqkT+JVaomHgw++Nkflql2OQHyL1ijJRUXcU1TgMeVhELO+R
         Legg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453235; x=1799058035;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ip2D1wU+LOWZenQk8hnNUORj6Y9Q487LVDWqha0FWiE=;
        b=0WAt3LwkGa1KVhAzQhXnb4vicsbEvQHkVt1DtfFcU4ctdbJkks/cz8smG5ZkmOUzQa
         V1w1d3ShA8peXGsTYvVZ2lR/ji+L5t9jUj6GZd16icXBCT/hgRODIrol1xbd3TaQI45o
         +48Xm0EMN3OYDIne8Q0KQ77AAeqa65wiEx19kT1DAZLUQLM7E+0CeOuuPMWuLzVTunfH
         BThiTCDZa/Y/gX2o/tUkmaMnMmIMfPcFfKKTnRqvNVqpXj7T9nEU1y71BAcgpUumaOAO
         RPHUOGpAG8SErv8ZjR7sT2W7WJ2a7ZTYS9/Bbil+xlZ47givXcCStaJVp0+vLUdb6Y0H
         vKgw==
X-Forwarded-Encrypted: i=1; AL+hErHxmRzgA2CjUsmk2EHDTO0tkQkEQLnShdaHkz8tM5r9nxyBlpFAbHfAnketrZysV6mbraYjQN8DLvNV@vger.kernel.org
X-Gm-Message-State: AB4q+uFHIBnl/dlwUFZ1xqNqXN3fa3sZt9dl6m3KjX93ZySiGxuYQ7HL
	h+nPMD5+V1ElJAW05/EOWgC7JHKxp7A9Jh+JRSECNMFzPczLhTd7b+qH7OsVo/p+4s8=
X-Gm-Gg: AZFdTZcxjNybSxva4wegW3ftTuSaOfEs2JKtohPMOaAhzRX1XjbqbD05GxJV+SF7m/o
	KXvhCA/kC+TxzWrU+SxUFOxo7nlvyeazG/01dZfJhQJ/Acn4jgSkLqgbqct3tjrxRWZ2a1e/fiA
	cj8hUEW8q3FfaehJmS1CwoxbBrw86wv57icfRuxSYIs3u2ZVISNjfZO081TMUxJb07shDrEawoi
	KWGsexdkiSX3+niGwjg0+0NGZZDhXDiXvWV20yyOh0JnuLYV3ODyc2r64f6qYLbCvdxk+LOESvJ
	DDK8MyDflU4ycX45uOwIUzKGFSe1kS2y+IH1i4hHJzMWPtO2TX3IMLJBbC9Eo5f+T+ml9pV4Uny
	NhGgMmiOSNdDlz90bnPabHHS2gbZ6VRgGZp5NETiE6eU4/mNplvfUHaY5zInpRkhFCE5EyC8d2d
	gE0O+Df7RyND1m8ri3MvyacY/1lVYdZoNsdcD+Zo+igKIwbASQseDQZRVqmrn2GaTtMcKfaH8OG
	3OGIr/WtSlQBurvUaKudG+LKlC0Z/VtjHeBkjg1JpLz28RE9ew20p713mwLbkHTlOyK0REAckJO
	/a8S6ApF4O4nNV8FMYRq1fSPBbtSkXgkL+SJAXKcvHLSMTwuxwqRD9r9Uhs3
X-Received: by 2002:a05:600c:474e:b0:4bd:b51c:44e1 with SMTP id 5b1f17b1804b1-4bdcf8d0f7emr307269505e9.22.1798453235464;
        Mon, 28 Dec 2026 02:20:35 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm62533836f8f.53.2026.12.28.02.20.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:20:35 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 11:19:46 +0100
Subject: [PATCH 9/9] pinctrl: qcom: spmi-mpp: Don't add the GPIO pin range
 twice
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
Message-Id: <20261228-spmi-mpp-fixes-v1-9-6892b3a73c69@linaro.org>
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

For device trees with "gpio-ranges" (required by the binding nowadays), the
gpio core already adds the pin range while registering the GPIO chip. The
driver adds the same range again, so it shows up twice.

Only call gpiochip_add_pin_range() if the property is missing, to stay
compatible with older device trees. The SPMI GPIO driver does the same
since commit 149a96047237 ("pinctrl: qcom: spmi-gpio: fix gpio-hog
related boot issues").

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 drivers/pinctrl/qcom/pinctrl-spmi-mpp.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index 9236026430f7..4611b95bdedf 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -1014,10 +1014,17 @@ static int pmic_mpp_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	ret = gpiochip_add_pin_range(&state->chip, dev_name(dev), 0, 0, npins);
-	if (ret) {
-		dev_err(dev, "failed to add pin range\n");
-		goto err_range;
+	/*
+	 * The gpio core adds the pin ranges described by "gpio-ranges", so only
+	 * add them here for older device trees which lack that property.
+	 */
+	if (!of_property_present(dev->of_node, "gpio-ranges")) {
+		ret = gpiochip_add_pin_range(&state->chip, dev_name(dev), 0, 0,
+					     npins);
+		if (ret) {
+			dev_err(dev, "failed to add pin range\n");
+			goto err_range;
+		}
 	}
 
 	return 0;

-- 
2.56.1

