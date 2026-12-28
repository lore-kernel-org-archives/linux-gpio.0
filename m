Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455368;
	b=jKg428hjMohc9MGbW7GfHnSf0sONWAEg7UBO/tw5iTgAXOzuKzO24cOsYhJldJ+jfnoE
	 he8NdBfz65YmpLfxNsyC+8yUlcv2xnehVlB6JpKmKPqPf4IZzOGM0sOlzlgt7Njpg2o+d
	 HiCCHKClkGX7C4hYPe9624RaLyHCTqLUQLWAQww5IGA7Fxtt5X+Sjb8h/BvkUeVivmagM
	 uIojV9Ker8KDRe1tSYLKj0LrvwjCmX9KzwI/b7WqxKQgfz4J0v5BfD4i8QTR8CHpXRrXp
	 Y5YLBAAfAt7cGqZXQZjgxGo00u21F2B/W180rignfiXNnB+znlAU694JujvCys9nP9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=X6sQqrS1zoPALFnRi6ZW9SUNHMJ6p3YSZAkjm5SWSkY=;
	b=awACAr+XOUlePKla418mQbmZpVDeE5e2BSH44oPcoGHLPTf0t2CDvc+VQbRuqZBbBJz+
	 jjKfrSOPYH1qlcctSxB6WotK2rRsvY1XGCYxCL8JHxbXDMwUg6em7iMaRe89/nwnRdiZl
	 /dl3nF74KUIvLESIQodU7EagKPTLk8MKFuCOWTDJk4msbuoadPd1uneFOHFnrR0Ls7DoS
	 J3ouh2igr6pZZC9vZmPqKl4tjxcQ1ggR7wyPpuMOMjD3DM85/LEW1bI7d7qEM4ZxOB15q
	 m6FMvfpDR3JlNGiBBxoPu8MaL+zCirnjR9pFZUIVvgCEyGFPHRRDJkXa0Fv0eDmFfmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FHXhyWUE;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 923DB606A683
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 10:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 923DB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FHXhyWUE
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso1384617f8f.1
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 02:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798455366; x=1799060166; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X6sQqrS1zoPALFnRi6ZW9SUNHMJ6p3YSZAkjm5SWSkY=;
        b=FHXhyWUE0VmRBx8zKXk4bbokv2MX/s8lqvp3pU+5zNbhPgHrEQmLSE5olLvSrNV5Dd
         Em5Zrj0YPp5K2uyIybMMhMKFwfCEGQWkJOD0CVnN9/v0Bo4c2i/CbaOBIDzTVywlbpkJ
         skfUth1kIheORqYjHZ1toKIAyzo6K3VFej77QDPEhCVpxItQVU2gwhmigc/hAiGoSUQl
         5LIjg9iLq4qhSHrJV3UdLUUsLeZGCBr4RKx4FlB6lH8e+aTMg+DTbW0dNASYmo6Hg6RH
         AYTeU1ARPvl2sdC9wKT19ZS56fVIaq1YtzjwLPqyLX+yMjiRfnlGCr3OiB7lGUTkABuh
         BE0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455366; x=1799060166;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X6sQqrS1zoPALFnRi6ZW9SUNHMJ6p3YSZAkjm5SWSkY=;
        b=01TThzgveiVeN3Zx3JVpeYmaS3f4+bAC1A2LxQz1G0qHypwQWm/LAstZfeSTZ5lSja
         xiAb3gkqSJJEyWXGL+LlbzxMZ/Sr12ObYjKkFcfqdPNNN1HYrNi5lIVVRuowyNLgVrCr
         j++ij5s8B8A+uowlLdw5U8fwFKxnzgJifImFo2PrbjJqDf5lEVpl9zosFpkATq3ZVtbR
         T8sjwqFO9lctxQgCP6n3QIr7LHNxj4SW0be+7WUu5RirzQm0KsnkMaBuGkpSpKFVWbzI
         RaSYnPRivNz0iW9E/o/v6hWafZ+0Fkub8IFQg6vuZTCoVpUVR4LwE5AG7M0QNqXXLhdP
         t5JQ==
X-Forwarded-Encrypted: i=1; AL+hErEhWm5WhQEK2PVCBBwU7+mlEgxc1VtT8NqT9nizOIFuW2i+YR3ArytnE6k01Ru0OCIAcYR+p6m0biq7@vger.kernel.org
X-Gm-Message-State: AB4q+uGG5VrPxSvh5sM0gwJWVghVy8AlVH3UqZyg4cv0TfFlG4nJzK3P
	SV1zmOmqQEUX+pmTxMV3h5fNNsybEhKpVf2rgi9/rTMKIWzXKtYNv1hR00b1WXZ/cx913YS6r27
	avjXmEp4=
