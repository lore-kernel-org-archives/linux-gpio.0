Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643730;
	b=zDN5gmhQhjkVsRWcIsvLKhIjECcdn5pUfaz5m/h9UG8JevHi7AnQIo9c1+LrQzPqhcn+
	 QuOamWAmW3xtcbZeFanQ2HWSEElyPFHySk2Mye+1EaQQuJNUlDKGVaHxQURZttDbbKc7w
	 PzgI7x5YLBKHBICMbgPbXvidJX3+h+dbfLtGr0kkZQExZVv/cOlqZF5Mao+fnFhu8exjc
	 6ArD0obezQ1YOV962qFctGtHnz1WGv6SDJ4KI/vY1jy98i/iJApE74G1vbaPr8EHLz8N3
	 uOgngSu//qfehhPi368f/pcg6spCTtxiV5CafVe0X0GCTEcDIyIfppjGqNIWdldxSiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RPzkjzoBXjJZ6uUD5iBnSkrQoxsCUGjM6VkNNMohO4E=;
	b=wxIKs/eXLpcBy3KnxuZlWy6+5JcDsbXQC4+GP8//95jKMM9terFrMPsDmgnbEj5qislx
	 psaNkI3kcJ/nD8pWPyDWtn3xZLkeHBqmzHynOwuE2Qn2DDQiAS/shrZDyPWhbqwtMAb2f
	 +Yc68fOV87wrjVMCgtFNvVSW6ryS3fDEqtQsp7fE9B/gBSI7nrnOtBcadq6i6sb4clrGw
	 G84fIuFK7blc7BCDWINq0fJyKBlbBR+dFbN++efEinpKwibDjaidu7Gi9uCicwVCA2CDr
	 0wcMWx7SgkCWHgkqokpmMg1Sgn+UUJtS2DBr5v2yzekVBIEdTL2fqtHoBdB8gqYvy3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ZBxvEYFr;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A2EF606A31F
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 11:42:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A2EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ZBxvEYFr
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so24855225e9.0
        for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 03:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796643728; x=1797248528; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RPzkjzoBXjJZ6uUD5iBnSkrQoxsCUGjM6VkNNMohO4E=;
        b=ZBxvEYFrlJvLP5lN691QzHYZZRj6nBumMIrsGEm/uDvf14QHV7vMjz9/jQR5pXt5TY
         s3786jA158ba1o8LH4dzkMmWtZsqu9BIEEs9BIpyNXTCEcJFCgy1eJ4g/qXK2ZJSrZkr
         QHbaIZ+FbxuNPCARJ/cS6d87y6c0Dr6hTksXXBtDCo6J+V8qHwdxo7wMUSs/kPIPHG4b
         Ub1/gEa5vj8g8ezXq27GepxgIE527AOHQOmXah/V3VWTO+LGwCnN59dpO+A75C9DAbng
         IfYUMC8kR0lFxFq1tmlgcw7ZJJsUM7+4wZch8qQ7kG1OsEtDuCeH4vbxG1zuQAnodCGX
         +sKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643728; x=1797248528;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RPzkjzoBXjJZ6uUD5iBnSkrQoxsCUGjM6VkNNMohO4E=;
        b=O5pUY+itFNarMIwBEb2qmvOhrwSBdo1EzeUzB3jpECayg+UEuomXjqSF+4Nxdd/SeR
         AR+6VIcV0Fdt6cZfpb0yIywqwv7tmKdoHuRMRsabb93FrGPMSly6zwfi5txmZvbZ95MZ
         paoyEBiT4PKJRzrqNzy+/vOTnUBj72r/4+rK2spo53x+KevERjEE81/cQzVJGQOkNEUI
         LOQqhOZa22Fqdp6oLGJ5c2Y53ZEBfMOw3rdLX+Fg7+5vjDe1mKQvkGHSOcupMF3Ic3xu
         zrPshiJKNRw68nTJgFerdf64F2BXPsbPC+rDiwG/U3Kw9oMf89lwaL3emd1C7rcI3jn5
         3nUA==
X-Forwarded-Encrypted: i=1; AL+hErGch0ymOK0DD55u/bzPBFtu445YqJVX2Kp2buSHT0b4omvLyhCQsoybVtcTmqHpiXXpxwswoiax7WmE@vger.kernel.org
X-Gm-Message-State: APuU4Z8I2NgK+JHpAez19bZC8MEq0SvMUrCZhxbrUnH7cJ54iuhgZcP2
	nmvlgCFCDfYlP0P49raf0ILpS8rh4GRJIgD916j0t0l/+7A/L0GSvNOJkUb9uxSPFbA=
