Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111621;
	b=ZvLH1ULScgNSKM0g9Hq3hKBQaUNMHTec5xzClGM1VMhYp9Fcl0rA8QPMOvMtKsrztVXk
	 QICEUmD7Q/SqADTkKjS/nopBHftd0S4M2FooX6uYQle+KtsxYnYE8CMtkvFzviV/mOqDP
	 9I5JFKBkWwd0vdQegLKe1krQu+TBzRw/wU9B5c2k1PZAdZ92X84LoHzrMElvtpn9drjT5
	 b5rhoPe1wk7wf+vfuwklVXtrThUDAlPbGvePdBLlbLOme9n1VcsCNITdbowSGkGLli6MI
	 dooyl9PYz6VEiAyg+a6SBsQNytZ707JOzKkPJg8ptOnFuLZjXoaDRkRgV4hbUw8d2lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=uc8HImRkVLmdrB8KqmH5ZapE0y14/KgfjpyRrrFQaG4=;
	b=tU6KfZS0UivCll/6qF7EXl+vhZLPbo3e8++NUULuTfs1HXbQITcXGm85wFUVOJZHmWxB
	 Gy59TX/CBR6KkE1nU9k1bNdtl/OH94fK5rVCP1sxvZHwNNGtPqdUjZNv64cf4uIrN8NLg
	 SGGIRnrqOOfVjhXz75g105IH9yH5rdnxYATik+9P5VAvZIyzOtd2WiN0up3TuZ9nSQ7uu
	 3tTzA41p5JtV00pspju5BxN7UPKRESNpqpnY5AaozFtUd9uOTXh0HiT7oh1O+CjoiqPrY
	 9wAq2yDc0dzetbaCsGtAh3EhTCRKmhRVbtLIq8pfyv2YlfAMBuVGZT7wNZmCfTCW/yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iH+7zTkT;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8901606A32A
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 07:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8901606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iH+7zTkT
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-15dd124bbe7so19413359c88.1
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 23:53:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796111620; x=1796716420; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uc8HImRkVLmdrB8KqmH5ZapE0y14/KgfjpyRrrFQaG4=;
        b=iH+7zTkTEW5D4+TQuwMq3KwT97YykuBP5XZaTOgVjNLyMVXOyiNO0sfNBpCh9XwsId
         yuexi49WK3kk2ZUgdDzPXACvF3W9vob2cOXHwJD04o/rhBlSFx0n4mMiNICNgC3cUFAO
         xS/JN5CPf9OA8AZRx+bFA9IrISBcy7iqqkrlu8B4SDsjyZ7q8DeY4oIO4Qb4GOCWwRTR
         53UTx2R7+ylWuZA62ABUgflyD86nwrihn9LNPxJ5YpaaJyQ190O5kp7hvJbxt6NH+fxL
         DW0PreMC1Gywutk69AVEr/iHBuI93BoMDWDNc4LZquSsyHOJ5qC2x1YcALNVEoZBrTfH
         4PfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796111620; x=1796716420;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uc8HImRkVLmdrB8KqmH5ZapE0y14/KgfjpyRrrFQaG4=;
        b=y+g6hSKHZFfbTDaCfVlsLvB3WilsQcN3ScbznUS09z2rjuO+PvM7dTsHYDnk/2jBLG
         3/05euTdJqDEIVdQFdBPM7M1dVKMbPsYNwuW2VnT+bRna9pxh9qLc6X5Q686tT731fvV
         BHgMpJCj3ENv4eeIJ6UshhnPNjMIO39iQqaf4zWOf0oiCTu55wkAH7DkBg7gw9tbLH/6
         ivYcHKZ7mqqBV2QX2csb/y0008WckFSFah9JH2QZysCjUPitRH1mlUteNKB1lm0aiW8t
         NL4+qu2IikCOvmrSINxhFUN4VNypFlIx+dHx0XZUdMFQElmLGbJ2wFtDvdYU5GcGfEzU
         bvyA==
X-Forwarded-Encrypted: i=1; AL+hErHsdkca+EDpAMojsOKYGD/FbKRFDXt9qEo31+kGxfMfp+6tP6Z0hlVYQCxBhUU0ylZlQzAqf1KAuR24@vger.kernel.org
X-Gm-Message-State: APuU4Z9cbzMLPyvBM5LsdLvPEiTUIqr3AcLbEjMA1JKPuE0ZDo1LtfKT
	gGH6K9yFBDhKeztuLacLTjte8VEmsVI19RFaEq48AhdvyoN682Tk17KLKoWnR1YfC4A=
