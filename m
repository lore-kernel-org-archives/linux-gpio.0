Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833490;
	b=az3lSeAwHVUtzHCuhjXmwZvjrBkYygkf8MKV0hB754yq55T+aACZkka3oD6bbpvL1zvZ
	 5X2Lf6NoLOmsPXYNeLtJswqrcfQFaIwFGy1ellcxt7Vzp/tREEvz8VadOMb/f7vhdmi1r
	 epLGx/aXedIqHhCva8CqahP4+k9ly+C2rdoKPLfB0fnAlaxE73RAdUz122jEMxmBx4TF4
	 2xkw8OQ33tpp/3pdU+lWTPcgN7eQQ+mhqD7zh3YCEqcmPgSBOBTGwwE8QiyIeFiAJLuhE
	 V6xBBRuWJa6sUVNua3GsYoz7iXXJFgwoXN2KQ+Feaoy5zy3lG/DkVF6tx7fMWa9AcVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=GfBR2sodMPbKT+ELyigqvTxKKKmiCHeECHi0RlxZHQE=;
	b=ndACYMVjcnxTlNKMbygcA9RfjKLElYuj2bTBNYIIJMWgAQEatR2AN51jQnufUKF8V6WQ
	 xJkzYdrflAWBdSDW+ypIOoid7gb834+MT2rE1YuFJ+UlE1sFpiXyZ4QXlAUE74Zp1nC/z
	 ixWz4Tus9aZGOL1TPlzuxLT+EQiOWTFqoVeTaOoKfLA2CwHoGf2eXiHiCS3AdOIzLOTGq
	 dLRoeIGbTwYaP2kJG37sA+7HK1SRib0mfX9nyW3pgi8Q/uyzuHhHj7HoPGhdoGlQljGyJ
	 keXfxXYWz3AttcfsZkmBOiPc1g4CrN0FJRT8vcUuArMBE8B/fCTWIJwUgqbEY/tVbNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q1dXe1zJ;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 068BC606A334
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 068BC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q1dXe1zJ
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1c00498b961so4044451c88.0
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:11:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797833489; x=1798438289; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GfBR2sodMPbKT+ELyigqvTxKKKmiCHeECHi0RlxZHQE=;
        b=Q1dXe1zJC+LWvsL3gYxM4zfiQ3mD1eD/kPZllJGGa3ES9joNgT3tVSfysE0TNvN3di
         6R33g7SvGQxJ0QUAdUvS0Z3hl2I3hoCatchMxB48nHnwgOxg3V1WgsrJ7d25bimRwl65
         rgL+DhO3QlvFjS7H4boW4TVyB8h9en8xB0hhRKDgGebr8mBBiqcGlF1Y/LtDXcMm6R4c
         DoPk6Ub5tVppLSECWqiNO3xtZbYHSL3UCTQ4+R2h7IRMZY/QP8Oq+ICa1RgzPRRgSxzD
         vueA4jXhNFV/I9LdIEnHh4+2+/o5tdbihNeI/8eNRKF6xohs19uWBT8w1Wstx8/tnAP7
         p0tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833489; x=1798438289;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GfBR2sodMPbKT+ELyigqvTxKKKmiCHeECHi0RlxZHQE=;
        b=qHdx3KW+IH/p57F7XAWClXZng5t/9yGNpjl348lNNRkS+UCsmsq698boJhjR42b6hR
         X8Dp0aYZkq6lz87L6M14AXb7XJNwhTXSCYMnl0PhCMHtl37BMonppD/qw2e4gVj9qVC4
         ISBbyh028ZqIsYD4/muuJBshOqur2BYxd7Y6vc3v/70KR8HEWPShBWSDWafWuFf3rSRi
         7ZkURe1T3/7nV32ebNmZH92zC8XXAVoYCEED8OVCUNdGu7S23q5/QwASEWrVXKqb3i15
         fJ+4BAWlapFcRAbO+iiS0HxIUlzbUPXpSxzZAVbePDpT4U116cfH/Hji7//QEIYP+EnK
         p+Yw==
X-Forwarded-Encrypted: i=1; AL+hErFEL6ebsH+A/9F8TRa+Id03YoJ7yYYqDtRhOE1micgHyVJVAmEObS+jKwyPASXr/6NXsdG3F9Ftkp7n@vger.kernel.org
X-Gm-Message-State: AB4q+uGRIgBxzHlthmoXw9XOa+w6PCmN9wHoRxAkS6QH+7QGXNU2OsXk
	jEzhZrweL5isAPgADZ+AtZb65YXavjejO9UH/3wDy43odZYvaA64R92u
