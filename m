Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043672;
	b=Acdm0mBgRb3e3b0cA06V0HN0igfGyGPSJQKDVawUyJzvHx85vOr0JDx4Upk7iykibl4v
	 GNpUaNqt+VoZt4c1CoqVD6Dbdl5yBqObssGcauHcI7I7z3d0mqTD3v8U8HJjAKyg9fy+y
	 kPZVf9xXFm6WV9qQCxuiEBO7iDUKlUxBg53+BvBTTEdkFt5XSh9UaxnkK01sTsKWEjOnn
	 ntRTgDjDSgc5f+/RO5SbknXf1Fwmd74oqUHux54kFB/eX5OaNUc0UDB636qcFNo+IAscg
	 qoMC43YaSMZeCNIHO4wNx7CVaeP2S2faV5xRqn/Gep9NyrKWGBkJ0mT8vxY+M0xkoWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=jHwIY/uHnqr9Ln0m5D2V+0XemHC5axZs022TO7OohUc=;
	b=5hx/B3Xie1enEUrQVZWDaOzfCCSxaMom/VR83gEsPqPpskXHRHOPW1K1bqSyHLNv6ESh
	 Ba+Wpj7WaJnRgzHk9by53KIJdr5zfjCtteyjY45zhJgSiHV7ZeEUzG9AkrZ++gaS991IA
	 0HWhhNcfDF6EZDiWJs2D1B4yX/baP2kJjk5h/ACJ9O3StR5Qif/bfWdT1TtWlxONbTW/T
	 fZ6IdSe6PdlhHCOyrZAhdF3zbMbP2f+Mr5ZScrvNCx/lw6VncFGgoluGuaU8pycln24AR
	 pL1CoFYf+w1R+F2D/Rb5AtkcGehesQ8yPc9ZXjdYN0ASw0BRmHV9APLLsJbc79XW8Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRK17m+F;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B321606A337
	for <linux-gpio@vger.kernel.org>; Wed, 23 Dec 2026 16:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B321606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRK17m+F
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so1081986a12.1
        for <linux-gpio@vger.kernel.org>; Wed, 23 Dec 2026 08:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043672; x=1798648472; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jHwIY/uHnqr9Ln0m5D2V+0XemHC5axZs022TO7OohUc=;
        b=eRK17m+FjatPklM+tFEpwJ/2i4jarGo9/8j455GmG5h6HZxPqKFH7lGVHe98/GQj1R
         EsQ15RNqhLoDYx0xjAXoGfHoOZd0xdPauYeiAKJ+pi9KK0zdOuE3U8De9PYG9lC5PKWB
         DI28cDZlSJH7qyJ7oS114d07NH64V1FmD6rUodmveaBZctSrfxDE6qHVKrJsRqxKY1g0
         rmUwWCUQPWOzOIgDz63KZ7UI/aIQgFja4kjORpvG4cN6JE4WjJxEmKuw1mMa/0sWaRT4
         mq7bg/+67EFGDGE4i3zbxCuOHt/WMoynD/9wR5tAuChR3eGqWHP7mj1K82Fr8iYjgicr
         TYPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043672; x=1798648472;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jHwIY/uHnqr9Ln0m5D2V+0XemHC5axZs022TO7OohUc=;
        b=ZpVAC9c5UK44wRgcqNHrosK8jNnGG+g2Dxd89IP9a9zLRUrhGDmLbFM1eVN1ozL4CA
         XAje6eETYmtbCC084uBvZZozSUnUoPjT4Ls85dxGwlgTt02+AOV4y3b6jrINplQfhj2d
         SCM1oDMPHKOwg4SrZ18MNgpYe+kopWH7QPIQMNaHsmakt/+yxfU33mgjOMhg07gC9PJi
         +dpyceyqszk6nx8C7agmpUK3LaLNENXYfAh0j7ziHiPE3uygwwyER+inprwhd5rGvijj
         AiNRy3Yr5MEShEN9loDQp+Jt1NMFCykcT9YoFMYofodUW49cJQK0AeqhSBsY54wPdB25
         rKTQ==
X-Forwarded-Encrypted: i=1; AL+hErEMKH4nfVn/II3dwdnaC7IDpP9pP6wb7d7cf8t+jazckgSfvqKut9waCwVr1IihElWr8iy/eaQtkHia@vger.kernel.org
X-Gm-Message-State: AB4q+uF2/6nQZ+BSGI5PakJGqsIuMC8wjo6ura8lOI1ncatnJC716are
	0uW8FLWEAM2ohx6ajWoK8QPjAy2TuAGQDPXr4ePGbQH3Ge3vT9ZlS/Gu