X-Gm-Gg: AZFdTZe7OCFnMi/hCpzL6vMiPb7Joe7OHK6KyI2Ioh3k0LiCzT0ELDJbWQrqQuOuRde
	qN92HhiglVZ6IkTOEM21JjVgYOzpdwDwc/iLNhCmvCufKspKrXEQvzBJgYwcWxmTul6WyxycsxB
	W+oVsB/9T/dZalwQ1NGVRhK7eHGfEJR3rpplE5fVfP3nWVup2ZsOZU3Dwpsv8LkAQGMcaYig5ze
	/nR3rhUtU7hrQzAlvl/bLdbnT8Fk7U+6Fe2goB8NgyMeJ0WrkUxYDfC4svWjXJdqEP7DwIwyRYN
	108756Dx6SjthG2BSOWcxeenk3mYsEf0/CDfI55oYWoLr3aOGmylHwO3SkuImEvXSpELEmm1hbV
	Gz86AWocpe50xW9pk8WYda7RkGqxTpU9JArjL/iMxfA634EB1V4b9pCPxouTcT1cM3wtACHee1q
	aYIHuIOLf/r3mFyjyhbbxNBVi09XPNprZllfljb8uqU343SYej3rTT+2B1kyRnFPzVDSFzMFeQx
	nndD9VlQVChsuiCC/UbQ1sS9ppWbDYFO9zZrTaVVBHxLsmgt7pjgCkoTPhrktVHAYNWu+kuUzdT
	7EexwaT3PFQTM2Inro/KZ9P60OFh
X-Received: by 2002:a05:7022:5f08:b0:144:c112:5f24 with SMTP id a92af1059eb24-1b5568f9e24mr36192756c88.25.1796111619700;
        Mon, 30 Nov 2026 23:53:39 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm83612907c88.8.2026.11.30.23.53.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:53:38 -0800 (PST)
Date: Tue, 1 Dec 2026 13:23:36 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Peng Fan <peng.fan@linux.dev>
Cc: Viresh Kumar <vireshk@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org,
	virtualization@lists.linux.dev, Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH] gpio: virtio: simplify with cleanup API
Message-ID: <aw59ALssPmsvA4Wq@vireshk-B250M-D3H>
References: <20261201-gpio-virtio-v1-1-3038754e9b26@nxp.com>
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
In-Reply-To: <20261201-gpio-virtio-v1-1-3038754e9b26@nxp.com>

