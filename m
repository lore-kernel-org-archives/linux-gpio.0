Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351219;
	b=yIIOogQo1jYmFRUMuAkwTP741Jm1oBT+/xoeRLNqOUmC7IGAMPMsQgVCqg2nuHouc+Kr
	 tmcmxopioVYkhKa1XpIHGqZt3nHNsEfgP6Pxdaf2s3lXLbA8V1lRNv9kCZXTLdI1x94BO
	 XtbwB+MYU5ZBV3H3RPPKRnXYD+uwbwi+B4crm64uUlUR+reE4N0bDAFDYA8eE63mBoztr
	 hQNePlBN+3vgAINibihuKw3HaZbM++UJ4QSV+dMoWn1C4cNM6QLHjDxnGFNX08sWWGkwE
	 Nq3tpIrOvV2/uywQURHVlIihTWd6+Vny5gWMF5zdX/4YAE4I74LY4CEq6hmJwkxoM1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=3+7o+vgA53fVdNkqKgUGwwNq07WioeWfBW3tMZdltHA=;
	b=Yn8rsNfFLv4GrGGUhLYxWqCw3kAIYrCGZLcy8/IY8tbli2Grpnt0R5iHGHr6Noassf+S
	 xoEcuJa2O4bqMBbap9wN0t1NBm2PCbOtGQL8CcagIDUVG35+hWHymTe6OWQ4aurcfMopm
	 g7NCtdnKcsbEoYEQ9iz0qa72tdqnLgNnpWF3s/pN4NN6cl8XPMV7orAwSK3ItdiCugFu2
	 /E16ma9ddhJfXkrMzONRre3dLcAbK5o4cj+kKEbG7jEQBMa8iabZUbDrx5rPBRREiAry5
	 ++lwc/Bc694N/Edk96AhqQbcn89WVTzxTBdmZ/A2VLI7lDPt1JYgcr8v2NJ9MTTg6tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqsSRINX;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E2178606A323
	for <linux-gpio@vger.kernel.org>; Sun, 27 Dec 2026 06:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2178606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqsSRINX
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b546061d58so4455193c88.1
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 22:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351218; x=1798956018; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3+7o+vgA53fVdNkqKgUGwwNq07WioeWfBW3tMZdltHA=;
        b=HqsSRINXxXc/iRPCA+mvZK49nTuStnaF4vD0Jeh51ApP9D6rbyDO7HdVNNIFhjL4wj
         RW4ijztTIHt1Izu+kQNu9+D1DH4ljkKPR14OzuPwZBKYgQcgir4oGBwQAfyVs5k6bPkf
         4PPg9MqAomNT5ZQufQomtoN9AIvd9+FBLKMSfEOOe+Tyu8xqqi35ZcmcsfSpD29/16Zi
         vAT0Y2n+JB/INzCET0GrIksbm+KSuzcL1+/y7qm3cn9+1SMYGAFlLpKNw1H14easenEO
         AYMpiC2kzGASBL1mS6/57vf6T9M7dCk98kquudRcbwP0L35klRb7s+KCio0TYEMemDM/
         aeAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351218; x=1798956018;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3+7o+vgA53fVdNkqKgUGwwNq07WioeWfBW3tMZdltHA=;
        b=HydmhPXcLyRww90GBQCNRr+xZ7mpTGPI32TRCiP6vFJ5uU2tFNMAMmeIfNcVwcVLy8
         JvmKPLlvQkitTzg321juT1cP+gWjYoDJdBeGtAh1o8IXf83SjoUeWZkeSH66I1YZc3r9
         ihtFcecnPDZSHBSN8qO+kdCeGjX5h78Ist7CGWQv7tTTbTqIXhXVwZ8nadb3GTfdT0Xi
         lffntibosU9QdSl+91zC9te5q0uiXH+Z4twYNPqqfbbTjaPXx/ALa5RIf9+1K0vhuvg4
         egknpHEceNB0WzKxh3qpBnzFzx14VoNc6V1z81EkUQ7+xAVlkfwUzsfK/fQyYOhkWiyT
         uhbg==
X-Forwarded-Encrypted: i=1; AL+hErEjKlXM/jXYL+nbRMYvjrlR2mOnGY5mdEX9YFwIw0XNfHYo2C2GLwUP6CNjTRB9FhuJS3iINx9pvKv2@vger.kernel.org
X-Gm-Message-State: AB4q+uHj3hLqQxxUvmhN2ZwKcQ66Rb67ZF01rSaC+qOtaGd+7ycDVqI8
	XVvNs+0puZsnObnlIsjl6QeR9l4IJ3dxDag+bAVRMTe4ruvXfovidSl4
