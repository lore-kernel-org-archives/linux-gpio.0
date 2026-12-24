Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.216.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798132579;
	b=WxrMKfGjVoDUypFIEGhwTYlaZ0+x+DFqxYPW7jCBvxHdNzAk09KTFYijmRV0GlWPLmP1
	 P4H1/1z9QhukWqfFTdK5sUTq+lUbynRt059Wkc0LOBDR3v0D0vSylF0On1re9yNA3Z92X
	 9yCjI1igxU5DhUzMY06bVdCk8ZU366Mu6YHopuyZfZarUIOcFsx9FEpbArbsPASowNp1b
	 k0Ye2c+lDNBdllHoPekJ/OB4jD70fNavZ76iqQtqvd/kxsXirohjPSQx8neN1/Qo1ZsqU
	 Dvgp4ITm/AP4PwtSI96zuQW/91ffpOJT9xYNTE1Kszsq2tgUT34QKlm8PZBCF61mCVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=9OzniWKjFEP8XanONml6tH4vGO/4BJzpGdG4aoIox9E=;
	b=PnY2upR8/U/dNMafLro7YUN777GttqD8BqArDgr4ebQOZbxhS7VF2rLmDJ3O1hrGxUdB
	 4n4VAB0DuyxSdmyF8U7nHZ8uVpVjdW8o4bW8bSzSZUwslX+uGNBFU2Hzm7s84UNsYAEDQ
	 BORZyqbPM7gWqio/71F6MJsbnZLchr1YjSnuYLJoEulXwBuKDyJ1KvDOCHhMSdPMlzxqP
	 bRFAhs++Fu83pmambiTuorXJYr6CNhIZLUQdBksyeSHm2rbfhhTx/1Fc0fbnzXtHB4R33
	 iSrKfI+AfSTvpnMm/wBa6TjhKxw1853e4eV9/3MPfTQUJ1s3C5pOAQCLmf0bBHJLQQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PR8mwZRg;
	arc=fail smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71069606A338
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 17:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71069606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PR8mwZRg
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9c5e97dbfso1811214a91.0
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 09:16:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798132579; cv=none;
        d=google.com; s=arc-20260327;
        b=PUBb5khdkAS2YvCYy923ejFPb/+jWUktx7BcGfbqdBjVwzO/Um5PrnaHIP3+tXp4j+
         gBji7E5gBwEl5us7VQVuh3bcF9xv5NPg+NUiy7O1hTuPIhJYMtLYQTQhhLR5LQ4uHTOf
         /D/ZHtrEWpZVt+B9+MPd1mq0CYIme89HFYNyHl8hfL/Q7HFtppM2rFj51tNy4aVTJxrj
         pWMFlqDEctCLEk9dGMDJIyUGmwy5OVXNQxnd9FYE4S4f6U8iqvJHpZheBKgVERC/KxgE
         UW5nqPJOuuIo+08S42RNnzxnIlm7Zs9w9XerQ2pnopFXL00p1QPD3GnMtIPm2DU2/cqy
         e2ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=9OzniWKjFEP8XanONml6tH4vGO/4BJzpGdG4aoIox9E=;
        fh=ltxjqvIpkOw311dEjsDaZUvRtcR93qwbziKO3/kx3eQ=;
        b=WVyngXVYUMNm9WwfEXYuhv6BENuultMsQf0FXgGGc+gSSzhlaZi2mXXrYBLbO6spu8
         6/PCchTdBXP6Q6wzexv3l19ig7DUeD6ZNO+kqEvufbNJyyuceqLtptMKqIK6Ot7MtA/B
         P7Y8N0oOPqcGsnhN03zCU/aoSCnA2nZRv5e0miXNvEUyzoSAn160a7BqprUWREz+ZU2K
         rQLiArCHQLeCgSsZDiXfNVkFyL9k79wmThCGttQFvXCDh/DgTafolns+NK4hTo5C9o1d
         fhTnzbkHXyXFhEdehaq/vd7fAXsbiaM0Hzp1r9opESiSvAwc+DfQd2YjcBUUVjPeKSMK
         dP+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798132579; x=1798737379; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9OzniWKjFEP8XanONml6tH4vGO/4BJzpGdG4aoIox9E=;
        b=PR8mwZRgu5fAkQjCFgBazbzqupKuBru8w2vsTHv5SbMRQNOgAOpSKqj8M/DZuSoCec
         V5xnTDOsW+HuSVFQzKOAeRi9ADCDB1+vVqWGL/6jdhbc8K63Fcy7KHZrwoiEK4dkhV2f
         wO1zLQ2m7sqi2k6IhufTCgvxk4JeG+y6iLSFIe8hzrlnxr+GB6LO3lJA13gXYTqD9Hs3
         L3XF9+xzR8Vwji1UEr4foKik12TLSUh6daOC73SQWkCZL/cD6/dx8kjAajS7V8fRlk0z
         pG1z7beTFVkMCdxqdxTAVs2p8dZsDBOhaDivvXMqohvd2Hc5ZXvEqGafGLYwSBn5vihZ
         gkjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132579; x=1798737379;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9OzniWKjFEP8XanONml6tH4vGO/4BJzpGdG4aoIox9E=;
        b=VGXJshbjZzHJqYQVRaje/0GIe6q2WUW+WDxvjpFNNZESKhM16qZ1BXLO7+FjBE1NBj
         3j86nyUnZSA6Rg5vS/cxKTI5ljYB7FcmyuVchzPvfHPYyrBNhGMBoZNBXdvq+TecgPLU
         x+dswdhPru2gpmw2A3qU97ACpeYtmtQTFzPQYPX9IX7Fa33uX8UQ2aJvUxK2mNudV/EV
         r5RYdHKLdzZcE14oQKUcVlQXT1wbwgBzjKdwtfkO4gieSiMsUua/Exb+BYN2hP/XAR8Q
         Mg/s1Dwrz/gmoDEsRmI52uKbir3w+DR++YQhZ/5tv6ucVTqEHSHyqTx1nT/TZ86p4aE1
         4mgA==