X-Gm-Gg: AZFdTZcWXEXOG8lxNepLoXVv+/e5cLwmbQogrBA0kP2zASqA/YcYA+GH6eRaZy/sNPn
	rLS4Bk8QQqhMXK35+zOCrB7icbtbvTrAKxnloAj1rgi+45ZoKu7ufZpvobsdDR+BFmxJcOleXTH
	GAzcSJsU9oWAnak4cHG0+tNpFsvRbm/0Hyuon0P57UEE1F8aareyMfwwnygKXfw/kY/KDVEHHNr
	VdpDG/QAd9GhSIHmK3EE+VNgmT+05VJ8MloALy9x3dI5TyN+BtmMpHCCoQ35dy3cuVyYZa/mk0N
	ZAFlIzyTofzKkgoH3pgten4RKaTItV3bVxSmDQl1VTX127jeA4KYGBVQPcp0C2CLPjAeL2+lsKI
	mUtaktLWkyIogBCydIM5j4X91avntlu7ekOx2YReTsSfoKO8UnNrlBqI5xNsRuyIcj98kmVhdhJ
	rURIJoa+Gn5M9aJOIYjtgjPCFX7JO00wl1PLlreljrlUDPppg5d5uSrj8IcDnOrQ5WEAL023hov
	1gKTd7MN4xMmk7sLJbtLd1Xws6gzToBxh3xhLlhs9P8W8AHc3+LNBilNELxweXpquK7hd3Kg5CW
	D/kF8SegzxY3HFXNCymWmJkj4di+pLlWXwiN7gUe70vfMscFwrYz/lzG3ZVtMnY9+ndl44seGLy
	SFjht0rgGYJaWA3E=
X-Received: by 2002:a05:7300:ed18:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-38a9cd81caamr9707763eec.3.1797833488867;
        Sun, 20 Dec 2026 22:11:28 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3927a5sm20811589eec.22.2026.12.20.22.11.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:11:28 -0800 (PST)
Date: Sun, 20 Dec 2026 22:11:27 -0800
Message-ID: <609b05ff4f2db717aa07e6e5af4caa80@gmail.com>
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
Subject: Re: [PATCH v4 4/9] gpiolib: swnode: support 3-cell bank references
In-Reply-To: <20261220101410.70485-5-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com> <20261220101410.70485-5-cyan2254650260@gmail.com>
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

On Sun, Dec 20, 2026 at 06:14:05PM +0800, Pufan Jin wrote:
> @@ -39,8 +41,25 @@ static struct gpio_device *swnode_get_gpio_device(struct fwnode_handle *fwnode)
>  	    gdev_node == &swnode_gpio_undefined)
>  		return ERR_PTR(-ENOENT);
>  
> -fwnode_lookup:
> -	return gpio_device_find_by_fwnode(fwnode) ?: ERR_PTR(-EPROBE_DEFER);
> +	switch (args->nargs) {
> +	case 2:
> +		gdev = gpio_device_find_by_fwnode(args->fwnode);
> +		*offset = args->args[0];
> +		*flags = args->args[1];
> +		break;

If args->fwnode belongs to a banked multi-bank controller,
gpio_device_find_by_fwnode() silently resolves to bank 0 instead of
rejecting the 2-cell reference with -EINVAL.

> +	case 3:
> +		if (args->args[0] > U16_MAX)
> +			return ERR_PTR(-EINVAL);
> +		gdev = gpio_device_find_by_fwnode_and_bank(args->fwnode,
> +							   args->args[0]);
> +		*offset = args->args[1];
> +		*flags = args->args[2];
> +		break;

And in the opposite direction, if an unbanked chip is already registered
for args->fwnode, gpio_device_find_by_fwnode_and_bank() returns NULL and
this turns a permanent mismatch into -EPROBE_DEFER forever instead of
returning -EINVAL.

> +	default:
> +		return ERR_PTR(-EINVAL);
> +	}
> +
> +	return gdev ?: ERR_PTR(-EPROBE_DEFER);
>  }
>  
>  static int swnode_gpio_get_reference(const struct fwnode_handle *fwnode,
> @@ -48,19 +67,22 @@ static int swnode_gpio_get_reference(const struct fwnode_handle *fwnode,
>  				     struct fwnode_reference_args *args)
>  {
>  	/*
> -	 * We expect all swnode-described GPIOs have GPIO number and
> -	 * polarity arguments, hence nargs is set to 2.
> +	 * Pass 0 so software_node_get_reference_args() returns the stored
> +	 * argument count (2 cells for offset/flags or 3 cells for
> +	 * bank/offset/flags) without falling back to fwnode->secondary.
>  	 */
> -	return fwnode_property_get_reference_args(fwnode, propname, NULL, 2, idx, args);
> +	return fwnode_call_int_op(fwnode, get_reference_args, propname,
> +				  NULL, 0, idx, args);
>  }

Stopping secondary fallback here also drops it from swnode_gpio_count(),
and gpiod_count() in gpiolib.c does not check fwnode->secondary. That
will regress gpiod_count() and gpiod_get_array() when a device has a
primary software node and GPIOs on fwnode->secondary, so gpiod_count()
needs to fall back to fwnode->secondary on -ENOENT.

Thanks.

-- 
Dmitry
