Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643845;
	b=vaQU9PcCyEm/OsaXV4jMyTOfxQ8uHhVHF6ae8yKQW/K0XLhwDxhrtuv1X9NXsCaPqBC6
	 HTeemkDLx5qW2t0PGl8DU7JFcZk1CNB5sffVn8MwyeQawVLkWWSLVuhfh3ZgoNjRYxBM8
	 DDKPBLdlaqixVXM23tJlcDm3i5FcjjoO2lWcSr8qsffNz2pjbW237HBzu+EcsSkizuXiK
	 LgY3UXDhOdOlY5Hm1wazmX38SU3pMjPBEXAenMiHSDjKsZjO3RKj/tQGTkIPyjOG4SoQc
	 uWA/Km87kWPFD1Io56Sx9yHGB60AQFMhdOlq6rRKH1ZMo6PkgyPzGOAIzI+tJLMteBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=h1GF7NwaH/oLOFXnHdYLJa3a65SpHwVYIOWouyhIKP8=;
	b=Q/ddvNEBiguoOxp211Gx6Wuz/30ddhUs7wwHFZCWCj7dCuPL6Hb6uzUka0ueTrVNnF93
	 Ico6AthS+HBUIXs2yhVKSSiq39U5Z/j9wDiFiug5V2ilMKd+ma1/jVkqUbh4VZjcRGeGv
	 dv8oVnPh0ROoALEJ2hnaS4Ksn9fQXkpgq3EFq8pTSOzkce4gmJM3+DZHp7xMan850xtix
	 gJ0fhvNhwmNPk0ku0HtjSqA5RyOlXu7Pos4J6cRBtZDjRTOI+TPP2FNrowj/pxZV4GeDH
	 rOMEOy0zOU0FpOjZAOkzDYs/fYi0DPuBi2V9QwyWV47BFXK2DCFyu9MPQHvy18whmUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QVPby8hN;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAAA0606A333
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 11:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAAA0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QVPby8hN
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so30916505e9.1
        for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 03:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796643843; x=1797248643; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h1GF7NwaH/oLOFXnHdYLJa3a65SpHwVYIOWouyhIKP8=;
        b=QVPby8hNvkgF69IzakXzsSaK5F5wW0y19mL3y86JMHUSppbqEpsUk2tuecXq6FZzWr
         IrnNFslng0p2x/orejDd6Nqi3lcXu178IADTpFq+3r1L4qcPtFhZIWWeBHk5DOSkUjgI
         WpVGWwCrckHTDg1hbNknS4gJpLUcQL9urhhYcUfycoOppCKZ0D2XTHcAt+zU+xdoEfWB
         jmoNJm6w/MlL+s6z/lCvFb2xJpCNPh9PhOVE+xjtNLHNdhfwJ915BJAqq+ydLC+6y8J7
         /SXjo1PQ9FKSh7oQWMngzx7W2Hx+HGaKouHIFZaENnZJRQmvcuIILAgMhzLZQLYRanMT
         rriw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643843; x=1797248643;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h1GF7NwaH/oLOFXnHdYLJa3a65SpHwVYIOWouyhIKP8=;
        b=HelKFmvJhMBjHxFIvRmDXZKaK8sTcXKzpc82lgA6/m5QPwb3uwxtyM1ZnJEGCTN3HY
         X+kw+FJQwXEKWBaX+vq9UBuncoQ3dWTMD4xGOjDXxlHrEjJUID16NCtnwfQk5qPixzkp
         xR1ejkowHVbaBJAwrVhDsocN0ZB8UNzfxsyvSjgNPAUUIThJqad14taBgE+rWRzQLZn9
         LrzDCnEQe68vA67Hm13w8UJ67rYLruf9vzEu6rsYXhFOIWP+m2GknzROkOTVGU1e3W4Y
         A5IibTk5opOhGD4mS34FxatPT4Mr152Y6Vrqeov8uS9iBqj2N9ujrFqWp+ZEG++vyv8W
         v2AA==
X-Forwarded-Encrypted: i=1; AL+hErHiqyc0CKo4k0OwhDnMLpg7FRaPANYgZ13XvIMCu11I2NRdIeKHh66GV7KbX9VRfkOdSMdqs49vkeVA@vger.kernel.org
X-Gm-Message-State: APuU4Z+4M3wNAzBfE65WdS/OSzvpT70lpcI4AmmFC6Cdrg8Q03k8bnDl
	6mdVfNMRRZCMohKkM4E2Zce0LZ5WPNdHArVfCCwIvA/fYNLUCK5ucaGOi7qI5S4fJu8=
