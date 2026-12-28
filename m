Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457321;
	b=uXWdhsmlfFMsxFeQWGXkVvymcSVOJwQbe3pp3lju6PNFJZFnlUnjwn6xZTMKCAA1KC8j
	 zr2WCQydeyM8FvvgC2vYott8mEIrMZPW4US2/opqoDyRcNiDdlSnLLcvONyl3CAJZ7KSe
	 8/Ztua0vakcpW7Kj0HX8PzTUo4oEFbSPS4kJVwEow0Rj5aQ40h5WG8IYN1UQCBX/Iwugc
	 DYdjGmuRaK4BPe7y4VtQiS/hHqXvet2//aK3wsW7BXY2X/SGnQQMRkKp5ZNjBul2lZlTJ
	 BMQD97Ugn/84wYkQ9OcmBWIfktTwlfmGFGKZMPB4+IOFVtD+nhFJskebjO5II7KNQVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NHJdWR3og8FOHF5bxVCC8lgt9MsdDbAyEVCP/Nincq8=;
	b=xcF3SZYAz4edq/zSkcg+PSFkSFEpog8s0Jwk04TjPhjVdoHhtidqIzVp8cmwZRarbDrr
	 x7VhsQf8gUtSt8DMsbR6lrH7Cwrre8lODtAymBMKbRLWsddUoMfAmDZ5FbcBQMa1QfFGf
	 0ssUpKoyKUxy1XQaY1rRuQN3yoiknIoqoYVtA3SueRlkVGXdeXUN/jJ7hS4YN3GP3BVpW
	 tsRMn6Oh2jkoPuFFVtQFqopSsTftqIMDrRqkNBLRL6vZEeW08O6ffDxebpIpTBT9NAwIv
	 SOZEtncYXwbEAbGYmtEprlIcizzMxZB9J+4Wq6BIWzBbHVKkDEodALJKsIT6EPw2PKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5ZXXFfX;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C74606A682
	for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 11:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19C74606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5ZXXFfX
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so2934000f8f.0
        for <linux-gpio@vger.kernel.org>; Mon, 28 Dec 2026 03:28:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798457319; x=1799062119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NHJdWR3og8FOHF5bxVCC8lgt9MsdDbAyEVCP/Nincq8=;
        b=l5ZXXFfX2eBnhTgOS5jEa9U1LJ9iOGC+7kDDQ6xvUIxkhM4+uB5x4oqD5pMtyFmO4J
         pL/HXPm/JTR0FK9EltnRJN4sSDIxj2Al37kPXtDuNHJRhpNw0IgrUiLk2nDJSscHuXZ1
         +s6ZNdX5JKH53Y4dd2SUdr5pTIdCDfpbZVTQdXzLNB/wCec5qYRoUd3STZWS7xTMKQyk
         Pr8kA+R7eMJ46l8mc8USNhcqtnQGMjAA/bJT4IpYALSs4d8lvIZdkQ7i7DRD6u1l3Mk/
         O5imfd6xhKrvLBPgi9T8xiLz6eBAvAP0B8v3R2M1bO/kYpS+XwQJW9YzVCJTKyK+BI2C
         Tikw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457319; x=1799062119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NHJdWR3og8FOHF5bxVCC8lgt9MsdDbAyEVCP/Nincq8=;
        b=YwzsdiNikp9oMYqotBwA8zijltTWCvnMAsqJ9OGL1vCKiLUhP9mMfyvxlQCNyHtXom
         aYN3pRq7y8Qw1aWoQiMIK93VN+43lRe6txNwcC0d5DyUW6MnkTXQOIKvjYEKtYmYNt4u
         FlalWdjYNXsb8Sv3roOrmLUonk3qEPtZExNlQoOnvEQsph7LRb8AAJUhAmsmYbeQ2SG2
         ArB+DkyTvjhiRHnYwOyJPXt6f4plNFnkoaQb8INjhXtR/bWei4avA6+tRuypwOzYdgo7
         WdvKqBpraCNXWm+4Z1yVFLMwhpymVror1jn6wvN2sVikuV5oSXJflA1UO4VAOumpIZ7N
         Dghg==
X-Forwarded-Encrypted: i=1; AL+hErF/Se7/B50E1/u0GEK8B9miEYfnr40oM/OrT56d+r9dyTccZcwjnQeAKuSqMrnhuu3bLSWr7W235mY9@vger.kernel.org
X-Gm-Message-State: AB4q+uEH8cvBIzgNasuYS9N/EmBOq1pNim70OcuQjyMX7Ar9FcLPHN5K
	kwXc2NQ821j8hJ9n7I8LnfQ0Sy12L0GLbKE2X8kOo804FxVcBJmMWYEH
