Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833769;
	b=tBFW3Iwf4bOi3T40TArlZOobR9YB8VFgO3z1WES7h2A3eEBhWliWGD5XKUaSDrTVUdmw
	 dyTT/p7czeIZ5mAlsJ5QwtTeuGomI/moL4/syhcOtkZ7QztRL/8TeHpb5KLYQNDghMY+M
	 6UoAywn1eqAKnVCfKM9sfqCMyXXiS7cxoA0uQfOpjEpDRicQWvj+MxyJ8BZJnSSKJnlB5
	 zknQz/FTw71tIyzlKFdWepxuKJyrEJrnxO//FFpg738UZPNc0s5TURxoCJAemQgo6vMHV
	 TEaMGYhZ+L458M19FoE5t1ngGuMxdN8FNDeLrE7fNBdgTkquViEAxh8jJAXY/ev8Alg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=uxy8p5HX3SH7343jNLB5B0ID1xzcOP6om10wWA1zDmg=;
	b=C5LBa17yW8gake/bS8W9VY7+c/26mdqABib7RQLy/v0MUa9Pxb2c06nOwsmKNpX2sSnZ
	 s/3SuuWXKDr5RcSN8cubCnWeZ5Z7kMQ5iVcsdxc1Gt3aZ3crjovSTPLxzc63C6qlpkB7j
	 MbyhmOILPfSsB6aFCWgcu7DnN375cuC0jdvv4vINgiFVfz09rW8XVolH8BzsgojNJx/fb
	 xP3OKJ4r178t0Hh8e/NZxumN7EY6N7CQ5d06vcsZdJ7T9Ge/1jB1dRWGkSZIFTNV4+pi4
	 vzqYrhsLoirnrfluiHRGIiWU5QalGLD/ucDYaA4T6wqMjNCNrI06NTQVhqjBVRa1J9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cVHCpYiY;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0CDA606A334
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0CDA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cVHCpYiY
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so2722761c88.0
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797833768; x=1798438568; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uxy8p5HX3SH7343jNLB5B0ID1xzcOP6om10wWA1zDmg=;
        b=cVHCpYiYDfo3WhEkX+zPAOKGEary5b2wjhHcnzG3gnLOuQzlgvaAN2mx1YVyOGvMv9
         TNHYxOoWA4NUIDeD0uxxjXbXl+l2cbxYvwApTIhlZrl6WhIMvT26Jqz1llfsGSgUQ7xX
         oCcQVPUotMBjEasOwYmpguD4AO/2RqiqhQMKF0P+xfCbkJhs1lQw6XtkjmZnQxGo74md
         z44R1VeoYfAa4h0iE3wuAUD2qNlvHIhoF2rKGL9+HZFlWJSzUBI6hT9S7JyTUPewEVxS
         iJg+utxFrI+41fN34M9xUiqIbJr7r1yBtPvA/WQzIg440I3yQZiORE5r8S6MsLuNiqLG
         M1Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833768; x=1798438568;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uxy8p5HX3SH7343jNLB5B0ID1xzcOP6om10wWA1zDmg=;
        b=1O/WjHYVjsO+20nSdOrLGyUY7Svj6QaOg9bfbn6ziIgPhCfHjBTdz6360Rtq8jvrb+
         Hy9kbFzHrgHkppWsNp39O6qMN0NXQ0ZfijbuzKq1T//1N57hYrkIG4SofUdA+zrws6Ef
         gLf1+nFWPi7WbQHvODWJfqMKFWRp8oLT+3TZ+b/Ey1vaaYSNR4vGrCMBBb+PYML7mbRR
         4EtbFPlpwcqDioCNHa2oOcMItUCzCm0Cz0MUmUjuXkgIl7rIYIDRpV0oGpMNCFNvfbVA
         +MRrvazXb6dlLBtLvXHBRbJ+0crKGONE0O17yiyB/rL1UHthXVYi5kTtkuIPQqi4FhKk
         4/6g==