X-Gm-Gg: AZFdTZd/OC248CUwTSFk5ARyVOg/l4M2PLlx2z8nhnyWO3MCMjMqtSr3Al1O7fd41aL
	Z8a7ejJ2GAb9A4Ot2lUUjnWYzt63ikYdcQu+jzlYlI2XrglyesFDzziurGiQ6KHGXGuVf5drSwa
	CDdjVuvnp+Fk6VVw7EsundqKVvK3G9045i6jInwRqaaKSb8NQ8C7sfJrraQ/Jn9c3qGg5mUS04z
	WUTfWannK8Ope+OBUydFYc1cTZQ/V5IDwZe9HGg+28z7I+6cXCUjgtjgoIEw+Bv23P7ZrhqCyDD
	l4lwXdm4fTRPuCmwGIkXukrUrtC7zarhdNLJtQThd5wXm1JNg/5Hm1roho3sLhtBc4INRVfKGC3
	6/Ty5Ij9JwPRyxgsz4tSXyqtuL8w1uS4tPHQzzDwOdHYCfziCOMq19Ayhd0dkp5HuIkAPGkv17U
	g57QliSM2wVl1UXm5TjCSgRoaOvP/6Qk+QR46g3o+3YQFdZuASBw6qHOlzVtVu+9Atj/46UO1Pf
	E669SoS40vg87sI+joBuXeQxDp59UVzrkzvxsAm/VbwQf9CrnY5ZRfs0A1wL0U57dovzexFGtyn
	lNFjVueOaBoplDVyozWW6dNmeasu8nC+NeannbHD3uOM9SzLdrX/Aj7qrg6oSVTthmJkqtxuZaQ
	Bm+n+
X-Received: by 2002:a17:90a:f01:b0:3bb:fd77:b9ff with SMTP id 98e67ed59e1d1-3bbfd77be96mr412477a91.56.1798043671669;
        Wed, 23 Dec 2026 08:34:31 -0800 (PST)
Received: from [127.0.1.1] ([186.153.252.80])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6a30cf5sm24832572a91.2.2026.12.23.08.34.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:34:30 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
 Lee Jones <lee@kernel.org>, correctmost <cmlists@sent.com>,
 stable@vger.kernel.org, Mika Westerberg <mika.westerberg@linux.intel.com>,
 linux-i2c@vger.kernel.org, linux-gpio@vger.kernel.org,
 regressions@lists.linux.dev
Subject: Re: [PATCH v1 1/1] mfd: intel-lpss: Register dummy IRQ handler for
 =?utf-8?q?I=C2=B2C?= host controllers
Date: Wed, 23 Dec 2026 13:33:59 -0300
Message-ID: <179804363943.12974.15589846603640101168@gmail.com>
In-Reply-To: <20261219083932.1005277-1-andriy.shevchenko@linux.intel.com>
References: <20261219083932.1005277-1-andriy.shevchenko@linux.intel.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, Dec 19, 2026 at 10:39:32AM +0200, Andy Shevchenko wrote:
> Work around this by registering a dummy shared IRQ handler for the LPSS
> I²C host controllers before adding the MFD child devices, so the line is
> never disabled.

This fixes the touchpad on a Lenovo ThinkBook 14 G4 IAP (21DH, BIOS
JFCN51WW, Alder Lake-P, FocalTech FTCS0038). I tested it on vanilla
7.3.8 plus this patch, without my local initramfs workaround.

Boot 1, stock Arch initramfs (intel_lpss and idma64 in it,
pinctrl_tigerlake and i2c_hid_acpi loaded from disk): the dummy handler
was registered at 1.010 s and i2c_hid_acpi bound at about 2.89 s. IRQ 27
took about 118,000 interrupts in between and was not disabled. The
touchpad works normally.

Boot 2, pinctrl_tigerlake in the initramfs and i2c_hid_acpi
blacklisted, so nothing clears the routing of the touchpad's pad: IRQ 27
kept firing at about 18,600/s and was never disabled. Loading
i2c_hid_acpi at 187 s cleared GPIROUTIOXAPIC on pad 82, the storm
stopped and the touchpad worked.

Tested-by: Javier MV <javiermv@gmail.com>

Two side effects I noticed, in case they matter:

- When no driver ever claims the pad (blacklisted or not installed), the
  storm never ends. In boot 2 it took about 65% of one core. Before, the
  kernel disabled the line instead.
- The handler stays registered after the consumer driver has bound, and
  claims every interrupt on its line. Here it was registered on IRQs 27,
  29 and 43 (00:15.0, 00:15.2 and 00:15.3), so a stuck interrupt on any
  of them would no longer be caught. Lines 29 and 43 saw no interrupts,
  even though pad 84 is also in Direct IRQ mode, to line 29.

Would it make sense to release the handler once the line has gone quiet,
or to limit it to the controllers that actually have a GpioInt() pad in
Direct IRQ mode on their line?

--
Javier MV
