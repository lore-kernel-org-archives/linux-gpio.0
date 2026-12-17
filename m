Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486775;
	b=jLM2deZ0c7tkUa10ZnKFHDVE9s1fDMPmV0YTaLFWk4T0ODgZEsZipbXSiMhZLhL2Te0V
	 sdEhpEK1EOrW5N2P8HEsblas2rC+Nnrr+1Z6rx+ZqU5M6Ry5mHdfkcUsqwhYG3AbgO8h5
	 vbzFwNmPnj7D0MgCml6JP1wMfkMNbxkotMI8p7ELWVezXDg+mQ9AFCyLqf/zemGbNguFi
	 kV70jVOp1xcw9nCj/RfFi94NGIQbe244Pw+WuOmUXsC15/YIE+mNcTRnlvSyupx8CU5Vv
	 aWYgEq+R8ENL2xlN4lpK7mQOjtmESne3XI3uSf8IZQz+lTELVjQblyLMCV9ZK/N3sKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=mnMvsjMWlzrIjMmMF6UHSCHaH9OaFp9eG5iEK57p+8Y=;
	b=F9BYHOyvjNvZV0jaDrx4IZisry82SpnGPGN12wtCVtlpHH7r2F95NsWAQYekq+Bsfcle
	 Os/OebZZ+JQec5uYXgp6ANFHlL1UsYpzzATRguEq6jhxepTVTqjaclhwAsd9lD54JGrh2
	 wj6JHXwlkHXp4UFEDgqwPLVAU3zcOzr6KZdLsPWfTtgVB7H2G1uvmYkpTlOFwZxR/4bo6
	 f/2xU99RY3Y6D5yR45qK1qMRzo0RPzPwFQPZMIDdSHgJHfXP3sJ1VBU9QxC8BM6fL+oOh
	 ed7xSamX9zNIc2lCesv8iJLv72eQa/QHAquxEkJw7Bzp64mSnirARwo3pkGVzXzXhBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OECS6O9N;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2ACB606A320
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 05:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2ACB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OECS6O9N
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso180337a91.0
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 21:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797486774; x=1798091574; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mnMvsjMWlzrIjMmMF6UHSCHaH9OaFp9eG5iEK57p+8Y=;
        b=OECS6O9NEqPfnZlCnDII7DArqKrhyt4MFr/JaYlY/aiGJ2sVfzNTv0Rm93xSTZ6S/6
         Za3YdPHbLUubOgb4AQWj08BUAvD8Rv+maMjh6/tyTHMmrWnI8R8cPUqNpzsIzTlVmwfn
         chyu12I+cjyi6+dDTqU83zKNvcfvEBejGjO/2kkCHKz7Th+pDt58XW6hAiQL9bV5IsAK
         1kcJOKyept3DCawrvYEWamqH4oKH6mfIrHENrnjwTyyhVXv3jW6oEzU7/cu5KOYiIOAW
         G81NJvcW20rdH2YhQLZp1eT0t5mKYL/zhvfYW+DexXjEpD9f0Auah08sNXwfkKfhLwqn
         f8tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486774; x=1798091574;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mnMvsjMWlzrIjMmMF6UHSCHaH9OaFp9eG5iEK57p+8Y=;
        b=dab2WS0dyAj8JfNRvfq9LnjT546d/QHR1GVePrAhIDHpwzOKu3SVZ180haWtj3a/Wc
         NGrf3co34UeU09vPjMnpz0itcmo7yG9k/X2aA12uWfokf4w6S+VNUUMo/O8WLDf50Fsf
         Wa0YCvKkr/cdpBLxpKhms6G7FyQEywiHOpvR9LSwcSmQdzCQX1FFJtZDsF35WJtT8inn
         V7pAG3Zwbo2NaT2VQ8qa/XE0Q5WEhLL8qTq2Aq7cqAWEZEK6E5HbwBuEpRKF4n14dPz+
         8swFA/BP0mXL7hY6bSP1ScvSfGluvI5O6zQa2yyYNSEqiLRMjOMuL6LYdcOy1J/8VZ36
         qAiQ==
X-Gm-Message-State: AB4q+uHRhryn+LXsz+RhzxOKizVFN1jqjJGDJ2edd/q57m2X5uVJTl2Z
	tavxPhIjtYnt2zq++iT2ACO5rnyu1++TSoA/6h0zaeDtaCL+AVRtRm9q01CsN6AHoLI=
