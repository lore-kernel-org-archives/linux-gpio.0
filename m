Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126333;
	b=ddpSC7M3j9wooQWfsm7WtO3PnbUYnyOuHfzFkraJ1DYuX21JGKol7SovpLXqzEmcs1Jo
	 cxgnU0O2yRIHkxCosZYGu0FLxW/bKieg6joS/LFnLkhoBQhJSvDTA3C1O0JFhTCP3nW71
	 EwUpZD6Tzq/ap8iPI0xNdHGxktvosyosUm0NudOpCANq7I+IQ1HmQa+aoW0ZTtB6S0vfD
	 6rOkiisDG6lrgh+JtVJ1AT4cAnwulnG5XdCZ+Eag8S7ygrwBi4okbykbkmOsMzctUvKmK
	 kxnfF9cfI5lQmZohqmslcVmnreMp4vzru2m6491rWVyS22kJ0idKLmVvk5UsQIppGjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tZu77NL0FmkGZmwHAAU8ZH/YCU52Rg70bP69P+/3yfY=;
	b=lvX75fUrOu9RsqDKi/f8UnPuIWcREg/TjjGSiFnU8wJAHOYtusfe44k4htiucvEtcKoQ
	 XP1GnOew9S9O38tT15LROlKe91YOOsAE/M3k1fZjGr91YMJNWCKAYlU32eNrYylCPkSHM
	 VhbOEUkabHBILmfqP77AOeyCIwxLtASK06VA8ffYkKuK3tA7twDyXLADQT3UoN2o1Tj3J
	 /lcbAxMYA8ShPLIDelh0UuCK/JMFCD4H/WPgPhOtcKmwzxK3LdDCE19WwHOGI4AfZWQ15
	 PUAnoDK1oA/65wjI0GnMzZrmi5TOwdezyHM661GnBaFDDAp7jFVgPtuuVvCnkZaERqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=duqnoHdM;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7905F606A335
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 11:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7905F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=duqnoHdM
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b546061d58so2345285c88.1
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 03:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796126329; x=1796731129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZu77NL0FmkGZmwHAAU8ZH/YCU52Rg70bP69P+/3yfY=;
        b=duqnoHdMM2SHzR0fs5/ZJ/XEJCEX54LB8dC3CB8HGJc3jn/Vu5Hthdtgx78RtNrNJu
         3dLuT0xWQWGoOGM4TwoEjoG2di7wxoI4a2yop90HMzqdU8HZyE6NktA3QypfQRPrYN9a
         9KwXmB8LA4w/zJEN3kbZ0NphzjwysKPjh8lKpAFSXZF+KJbGj56w4n892mSBcfs7cObK
         /E1UkCQ6j7C7Nht0HGsNhTIdJPeWO4wmz5ZZJQQeK8NuU445AwiSl4UV+iSs6IeNO8US
         nDdBtSFdnMyU+uUDiv65P7ykL2HAC7+26aSub9CT5Nr/3dXfV7QymNf75F6b+Lf+sdTk
         EJKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126329; x=1796731129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tZu77NL0FmkGZmwHAAU8ZH/YCU52Rg70bP69P+/3yfY=;
        b=oARlsw0O5VLOmPGiSad6WB/jUydMDJEviF1GWlNgg8mokFc4XF+csi5FG8vbzbzxJg
         tCVI3o8GJuQHx48ztneph+ZlelT7FG/C+dsSp4CVIa3513HyAq1SZXgchvGtYE1/KDv+
         qaEpF6YdQ31w1Nw6UK6v4TPAld2AommbCqGMXLlqZ/wAK/rTDBZYKVkuM2RkUypY19NU
         +64Z0DsrkKeRntWI7c4ShOgYxkXWk8OjTHQTtJ09mGGdXHASlSyHXgsEkm9wwI/JrLLP
         WahKucB9pahDL1mRoLYJbmh9pyOTKaZ2BccKr+X60DFs8wkH5wpZtFu/alq94HZNR7yw
         cx2A==
