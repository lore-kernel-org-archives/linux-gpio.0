Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832980;
	b=pOMGLT2ZwkGM1xhHWHDNr3kk1fwlQivjaSr1t1doLiG5HNrgrUlsoLJkeA6rqN/mw+I7
	 nj0QQ4bw6sV1rXvhRqvnpYiu3jjfpbLAXwYYBsiYN2HTeeVMjpQAsIO3nCaRFXa9bq/DQ
	 s7F/uSrQELnyoy7SEjocXBZfKq2Yw+27DwHQFyY7uAiiMIgbjZEmNYGSEYOTNSCNsXu3A
	 1SP0Rrr7+qde58WzIZA+1IzglViSUPkB8nN7NNqhw4MB2wvHcZC1VAWsWKQ8D+k4dRiRJ
	 s+IeUxi/wtjB1+ExkdX//RGX8fERDnWfJJtwJhAV9I1skw1DcPot445pZaArXFqgxTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=hN3kXwKDdN49mEJpr5RUgg9awtsd7Z1RKpDM3oBuStk=;
	b=t2rwGmtr3Fm4NaciS9+t7bYNDGbp3CC+IztEQnSE3ZguRIC68z5cXPRWgiuQ5ACAFv8Z
	 0dUiQOaxbwaJ8vP4rank/JMBk8GTOHTIpJdWngeENezi5nJn/01A3aJnAZ8gXMTAwi6Hx
	 SY9RT5dznC/4juYHxrmiJh4QCOwrE/tRW9UKYz8RqqGQsZFAAeFiScKSgEl62zTR6ebbQ
	 vzc8eoYVflC5L/24ZJla9Q9JfBDjl4OP0h5fbdG3wDzMA36kQYzhlqDrVqu4iI+hCFI43
	 UhCPkYI1QT/fGMu9ZDg5aO7NGiyrjOXPupLjjsnSkvEB+YBYif0liJRqP9LE8bGvgIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SZ7I62Sb;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DA1606A31A
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62DA1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SZ7I62Sb
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b7839816d1so6009692c88.1
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:03:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797832979; x=1798437779; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hN3kXwKDdN49mEJpr5RUgg9awtsd7Z1RKpDM3oBuStk=;
        b=SZ7I62SbTgjc2g0jYC3+YgnwD49V3DtrIjhlF/kh40tdk0jSWEOd5brGCmmCU/6GPl
         uDxXCGuczS2hB1a/0jR/nR52w4ovz62Di0Zkv5AfdGKzZXESsRoJ4zzcDG9qhab5VC8Z
         vAYvbCKNvc4TpTCvXMMjgD8mNSS70ILKFEU36LSsBGrYA7i+Rhdx4XH0PSWW3hft+4hp
         tp9mk2aoWarF93rnN+5YYeBqEKNJOEao8ymb+0VVn2LiniC5YcrBf0pVEP3Gm5IkWqXm
         NVSJdjkAZJNTv9mAk1C7FoKZgZqLzTTgEyIPTc9OyuvyauqLOYAfrA8qb8gPS9W85IE7
         Vphg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832979; x=1798437779;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hN3kXwKDdN49mEJpr5RUgg9awtsd7Z1RKpDM3oBuStk=;
        b=yYt+yA6jGo0CsNNJapuicoL98x1/0KL2kfTtT4cIlTiXLPYvuukAIPl+yFt7Jvxv3i
         kvgWpP1u0jvjBbQOBVikY86mamWyPonzof6vVnCBxP1fZ7R88IfArHoXZJlvB1TInwnV
         gNW3ydfhx1/InH5U96EYrYpoZ7qIG5AjffFk3nXxpeaRSunD54i4amaXdG+ubFtCIcAB
         9AOQL3GSf6UpDNcdTRv0qv/fKtn8seavIkmGMno7hmqKCfG1ri7KSWhybqR034NGZ8c5
         1tx9pVkGazSqNfPKjPQTQlaSnYc3+5AbHS9BPwq8iw7Wqh53nXtak9INAbt4jlKFFpSv
         dzjQ==
X-Forwarded-Encrypted: i=1; AL+hErGQhbicrO9yaC1JEHy+CTJ531SiYjQb4RqodMlBDPpUyRWMLncKBz9Pc7dZbLzGlMHnvyGtrjsPvTf9@vger.kernel.org
X-Gm-Message-State: AB4q+uElUv8FNpwO9cBuAfV8IC/LAMXaVMaM62sjKXx0E66hUMz32lSi
	ltLsCGz6H3RXl96uzWv7W1KszKCE61WTKLP+ox8CyPkFZjxdVAAEXqkh