X-Gm-Gg: AZFdTZdhyH3I7MgYrOV8WBr1Q6nlujU9UYRAi210y+r7W80tYSkrHbs/4Q4OpBLn4Hi
	zzMdot0lPwDIG5oFO6bAEw4+YLDiwmP5g2XUzBVNmvF04KSkgrQ4RSWUYunAftVr7DW2oHHw6hd
	K6/2Jr6dR9NF1psNs7rOWxMlYc3QZmKidKlU7Yp0qjvJJJmunpkUdp7aKhs9JfvUjXu7Z+rKCmg
	zUMTW0lIlnibNuBM5anHrMxztENvbpSHDKKdbStEPcMwuoHyAOHIQ5j2jvBNmNXVmgpalmhyxgE
	96fc+OO06gLapIFzltP5glcPBoixQrgqIeMl7NfI73ZTfBtM19Tv84cgR1oKSyycZssOe2YqKP/
	R8SfR+0WmxkKSOnerIU/0r6YCSSnNM03WnjFFs28JWDbgO32e+sdVIf05HShgHzr8YIiVGo8lwh
	du1wf9xe+TBIod5DLkc9BJ4p8Rncen1RzpC8z/HBJQXhTfXGlNT5apy2qvceOgwalQpb27ocgfX
	Mh7ys6sWyCqBnCZR1exMhyXktbdeGe8oPt8RdFVGYk0GHUm2V+mTkuQr8IIiv9lTxWNWU96XpQM
	vdH0WzzYuiElcc6HNjbKzKcjlwKT+BsRyTW4hIhtKGJoOK6w11E=
X-Received: by 2002:a17:90b:5284:b0:3b8:b73b:7338 with SMTP id 98e67ed59e1d1-3b9702562acmr587517a91.32.1797486774093;
        Wed, 16 Dec 2026 21:52:54 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96ac2119fsm1924865a91.7.2026.12.16.21.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:52:53 -0800 (PST)
Date: Thu, 17 Dec 2026 11:22:50 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Rosen Penev <rosenp@gmail.com>
Cc: linux-gpio@vger.kernel.org,
	"Enrico Weigelt, metux IT consult" <info@metux.net>,
	Viresh Kumar <vireshk@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	"open list:VIRTIO GPIO DRIVER" <virtualization@lists.linux.dev>,
	"open list:KERNEL HARDENING (not covered by other areas):Keyword:b__counted_by(_le|_be|_ptr)?b" <linux-hardening@vger.kernel.org>
Subject: Re: [PATCH v4] gpio: virtio: remove one devm_kzalloc_objs() call
Message-ID: <ayN4srhPr6bl7o_3@vireshk-B250M-D3H>
References: <20261217051017.841424-1-rosenp@gmail.com>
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
In-Reply-To: <20261217051017.841424-1-rosenp@gmail.com>

On 16-12-26, 21:10, Rosen Penev wrote:
> A flexible array member can be used to combine allocations.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
> ---
>  v4: use devm_kzalloc_flex()
>  v3: add counting field for __counted_by.
>  v2: add space in struct
>  drivers/gpio/gpio-virtio.c | 11 ++++-------
>  1 file changed, 4 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/gpio/gpio-virtio.c b/drivers/gpio/gpio-virtio.c
> index ff4b694db9da..436a2049a727 100644
> --- a/drivers/gpio/gpio-virtio.c
> +++ b/drivers/gpio/gpio-virtio.c
> @@ -54,7 +54,6 @@ struct virtio_gpio {
>  	struct virtio_device *vdev;
>  	struct mutex lock; /* Protects virtqueue operation */
>  	struct gpio_chip gc;
> -	struct virtio_gpio_line *lines;
>  	struct virtqueue *request_vq;
>  
>  	/* irq support */
> @@ -62,6 +61,8 @@ struct virtio_gpio {
>  	struct mutex irq_lock; /* Protects irq operation */
>  	raw_spinlock_t eventq_lock; /* Protects queuing of the buffer */
>  	struct vgpio_irq_line *irq_lines;
> +

Maybe a comment here mentioning this should be the last entry ?

> +	struct virtio_gpio_line lines[];
>  };
>  
>  static int _virtio_gpio_req(struct virtio_gpio *vgpio, u16 type, u16 gpio,
> @@ -550,10 +551,6 @@ static int virtio_gpio_probe(struct virtio_device *vdev)
>  	u16 ngpio;
>  	int ret, i;
>  
> -	vgpio = devm_kzalloc_obj(dev, *vgpio);
> -	if (!vgpio)
> -		return -ENOMEM;
> -
>  	/* Read configuration */
>  	gpio_names_size =
>  		virtio_cread32(vdev, offsetof(struct virtio_gpio_config,
> @@ -565,8 +562,8 @@ static int virtio_gpio_probe(struct virtio_device *vdev)
>  		return -EINVAL;
>  	}
>  
> -	vgpio->lines = devm_kzalloc_objs(dev, *vgpio->lines, ngpio);
> -	if (!vgpio->lines)
> +	vgpio = devm_kzalloc_flex(dev, *vgpio, lines, ngpio);
> +	if (!vgpio)
>  		return -ENOMEM;
>  
>  	for (i = 0; i < ngpio; i++) {

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