X-Forwarded-Encrypted: i=1; AL+hErEU8XDCgi1X9aPO/V2NqIK2QR+DsM0sgxleP8y3EGn8n57K1f/wRU5P2LnFhXXfl88rBVCBRiXrVSar@vger.kernel.org
X-Gm-Message-State: APuU4Z/HMHGGAdnpWTGMXQ+h7g8GCRrZevep0Y9IWKG+Z/nEZTR5ZIrq
	LDhNveO0TuKpu6eT0oZdp43wBfjTItatv7/MPduvVajsvgQcdSQxqYoL9Modl+k8WA==
X-Gm-Gg: AZFdTZd54M96gIwpXVxjjTUIVn17eN0doiH4Ph6DfL1SjNbySRtuwHUUHVozQ6UMuz8
	vnW48/71JT30d1vQ48v2ggowCKR7HYTM0d7RSYueSbhU6sIVaEaWWbgg/K7KvgOKPL1XFK/bQHg
	AKjVQRmCJ6u6fhitMh5xCBo8lVvEViegqg898m783+BK/1/4zCEL4RNBXmMKB/5Df8G/aLt1In5
	71GO4bVrkHCwWUonNB3EFRRlNqorocJr1aWlWoYGuKbcXca9VtSf91nr0KBxwpTvLqjxtpkatvt
	VLFNw+puK/TLcdE1DnOuT1OUlM7ZCkgBP6+JhSxwpGKhSfQVFCK8MxhSAXA5vbU+pP5zohdqZJv
	EYC9jFwHGwalcrWJL4shcTeL/uwo3mG4z2w5jniAkQY6pDuq15zvpMC2po+3CC5a1sb8yj2lc+V
	xzwM69ParC2WzJybr1h6CR8gk9fTcosQ3fieZPD1r28HTqBuPckAK6a3LrUnXMX7H4ubQKAVi/+
	o2L+4Ly4b7eNrRst0iow0gH5W0/Bcbt/wiDKpPuQBhAEvAzG91AyQgrlNaFKjZ7Ae/Ew+7n0Vjs
	6+ZS2reLIHaEBQVWi8cTnMPiGPRMV2ZtdIAjx1atisDtkoMkY+p1oJwwKKvECiZ6XbLKiOjTW7h
	Ku/fMckfLeBRShP3xRg==
X-Received: by 2002:a05:7022:ea46:20b0:1b5:23c0:4f15 with SMTP id a92af1059eb24-1b556918196mr34340099c88.39.1796126329454;
        Tue, 01 Dec 2026 03:58:49 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm83957010c88.1.2026.12.01.03.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:58:48 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>,
	Matthias Kaehlcke <mka@chromium.org>,
	Johan Hovold <johan@kernel.org>,
	Bastien Nocera <hadess@hadess.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Douglas Anderson <dianders@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v5 2/2] usb: misc: onboard_usb_dev: don't defer probing after the device is configured
Date: Tue,  1 Dec 2026 18:58:42 +0700
Message-ID: <20261201115842.3173386-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <9a10ba9d-d6b1-4d85-9b38-eb1e2acba09b@leemhuis.info>
References: <cover.1794018128.git.jjc@jclark.com> <e0e60a57c500ffbdb6addc268d41b7dcc4cf6c4a.1794018128.git.jjc@jclark.com> <6c9a5589-914f-4330-b3cc-4ccd7d82fb59@leemhuis.info> <2026120143-earplugs-cyclic-e886@gregkh> <9a10ba9d-d6b1-4d85-9b38-eb1e2acba09b@leemhuis.info>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 01, 2026 at 12:53:09PM +0100, Thorsten Leemhuis wrote:
> See "On the BeagleY-AI, this results in a probe loop, which has broken
> booting since commit f918e3804498 [...]" quoted above, which is a
> 7.4-rc1 commit.

That's right. The bug in onboard_usb_dev is old, but the regression is
new: the BeagleY-AI boots with 7.3 and stops booting with 7.4-rc1
because of f918e3804498.

Maybe the best solution at this point is to revert f918e3804498.

James