X-Gm-Gg: AZFdTZeqe5Xqf6BLMQmYRCIZQxtRvnW/zPOqaNY0f2uGPIjps9HHIbBlihRhnRLuPeI
	s4tNxvX0LJsvXORshwFr7/N8IfVFulpIh3pXCp/dpaMstM908HF2XI1LSZOoAK3avqg23AU4NXA
	o4bV32POHna58vNbG0nBU+RZnFuUzdms5tHq581pDVmujT+qePRZuoGkmnAczVo53mEZqgi1hRj
	bT+hcYzsYAr/nvPggV3rjZieYHy6RZhQvFCEGON6kLEO2fSUWDXzs6+B5DUyZBhxtTzf8mtj04I
	N32ByA2p7rP+kkDSXiWIBA+Tqd7eG8Er9nWk7LafaaUV/88rKg7mPGoQ1zlFJproXRSUrxEwiF5
	Ff9wUQOV+B4xak5xH1tLAPYGeYmrcYwJ83kJ0fVLQeFLQsDLBwzEotorIFW5hb3zwq/HyFc0z7L
	VdvUbMBsyUZPa06mTwMmg8iOTtwtRY4OEZ+8aGY9NpHoYMfoSOfYz2b29IUIbL7uaEZzoNK8L1M
	KWMSEOiiLlBPg0JEoim7v1UMpGEyd6+e1GTCVAe+eprtF/UmT6Rj/o8bdckKNJWHMKtkXfZZnmF
	akxWYJHSF70k0docWEkdKFv9jdRlfKKF6L/CwRCWtVX+89oOnCvojK8dErvF2PQuawDDUYH8RYA
	9Z7HaHbE2F74+HD8=
X-Received: by 2002:a05:701a:cb90:10b0:1b3:a927:f17a with SMTP id a92af1059eb24-1c14dd4c74amr5731751c88.5.1797832979449;
        Sun, 20 Dec 2026 22:02:59 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm20645546c88.13.2026.12.20.22.02.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:02:59 -0800 (PST)
Date: Sun, 20 Dec 2026 22:02:58 -0800
Message-ID: <e609899fafea2bcb4ee5da6bfbd8f57e@gmail.com>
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
Subject: Re: [PATCH v4 2/9] gpiolib: add explicit bank ID to gpio_chip and gpio_device
In-Reply-To: <20261220101410.70485-3-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com> <20261220101410.70485-3-cyan2254650260@gmail.com>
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

On Sun, Dec 20, 2026 at 06:14:03PM +0800, Pufan Jin wrote:
> +int gpio_device_get_bank_id(struct gpio_device *gdev)
> +{
> +	return gdev->has_bank_id ? gdev->bank_id : -ENOENT;
> +}
> +EXPORT_SYMBOL_GPL(gpio_device_get_bank_id);

Instead of exporting gpio_device_get_bank_id() and having reset/core.c
open-code the 2-cell vs 3-cell SOFTWARE_NODE_REFERENCE() branching and
reach into parent->fwnode, I think gpiolib should export a helper like
gpio_device_init_swnode_ref() to build the software_node_ref_args. That
keeps the encoding in one place if other callers need it later.

...
> @@ -1254,6 +1271,8 @@ int gpiochip_add_data_with_key(struct gpio_chip *gc, void *data,
>  	}
>  
>  	gdev->can_sleep = gc->can_sleep;
> +	gdev->bank_id = gc->bank_id;
> +	gdev->has_bank_id = gc->has_bank_id;

Once the existing multi-bank drivers are converted, it would also be
good to warn when adding a chip if another gpio_device already uses the
same fwnode without distinct bank IDs, so new multi-bank drivers do not
silently break lookups.

...
> +static int gpio_chip_match_by_fwnode_and_bank(struct gpio_chip *gc,
> +					      const void *data)
> +{
> +	const struct gpio_fwnode_bank_match *m = data;
> +
> +	if (!gc->gpiodev->has_bank_id || gc->gpiodev->bank_id != m->bank_id)
> +		return 0;
> +
> +	return gpio_chip_match_by_fwnode(gc, m->fwnode);
> +}

If the finder takes has_bank_id alongside bank_id and returns
ERR_PTR(-EINVAL) when a chip exists for fwnode with a mismatched
has_bank_id, gpiolib-swnode can reject both 2-cell-to-banked and
3-cell-to-unbanked mismatches directly instead of silently matching
bank 0 or deferring forever (see patch 4).

Thanks.

-- 
Dmitry
