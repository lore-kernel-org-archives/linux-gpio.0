Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833273;
	b=uucWVtUM/6dctRe2b1cjiJAmp8Im70ZYNPQtshi9AdIk1nwA/bjke68+WvGk1rNFowHC
	 XZDSX7qXnXoQ0YQJ7fpjdjHeElEeXUUHB4qlEQ0Wtg6KRiVvpywfZVX2ErdIwwRbQDaT2
	 w01vEcXBmH4ODAe+NKk+eqjsNwDtRDzFGkjt5i/+HNCiJ17OHpbetXf1h9HIIWsdYGl8t
	 azKUbZDFvagNK0e/JtgvZ3sNudCMNfZqvECIgxXA9NV/1wdYw869CD4n/ZQyEwl8aeAF/
	 K/Yod4A55HJG61ChWihGKb0KD/kZGlUfB0vtJCDsIPAidtwlA+lt78dZK+/5oHzH+iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=boFrPcHzhKZJV0Lm2+DpOHV/W5NzfLS4h04toXqyejA=;
	b=Aa8wkfqErAMSBxX70UaEiBiMr4sB81W5dkJ+ekzjnvOBxorTCao8zdE8/46N06e7IIvB
	 az/gTYj57SbocjstzfPLL4PY5MedoyWTXVvji28Ebs0XgyMxBgoDN0m4NZTbnYeltWWxt
	 LtWbp/iZvCaPmyD3EU0zTs3lss7b+VdV/1MMSYmI6wCBmCOUg+55wyXBIClZr3pUBvthk
	 kHYhDAb6ynkO6rGkGHyx5GZTfh0c6fwsIfBYsT+mDH8H4wE6gcBASnQpMTElAxLzg9IDH
	 UBLYxmbSvuZHYo4ndPTXLU6iaRvA853nANOWdhmW7gwd5ogdLZYy/+7Blrb9qAMznzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChsddyyW;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BCB3606A333
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BCB3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChsddyyW
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5cd9b3131so479263c88.1
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797833271; x=1798438071; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=boFrPcHzhKZJV0Lm2+DpOHV/W5NzfLS4h04toXqyejA=;
        b=ChsddyyWxcMSdxSRyvFzYzNgr4ZcbOYXE8G1D+AaHaWeKTsb40KEihXcbQPxkl7jw0
         u5j5RVUMddLR8WUlKT0fWL8+g0qwWYdB3B4VGTuUBW/zEQ6nsW5OGuH3R5unt1jqcypa
         9VwN6UE72UTx+Uh8bREwFeV6JtM+LuPepdXbJe/dqZFKyPRcG1kRxJgjRBGpA1X4o5qe
         OAybd6TRKSQ4FsrcZaoMuGTmcEHwxu9cKj3fg/W6ts44ukZUXU/q7UozkF1eQ8pxicjk
         mo0JX4dDLgCNABhV9zQppW+7uqxeLvfdfdOepRryTBeOgbq+WJytDy9GocwMSRYhWDMM
         DFIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833271; x=1798438071;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=boFrPcHzhKZJV0Lm2+DpOHV/W5NzfLS4h04toXqyejA=;
        b=hldw2hTr6ku3PFySFRYz0M5+3qLZFwLrbKTkRxhcg7ORkrLyZX0zzQves275OL95oA
         LtZlkilWZoaFaYoGT4u84JcAgcfcx+ydWxvaCmerlsXwqTrq7M2/5sVBpoNPtENHh7Ax
         CNIgSLyOClVO3h/ZnIFZ+rFx27pPE2a+WZquXpLcD3NO2RAxf/elbptbIqp1yW35tpTT
         EFURCMydwXVKJ/4VRpVv2ZrtnkTuCgKV1vG92gLoa7oKh9ljJjdNTwUzL/1GiyOxENfH
         Rl/+DTemJ5iDak59gjI+QvKryBvKmi5SL9FNqqUbY27I4M14fmfVtVlovP/h/mPdFt8X
         DF7w==
X-Forwarded-Encrypted: i=1; AL+hErHFbVQRCX4ze4ZNp/OP1/6BUOVT/Bc989fMlJ1/HsiLJ2GpUBs/nCcasCiAaqApQUP6j4Di+qixTzTA@vger.kernel.org
X-Gm-Message-State: AB4q+uERmVH55kvtdv4Hc00JHDQ3SBDVFpPA2wo4H4UH8ySfHoWLjY/G
	ql8t8FFXtMGHV86O3VgceNVMlxaxHS9G+NnMP1oCtl/u3pgQn4FogZsC