X-Gm-Gg: AZFdTZfze5tkb/rNF6eTQBFIzaHPuhHfqxSid0FAi5fc1RvbGauAh7bTeiTij/02Am1
	u5FayyHdJyyMGNDm4pUnjYWs+3HHuWBHTPljb1F8Fjtamq93xJYngSgpTqeS9xGf7pGdr+GHRsG
	78hnxuBNXP7U379uGmSBWdX3HxKcsrQlFCaTmN98uhDmO8J7RGM+2qSd+t0fcgzm/q836TXtaN2
	eJBuVmInj1+2fl/d+93K28eGjvtIS528txbtdkMCa0erhJGiAeSpzGGawY4uKsd/zFn1gC0VRnS
	68aYnK9R5slA7jwTUGpqxwSOYYIpb6GZ7khgWs80Pqm3rMB5DH1CmhsRugR1LTxExWpbxBjO//v
	oto8hI53K9QwzvNgnZTQJWMAKbYu9c8CtlNyhupFskQFidD53UaodK4qAtzF1ACTjnBz/kbq0Xo
	5SDedFQYcK4WWrnzTVp8jyyFjVlIGm5SNAI4EvDNBQPnNBwA0p4QyhuHesWjbe1nic+Qm7IhWXh
	ycCUmT9V4LHuJvkwMiTZHVXIM8f7TdoqsDd2slTsFyZdiokw6rmx7nP9fuYjkHEwoGOowvDYG2B
	WK/pLb6eQgidkcaWpJpw1QnWPxY=
X-Received: by 2002:a05:600c:6b6e:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bbeb8bb055mr160970065e9.15.1796643843333;
        Mon, 07 Dec 2026 03:44:03 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf1679cc8sm150858375e9.0.2026.12.07.03.44.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:44:02 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Mon, 7 Dec 2026 12:48:05 +0100
To: Xiaolei Wang <wangxiaolei01@kaihong.com>
Cc: linusw@kernel.org, florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com, daniel@dragonzap.com,
	iivanov@suse.de, andrea.porta@suse.com, phil@raspberrypi.com,
	linux-gpio@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] pinctrl: rp1: use pinctrl_utils_free_map() for
 map cleanup
Message-ID: <axac9ZBMP38EKTxX@apocalypse>
References: <20261201090717.2470936-1-wangxiaolei01@kaihong.com>
 <20261201090717.2470936-3-wangxiaolei01@kaihong.com>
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
In-Reply-To: <20261201090717.2470936-3-wangxiaolei01@kaihong.com>

Hi,

On 09:07 Tue 01 Dec     , Xiaolei Wang wrote:
> The rp1 driver open-codes a dt_free_map callback that frees the config
> arrays of pinctrl maps and the map array itself.  This duplicates
> pinctrl_utils_free_map(), which the pinctrl core already provides for
> exactly this purpose.
> 
> The local copy only handles CONFIGS_PIN maps.  Because the driver can
> delegate map creation to the generic pinconf DT parser, CONFIGS_GROUP
> maps may also be produced, and their config arrays would be leaked by
> the open-coded version.  The core helper handles both types, so using
> it removes the duplicate code and closes that leak at the same time.
> 
> Fixes: e3ce7b897388 ("pinctrl: rp1: Implement RaspberryPi RP1 pinmux/pinconf support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
> ---
>  drivers/pinctrl/pinctrl-rp1.c | 16 ++--------------
>  1 file changed, 2 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp1.c
> index 99566a25ecb4..bf2c300eef29 100644
> --- a/drivers/pinctrl/pinctrl-rp1.c
> +++ b/drivers/pinctrl/pinctrl-rp1.c
> @@ -1089,18 +1089,6 @@ static void rp1_pctl_pin_dbg_show(struct pinctrl_dev *pctldev,
>  		   irq, irq_type_names[pin->irq_type]);
>  }
>  
> -static void rp1_pctl_dt_free_map(struct pinctrl_dev *pctldev,
> -				 struct pinctrl_map *maps, unsigned int num_maps)
> -{
> -	int i;
> -
> -	for (i = 0; i < num_maps; i++)
> -		if (maps[i].type == PIN_MAP_TYPE_CONFIGS_PIN)
> -			kfree(maps[i].data.configs.configs);
> -
> -	kfree(maps);
> -}
> -
>  static int rp1_pctl_legacy_map_func(struct rp1_pinctrl *pc,
>  				    struct device_node *np, u32 pin, u32 fnum,
>  				    struct pinctrl_map *maps,
> @@ -1286,7 +1274,7 @@ static int rp1_pctl_dt_node_to_map(struct pinctrl_dev *pctldev,
>  	return 0;
>  
>  out:
> -	rp1_pctl_dt_free_map(pctldev, maps, reserved_maps);
> +	pinctrl_utils_free_map(pctldev, maps, reserved_maps);
>  	return err;
>  }
>  
> @@ -1296,7 +1284,7 @@ static const struct pinctrl_ops rp1_pctl_ops = {
>  	.get_group_pins = rp1_pctl_get_group_pins,
>  	.pin_dbg_show = rp1_pctl_pin_dbg_show,
>  	.dt_node_to_map = rp1_pctl_dt_node_to_map,
> -	.dt_free_map = rp1_pctl_dt_free_map,
> +	.dt_free_map = pinctrl_utils_free_map,
>  };


Reviewed-by: Andrea della Porta <andrea.porta@suse.com>

Many thanks,
Andrea

>  
>  static int rp1_pmx_free(struct pinctrl_dev *pctldev, unsigned int offset)
> -- 
> 2.34.1
> 
