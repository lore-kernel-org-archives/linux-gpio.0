Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482102;
	b=BemnQ9SD+7CmvYFBrdQjnJQuWTDIhv8koBHgvVM+knAidnb9xOv+EWFhyK9rcts/9F3I
	 /nojJVDSvFef2Q0yAaybCvGmDSkdDaAKQ9QxvdLn0GNS/Ef155KMY7dQhpBhCAlbNPhZc
	 5vFU97fYaYL+PjaWsFyNXME+jxn7KiSQxwcMMXjhUwTe2UA6R3TNRgSeGL6c3MmdETtvh
	 Ozwl3VMOy+yWzD2F6h6gt5wiXMMWHx9achuxSkyiV840G/4Mo1vOpuBvxq9TRKOQKd4jr
	 NIqQ41BytfAc50Y353no5nE9L7pTTV2cdaMF8Tbir6ZfXVivLNbVmbCkoTbHEdk2ZmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RYfHptIyDwS0ahGpdN/vts51ATsiQG66kmT28k2En2k=;
	b=ZqbC0VaPJQAOYarLFk0OG502w2CHXACx5PFA9ll7YH+E85i2kGMi8vzeSmCeTa+x3sbb
	 YG0kX5Odku2xizdCQXBJ7omzkbxRGVOmv5ThgP8nLHgqaCMTkH6V7/6DfYogL4u7e70JO
	 tO3oNPnrJ4uT+uEWa8yFaXA8vT5u36M+IXjapZndiOCYVS2D70weB/lxhhqwSpPEsNZwL
	 mliGgoWBqONa+khFznZ9IEK96E/XEpvmfJq2MgjsDGU1uLmnzdic68qNJLZ/1axRLI4pg
	 b5eEnAaZ3jeNvYe1EPJerUYRqKM8YAxi/uG4R6YHBHjsA599ZwD9R1ms08i82lJkmqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="l/8fBRHi";
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877D4606A31D
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 04:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 877D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=l/8fBRHi
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce150734d53so179208a12.0
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 20:35:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797482102; x=1798086902; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RYfHptIyDwS0ahGpdN/vts51ATsiQG66kmT28k2En2k=;
        b=l/8fBRHiXBeM54gLVxmcOTs5Ba1ACKyofE9JqNmCvcxppAR/WIXIksFUAtxr97D5kA
         gfMZ8H8UMj3qDZg2fkHncf2PXssZbHrAs51k7HQprNunn7YdgePSXdrFDhJfh0ifa0HW
         1G2xBJ5rRqm1WDyqIVjhxXUNs4Lj8+4ae7RrtOfunLua4mzzMEIfQIvFALV+ULobc0Ta
         b1YZ0K+IacoInMskAKmJvT3y6ZBDwR7+PApQa+91uFuOxjrFEhFSjMUQSdXOy6binAoG
         o2XqF5XI9VoU0UNb+ujgrr6jC74sfzm54MZ8uH6xRh28M61wBdGBmhWLPbD2XjatBffM
         nsWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482102; x=1798086902;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RYfHptIyDwS0ahGpdN/vts51ATsiQG66kmT28k2En2k=;
        b=F2hByvY6C0HiYcF3LFrz+arGzzZr8WPKH9UDRpauDXzgLj+OSkjcdNX64KouT/M4X7
         NNum7xuK58Fpwh4GZneQ2l+GC5FBAHx9deUbZDVm13/HTYA0uk/wn2c4WEPyf5lJDK0/
         0Bmv+sDkTRYOFj9iyg+ipDsfb8PI4YYNZN+DCwIpzEnGQGxbCkEbhKEEDaXIYPe0NvdC
         Eo/VCrTdAAmEJ5lhVM0/J6XB6UGB/gmMNFk/qh336CHMhi/w6CDJ2kWJbSxIIL9EDiD/
         Nt4h7beYWPcYhVE9I3QR6A+xepCO/EWWFLS84vLqyDEcasSvoEOpMHwKIekyXPXdpZbS
         zDxA==