On 01-12-26, 13:21, Peng Fan wrote:
> From: Peng Fan <peng.fan@nxp.com>
> 
> Use the scope-based cleanup API to replace the manual lock/unlock pairs
> and the goto-based error paths:
> 
>  - _virtio_gpio_req(): guard(mutex) holds the per-line lock over the
>    whole function and scoped_guard(mutex) covers the virtqueue add/kick
>    section, so the error paths can return directly instead of jumping
>    to an unlock label.
>  - virtio_gpio_irq_enable()/virtio_gpio_irq_disable(): scoped_guard()
>    around the disabled/masked/queue_pending updates.
>  - virtio_gpio_irq_mask()/virtio_gpio_irq_unmask() and ignore_irq():
>    guard(raw_spinlock) with direct returns, dropping the 'ignore'
>    variable and the unlock label.
>  - virtio_gpio_irq_bus_sync_unlock(): scoped_guard() with the
>    raw_spinlock_irqsave class.
> 
> No functional changes.
> 
> Signed-off-by: Peng Fan <peng.fan@nxp.com>
> ---
>  drivers/gpio/gpio-virtio.c | 84 +++++++++++++++++++---------------------------
>  1 file changed, 34 insertions(+), 50 deletions(-)
> 
> diff --git a/drivers/gpio/gpio-virtio.c b/drivers/gpio/gpio-virtio.c
> index 1bd532caffae..ff4b694db9da 100644
> --- a/drivers/gpio/gpio-virtio.c
> +++ b/drivers/gpio/gpio-virtio.c
> @@ -9,6 +9,7 @@
>   * Viresh Kumar <viresh.kumar@linaro.org>
>   */
>  
> +#include <linux/cleanup.h>
>  #include <linux/completion.h>
>  #include <linux/dma-mapping.h>
>  #include <linux/err.h>
> @@ -79,7 +80,7 @@ static int _virtio_gpio_req(struct virtio_gpio *vgpio, u16 type, u16 gpio,
>  	 * Linux always accesses a GPIO line sequentially, so this locking shall
>  	 * always go through without any delays.
>  	 */
> -	mutex_lock(&line->lock);
> +	guard(mutex)(&line->lock);
>  
>  	req->type = cpu_to_le16(type);
>  	req->gpio = cpu_to_le16(gpio);
> @@ -97,37 +98,31 @@ static int _virtio_gpio_req(struct virtio_gpio *vgpio, u16 type, u16 gpio,
>  	 * Virtqueue callers need to ensure they don't call its APIs with other
>  	 * virtqueue operations at the same time.
>  	 */
> -	mutex_lock(&vgpio->lock);
> -	ret = virtqueue_add_sgs(vgpio->request_vq, sgs, 1, 1, line, GFP_KERNEL);
> -	if (ret) {
> -		dev_err(dev, "failed to add request to vq\n");
> -		mutex_unlock(&vgpio->lock);
> -		goto out;
> +	scoped_guard(mutex, &vgpio->lock) {
> +		ret = virtqueue_add_sgs(vgpio->request_vq, sgs, 1, 1, line, GFP_KERNEL);
> +		if (ret) {
> +			dev_err(dev, "failed to add request to vq\n");
> +			return ret;
> +		}
> +		virtqueue_kick(vgpio->request_vq);
>  	}
>  
> -	virtqueue_kick(vgpio->request_vq);
> -	mutex_unlock(&vgpio->lock);
> -
>  	wait_for_completion(&line->completion);
>  
>  	if (unlikely(res->status != VIRTIO_GPIO_STATUS_OK)) {
>  		dev_err(dev, "GPIO request failed: %d\n", gpio);
> -		ret = -EINVAL;
> -		goto out;
> +		return -EINVAL;
>  	}
>  
>  	if (unlikely(line->rxlen != rxlen)) {
>  		dev_err(dev, "GPIO operation returned incorrect len (%u : %u)\n",
>  			rxlen, line->rxlen);
> -		ret = -EINVAL;
> -		goto out;
> +		return -EINVAL;
>  	}
>  
>  	if (rxvalue)
>  		*rxvalue = res->value;
>  
> -out:
> -	mutex_unlock(&line->lock);
>  	return ret;
>  }
>  
> @@ -246,11 +241,11 @@ static void virtio_gpio_irq_enable(struct irq_data *d)
>  
>  	gpiochip_enable_irq(gc, d->hwirq);
>  
> -	raw_spin_lock(&vgpio->eventq_lock);
> -	irq_line->disabled = false;
> -	irq_line->masked = false;
> -	irq_line->queue_pending = true;
> -	raw_spin_unlock(&vgpio->eventq_lock);
> +	scoped_guard(raw_spinlock, &vgpio->eventq_lock) {
> +		irq_line->disabled = false;
> +		irq_line->masked = false;
> +		irq_line->queue_pending = true;
> +	}
>  
>  	irq_line->update_pending = true;
>  }
> @@ -261,11 +256,11 @@ static void virtio_gpio_irq_disable(struct irq_data *d)
>  	struct virtio_gpio *vgpio = gpiochip_get_data(gc);
>  	struct vgpio_irq_line *irq_line = &vgpio->irq_lines[d->hwirq];
>  
> -	raw_spin_lock(&vgpio->eventq_lock);
> -	irq_line->disabled = true;
> -	irq_line->masked = true;
> -	irq_line->queue_pending = false;
> -	raw_spin_unlock(&vgpio->eventq_lock);
> +	scoped_guard(raw_spinlock, &vgpio->eventq_lock) {
> +		irq_line->disabled = true;
> +		irq_line->masked = true;
> +		irq_line->queue_pending = false;
> +	}
>  
>  	irq_line->update_pending = true;
>  
> @@ -278,9 +273,8 @@ static void virtio_gpio_irq_mask(struct irq_data *d)
>  	struct virtio_gpio *vgpio = gpiochip_get_data(gc);
>  	struct vgpio_irq_line *irq_line = &vgpio->irq_lines[d->hwirq];
>  
> -	raw_spin_lock(&vgpio->eventq_lock);
> +	guard(raw_spinlock)(&vgpio->eventq_lock);
>  	irq_line->masked = true;
> -	raw_spin_unlock(&vgpio->eventq_lock);
>  }
>  
>  static void virtio_gpio_irq_unmask(struct irq_data *d)
> @@ -289,12 +283,11 @@ static void virtio_gpio_irq_unmask(struct irq_data *d)
>  	struct virtio_gpio *vgpio = gpiochip_get_data(gc);
>  	struct vgpio_irq_line *irq_line = &vgpio->irq_lines[d->hwirq];
>  
> -	raw_spin_lock(&vgpio->eventq_lock);
> +	guard(raw_spinlock)(&vgpio->eventq_lock);
>  	irq_line->masked = false;
>  
>  	/* Queue the buffer unconditionally on unmask */
>  	virtio_gpio_irq_prepare(vgpio, d->hwirq);
> -	raw_spin_unlock(&vgpio->eventq_lock);
>  }
>  
>  static int virtio_gpio_irq_set_type(struct irq_data *d, unsigned int type)
> @@ -344,7 +337,6 @@ static void virtio_gpio_irq_bus_sync_unlock(struct irq_data *d)
>  	struct virtio_gpio *vgpio = gpiochip_get_data(gc);
>  	struct vgpio_irq_line *irq_line = &vgpio->irq_lines[d->hwirq];
>  	u8 type = irq_line->disabled ? VIRTIO_GPIO_IRQ_TYPE_NONE : irq_line->type;
> -	unsigned long flags;
>  
>  	if (irq_line->update_pending) {
>  		irq_line->update_pending = false;
> @@ -352,12 +344,12 @@ static void virtio_gpio_irq_bus_sync_unlock(struct irq_data *d)
>  				NULL);
>  
>  		/* Queue the buffer only after interrupt is enabled */
> -		raw_spin_lock_irqsave(&vgpio->eventq_lock, flags);
> -		if (irq_line->queue_pending) {
> -			irq_line->queue_pending = false;
> -			virtio_gpio_irq_prepare(vgpio, d->hwirq);
> +		scoped_guard(raw_spinlock_irqsave, &vgpio->eventq_lock) {
> +			if (irq_line->queue_pending) {
> +				irq_line->queue_pending = false;
> +				virtio_gpio_irq_prepare(vgpio, d->hwirq);
> +			}
>  		}
> -		raw_spin_unlock_irqrestore(&vgpio->eventq_lock, flags);
>  	}
>  
>  	mutex_unlock(&vgpio->irq_lock);
> @@ -366,16 +358,12 @@ static void virtio_gpio_irq_bus_sync_unlock(struct irq_data *d)
>  static bool ignore_irq(struct virtio_gpio *vgpio, int gpio,
>  		       struct vgpio_irq_line *irq_line)
>  {
> -	bool ignore = false;
> -
> -	raw_spin_lock(&vgpio->eventq_lock);
> +	guard(raw_spinlock)(&vgpio->eventq_lock);
>  	irq_line->queued = false;
>  
>  	/* Interrupt is disabled currently */
> -	if (irq_line->masked || irq_line->disabled) {
> -		ignore = true;
> -		goto unlock;
> -	}
> +	if (irq_line->masked || irq_line->disabled)
> +		return true;
>  
>  	/*
>  	 * Buffer is returned as the interrupt was disabled earlier, but is
> @@ -383,17 +371,13 @@ static bool ignore_irq(struct virtio_gpio *vgpio, int gpio,
>  	 */
>  	if (irq_line->ires.status == VIRTIO_GPIO_IRQ_STATUS_INVALID) {
>  		virtio_gpio_irq_prepare(vgpio, gpio);
> -		ignore = true;
> -		goto unlock;
> +		return true;
>  	}
>  
>  	if (WARN_ON(irq_line->ires.status != VIRTIO_GPIO_IRQ_STATUS_VALID))
> -		ignore = true;
> -
> -unlock:
> -	raw_spin_unlock(&vgpio->eventq_lock);
> +		return true;
>  
> -	return ignore;
> +	return false;
>  }
>  
>  static void virtio_gpio_event_vq(struct virtqueue *vq)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
