Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797847346;
	b=k6hrlhoGXF5E0XMs4YkXDCpVfuFQv3IEX1GhtXqa7al6ASpRf0C5bWTGJ6yMj5wK4iZh
	 88cxB6+MH9aIf0OYM7C6uA9rGGcuKj1ez7yVsLYZq8feNXfMNS1WnRNlZXb5ASwD1rtye
	 7Uu2XXvu5GgEj/U/fzFQ4ybWN3n4QfciWftJbGBDnGSB4l9yH7Nf2pz2ifkvbhI7/ZZUi
	 NI7jo/SpO/ovIs8wOOp+ajLu0IqRoOYJVpeGNn4e0wG5Ck3Iw5CzWTX1bKY3rkcDxi9a5
	 XyArYw0c6xf9/n9++i1FexNjrjovjO02NTVCN995V9GeSvHS2aRSCOK0H52xAogwUBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0fxecZ2vZMsMec8VvPq+jysCDqrBih2G1Seg/XuNQBo=;
	b=vQG7yQOwgBq+YFQ98pgMQg0HLH8QDUrA/y0qNlBefob/lo8+pwKM+MBGKv7GxJjaNCaw
	 H0nZtIaqaf8c6KhYQdP7Qz/bACUpRTf7mR0LyUJLhyknr2nY59BEjOIVBrt2hBQvPbXUi
	 166rvWiKd39nAp3SWpgZ/oKHTZOE4wAD3f8WK/RFBm0lCw0Ce4SYga22DCLLGl7Mc96kW
	 J23a2cZm2PDXAD+69453KBDyi1JHBCwBr6LTii0smYv48qnTSmjqmAwu8kTTPZE29vGjJ
	 rdFgTBIyhbPDIiAsX/6DmDyKB59wKR8Q7DFEKdsBckynmGsdr39jI+AO0kceJwNfw4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wr3GnIMm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BD3606A31A
	for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 10:02:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90BD3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wr3GnIMm
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-68081eb31cfso2988906d50.0
        for <linux-gpio@vger.kernel.org>; Mon, 21 Dec 2026 02:02:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797847345; cv=none;
        d=google.com; s=arc-20260327;
        b=LgcHtQbLdST6B9O7WVS9Lq8jKoo7iK0VlPWrvJ0t6u/oGCPs6pwYop1O/zCzBYvdW/
         7DO+6GNCXaHHrX7o1SgOAPVvphK5d9EHaS7Cqi8EA2GcgIMIOAn01j2o/uxvqbHb+trv
         lWFBKYaTAEgMFB5t6uDn5FjlGSCDMZtLxGnBpUbf1EZ8gJcsHuqcI49BRcIiRR73qvGT
         g+BA1IyUr5Ns9tPNIuxetn1w28E7fPSOGauhA0Ij/gr1yf6QZVs2CBrLBkkTi5+uN8dl
         0fI0mNDoNzzJj28DlNkaIOw4NcAO5ighCe0tYVTyuiRD2cFAt93WM4aJoEiRxwFh11g3
         quug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0fxecZ2vZMsMec8VvPq+jysCDqrBih2G1Seg/XuNQBo=;
        fh=rrCTLXA94zr7DW/af2jVwS295s1HjPnRBPVgFIHOiik=;
        b=blBerfx29QgSwtK+z+flAGCxf4xwBRgLXO6LAhsJkFSUnvLXQE3X3NR70rHujUdx30
         ZczMtEwXwVyikztlFX7d7L0ySbVEFpUURYHwY7v1cvtMvDvz9vkQBeUpoIT/voFc1p9Q
         uuPnUKcnSGC15fWsGeRKCo/EtLN2i+YLtcn6zqCH9uLu4jUAOVjjBAbhHLLNQz3SXel5
         lkci6G2SHcDgVZ1eiOHBIHZCr8L+/olVWq/qTCj8dFvx69s4E/fcdxNsZwDskZUWCX26
         BPbduaL76AVLhY+q43k0Yid+Rs68m1h8rgb0ACWMIy7ZcUJaktrq3DVPOOBPzG2ufhu7
         1pDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797847345; x=1798452145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0fxecZ2vZMsMec8VvPq+jysCDqrBih2G1Seg/XuNQBo=;
        b=Wr3GnIMmTtrnrFfafIot4ZQ2MA6wVZMmugntPE2OoRI2pNrmadEK+uvcoymAGEiLP/
         oL2iNdUqZD9n5+ecN5hNVeDEEXv6WuUzS4UToTioLHZQBWZb7apcUHHdSkrCwOqGqc6J
         rKxFwNbCgQavFz2cx476cVM59e67yYRaxpq010L2aSJbfAx8gn17Pd0uE08GWGKwJ1O+
         T1mPBPrcPQ4mDpG1TcqXvooEz8y6UobASTIeIuSQMWMiPxwJ8ysSMEZchqPmorPh/bTS
         hrgxIE7N8LFbSrGrt66p7EcD1gOUGCRvf/RSy8/t38Ij/vxKn72FzqYev5S7tj8LHjZG
         VZmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847345; x=1798452145;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0fxecZ2vZMsMec8VvPq+jysCDqrBih2G1Seg/XuNQBo=;
        b=0qktDco/TOTCM1ZVA7lmU9Q+2Qgi2PPAYUge4zRI2WqYtpiEbP7Y7dOC5aW2FZuElU
         WhGCPRU83qKCWq64zEGlqs71IwXn3g/79kkn0T1bUDbS+Zt1ftIOfwXUO3anCgQutGYp
         ANQS+LmY6zj0ZOEUt8rTLdyI9OxfHUx0a1iLeOt5v6F26z9Rf06vUj3ElWQ3YUxJkXkg
         zrEBlQXh43COD3CvEAgKD+qDTwMc5YbVkwLIMyRuLmMk+6J4rBno9NnfvSCJwLwlDdoi
         f3R5ze8iUyFOjOv9NjkeKry45nsG8AFZA5p65z8KMEpH0WtKvXRC9vOjEpP5LomPap0E
         NkuA==