X-Forwarded-Encrypted: i=1; AL+hErE7eIoJDk8QmECehxQrkAYYCEDJxUC/E7rE10ECEPK/xk2rLN0zP4GyU9jtGf6MouE6MZRVWVpIipE4@vger.kernel.org
X-Gm-Message-State: AB4q+uFLS1iLBUYP6tDwSDvRN6iqC9zkcELgTk34Jv/RxQvkGG5nyG/u
	5yxluCk6PziFbAxUx6F3OHG5SWmYRsIITrBueZQRv1LUrn85BSYWGO4BalMW81BQi408TRt5u4T
	jhByZ7as=
X-Gm-Gg: AZFdTZef+K5sDiVcIgJIziQEWBPyKQIyB82WPjvW4mKtbIDxdHtI86LbtPmXHil7CZo
	kwcmmVVo8fdYE8j6jlSNNfXyFLfXEZ7aCXDncsLzl2G+/Uc+1B7z5YzqVzMgFFalyU0z93nL6ZU
	fg2oZkkQi5pN9wDyFmWqMHz8ZN+zAmdEcRbrEgJW5yDWDELg9QGT1xj2ZHPIN8mhDDKa2iY8Coq
	ErFe/OaW0e5Aub+x4gitbISWszM/YrYriMQ9hV2oIvub7UhpEu8pOpOPSa/l5FgquNNd3MMozPw
	qqGdx0DQlNpFBZQ9agfbAnTkg/4K2ozFZEKP6tSPHWTaqvfEoUizAvYdfLYT6BKjD/pfNJEOYPy
	bBOu2txxMDDJt+fd3mkYN5qJEQAmK9ZzZprPW+ORUOX3wn58MokkT6oxp3b4W+G4/gSw49uof+3
	A0zziKtSMyosWjO5GV0uI58r7Xj6JGJjHvrRHT2QPuIMKOoKwRBTk+ywxbLC67R09Du11akOYFw
	tdNX5bok8BiaUXsGLz+WW3OySYHKMCHsYcyxQHdVV8P+3+4+VuZXU4Kh0T8hinhfCqWPqKJt/P+
	HqydT3wYALxGbTRd1SRykBxtV3RI1B+8rNVHJZnQC0lUMtlkdek=
X-Received: by 2002:a05:6a20:2d2c:b0:3fa:cfec:228a with SMTP id adf61e73a8af0-429e97ae2camr708532637.38.1797482101713;
        Wed, 16 Dec 2026 20:35:01 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d66eabsm2920858a12.15.2026.12.16.20.35.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:35:01 -0800 (PST)
Date: Thu, 17 Dec 2026 10:04:58 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Minwoo Choi <binast.c@proton.me>
Cc: Viresh Kumar <vireshk@kernel.org>, Linus Walleij <linusw@kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"soc@lists.linux.dev" <soc@lists.linux.dev>,
	"linux-gpio@vger.kernel.org" <linux-gpio@vger.kernel.org>
Subject: Re: [PATCH] pinctrl: spear: Unprepare PLGPIO clock on IRQ allocation
 failure
Message-ID: <ayNmcoHRRT7szD-2@vireshk-B250M-D3H>
References: <a4Bb3WfUsCMfqR0P7elZci3TMEvFeeFPUo5xFha2LM4b_MiL3aNqQSl7ukf4wxUQEpS3l6mjNJYTKhcarvasRfLai_jBwTZ3rwyPgnrW55c=@proton.me>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a4Bb3WfUsCMfqR0P7elZci3TMEvFeeFPUo5xFha2LM4b_MiL3aNqQSl7ukf4wxUQEpS3l6mjNJYTKhcarvasRfLai_jBwTZ3rwyPgnrW55c=@proton.me>

On 16-12-26, 13:50, Minwoo Choi wrote:
> plgpio_probe() prepares the controller clock before setting up its GPIO
> IRQ parent. If allocating the parent IRQ array fails, the direct
> -ENOMEM return bypasses the existing unprepare_clk cleanup label.
> 
> Set the error code and use that cleanup path so the clock prepare and
> unprepare calls remain balanced.
> 
> An x86_64 QEMU KUnit test forced this allocation failure in the real
> probe function. The test clock prepare count was one before the change
> and zero after it.
> 
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
> 
> Fixes: face7c04b030 ("pinctrl: spear/plgpio: Pass irqchip when adding gpiochip")
> 
> Signed-off-by: Minwoo Choi <binast.c@proton.me>
> ---
>  drivers/pinctrl/spear/pinctrl-plgpio.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