X-Gm-Gg: AZFdTZePqlE73QUsZ3bsqeaU/r0JT2xhLjqbcKxQYJ2IocSHkTpRca6R1dSt6NWeaFc
	3r3CBR8rKTAv8IJ57qENgjKp2iqVdijNi6Xkds9SypNBa7VZUFvB7C1+q1SjGF9vUVUgGnYWxOa
	6Y8l3DNL2ECV6NqOOx/ZJaE+bVOpAxpxcMrdvwsohu0sYcSceMmDfKE0ASN3+A+Sm40y7Ri/Ltv
	QNh+183ZNrkaPKVHjNJ9xKGkqqT/unRElB1/1l69c6tyYvIiXan4/SSU7qTt/wcToM0LyO1lnCr
	NO5OiolhHR/04WMfrLOG0sWvbCYlTIngNBV0foSUtszPHxSbZXkgZS3bO8ShNgbHPoBk22pxJVW
	iZ2UtdOvtE1Eg7+IOYc3LP2mNErynz4XjF1NpH4SrNmUSOjjjcHgoG2s0z3RMHMcTFQvXsHPIHT
	x6JWSAyEaLva67b/B+uh5jrtF0/HsiAG2LPxviq3yHEXU56b2cZSiUYticl5RalCAWSc7KaZghr
	qOL7fcKuqukF545ISteYw9AbDSbBHs2iPuFMAjLKGGgalOGHmopoB1prcvTzyeo/OqK8KLMY899
	ZAQ4UaqaTcp4FZJGVAqJWnq+Kq0Z8qFV4F4B+6ixcpC/yFq4oa06jm/+uO2zhMI2TtF4mSGDoah
	FJZkuXSb+bJz05jc=
X-Received: by 2002:a05:701a:cb86:10b0:16d:1e24:5cc3 with SMTP id a92af1059eb24-1c9b893e7demr15812470c88.19.1798351217908;
        Sat, 26 Dec 2026 22:00:17 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:761a:7f50:ebf3:f0fd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm74160311c88.5.2026.12.26.22.00.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:00:16 -0800 (PST)
Date: Sat, 26 Dec 2026 22:00:16 -0800
Message-ID: <f8c0b248c4b5740043911e91e8430d64@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: dmitry.baryshkov@oss.qualcomm.com
Cc: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno Sá <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Sebastian Reichel <sre@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Nam Tran <trannamatk@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev,
	driver-core@lists.linux.dev,
	linux-pm@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH RFC 22/48] Input: pm8941-pwrkey - support devices created by the PMIC driver
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-22-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com> <20261227-b4-spmi-pmic-flat-v1-22-b3488aad9392@oss.qualcomm.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Dmitry,

On Sun, Dec 27, 2026 at 05:55:26AM +0200, Dmitry Baryshkov via B4 Relay wrote:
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
...
> @@ -290,18 +292,28 @@ static int pm8941_pwrkey_probe(struct platform_device *pdev)
>  		}
>  	}
>  
> -	addr = of_get_address(regmap_node, 0, NULL, NULL);
> -	if (!addr) {
> -		dev_err(&pdev->dev, "reg property missing\n");
> -		return -EINVAL;
> -	}
> -	pwrkey->baseaddr = be32_to_cpup(addr);
> +	if (platform_get_resource(pdev, IORESOURCE_REG, 0)) {
> +		error = qcom_pmic_get_base(pdev, 0, &pwrkey->baseaddr);
> +		if (error)
> +			return error;
>  
> -	if (pwrkey->data->has_pon_pbs) {
>  		/* PON_PBS base address is optional */
> -		addr = of_get_address(regmap_node, 1, NULL, NULL);
> -		if (addr)
> -			pwrkey->pon_pbs_baseaddr = be32_to_cpup(addr);
> +		if (pwrkey->data->has_pon_pbs)
> +			qcom_pmic_get_base(pdev, 1, &pwrkey->pon_pbs_baseaddr);
> +	} else {
> +		addr = of_get_address(regmap_node, 0, NULL, NULL);
> +		if (!addr) {
> +			dev_err(&pdev->dev, "reg property missing\n");
> +			return -EINVAL;
> +		}
> +		pwrkey->baseaddr = be32_to_cpup(addr);
> +
> +		if (pwrkey->data->has_pon_pbs) {
> +			/* PON_PBS base address is optional */
> +			addr = of_get_address(regmap_node, 1, NULL, NULL);
> +			if (addr)
> +				pwrkey->pon_pbs_baseaddr = be32_to_cpup(addr);
> +		}
>  	}

Why go through qcom_pmic_get_base() if you are already calling
platform_get_resource() here? Saving the resource pointer and using
res->start directly avoids the duplicate lookup and lets us drop the
dependency on soc/qcom/qcom-spmi-pmic.h. Something like this:

	res = platform_get_resource(pdev, IORESOURCE_REG, 0);
	if (res) {
		pwrkey->baseaddr = res->start;

		if (pwrkey->data->has_pon_pbs) {
			/* PON_PBS base address is optional */
			res = platform_get_resource(pdev, IORESOURCE_REG, 1);
			if (res)
				pwrkey->pon_pbs_baseaddr = res->start;
		}
	} else {
		...
	}

Otherwise this looks good to me.

Thanks.

-- 
Dmitry