X-Forwarded-Encrypted: i=1; AL+hErHD1sYq28PVE6bKz3vdPnp1dtcUxiwbfg9CEKk7MtiGTE0OAvbaFjDdV72lVmzBp+n5E+GkY9GxnLz0@vger.kernel.org
X-Gm-Message-State: AB4q+uHR6C8dDB2IyVJmw80uLFHmt9NGzflFjJYdyVjZTH7fNdcHLxSn
	EdhZ8yUoo4ygej6z7+a7qwiGkt/4Xv01RutpNaU9IbT3A52iIW6O0y/aX/aIiXyFA3N704zy9be
	yqPUko0+D6Crz5Hl/GWpic4NVQoAj9P4=
X-Gm-Gg: AZFdTZdyY7p+vW2dtN9qzpEICsQg5mMDSirfipbrbd33J36lh24nuBYs+jOjv0ah9Fl
	xZfHohnx5lDz0Ilp/ZO8KCIvWEfAfFA1apTOLjJY/ROHLPVUSgtZiW7cNkiEomPOXh6XziIK1jF
	JcYylxleF0rYvcyyqwarUS7DsxSkoMb8XH7ksBkYweVI5xBUvblNr6zi+MKwKj9Im3pyy2fqmzd
	/+t8vU8rtRWtvJuQal2L2mQwn6jo3ZvIi6uaDhx0Z5752FKYbxUKjHX568bbBHOah5QCOaPrb1f
	Voz8z7LzGSkee4TY+/vqLJKOMHu3NEDgoeG1XtIvbLM98wt/vG4Lxsv+vhnbDPhVQvkqzxElIrA
	Eu+I2SFAmZyYd3BdM9db0dzN5KmBjseH/qyGJFBPNae0ar7erd1HuGPHFxVxsZCvjQ2psNap32U
	C1DGICgjydULmsX+X1ZKVv8UafCC4i3Tn287bcgSJD0tkFTvQoXbnIuF1jZ9XTAnJIAtwfzbkN4
	+B1iW0JHbsLUxbuH7+VTJyBpO2G6VhppyYuExxW27iyi7X72IH5dI3t3iKkFCn5GuI5uj3QMMb+
	7esPT90=
X-Received: by 2002:a05:690e:47ca:10b0:67c:6d5c:1a1 with SMTP id
 956f58d0204a3-681d9ec1b84mr1192082d50.22.1797847344789; Mon, 21 Dec 2026
 02:02:24 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220223921.262587-1-rosenp@gmail.com>
In-Reply-To: <20261220223921.262587-1-rosenp@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 21 Dec 2026 12:01:48 +0200
X-Gm-Features: Aa3M54pbGZEfZcPXtZUjPxCNeeMsxgTwLgbRfm-hxkYE4m2_LVL-5HMYVhBf1FY
Message-ID: <CAHp75VfiEP+nvMcgw0qbRh0HabE5645ShTuH7Rr-u_nfCS9hTA@mail.gmail.com>
Subject: Re: [PATCH 0/3] gpio: mvebu: fix irq teardown on unbind
To: Rosen Penev <rosenp@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, Arnd Bergmann <arnd@arndb.de>, 
	Jason Cooper <jason@lakedaemon.net>, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 12:41=E2=80=AFAM Rosen Penev <rosenp@gmail.com> wro=
te:
>
> The mvebu driver can be unbound through sysfs, but its interrupt
> teardown only removes the generic chips and the irq domain. This
> series fixes three problems with it.

Please, check the Cc list, I dropped Uwe's stale address, he is
working for another company for more than a year if I'm not mistaken.

--=20
With Best Regards,
Andy Shevchenko