X-Gm-Gg: AZFdTZeu5azsMCzkXJqmsDK8Re6NG+CtoMZ1R6S8aSyrRrk7h1vKpZerV/2QFjFoDDN
	+3EbbCj9zmV2IZXwaNHXMQDt8UeDitDfvz8xI0aeMCn9UvzgoFu9efrZnIItiU1YNbOVX8A+LAi
	RIcHMhfIf3n2p0lGL9kjUwIApkG9c85xa6xr7Y9ZojRxxwAEw4aSwp76P0ZkiVPypsxXGv4+mxd
	R6DV5t1WNTCMcJKRUZLFQE0+u+Llb3nK7Ar8e/zNnoemETH5JUhS2lHKHs5C3LVaKKRGymdd6x2
	LtbAQpdReTW/eO+el7ItaW4heSE7+i3ZK1l39iHi4tdPy9dYxMPotdoQa2mNlYgPHYsSH7WRMef
	ZYkdLMDLTT015u5KyPNQR/ICFty7yyZc31dB5Z+0qjSpZ7Zh+pUi8sf3UEa+pr7zxS+P0DkbmIC
	7Rz+jJxM45NUgUQtiPuAvNv/NHwaz/JbU5XUYsKYeO1FeSf0QdxuxEMDoW/403w7CILWe1SpEcn
	9YD+QKJisGevsv3GSJQi6ehDXkniNyLdItbDUhC1lPC3qV3TWvPz1dgy00ORk8oNxpPk79aXCGk
	Xc5I7LPw/4NTfO31aWU+aUPfG2Md2Fh0/dNlKTEIQcTiFl6aQfmt+DWr8V0=
X-Received: by 2002:a05:600c:a47:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bdcf8b79d0mr332208365e9.6.1798455365968;
        Mon, 28 Dec 2026 02:56:05 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm687494795e9.9.2026.12.28.02.56.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:56:05 -0800 (PST)
Date: Mon, 28 Dec 2026 11:56:03 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 4/9] pinctrl: qcom: spmi-mpp: Don't cache new config
 until it is applied
Message-ID: <azJAQ1HKVrLDufm6@linaro.org>
References: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
 <20261228-spmi-mpp-fixes-v1-4-6892b3a73c69@linaro.org>
 <sashiko-outbox-290224@kernel.org>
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
In-Reply-To: <sashiko-outbox-290224@kernel.org>

On Mon, Dec 28, 2026 at 10:29:10AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] pinctrl: qcom: spmi-mpp: unlocked whole-pad RMW races in
>   pmic_mpp_config_set()
> - [Low] pinctrl: qcom: spmi-mpp: mid-sequence write failure desyncs pad
>   cache
> --
> 
> commit 3427966c725a2db281d9ed06f89cba8e03f09821
> Author: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> pinctrl: qcom: spmi-mpp: Don't cache new config until it is applied
> 
> This commit changes pmic_mpp_config_set() to modify a local copy of
> struct pmic_mpp_pad and write it back to the cached pad only after all
> register writes succeed.
> 
> > diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> > index 98bc53f472c4d..bf13689ce77f5 100644
> > --- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> > +++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> > @@ -406,12 +406,14 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
> >  			       unsigned long *configs, unsigned nconfs)
> >  {
> >  	struct pmic_mpp_state *state = pinctrl_dev_get_drvdata(pctldev);
> > -	struct pmic_mpp_pad *pad;
> > +	struct pmic_mpp_pad *old, *pad, cpy;
> >  	unsigned param, arg;
> >  	unsigned int val;
> >  	int i, ret;
> >  
> > -	pad = pctldev->desc->pins[pin].drv_data;
> > +	old = pctldev->desc->pins[pin].drv_data;
> > +	cpy = *old;
> > +	pad = &cpy;
> >  
> >  	/* Make it possible to enable the pin, by not setting high impedance */
> >  	pad->is_enabled = true;
> > @@ -514,7 +516,12 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
> >  
> >  	val = pad->is_enabled << PMIC_MPP_REG_MASTER_EN_SHIFT;
> >  
> > -	return pmic_mpp_write(state, pad, PMIC_MPP_REG_EN_CTL, val);
> > +	ret = pmic_mpp_write(state, pad, PMIC_MPP_REG_EN_CTL, val);
> > +	if (ret < 0)
> > +		return ret;
> 
> [Severity: Low]
> Can a mid-sequence register write failure leave *old out of sync with
> hardware?
> 
> By the time pmic_mpp_config_set() writes PMIC_MPP_REG_EN_CTL, up to six
> earlier register writes (including PMIC_MPP_REG_MODE_CTL) have already
> taken effect.  Returning early leaves *old stale, so pmic_mpp_get() and
> pmic_mpp_set_mux() act on outdated fields until another call succeeds.
> 
> Updating the corresponding fields in *old right after each register write
> succeeds, once parameter validation on cpy finishes, would keep the cache
> consistent on partial write failures too.
> 
> > +
> > +	*old = cpy;
> > +	return 0;
> >  }
> 
> [Severity: Medium]
> Can this unlocked copy-and-writeback clobber concurrent updates to other
> fields of *old?
> 
> struct pmic_mpp_pad has no lock, and pinctrl_commit_state() invokes
> pmic_mpp_config_set() and pmic_mpp_set_mux() without holding
> pctldev->mutex:
> 
> CPU0                                CPU1
> pmic_mpp_config_set()
>   cpy = *old (PMIC_MPP_DIGITAL)
>   pmic_mpp_write(...)
>                                     pmic_mpp_set_mux()
>                                       old->function = PMIC_MPP_ANALOG
>                                       pmic_mpp_write_mode_ctl(...)
>   *old = cpy  <-- clobbers old->function
> 
> Previously pmic_mpp_config_set() never wrote old->function, so this
> whole-struct overwrite is a regression.  An IRQ-context pmic_mpp_set()
> (allowed since chip.can_sleep is false) can also lose out_value updates,
> and *old = cpy creates a multi-word data race with pmic_mpp_get().
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org?part=4

Both of these seem correct in principle, but not really straightforward
to fix from within the MPP driver. I just aligned the SPMI MPP driver
with the SPMI GPIO driver here, so I would leave this as-is for now. Or
we can skip this commit if you prefer, either way works for me.

Thanks,
Stephan
