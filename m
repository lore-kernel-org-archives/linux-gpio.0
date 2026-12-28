Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455085;
	b=2hu0yjrmDqQ1nd9JVJ4jUh9KCLU8EduxsZ/XxjGJRNSWVotLqKlU/XtkAKhREOu40B1h
	 uMl7Ml/yD4pw2/LJBgTkEHg++3XR2KKdMvr2LgYHt12V+2osQAlF6yUPzqJe2i5C1YetG
	 N/HHIIO6mTsd9+JT3vhdr+LoETbgyM4lVi8ZiBGxbdHts6fpdL5rPE6aVJjILiHYTwB14
	 4mUIJH524XgykGc2V+M3zNjfV98Drjli302gxqjYv30fO58Q01ovQS8b3yQ8emWIMPqjv
	 EG228H3ZfW3ZJAGq0OlcY9wh5GTzpWp9KaGnRRxIZqpaJJGYqpK32gHXGPJGSn5HyuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=X1Kkfa7GxaXKWYwOI3VtzZ2F8tUsaq0eO1yzXbAcfbE=;
	b=VUt+NzzSuEbi4TWbQwmayeBKRadveJ0JPfz3+kSbhMoevOUFtOFGoiYMQ4ZYStz+v1aN
	 XgRvqoAO1HQvLqk/Uo46c+obpY+mla5e5AWJpA/XEQYj24Ffztmj/aWuRSnk1ihjGheMj
	 RN1pMwpm4xoEN5NkAIbsSiJmLgXbDscHho8XZ/F6Q+i65poqh6VXqixVVq4OrAaa0EN89
	 sCvvP8Nv2OBM+v1btEGapIYGWim43JK4jSgQFZu4jxmsOJd4Gi1urHOcQw/XMMn3Wnb1U
	 Iyg2swFal8Cuz/9Lfy+3VqHkBOvPp1Fj5ia5zUHguN89EN1KGuTyihCxmOVTC+imTzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=solkMfA9;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC8C606A684
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 10:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBC8C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=solkMfA9
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so33962995e9.1
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 02:51:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798455083; x=1799059883; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X1Kkfa7GxaXKWYwOI3VtzZ2F8tUsaq0eO1yzXbAcfbE=;
        b=solkMfA96PS1kpHOG4zjpOq1glp2yHUz3uVDhDqaNWRYafnY/n5RYYEitWF/rmODq3
         hYj5hsW1wUAV3j0DFMOMXwNfgJyYOKYvOstZInrdbf9WW7fEhYqzpn5aaegZZ6dl2pyh
         595EcSFF5OJaLdRtp8JZQE1fwvXpDPDHMZiIF/SeoEsNb5oDu72jpTiHzfxXnMnn4IWM
         eq3O32JjoC0G4v0puDKbQy3k76/bU5BOqlSsjvU9yftUMuPICfLioewQLNj4y6ULxhtI
         R+izzJLHROz6+t1KO8ZVWXYcULEH4bN4Zzxo9C7DMRjonksqP8H5bPGMRkO9cFlPGH4V
         UzFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455083; x=1799059883;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X1Kkfa7GxaXKWYwOI3VtzZ2F8tUsaq0eO1yzXbAcfbE=;
        b=WuCTGcHeyE8WEAcMHIXxrOAEZ9o7V2kP0RAwoMlX/wzBqmsHCy2fUIjajG2wkSSASD
         UjRklaJWcWeI3/Rm76bdsKx9fLymqRKuayTQLxviiaUn9JuVAN5g9ijsCo66+pl93cH0
         9Jsr7s17YoNTB+NeuZz8elOBMu3LF23QKKs8J1F83qDw81wBemHjkP7iDuBZ5g0R87OB
         6DguSkEMYwy0JDVCHytjxqfyXNd7imPkYb8qH153S7j0Fvzcp3CBmH1h1FF8LjGR1Jj7
         NLbdXxryzArmJKjXBRxstkoHSH+ZSl8ROdPyyfq/EX1eWnaW/FlUMz1XGtMUuPHV2V9w
         W3pA==
X-Forwarded-Encrypted: i=1; AL+hErGxoQT0CjBsx9qeX9Ot6nHvuNdHen1ojHST6eNMsvH1AfaliKdtv+TA7L397zqD1d8V+P9gqMbDUTsE@vger.kernel.org
X-Gm-Message-State: AB4q+uF31L9Lcd3A65nIdCnU1nGZgMV7080ugRYUvG7n8AeQTKrKGiej
	CDBtiyDSLGXGWV6BTek1FT6kJgRmQGBrBLd4qbkOCPGKpfAYrADajbj19OZRLqCvzYE=
X-Gm-Gg: AZFdTZeHkNv6y58ZJkH6U4iguuj+cbLMhuSlhbC/BJfEoUrymkf8J1+OUi2zLRZkBpC
	N8PhAxs320piTIsVywwXM4hdHq4q3CWu6zFNN0kDgh1Q8XtzixPX351D3NXNjoRDsuSnJJHXGo0
	2/wiOTRIcpAzLojfoBf82Xe5XaOu/dLnqGgZKKB5YwK8Gi3LZKAGqrmaqPYGGQNjsgtUebwB7c3
	vghNrej8n5XeEO5XDw6Buai7/K6HwhIJ+7PmxSWRrzklHSLzW5uJOlpqmsbrLJlIltPFJ1fTLN3
	ur4nHXCj38vXqGRP1jdzZLPLQgvb2yJtsfX+M9Jde3taIjtC0nJi3Mv4BRLPwcnld/Q3lkE7jc+
	lq8efrlIM4kH4yYK0Lm0gcq7Y5Gq09N6/6Z2kW8WooE5pozZ6muJLSzdnqKmU/QkXexpa/LspaF
	k3yIcJqMl6ZTcp5F/ya1xON4lGfV5/y6+0gN+6LeA7bhdRUesfGYZrbvddSxVwo3xALSdMk/8/x
	mwRjHIV3s22lyW+G4xUSgduu45XI6Ef0dFc5oQQFx+IPyAXUK/TAvZiYofowmoc1YIbH78ICfj8
	Mpk4KSwfVpB0qJkFIvHNuhcEB50I0NrvZRcFiuKf+rTCLXWpXorlaY2zHXGXSukSr/dNNSpWznF
	V2bMB
