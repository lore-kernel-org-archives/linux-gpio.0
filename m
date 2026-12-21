Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833994;
	b=yKbuDzqQdAh/2zCPylRnb1gPE63OcXqNZbaFrZJUfG21GBpH/GkPTumo3wkRlm9nJjiB
	 O692Z68U+YqOoBEWP5UCe3njbGDHet+8XciUs8KTXk/niBUOSWy1ynvCI2ICdrXKHvczH
	 t+dLvJ01hZJ3vQsi/ByauOCmX8swmw0G0X18Wxy4vcRX06NQhPtkFSBfkmuHn3H9q6Rke
	 XcRRjgJpu1a0hPehp01Kc/8tvbZAI13O4eJzwrxgnXzCTMDoy3r3v25701o57HXQBhk5u
	 K8HZddHOgXK0I8EGBms0FgrOYw5MfFEJB7HCblRm8XoRbbpJQ7OT3/UQlPopUOgZKiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=tMJkw5o9e0mu6fT0x1kkHZJCK4BycYWByBFnqzcg6AU=;
	b=exgCKj2A7d6HmlBiLDxrLNsP/p5Vt5DUkg91FGzXjyQPpskCun8AZmHpHXtYiy2iSw/I
	 A/8jc/P8hIESRet1qVyINjX1bZjomkA8CokaMtgaUTCaYiSzAWAqlEL1GwimHh4XbHXpW
	 JYjXkJh4ZT3Q+H6+7ZHiOvWohzFK+U3XMsbrgqEcfMMygOFdf7g09I8WMTQOZK0/ZiO4g
	 B58PYCVpn5j3jRu3MlI5uGs7XgsB5O+txHhCoJKT7AtQLkqh+IEjPh+thm7HjS0IdTUj9
	 mgK2i6uAJ5qI1fzUot4rh/e0T50oUchpNgfIwzQYnn0Sj4nk+og108L4HfO3igaUXKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bs5PiexJ;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C9E606A334
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 06:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94C9E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bs5PiexJ
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387486ad5abso6938998eec.0
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 22:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797833993; x=1798438793; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tMJkw5o9e0mu6fT0x1kkHZJCK4BycYWByBFnqzcg6AU=;
        b=bs5PiexJntE1H19GQ/dcU2EC1lBPbNIcHlgHoxla0Hg8/qJHUOWurFURrUBjR9SGmU
         b0cUeoozSv+xzezhLlM7eqAb2DsrXlOUiWeS1ibEhN8ZlI0fdtSVz+C5ZWZ6JkMW1dTv
         w8dhGJpTJrpRwJT2/bG5iPiMgR1Q+eSb1i58eqT25Ftg8iD4kAMvkQVPLldobeUFDDyC
         CR2I9Aw4weobPgzK4cpjjpiXmxFnWkbHw/lSxBtyBuuqMPPR2jHNUn+eqTxatyQAihW/
         ZqtULwyrygl2vwayi1GbAUNifJyJLtEL9ZqX3RvEaYk/NRtVmKHzgCKTqPQ3yB6t8Hzx
         YEZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833993; x=1798438793;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tMJkw5o9e0mu6fT0x1kkHZJCK4BycYWByBFnqzcg6AU=;
        b=H9orATZ5yCWxYST8kPRc1g4/ZDxMd4BEXmQtOV24L9xDrU0YRoh3k/gh+FLZefz3XY
         h1GwIXkSSrNDuUiC5P27A1qziITSG/Be86TTQd6+/WrKdwO2wvDYoHMR+BeNeeH/EN+x
         oZauHpCSVkNIiXqb113zqZKjt4Uo8qjcse+x32OVch6vSvLX6puLP3dp0qaXtroa6O8a
         jlQeR/f4B99IZ68tRt6gryMKTOFgoMf6jZS7Mpl1Djh81z/sW0ScypemfpkjhgVfPGKB
         iWqGmMWC2RPArx2NWmLi9lLmQ2udMkYTjKmsGzd/5YEE2oNSC6UuyHa6yNxLhseYb5Ed
         XJxg==