X-Gm-Gg: AZFdTZcwA49pY83buVQc1mMhvaRn3xE9A+Opr+ciHfYPr2BYoYGPA8E8CtkCvUAyxT0
	k/AHHKptwfCt0jcF8RNW4MKwLQIH4KvjDMBzqh4hXfPt6nT+OgsMdemTskn9u9XgZzfj1gViVFh
	d9FwBm/yMTCxuntRMqbE2EXvshpyK/S+CqA70ofJ94jdIcKhtXm6nx9iMFQ5nY7ewuxU/TYbqyX
	lBeNUow6IOW70weky3GiaJZk8DIRSbwYCNFU1zW1q5GELV+Rc1+9H7Kw2trcyX9V8gC9AxHmC41
	PNjvuqhNG/+P3DVA5LogBT6/Bax0GgtRMLBxsPEKQ1LwxtptRz7hibyfXGvHxVcz29u2d8qdaoJ
	Gz4WwWQAR+s8fzGV6VTvywglmsE7gwLlZbmsf1SEi9zzb/9DiSYm5pVWaL/zIR7Bc3XY5dDYXca
	v2B1XRmCAtmdFBVrWjrdeeGLecMRXfDAjxxFhXvzmejGTHrFBnmggxtROkzRX3Edi18W2f8923D
	IqrEnMsb3RLRAhS0os6w6I8YlZJkwVKwj9L0PlKoXob0hqW3N+LFLXEF31KTjW5dhYeZUrt+ZqF
	JdQAbGwjgG+yXVtAkj20f0WoYmKDG0unX1zoYGigNwRDMc7XKyU+y8CzrFV3pHEXFVm/wE5IzLq
	d8iLOc9Ti2xQlSn70XzuU1XnAigrKmqwo/U2EJlEKULpTK8d7chXfAuOTNTuDpZr7Ac69Aprv94
	E=
X-Received: by 2002:a05:6000:41de:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4effbcc015cmr34157002f8f.15.1798457319364;
        Mon, 28 Dec 2026 03:28:39 -0800 (PST)
Received: from DESKTOP-C7CH80I.localdomain ([154.121.26.239])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f135d086desm37685333f8f.32.2026.12.28.03.28.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:28:39 -0800 (PST)
From: Mohammed Benachir <hacenbm144@gmail.com>
To: youngmin.nam@samsung.com,
	krzk@kernel.org,
	s.nawrocki@samsung.com,
	alim.akhtar@samsung.com,
	linus.walleij@linaro.org,
	peter.griffin@linaro.org,
	semen.protsenko@linaro.org,
	ivo.ivanov.ivanov1@gmail.com
Cc: linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/5] pinctrl: samsung: fix incorrect pin-bank entries on Exynos2200/7885/8890/8895
Date: Mon, 28 Dec 2026 11:24:58 +0000
Message-ID: <20261228112458.589-1-hacenbm144@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20251202093613.852109-3-youngmin.nam@samsung.com>
References: <20251202093613.852109-3-youngmin.nam@samsung.com>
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

Hi Youngmin,

On Tue, 2 Dec 2025 at 18:36, Youngmin Nam wrote:
> Exynos2200
> - gpq0/1/2 were using EXYNOS_PIN_BANK_EINTN(), which implies a
>   'bank_type_off' layout (.fld_width = {4,1,2,2,2,2}).
> - Per the SoC TRM these banks must use the 'alive' layout
>   (.fld_width = {4,1,4,4}).

I tested the Exynos2200 part of this patch on a Galaxy S22 Ultra
(SM-S908B, b0s): patches 1/5 and 2/5 on a 6.17 kernel with my
own drivers and two SELinux fixes. The Exynos8890 hunks do not apply there
because 6.17 does not have that SoC, I left them out.

The patch is right, gpq0/1/2 have 4-bit pull and drive fields. Registers
of the alive controller (0x15850000):

         PUD      DRV
  gpq0   0x3330   0x00
  gpq1   0x0011   0x44
  gpq2   0x0011   0x00

gpq0 was set by my Bluetooth driver (pull-up on pins 1 to 3). gpq1 and
gpq2 have two pins each and I know of nothing in my kernel that sets them,
so these should be the values left by the bootloader.

"pins" in debugfs, the lines that differ:

            before            after
  gpq0-1    PUD 0  DRV 0      PUD 3  DRV 0
  gpq0-3    PUD 0  DRV 0      PUD 3  DRV 0
  gpq1-0    PUD 1  DRV 0      PUD 1  DRV 4
  gpq1-1    PUD 0  DRV 1      PUD 1  DRV 4
  gpq2-1    PUD 0  DRV 0      PUD 1  DRV 0

With the patch I also let the driver write the same pull values again
through pin_config_set() for all 8 pins, and the registers did not change.
gpq0 is the UART of the Bluetooth chip (uart1_bus in
exynos2200-pinctrl.dtsi, all four pins with pull-up). From the code, the
old table would write 0xff there instead of 0x3333.

The phone boots Android with this kernel. Music and a phone call over
Bluetooth work. They also worked before, because my Bluetooth driver sets
these pins itself.

Not tested: patch 3/5 (FLTCON) and system suspend.

Tested-by: Mohammed Benachir <hacenbm144@gmail.com> # Exynos2200

I used an AI assistant (Claude) for the test modules and this mail.

Regards,
Mohammed
