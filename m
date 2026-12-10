Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923582;
	b=cDP208VuA+xpUsGkP+0K8ygHC80syfpyE2tqzf5OIG0j9QIz0+pYNJpbCVxlXvUsRv0L
	 MnG6fR6UpT0sjH0uUIwO9JHys2wWiZiONVaxJKH85K9X/EGLmjtenPBDWneXoz9oApLEk
	 hPTqn3GZiy/XY1omKFJEkgVh913QJtqfnbQwBkYJOQABCA/4bplbqhdAkT0cgXNbBRsBd
	 DEPVdrqDsItN6cKWK8i/BFTFscaxfNLZuA1YRa7d+axK0EfnPRee90d9AB8JgP0u0gJsz
	 9SfMLbSQ9MF5eHv0LaMpRRBXljyuy3Pkwa/eWJCF0PEPdpEGd9k3O4jmSDD7atHCWwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qgsZ+9L2JGwv7Ye/H6EP6SPUONbTZ5GJ2V75O8xfInA=;
	b=zSCRMWRo8QPcaxEGNOUdSBVoivOylrpTxGDuT4G/eFeIrTjVJ8dQQEjGlXseohG0YD+k
	 SOM9z0dEXoZx8ThdVn0t1s6B10beUGdqDwRjX/np8n2xEH15iVyO3ygmtjJ+htccqc4Py
	 ohvtkWndvDfMzWezNb/z2BZkrkyCKM7ffsN0dKFFY+ATYSmfeYtinQfrXUzNEp5Nc721e
	 jkUh5LaoDcTn3VNPgWHqwuS5lEhrIPxhiFzNHTIe5EBAaWU6hKNSoolUra3CTjgM8QXms
	 FHNQO5JpUZZpXEo5AjCihvhOtqGstpyGZ2kg1O4gYFiQX49/JcrNzkueewYZ6J8C+5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FkWRQuS8;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A390606A31D
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 17:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A390606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FkWRQuS8
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc26abb0b0so797905e9.0
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 09:26:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796923580; x=1797528380; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qgsZ+9L2JGwv7Ye/H6EP6SPUONbTZ5GJ2V75O8xfInA=;
        b=FkWRQuS8mEoqnWb/p3s0wRo5oS21qJiQxhApGwLRWMhZnmpq98oY8j1b8DoonIjo2l
         vFmPcQULUSwfi8m3+IuYmBi8TsfiwCt9jzPwS71CbFQd4QPJNbqkKf/pvUNQfDiAUWoM
         +W8hmWeWBwJX9jXvd3Rn/OhWd9ZPc1xUznIqx+ae4BPpsCbvlw7VArCGLeTQpNCPEspY
         EwUAaR/hkXVUU8SgHdbf3773dkhf9xWqOLxQyBn/Or0SMXrrJpqPb91qifLPXoyd8IAD
         eVTuvt6iCse0xZILJFS4UcD/TsgrJFaV+kj9be06i2HQ8i+YGl/q6SvxOu82AG8uBYwy
         HFZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923580; x=1797528380;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qgsZ+9L2JGwv7Ye/H6EP6SPUONbTZ5GJ2V75O8xfInA=;
        b=ss+MjHN+KVoYGc+0iLM6O6k/pHaBIFfyIKuTSpQCSjBzH4GI3jnxuPPc9SHptPPhko
         OuAxU39ExSjLyHbIwO3ntsIpv3hega1fwTfRtqKTNn/J4q7RcfLE2qVSojw2xdwp5Caf
         hY4PYDvDwn1ExsSpiIwfB/zF0WMtEV6VNo9ZsSM5pvGxcdeT+eJsCU+rbPCSJqriQDW3
         P1qtoImOlktj9bbekQ7WtgvY5Ars5XKXdt2Kt0Yiy+1JCIb6a5MxJcD2Qigx8f8MTcJF
         9T/7BjlT3orxmW9hQQDjNLgfsOsC6ckZTzYcQWIffRE4d59IpJcqXr+udcqm+wojejHx
         2v1A==
