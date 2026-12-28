Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455424;
	b=mzfd4+uXYGmHntelV5YGrc32FA0Ua9zy9TbmgkWlBofsK2MIxlTup/71/nR5edPZo5ph
	 CsC0jKGmjDUWl+fyI7xykQcMx3ivntCLbXSQEJQ/8EhZUtMSYesnrV0PPe35t0LUISjnL
	 3NaDUKSTjVQ8j6ve/7Bn9kfR5vL12IDJ3ktIFvdv9iFyNRIvAtxziYgcBLBXRRxmC+joa
	 BQ6VUyBS+svD4mYYVOiPSK7xLx/dq4/QJQWiCMnpXzINNW6A+GMQnFBVjXwoZxF8DMbW2
	 F418AaGn4J+1+EXuivn9+XtkE2awHwsNbqkreE8DzD3uoO5eePf6ynsCr6KhZROcuoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=fotkqgzen3BQjfJBtL0oFGVAltuFDogY/vVx0NEtMXM=;
	b=fO5mzx1+B4ymX6QFtGtAkTtoKr9nZNUaUNXMSoCVWxnCmb0V9z1mn39omflLViEPIbLB
	 0haQn+EzQsxILdmKNNPOcWp7GiihJUkx2fy/cxIei5yCTogciBtTDtpUwKIxNpdVj6CCL
	 OQh3ZSW9pBiL+2O2UpFI89J3L6enDMQo4FWnJHGkpPHXa+dk8Bj6zWhgErqiexiqONOXB
	 TR/LXZmIzrLcHzEy2tI7t0fLXdGb+XdqxZQtYVKm3+UHnZkI5TY4LBM1GCZmaBsji92Kp
	 4L6Wi4izJwJJ5dRRdbSsgY/2Z7QlNe8cXe2r1juiPovdIyPzEi4nN53Dmm7s5KaTCoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qm0ckT1c;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0971660A260F
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 10:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0971660A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qm0ckT1c
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so2916451f8f.0
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 02:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798455422; x=1799060222; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fotkqgzen3BQjfJBtL0oFGVAltuFDogY/vVx0NEtMXM=;
        b=qm0ckT1cHFZ6NdNwHcd8TNGlqNXrVL6twUST0PzRDpFstzc84wkVezgdHjTZtcotD/
         hYt7smJN8jbysH/qfYy3hRR8Nm7ASHsmIe1bplcYzF5p4FATw8kbqatnPdBBUF628Act
         jonHLy7LpOMEt/YFp6oQRQHfLXewZ0XM/mI3gPPHctKAPNAo9T0C9cloUl02P297dZ9T
         m8zDNCoFRCEdigJKq50L7MsrY+s2lNanXJ2zvZBk5rP897Y1MXkkRYglLLoNifn2EjTi
         bWELqH0b+QEadT/PgNgWQI9Yf+jh6OhS61sn3eczpDY3+AfmeP/Uinb0M/tMFSEBMU3o
         5dmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455422; x=1799060222;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fotkqgzen3BQjfJBtL0oFGVAltuFDogY/vVx0NEtMXM=;
        b=FFBRTIX7YS7YKQbR4LYQpJjEvaHqjG/Wl1z1F4PKmpyFRUuhdbJzDECIffSCSY0+lk
         AMJ3GtNc1OXyoUzxmyvjT6voX/x1NN4nMneuKf4+ApeDWThtr2olw2GZfoPrIfAHlvxL
         YyYRyfe5DLKIdfjS/I+EUTB/31BcSmCGl5tj7CFGCW5ejMzjYzfkAyCq6tkeXFRq3/yE
         rryLItgLJ/DCH4rpI/cjJx5oTst7TXX50m+4/WTJOiz6ijGWjh0pTHx23pmg7BU7EItn
         EA4QTXaDS8fBL7mpjzueGrV3KfKi60p3NdPPcTXbblNyu9S6U8EejDcpYQ5D91Dro+JY
         D9cQ==