X-Forwarded-Encrypted: i=1; AL+hErEgZTxJ7ngMUvCpdPWnYrWtToEg8hYck4vDhi2FOvpKsrvvVsx0XcVrghVsSfc8bibd7hddN67+a8E/@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ/1h65OkL9310D20xLMKxaNERmCTPpNM1BPorPpuWDv9BMAJh
	5BdtiIC8dpW47oOr/LRrm17N+8INZMlMOxzN2QQe/doWPXE9nt4h43gJ
X-Gm-Gg: AZFdTZdpK/WEf34+WtDMAw1s5flInv96V552NzsD0F74WvBFznvJuksVv9MhDvIfqOa
	YYmj33psBfZ3/tIaD3dnuO50Ty7pHg264xqHWtiaq59ZOM/gczWm4e198QM2/ULgvTPKsOTgoi+
	Da6C4ixlgBgNJ+Kqfpi11i0UQCOkko0+KkWPic//mBysqEzfmhwuX4SBgU0j0C5fCl00LMtEkWT
	7vsQLDuFEAqIeO6ATbD3IpGKNTLlG9hc0RUGOwipcOk8Iyrn9JFZORyTUJ+k6wxK31tvjLNsGE5
	VfnugUxQd4griH6zPkm0KgSNjzK7c7sv3igFD7zRArxRPUOG6nb8Bu2IfkgzFTgnAuO3st0YEvk
	7yiPRWOYB17KK9niMXIve63UwR9vD8sKhazbp9bLZ1lu6qykCC3yIX4RWpwaTHpBP7GNNBgwWcq
	rec3liAmaqJur32bPJSzmpseBdcsX5dBKnk29NMBxQ0g7qzELa12L9gtZIpNaYtthgcGvVY/5tv
	O+BeuKnt9nCtdzExpzJs4OEqBkoEInRstgjLdZQiYeMjfa5YlTPaL9xm2rJxBusM+jGaO2K2VJG
	kSU8nMOMHggSUGSvmP0drrgvYy8ogaKnRQy99eAu1HLveH4jaIOJoIZ0vKzTJQaAAmo1F4Ruw+Z
	s1uBiAE3DCYh8/7E=
X-Received: by 2002:a05:7022:b18d:20b0:1c6:fb26:83be with SMTP id a92af1059eb24-1c6fb268848mr861349c88.18.1797833767853;
        Sun, 20 Dec 2026 22:16:07 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm21477054c88.1.2026.12.20.22.16.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:07 -0800 (PST)
Date: Sun, 20 Dec 2026 22:16:06 -0800
Message-ID: <494382d239adcb7df8157aa72a6ad766@gmail.com>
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
Subject: Re: [PATCH v4 6/9] gpiolib: shared: match reset-gpio against translated entry offset
In-Reply-To: <20261220101410.70485-7-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com> <20261220101410.70485-7-cyan2254650260@gmail.com>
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

On Sun, Dec 20, 2026 at 06:14:07PM +0800, Pufan Jin wrote:
> +	struct gpio_device *gdev __free(gpio_device_put) =
> +		gpio_device_find_by_reference(reset_fwnode, "reset-gpios",
> +					      &aux_args, &offset, NULL);
> +	if (IS_ERR(gdev))
> +		return false;
>  
> -		fwnode_handle_put(ref_args.fwnode);
> -		fwnode_handle_put(aux_args.fwnode);
> +	scoped_guard(mutex, &entry->lock)
> +		match = (gpio_device_to_device(gdev) == parent) &&
> +			(aux_args.fwnode == entry->fwnode) &&
> +			(offset == entry->offset);

The bot's point about matching entry to gdev is only part of the
problem with multi-bank controllers in gpiolib-shared.
gpiochip_setup_shared() overwrites entry->offset in place and aborts
registration if gc->of_xlate() rejects a sibling bank's pin.
gpiod_shared_desc_create() also always matches bank 0, and
gpio_device_teardown_shared() tears down sibling banks' entries because
it matches by fwnode alone.

struct gpio_shared_entry needs to keep the raw DT offset alongside the
owning gpio_device and bank ID.

Thanks.

-- 
Dmitry