X-Forwarded-Encrypted: i=1; AL+hErG+Wm5MEjMR0eSczKFzm/fi10IMJcrB5teoJfWaKasJX6aLEEbcsKmA5lDMwcRMEsUysESnl2OMqmBn@vger.kernel.org
X-Gm-Message-State: AB4q+uElps+dMaYxCpEWlYd+FaY9q2eDamDTk9znjYylTyyr/BqklV31
	vsJ6YoA5pNTFWDcjAuPcia0MGNz84zMDdZYzvfXnpNYG/WZ3yItuoZLLqanzWcrmqDoRZ8DBBrG
	yfSRWTS87ye4FgOriwp1aYjdZoGkVaO0=
X-Gm-Gg: AZFdTZfnfCx0B8dhdsf45bYfEFMPSN+pqel9PXX1mzZTa8ZpxaqrVZAa20B6+IQGP6h
	5/j0S4zvym3ctXnF1VF1jb7+Wsfw5VVM/qDbi1KvDjZr92CUZq/uVNz4H1mMsogSDbMmnEUxGg1
	z2U4KsJYi0Bj6nQWl7MPsBjGCUW5pEUvzFdZdYNpKH5Rjm9FGVDHYw6zj04lgr76enTQrRrXhhX
	4VH55LjqdGush05A9KfGpKIyI2NMy/i/FkmDj3qa1MzqiM92oadvN2Vfmnl6WYqT2VlWcxa4HAx
	Gkucg1OqnwUAgHtVFhoDtgt4Gt1CNnBCEod/Hi0oKx6ys6tFslyMMa8HR91W8Kb0GKZp68siKli
	ijJAkJzWxJtPHWU9Ja8pg0PcmVWXar2de2PWIzqfiJpblbjoC8lZLwZ2qd8N4L2n6e2+/7N2htN
	QdOKtgU6akdC1QeZLjGZhDM8SVZr6m1V0V6NI=
X-Received: by 2002:a17:90b:17c2:b0:3bb:9469:3fa3 with SMTP id
 98e67ed59e1d1-3bbbb44e530mr9448083a91.11.1798132578682; Thu, 24 Dec 2026
 09:16:18 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com> <CAL_Jsq+ZMV6XK6auQ=PjOm+RCycWPqm-_MSiWB7kEz_7S_gMsQ@mail.gmail.com>
In-Reply-To: <CAL_Jsq+ZMV6XK6auQ=PjOm+RCycWPqm-_MSiWB7kEz_7S_gMsQ@mail.gmail.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Thu, 24 Dec 2026 17:15:50 +0000
X-Gm-Features: Aa3M54rjM0FH9d6pBKpupYO2_r_4sKchJMFpRlUjemk_oymFSNVMVB3YVA3BRfc
Message-ID: <CAAxh=js=o_fA7PaOoxkW+w9VwRtv34gRL05N1QorKbJbPh8obw@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Rob Herring <robh@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, "Alastair D'Silva" <alastair@d-silva.org>, 
	Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Rob,

On Thu, Dec 24, 2026 at 1:39 PM Rob Herring <robh@kernel.org> wrote:
> There's warnings in linux-next related to this or something else that went in:
> [... quoted warnings ...]
> Please investigate and fix.

This is a merge problem in the pinctrl tree, not the patches. The
current for-next merge, 0ddc3f619a63, resolved the conflict between this
series (fixes) and the V861 binding (devel) with the old file, dropping
both changes.

Linus, the file from your earlier for-next, 38ba73aad949, is right; with
it, dtbs_check is clean.

Thanks,
Pablo
