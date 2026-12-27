Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415155;
	b=LX/DPiXK2DfpRWoUNQOJLOPxhcDdTHU8LbPt/I5BTjLya/8BCPEc+2AOczf1vdZtGcBu
	 t1WK0hSgyMcgBvaBz1BDglZ7ncQUeS8lES6j53xSEMMfJgdEEPxQrMj5PI2dcSHwQymMS
	 H3epXn4MbKtXPZPfQaScTye+FHi2udCIZiIVEzW7XhBa4YSe+sq0GsVvGJdcEJV6ztEGU
	 aY2qxKl0mApzDwkJpWnMQHUGwXjuo8XXSwgB9OjYzDe9/RCf6qk330J7M3r2nW83bNR24
	 hEEEUHYHCa57XrsZ8+7EulylUVll1yJ1r3XrSJr36fvf9MLzQP9MTrDge6TGMrG7FUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=IAAnMXP/yg7O36xo2x2PwRfdULJFTRrPHbh1lGPJ/3GYcnCqWskeEE1oG/8jcbZkmxgq
	 zvK+6fO7I03tq1j6CqrTHzmw9E43LayPrMWm6XJ0oY1eAQYjPpL7SbHcby2AiGlohUzzD
	 zgrPSh7VstbsGRo8UvnW8DbrHmAqLL8fyR+p2uiOXrBGGQ4jcnoFLKCV2K/fhNfs4UoTZ
	 9zQI4hh82Q80RI9cYEGEDwQ8On9grK+zQ4er5dXzUw0faHp7FU29QGoDiGqM1S1hLHXDe
	 9Mh2aibPwpyJLG1YaOqibEqYaRhfOk/VlFXup9YogEujd18zTMJ8aySGqVRCaQPQQpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hWq3vKPG;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA08606A333
	for <linux-gpio@vger.kernel.org>; Sun, 27 Dec 2026 23:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA08606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hWq3vKPG
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4eff4679153so4083106f8f.2
        for <linux-gpio@vger.kernel.org>; Sun, 27 Dec 2026 15:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415153; x=1799019953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=hWq3vKPGaY4FCSR1Ls+7zTe7m1SHMCb4qKomSk9YypgVhU4K8L5WoCrDaFeZ8ZE646
         ybuEu9Cc3icxKqwojvOp7XkKSx2+jourEqt4e7dPydRHTOqvLUbxKy06UwAhv3mjUUdh
         JdvZhBYnssda6JfwNFDYENiVAkhGs95TtNML3bwLaoQ2R1vQRxHe+bBaNFdSXjM3/7Og
         GEzdK6cYu3TIhq2o8aXO5FY0yWmwILl+YFxoNHfCpsFyRu9DZ3oeJSLEaTU1KclcfC5K
         lwW7EsFnQQr4uASQ5GYqoQFwMqv1v/rK3J+vm2Ltfk1Dv0sy5JQ7+zzM3X0DtMGlKo+N
         F1jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415153; x=1799019953;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=A9UZViIR3w2LncDek3XdBTsY6EXlTmpt9GpgYSN4FLuDpIUyjNdkhThm8MpID98W+9
         +C7WS7pzYTEfZNnpPWPvSjus1NpUvzZ3pHoj4ft4i/GE5H+E1Y8WYARYw9rrY++CgvOs
         er9dMqaZ1Oe5y6anDBsxdXZGWUDUMcjRiM/2v/zZNPlZeE5Rygvp8bCM1KapwWvjjUBi
         abrX7SCprx5CR2KMMvPkT+5O9M1IKS/ffizmDpScJkrZt8bFM7xvpitJTIGr99aNI2d4
         ScMBvB7zTti8tBpdx081a/zMxZxYeeq9UNPlobS6TIzjP0JnQxtlywBavG1xyHPVUITI
         EcOw==
X-Forwarded-Encrypted: i=1; AL+hErGSlR82ZCc+sOivt8hjLrUkL9EzxbTXbSSPQJ9QGX8CUO3i4V5w8jsg9jae0nxmEQQR2+pGVKpW3/S/@vger.kernel.org
X-Gm-Message-State: AB4q+uEvE+w9KvpXD944/dT46Ap/SqXvz3+ZQeR40CPwhSPRQbsFin27
	qcBanbFV1ip5LBtC7IZD5JSy3sXmmwkfd/jGB8u/IgmFE1I1rIWiBfY2xvpSTazGyn0=
X-Gm-Gg: AZFdTZc8ViMIlaoBdRtHsMqfetdh0giYdT2rErxHf5Ax38JYmMrkO3WF4XZKhrF8+yF
	HjYBYArN9iMW7VZn460b1SOOZL2+AL9oIsaq0/E3dalHWZUweyrrUNHnZRsVNv26Ly897g+RmwN
	3V/oL6WcBHeIxPwtasbVH45c7uhqo3tHqe25IIMMCdMMH1w1AqbWGe3aqciBaQFPM7/qcPDYy8o
	+qSiBQgqYebl379qIgKvk/CSLPnK1TlV/46Lqg9eXmTrwxFGACW2rvw8NeltOfw7Pbs8PpminD7
	l2vgESYf/5FbTPf2yMXxUqP/58XIZtT9LhQZwnoVq7RyWkEH0NixSnh3jeIYgqQnrCfBsmh1rsN
	/uonrAVVq139mkxTAZ+PntqGkO64X+SZEstqp9pae8ulSs6zR/KXlUhyeO3mLLpDCieScVvi19/
	eOhfb9C/rnZQPg3Dh6H9JrV/quii7M7fo7iFT3CACz8hVZSBnwoZo4QDNJj4pPgZsCjLBMlQeKH
	yiGlNuSrVmRGxenia7cQFloUYwWpABI09ow3oQjFjR5V4zHv+dwTn8mZBw2xoqjeKzr3d61NtBh
	2OsztE1SJEHGegkJYFEQG5wMd4/vegLyXdjnuUfcg+1wZ2raw56emsUvpH84Kw==
X-Received: by 2002:a05:6000:26cb:b0:4f1:5768:1419 with SMTP id ffacd0b85a97d-4f157681581mr14981152f8f.57.1798415152736;
        Sun, 27 Dec 2026 15:45:52 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm29834605f8f.29.2026.12.27.15.45.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:45:51 -0800 (PST)
Message-ID: <857ee496-0d9e-47c6-ac94-640e9f30b36f@linaro.org>
Date: Sun, 27 Dec 2026 23:45:48 +0000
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
Subject: Re: [PATCH RFC 28/48] usb: typec: qcom-pmic-typec: Support devices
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
 <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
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