X-Received: by 2002:a05:600c:83c4:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bdcf8a0addmr284838865e9.18.1798455083205;
        Mon, 28 Dec 2026 02:51:23 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm722133815e9.0.2026.12.28.02.51.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:51:22 -0800 (PST)
Date: Mon, 28 Dec 2026 11:51:18 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 2/9] pinctrl: qcom: spmi-mpp: Make direction changes
 exclusive
Message-ID: <azI_JgUpNsJhPkEb@linaro.org>
References: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
 <20261228-spmi-mpp-fixes-v1-2-6892b3a73c69@linaro.org>
 <sashiko-outbox-290226@kernel.org>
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
In-Reply-To: <sashiko-outbox-290226@kernel.org>

On Mon, Dec 28, 2026 at 10:30:27AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] pinctrl: spmi-mpp: pmic_mpp_config_set() output-disable drives
>   OUTPUT
> - [Low] pinctrl: spmi-mpp: missing PIN_CONFIG_OUTPUT_ENABLE in
>   pmic_mpp_config_get()
> --
> 
> commit d67827d4c2615e021c9988ab0aa77801ebcd34ce
> Author: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> pinctrl: qcom: spmi-mpp: Make direction changes exclusive
> 
> This commit updates pmic_mpp_direction_input() and
> pmic_mpp_direction_output() to disable the opposite direction when
> switching GPIO direction, and adds PIN_CONFIG_OUTPUT_ENABLE handling to
> pmic_mpp_config_set().
> 
> > diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> > index b429957c2ce99..e91fe10db9b31 100644
> > --- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> > +++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> > @@ -450,6 +450,9 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
> >  		case PIN_CONFIG_INPUT_ENABLE:
> >  			pad->input_enabled = arg ? true : false;
> >  			break;
> > +		case PIN_CONFIG_OUTPUT_ENABLE:
> > +			pad->output_enabled = arg ? true : false;
> > +			break;
> >  		case PIN_CONFIG_LEVEL:
> >  			pad->output_enabled = true;
> >  			pad->out_value = arg;
> 
> [Severity: Low]
> What happens if a pinconf caller passes PIN_CONFIG_OUTPUT_ENABLE with
> arg 0 (such as output-disable) when pad->input_enabled is false?
> 

This cannot really happen in practice because the DT bindings do not
allow it. It's only for internal use here.

> Because pmic_mpp_config_set() is the public pin_config_group_set
> callback, this now succeeds instead of returning -EINVAL and sets
> pad->output_enabled = false with pad->is_enabled = true.  In
> pmic_mpp_write_mode_ctl(), when both input_enabled and output_enabled
> are false, the else branch still programs PMIC_MPP_MODE_DIGITAL_OUTPUT
> (or PMIC_MPP_MODE_ANALOG_OUTPUT), so hardware actively drives the pin
> while pmic_mpp_config_dbg_show() reports it as an input.
> 
> Handling (!pad->input_enabled && !pad->output_enabled) in
> pmic_mpp_write_mode_ctl() or keeping the direction change in an internal
> helper would avoid exposing that mismatched state.
> 
> [Severity: Low]
> Should pmic_mpp_config_get() also handle PIN_CONFIG_OUTPUT_ENABLE to
> match pmic_mpp_config_set()?
> 
> Because pmic_mpp_pinconf_ops.is_generic is true, debugfs pinconf-groups
> queries PIN_CONFIG_OUTPUT_ENABLE through pin_config_group_get(), which
> falls through to -EINVAL and omits the output enabled state.  Matching
> the PIN_CONFIG_INPUT_ENABLE case in pmic_mpp_config_get() would keep
> get/set symmetric.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org?part=2

Anyway, I added the following fixup locally for v2 that should fix
those.

Thanks,
Stephan

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index 4611b95bdedf..ac30c0552f92 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -379,6 +379,11 @@ static int pmic_mpp_config_get(struct pinctrl_dev *pctldev,
 			return -EINVAL;
 		arg = 1;
 		break;
+	case PIN_CONFIG_OUTPUT_ENABLE:
+		if (!pad->output_enabled)
+			return -EINVAL;
+		arg = 1;
+		break;
 	case PIN_CONFIG_LEVEL:
 		arg = pad->out_value;
 		break;
@@ -494,6 +499,13 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
 		}
 	}
 
+	/*
+	 * Neither direction would be enabled, which the mode encoder turns
+	 * into digital output. Reject it before any register is written.
+	 */
+	if (!pad->input_enabled && !pad->output_enabled)
+		return -EINVAL;
+
 	val = pad->power_source << PMIC_MPP_REG_VIN_SHIFT;
 
 	ret = pmic_mpp_write(state, pad, PMIC_MPP_REG_DIG_VIN_CTL, val);