X-Gm-Gg: AZFdTZdMOaHsuv9juo/DXrakfwbJrHdEV9IsVtiIMURSR9n9cBl61cGMltKv4sVteOu
	/nnOrn0D44TuKYch8/T1PcEF8vgP6lA7HpBdfZP3Y4wdSr1eEeivbnVKS4YCs++qB47t8pDKPza
	ut7+ssOP8gUT7YU7pgDDm3TB6151JidBHHuz0LE8YUHlZq2oTS7tR9y60P3XlJ3uCWjC+AbZr1x
	tRnf/hZ/CE4OJ/ZRm4hEsr0qzAjanSfZscKiX3vGDI2AvYhw3lBN/OYpFOvze9XOCUphwRLi0wi
	SKqsNvgDWa36BeP+7Sy5boa8iArqIe3IoFRiLJv35A3mldJ0aDUQ2kcPG366PGaBRyHBwOXDyX2
	w0IHfvkO4V+khXdTloZy5z4GXiMgbh2Ek7Kkkr8LlZMpm5Wq5t/WnYqN5IK4odEX7tn8uemGtxm
	FP2mSxIMCYUA0F69+neuKtZqeeVSODll9m2emrWnfM3wYiH+1oqActKa0+AmdBIOuJfdv/9N9GQ
	qo8TG8cErw2jAo5fAKMnDIXHBqTwXEbFRd+yblcIF8M45Te44rXpsvGozMVXh4DYSPm3ePhZv0S
	aghNV1BdVoeE2aQSrtKsqzA/RLDCGDfCeB1ce91EGacKup96KXkt/97DUo62rBVx6cdC7taY7D+
	Jpsa2bBzjyfCAPUa+hmobEI6rritt7BDXJcxP
X-Received: by 2002:a05:701b:450e:20b0:1b5:aa3f:5eda with SMTP id a92af1059eb24-1c150a8f690mr6181027c88.13.1797833271348;
        Sun, 20 Dec 2026 22:07:51 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm20655506c88.9.2026.12.20.22.07.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:07:51 -0800 (PST)
Date: Sun, 20 Dec 2026 22:07:50 -0800
Message-ID: <1c62c7bcce59aaeba28fad1fb80a37ad@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Pufan Jin <cyan2254650260@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Doug Berger <opendmb@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Yixun Lan <dlan@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-gpio@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 3/9] gpio: use explicit bank ID in multi-bank controllers
In-Reply-To: <20261220101410.70485-4-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com> <20261220101410.70485-4-cyan2254650260@gmail.com>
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

On Sun, Dec 20, 2026 at 06:14:04PM +0800, Pufan Jin wrote:
> Set the explicit bank ID via gpiochip_set_bank_id() in multi-bank GPIO
> controllers that register multiple gpio_chips under a single firmware
> node: gpio-spacemit-k1, gpio-lpc32xx, gpio-mt7621, and gpio-brcmstb.
>
> Use has_bank_id and bank_id directly in of_gpio_threecell_xlate(),
> of_gpiochip_add_pin_range(), of_gpiochip_add(), and
> gpiochip_irq_select() (also ensuring gpiochip_irq_select() verifies
> d->fwnode and d->bus_token before matching the bank index). Remove the
> now-unused of_node_instance_match callback and
> of_gpiochip_instance_match().
>
> Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>

Please split the driver conversions into per-driver patches separate
from removing of_node_instance_match. Once 2-cell lookups reject banked
controllers, the driver conversions also need to be ordered after the
swnode, gpiolib-shared, and reset/core updates so that intermediate
commits stay bisectable.

...
> diff --git a/drivers/gpio/gpio-lpc32xx.c b/drivers/gpio/gpio-lpc32xx.c
> index dfa18058ab..8c92c727b7 100644
> --- a/drivers/gpio/gpio-lpc32xx.c
> +++ b/drivers/gpio/gpio-lpc32xx.c
> @@ -519,6 +519,7 @@ static int lpc32xx_gpio_probe(struct platform_device *pdev)
>  
>  	for (i = 0; i < ARRAY_SIZE(lpc32xx_gpiochip); i++) {
>  		lpc32xx_gpiochip[i].chip.parent = &pdev->dev;
> +		gpiochip_set_bank_id(&lpc32xx_gpiochip[i].chip, i);
>  		if (pdev->dev.of_node) {
>  			lpc32xx_gpiochip[i].chip.of_xlate = lpc32xx_of_xlate;
>  			lpc32xx_gpiochip[i].chip.of_gpio_n_cells = 3;

With bank IDs set on each bank, can we drop lpc32xx_of_xlate() and let
of_gpiochip_add() wire up of_gpio_threecell_xlate() instead?

Thanks.

-- 
Dmitry