X-Gm-Gg: AZFdTZeDdZsB2Sc7mmHh14818JvkITB6p6Swp/XU6du/+TR6jNAE1deqIJHjOmzNaOY
	8dpjjEu40KLt5y8B/QhSRcrBaXBjUu/XdO3fi6hJbRuw6l3fRugHg+JbgzrXxrwg3/rTe+nnnpH
	DTI0GF4Vb5uyVdbmuCGO/+/urs7og5KviqnTA5NaAUHsJZibi7G/qRNMKHM+m7muMO8GUUlvK3O
	C95+wsce4FYqZGA3b/4S7T7OhXEMj9svH6stwTHBzBBm6KowXqjbCin9yTGzG3LbOQuLGWX8wSY
	8Olw6F1/lyI9aWFHt/tvznWgVJGHnONbPVgqqDvsx0I4H7ly4lC4IyTtWVznXaoRWpiaA3pZgeN
	N4BC4z3Kp2xs/ah3U5q1BBSWWG30j7qDZ+TUpOxpBtM1jpNGTv67lCl1NkinhQOee69aZgoCMyd
	inB9fCFJSNuQq2IcK8x8zYlvib6ss108MBzQLHbNbn7ymvaPH5hhwFVuB59ooTxjluPNSXc09bh
	N7CtSAfI0QU+yXwB5KXdBBTl6p779gTM9ihV7BiDMH9+ULm98uYVFYWfpS929AeeZ+A0cog+y9C
	7FBxwMevtjUoJYxTz1QREaw1Lwk=
X-Received: by 2002:a05:600c:46d1:b0:4bb:69f2:87f7 with SMTP id 5b1f17b1804b1-4bbeb8b07ddmr189962655e9.18.1796643728367;
        Mon, 07 Dec 2026 03:42:08 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00dafdfsm375028235e9.12.2026.12.07.03.42.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:07 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Mon, 7 Dec 2026 12:46:10 +0100
To: Xiaolei Wang <wangxiaolei01@kaihong.com>
Cc: linusw@kernel.org, florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com, daniel@dragonzap.com,
	iivanov@suse.de, andrea.porta@suse.com, phil@raspberrypi.com,
	linux-gpio@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] pinctrl: rp1: use raw spinlock for gpio regmap
Message-ID: <axacgvjxg6M6vZZk@apocalypse>
References: <20261201090717.2470936-1-wangxiaolei01@kaihong.com>
 <20261201090717.2470936-2-wangxiaolei01@kaihong.com>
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
In-Reply-To: <20261201090717.2470936-2-wangxiaolei01@kaihong.com>

Hi Xiaolei,

On 09:07 Tue 01 Dec     , Xiaolei Wang wrote:
> The rp1 gpio irq_chip callbacks run in atomic context: irq_set_type()
> is called with the irq descriptor's raw spinlock held, and the driver
> itself also disables preemption/interrupts while accessing the GPIO
> registers.  On PREEMPT_RT, however, the gpio regmap is created with the
> default spinlock_t, which becomes a sleepable rt_spin_lock.  Writing a
> register field from that atomic context therefore attempts to sleep and
> triggers a "sleeping function called from invalid context" BUG.
> 
> This is reachable from ordinary userspace: requesting a GPIO line with
> an edge trigger through the GPIO cdev ioctl ends up in irq_set_type(),
> so any application using edge-detected GPIO lines hits it on an RT
> kernel.
> 
>   Call trace:
>    __might_resched
>    rt_spin_lock
>    regmap_lock_spinlock
>    regmap_field_update_bits_base
>    rp1_gpio_irq_set_type
>    __irq_set_trigger
>    __setup_irq
>    request_threaded_irq
>    edge_detector_setup
>    linereq_create
>    gpio_ioctl
> 
> Make the gpio regmap use a raw spinlock so its lock matches the atomic
> contexts the registers are accessed from.
> 
> Fixes: 4732f079cd19 ("pinctrl: rp1: Implement RaspberryPi RP1 gpio support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
> ---
>  drivers/pinctrl/pinctrl-rp1.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp1.c
> index dd0e85c2ca33..99566a25ecb4 100644
> --- a/drivers/pinctrl/pinctrl-rp1.c
> +++ b/drivers/pinctrl/pinctrl-rp1.c
> @@ -1693,6 +1693,7 @@ static const struct regmap_config rp1_pinctrl_gpio_regmap_cfg = {
>  	.rd_table = &rp1_gpio_reg_table,
>  	.name = "rp1-gpio",
>  	.max_register = 0xb11c,
> +	.use_raw_spinlock = true,

Shouldn't we use .use_raw_spinlock = true on rp1_pinctrl_rio_regmap_cfg as well?

Regards,
Andrea

>  };
>  
>  static const struct regmap_config rp1_pinctrl_rio_regmap_cfg = {
> -- 
> 2.34.1
> 
