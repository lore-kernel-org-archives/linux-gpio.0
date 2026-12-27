Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415194;
	b=L9iN93XKAemNgRiAPRDaVckPxJJya/3948H5ab5OghXZokYjWFaaN+2r2bmIn35d2HB1
	 tGk5ME8qMw5ZpAtLRFR1NfyrivVOQ++gsipBJB2iiXzFI2HuIJHypOwV15KJC35AKpkmu
	 xF3ICvZ8Gz4dkkq61gpJqdZ2iUH/1D70rEmsweN5vDNRbLsps2IklX4Vy7cW3Tfxf4DcC
	 cT9iqedoeyGvi6PpubWDcZ4NYb9vGAUqJkurYjV5L1DAKJzICey56s6NZr6v4bjj+RZ7Y
	 neEnI4+ADv4j8/+W55EKnEYkQeit5DcmShsLADmjpytayMTAPGN7ttami5cfasfxyZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=Zc3iZpZABtcnohdOu9rqTU2YCbzStroYU8nke5NVC0Ffnii3RX7JawgWmqCznTd8k56e
	 2CdP4yedd3iK5cuhl78+3icyBAj5fnhd5oScf2CrSgODdJ9CyeyNl+4Y03KE3BXMe67FD
	 GVzY7AheT3U5lSwKwEPr6OW8IRQCjxIVBPBwtTQIZdLQQ67GSr0g0zN3+yMJCLKEJgsd/
	 aiFAKczQzPfX+8+thXvGL2b2D5ouqEnkzoN/V2LEt21l9sQ6nsYZtYCFRTvqiazKbYAy8
	 GRgcyi8BGTA07Qt04fSHb1smUF2Ylze7GD/EdMJFcgAhG01DCTb6RW8HfNbjCH2Gm/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QRKBQsgt;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A757606A332
	for <linux-gpio@vger.kernel.org>; Sun, 27 Dec 2026 23:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A757606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QRKBQsgt
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso37665325e9.1
        for <linux-gpio@vger.kernel.org>; Sun, 27 Dec 2026 15:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415193; x=1799019993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=QRKBQsgtV05SpEMHnu4HkrLyPu2IcXv0XQ1hUIAOz2k8oEeVywvguTE48ExmrPGhhR
         7Np1cWP2h1sjltXfnRifOdjVgD5SPAmUTZA33j2jA1kcK8mOSJ2RliOO67UJO+7PPv9t
         zP3TW73Ic7faruOi+yJm6gXgg2VtwIhtiFWXvtjtMhMyqZpeudaKE+azbmzafdno3tub
         jkdkbAR9Jj780nhvO8KUCAz7G53xEy4LpPvMEGpJHny48xybTvSGLMSbR7wHnMvsFwde
         2qoNB65aRLSJdyCRmJ/17zW/0xLRb7Tl5KCOM/14syzsDZCDDk9ROuOizBfjj1rv+d5P
         khGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415193; x=1799019993;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=X5sqzcEhGr3czzM50+oxiUeA6ASLskX3slfAqvb/YuP3I1Jad0T0eppBBLupXMqVq4
         jRHHfJVq3YaXGSWwErSrlz4RY39pAucgBz6lmPnY5rZqbNnIljas+N82SwLpyx26tHXJ
         2JkBAYgWbvoSXwOWZOMgKInSgS9AGpKojusNfnG8jTrJnIWZDCPMYFBlcadSbe1wpGiV
         Z4EbRMSBtuZKCIPsrcmoUwL1CzmvACmU4Rqndp1Nb4/AbV9/wtl19jIGKe2jEV8tECPK
         BCri7PcK+7zaokT1RzdGTA2C32pCatak/B/ulWrmdSAkwlDsyI+BEDrcvPaMQcBVz6W0
         tkGA==
X-Forwarded-Encrypted: i=1; AL+hErFwuxf3VatkQP4W6SwMM2EEZBSAHvZXprKAVMJ0c8vefAh7JuqbQdwVst3sRVVAPUZvHlQcAhdB4lp0@vger.kernel.org
X-Gm-Message-State: AB4q+uFKPntagNUKHjobT6r7SlBLLQaaaoyrRtbS/VBQAsqWtFJCCE0K
	H2WasNc7wZmZ1tGU2KoFVmO1hyeuzPBb7jm5t67mFaz2rZprQk8qssBnlyEFoCQZv0o=
X-Gm-Gg: AZFdTZfYf2wIaukTitRlk1/qILV8FNdDpsjav1MSGedg5u2CX+tv96TRjL5YqOkrVjA
	Q9ofYaKxUkxw65TJK4XA9IdLfq97T6I3+eztTrn17YvxGwB2oLlnN4cTLAAZzPDa6ll8FzI4BOJ
	XPywFp498wq9vX0R74l5Hows4t7kRMDhmqGK3NGjUY6ba5HKddCmPTI0MTZ0XvWEYx5aPSgLISe
	zlvfMMqEIli++vaXbpgoKOwnxtX8fhwmxR/pXjPQ+++nL5K+NNcDJiPi3ddgVoMiq3yDwW4Ujuw
	WXFvvf6NenjcEvRaETXp8LChEkz8Ka5ymZyMvVQdJR9zgRjMSYNuYLCaJOD5gD5sAjWxbYH/7qK
	VuJRw6eRPnByIlGC3wvab3jVEDonRxpQ1PJCaSXFtj+2bITdZ4Ode1Fa81dqtGjPJwDV3FqREiF
	LR9Hgr09t4p4/Ic/kn0pnToarWT8Fsbt8RAGgsaumo+nXFIhlbxL4JdCjZP192E5P5VLjFHljlY
	N1vLAeAWNAubdUfb+UGoRFJzsq6LC5UYMU140SflhA1LDFWYsW+KitdWLvhRGmrfeBNwxumReYs
	OifBbQtDZo3glFqtO4noTCpKgvAsYa0r7EPZla6rcILvJH+afRrh5q9lLX2Ahg==
X-Received: by 2002:a05:600c:4f06:b0:4bc:67b9:d1f1 with SMTP id 5b1f17b1804b1-4bdcf8beb44mr289497765e9.7.1798415192925;
        Sun, 27 Dec 2026 15:46:32 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm637774855e9.14.2026.12.27.15.46.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:46:31 -0800 (PST)
Message-ID: <74ba3a4b-f1e1-4695-a0f7-8897a70548e0@linaro.org>
Date: Sun, 27 Dec 2026 23:46:28 +0000
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 27/48] regulator: qcom_usb_vbus: Support devices
 created by the PMIC driver
To: dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>,
 Linus Walleij <linusw@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Sebastian Reichel <sre@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck
 <linux@roeck-us.net>, Nam Tran <trannamatk@gmail.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
 linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-rtc@vger.kernel.org, linux-input@vger.kernel.org,
 linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-sound@vger.kernel.org
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 27/12/2026 03:55, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The driver depends on the device node of the function for the register
> base and the match data. This prevents it from being used if the
> function is instantiated by the PMIC driver, as such a function has no
> reg or compatible properties.
> 
> Use the helpers which support both cases and add a platform device ID
> table, so that the driver can be matched and loaded for such devices.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