X-Forwarded-Encrypted: i=1; AL+hErEZbMeqD4pK6qZQf7X4QUbg2EGqhad7ATphAO1lI1548ewx9Z8HkmjwUBnO/M0kKMhp8nWcuhTXH9Fy@vger.kernel.org
X-Gm-Message-State: AB4q+uF97GZQAIl7wVTeiXS1xUIBc5eGJz2knMFmu8bhNV0XKzjM3DZD
	ZwnFURIf6DPz5CSvEOKJSTpBl0qx3/Jfs5/BhkZl3eKv/FarjrV3UCZF
X-Gm-Gg: AZFdTZdyYp1g7quq3t2bvm3TfaMs9fvsbZVbpS7Up3hMIfsHK54VHRBhk+MenvHeII5
	XOF8MrQmd5beFMUXenSis3nYNGRCtgQcvCyJsE3anszpR2xKT7bwwZiU/ujdGSqHY21br/BwI3U
	vu5hJ3APqZbutTD8Q8ZDU+D4NL0EHrDTdRIg4d2GsqZ3BvtDOEwu1u1C/uBa00SxHG5h8Jsaqtv
	Irblra5p+aEzYxXLKIPTVRpAw7a0fzSyxgyFHW2CVbD33Ngoejbcrgd3NoWtzo5ipb5qOQBKhKC
	QKxsC/QEDpoyUd9hxVTqJgWP2otbqTkyH3BmommpL/s5hs4KJwivRg6LR3NIwzmYoyXgR0EZQEb
	5tfiGA4E8dIb0uKqVIhAvTqdM3/+nx5AR09hxul+Ehlvd6kTy2v0gYX/bBQctFU3jBAQpAbXoWS
	OvHRSBg4Qf8n+qpxJgQidb/2RnpBAO5kzbu+55JW9mbWXpnBMyiDwhxEP/aQjm1ep9UwxiMokRW
	VTv2vxjaPHQUPlwXxSBwUdVSDR+U5ctlXu4Sl8/HdudpOOU7EK4hiRvRJk9SK0C/wYQ0uw4ZQwQ
	1xhSyPhWlaqm8gOet+7ezaWAgxKj2pY9c2gD9PMZ1zHY8zTcxBiXKjuB/CTR96tF/qpnSk5ZVnx
	79lKyuzBzr+x5x/8=
X-Received: by 2002:a05:7301:2f9b:b0:38a:4b1b:1b3 with SMTP id 5a478bee46e88-38a9a4dbeaamr8647805eec.20.1797833992781;
        Sun, 20 Dec 2026 22:19:52 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c3413sm21865687eec.29.2026.12.20.22.19.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:19:52 -0800 (PST)
Date: Sun, 20 Dec 2026 22:19:51 -0800
Message-ID: <b17a6e1733d76f26e8e47b4ca2dc4704@gmail.com>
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
Subject: Re: [PATCH v4 8/9] reset: core: use gpio_device_find_by_reference() for reset-gpios
In-Reply-To: <20261220101410.70485-9-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com> <20261220101410.70485-9-cyan2254650260@gmail.com>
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

On Sun, Dec 20, 2026 at 06:14:09PM +0800, Pufan Jin wrote:
> -	lflags = GPIO_PERSISTENT | (flags & GPIO_ACTIVE_LOW);
>  	parent = gpio_device_to_device(gdev);
> +	bank_id = gpio_device_get_bank_id(gdev);
> +	if (bank_id >= 0)
> +		gpio_ref = SOFTWARE_NODE_REFERENCE(parent->fwnode, bank_id,
> +						   offset, lflags);
> +	else
> +		gpio_ref = SOFTWARE_NODE_REFERENCE(parent->fwnode, offset,
> +						   lflags);
> +
>  	properties[prop++] = PROPERTY_ENTRY_STRING("compatible", "reset-gpio");
> -	properties[prop++] = PROPERTY_ENTRY_GPIO("reset-gpios", parent->fwnode, offset, lflags);
> +	properties[prop++] = PROPERTY_ENTRY_REF("reset-gpios", &gpio_ref);

With a gpio_device_init_swnode_ref() helper as suggested on patch 2,
this collapses to a single call and reset/core.c does not need to know
about bank IDs or parent->fwnode.

Thanks.

-- 
Dmitry