X-Forwarded-Encrypted: i=1; AL+hErF/fx0Zzp7dl+kMab4GPS72p2pwrcqQP7G2Y8njNwAJ9+WySpJCK63no4P1JZ0NaMmrC7OZlsvqcIID@vger.kernel.org
X-Gm-Message-State: AB4q+uHMt9VeOEKz5jRBhNyC6iBOLXkZRrr19Xfc56Knr1mNDI6ylBwm
	Jm6uVlT7qYTHAaJgpfklxy1uGig/VrQ6s6f3FB/FEocl9EFwkbtGS5FbKB+/wCNcHbo=
X-Gm-Gg: AZFdTZenbSfoERikavis8KmzzMZydRZ5AaORGpKDsSeW2J0JmCu3HstizM71Vhzeg47
	GVjF4ygXWABXoy+YVoeUd7SGfL9nOqa6iRASzDfiNauj1UaDWT8fjwBqbeRZguITMM9Ml5Fn+IP
	RXNLd5OeO9tsgDxcCdkk1s0a8A8RYFvSHlGI7/LapOFMwAM3iZSowDkp03jJccqkI6iQbDcaPNc
	Nl67BARACMDg1tsQc8y1W4hWHumYoyz1Zvo+rnnUgf2NeiVWoOfKz1HTfNsUcDdEO5ajhBIhYse
	Tq5dHxfC0XHn2SLo7ExRfe4Si22b71vSdKkVVchLBOjsUP3y9YaDlpf5HPiFB0k2l+IgNMDHBAv
	XoaMv7XXcT6iGIaAZd+wfvwLUgznJNJwD3OKCjt+rWm/klSV21Dq/MluAPmLARtLtD6IBhvPegv
	1PwL2LktHF0Sk54yjWA4G6KAR0ffN5MHHnpQc8UHNrlqrO3MHkxsTARlRr+sTZ6HXfXI3yvSfw1
	xcCJxYaiGuAgFytytNwUoJoS02gN1NvfEj67a4hyqqMCch/ZZmiXdjyzDtRrGDHITVWTweYytio
	l4vo618JcKiCjOz+fODdg3AvzQLLOJpZzMECWkZy/x8GHRj4lQvc9UPT4sM=
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id 5b1f17b1804b1-4bdcf8b89fdmr323122885e9.29.1798455422321;
        Mon, 28 Dec 2026 02:57:02 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm492887875e9.4.2026.12.28.02.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:57:01 -0800 (PST)
Date: Mon, 28 Dec 2026 11:57:00 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 9/9] pinctrl: qcom: spmi-mpp: Don't add the GPIO pin
 range twice
Message-ID: <azJAfGCg-X44qDF0@linaro.org>
References: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
 <20261228-spmi-mpp-fixes-v1-9-6892b3a73c69@linaro.org>
 <sashiko-outbox-290220@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-290220@kernel.org>

On Mon, Dec 28, 2026 at 10:28:05AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] pinctrl: qcom: missing Fixes trailer in pmic_mpp_probe() bug fix
> --
> 
> commit 8feb255c4b7792fbce91ebdbddafe480aecf631c
> Author: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> > pinctrl: qcom: spmi-mpp: Don't add the GPIO pin range twice
> >
> > For device trees with "gpio-ranges" (required by the binding nowadays), the
> > gpio core already adds the pin range while registering the GPIO chip. The
> > driver adds the same range again, so it shows up twice.
> >
> > Only call gpiochip_add_pin_range() if the property is missing, to stay
> > compatible with older device trees. The SPMI GPIO driver does the same
> > since commit 149a96047237 ("pinctrl: qcom: spmi-gpio: fix gpio-hog
> > related boot issues").
> >
> > Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> [Severity: Low]
> This fixes the duplicate pin range registration from the unconditional
> gpiochip_add_pin_range() call in pmic_mpp_probe().  Should this include:
> 
> Fixes: cfb24f6ebd38 ("pinctrl: Qualcomm SPMI PMIC MPP pin controller driver")
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org?part=9

Maybe, but the change is mostly cosmetic AFAICT. Also, the original
driver was fine, it started duplicaing the pin ranges later when
"gpio-ranges" was added to the DTs. I think this is good as-is.

Thanks,
Stephan