X-Forwarded-Encrypted: i=1; AL+hErFJxklu+fQU+g0PvzQbtfaMfMCrzi8zBgfVlS16Wa15m+piMkh3MNatwhOstlKiFtftXYN3FB2n/CnI@vger.kernel.org
X-Gm-Message-State: APuU4Z9Aiq6G827tO6CEcWuP5vvQJU/mxpM6BYntMCYPdmr4k69xDijD
	4Vo/Yn3TWudioZ74fASx2HGiq0N8t7Ma+txHEEpu67okwsPo7IuBbh1MB/YdoFX9AGk=
X-Gm-Gg: AZFdTZchTFglGEHVpqNrTrlgz/3MmRwhUqPahWAa0WdpCOjS4aT/GuoD58c9JMbm3qX
	g9ghqo00EauSdMHoywp3gMNyJta7j8lj2SkTG25W8mJ4RHVoSKnmGelLoy9jSJ3LweFNRxzv5P5
	DNsfZPuzv7tIiD6OyrKNq7zKXNqhUF3QfDcL8LpQ5WCTkcCrwciV0aE0Bai+z2zTFFkMqoPWtQq
	/Jh1AXEg1cOUvjXOVnq/XieZ1VEITD64O7Z7h7uCsCsIxIy8ABsYqHn2kLO3dpcDsgMgoP4poAV
	GNCcWf7jhdwCh1HAwCEg1zXtKr0HDcxTiJJoJS5A4zTh3Nn0E8HqDyhOtgC4MVTtB+4B9QaB9sp
	mNzE3ijw7h+X8E31W3CgdmdmkaQMtHLzXLVspIVKXygwPEI+PeEIKkz0OzIZIfEn/iFRx1UmwgU
	o/XNy6MUnYJltx+lHFbfBYsn4hNQ/PvcToWOlyoGJXbNdg63vzbA+HXOHxVWc30BAmiQUK9fwOS
	vgdOUB6Pw7sGJpB6ygz+kPjt5w8i9wSDiNqmPCeZQeMNeRpKRqCfa1g/npx9cwDgVTHOf0B6dkP
	MwbVp5bStNua3wWdplXw0L/9fNiB
X-Received: by 2002:a05:600c:19cc:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bc27a40ea1mr321765e9.33.1796923579804;
        Thu, 10 Dec 2026 09:26:19 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e192e12b29sm7988776f8f.8.2026.12.10.09.26.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:26:19 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 18:30:23 +0100
To: Xiaolei Wang <wangxiaolei01@kaihong.com>
Cc: linusw@kernel.org, florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com, daniel@dragonzap.com,
	andrea.porta@suse.com, iivanov@suse.de, phil@raspberrypi.com,
	linux-gpio@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 2/2] pinctrl: rp1: use pinctrl_utils_free_map() for
 map cleanup
Message-ID: <axrhr41Qo7FNunww@apocalypse>
References: <20261210085905.3478639-1-wangxiaolei01@kaihong.com>
 <20261210085905.3478639-3-wangxiaolei01@kaihong.com>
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
In-Reply-To: <20261210085905.3478639-3-wangxiaolei01@kaihong.com>

Hi,

On 08:59 Thu 10 Dec     , Xiaolei Wang wrote:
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

Reviewed-by: Andrea della Porta <andrea.porta@suse.com>

Many thanks,
Andrea

> ---
>  drivers/pinctrl/pinctrl-rp1.c | 16 ++--------------
>  1 file changed, 2 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp1.c
> index 1cc037e38eb4..c37a8eed2c4a 100644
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
>  
>  static int rp1_pmx_free(struct pinctrl_dev *pctldev, unsigned int offset)
> -- 
> 2.34.1
> 
