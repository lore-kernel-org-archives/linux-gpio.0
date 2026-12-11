Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796988250;
	b=hS/HZ7XSpH0aKVj7I6+lsnKX/B9KzNZ1mQ87n9QIhWhTIuIbZVyQ4iUxVak07TB+gWua
	 QTbaPtIyVUPSas362T6uvP/56rUrQdiUs/dwpMQviP3kZUCQD79xU6Sina4fme8JDr0l6
	 XDa1oJAYztk+jIwvBvfaHXVTV+6y+OoFn+lHoscszcAqso9+RHTsLuOBbOoSByhrA8lDw
	 vi1l8AS8RgxeM8AfWyjm+VGPfPnoGoA+sGw83OtijIR3Mj7yIiDLH+ARR6ATYXm36kJ09
	 sh8XiwJDCQvpuELynISqCpEm1rTYBc6/rGQngybM336QdDiU9Ilm+zGQyC1cMZgO+wA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=bZxlKvQxhSMQwE2rVFsbuz8jMu/CGJuSkW3icl5HR9c=;
	b=PBTVXzXfKryMtgeLo1g40Dlyh7ovii52Mqixmi4adovniKqaJwKmBxFjCpivI+CgSErJ
	 lk8sNRmEYCZK9WP7ErYWZjkuYABwTnQRb1EPzA2YQ2u0EdyT1gVVwJ7aR/dGKRlFHTHEj
	 kelFCzkObTHTLd2VBmpEaRBK/minZXX0Ej5IshsMbdqTEEeFIm79I0flyJNixN8np8sNb
	 Tk/1jIIr3zxbmeShcpUFxD0io3F2vO6ewDDVMMp4ynOPILknQP10zGZ5wD4pvKrjFtEzW
	 uYbgZAZKAam8w6cXNXwW+cgDI4Ub5PedfqjPITexHzwfrYX405fssVSWePRDRo+JPuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b="3P/pKiBH";
	arc=fail smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F315606A327
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 11:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F315606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=3P/pKiBH
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5552e47aa3so83347766b.3
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 03:24:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796988249; cv=none;
        d=google.com; s=arc-20260327;
        b=S7AvaqxT+GzulX8d3rLT49e4S4rIze9F2cAohXww0HcrFgMaGLT4+rmyrbu91SDDK6
         ry8FVpyBafzWTn+8FUUTxTjhwqTJsOfWkeFfF7Pb1ZAHMwg98Ix9TevMa7PRIBPuxvk/
         ziGBMLHWy9Ihli/X2j0DSMJC8jQJ+c2oLGXlOwqIy8VmawfepaSrLQH1js/ZLjsy3YYH
         KZkz+LegXvZgOQP735L1hM7s1AnGXKxpyhLLOZEl/SlzcmAzSO8m50e99bPazS8TBMEj
         2kNe8wQKPNe7DzFcBTWop7aHK1uSRxBeLTOfDGuU5sPLaf5SkR+cfRWHtMqTT9GrhQvS
         aYaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bZxlKvQxhSMQwE2rVFsbuz8jMu/CGJuSkW3icl5HR9c=;
        fh=8s/m3WFbgYWSrFq8O6qnuwJh8MouRhxqinKYkPkfiw0=;
        b=BlhZW/qJsAKqdMkovbRRVq2HBbrspCzMkCxevR/pI1p8iLIchMuGgD3WtkdEJyZPjv
         Oc+8PEi1GiAh72eO7RrEFYKvkfW2fh0fmZmSdAWyacc+BmyLaAEOsdqKTexopNGh0nxW
         QkVDgWzoIJQdHlnDCWG79p4vtDaq8Z98nZdQRpMs7FjHWeQOOniF4RTHofLkjX2nKyb7
         d8IGR/THe+Vo4Qr0EmsFVa1gIhudemphI3/evT8E9cBT42ZzTLMFMtEm60TVZ37QXyGz
         cZqczBs4ckK55S+3DTkRv/aFcRJbVhFbab++UoiCfgmYvGZnOi7xSM0iIVwPespNoi7k
         irwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796988249; x=1797593049; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bZxlKvQxhSMQwE2rVFsbuz8jMu/CGJuSkW3icl5HR9c=;
        b=3P/pKiBHmKBi9KShP0tNvx5LcNc+RxBhIV+Z4FpkmbwTC4woYahw9b4PXXrqZg6udw
         Wuevls4kDzZTTkhO0esri1EnrvrhT1p47Ttbjwlo1dItuFsfjLF+tn8gfFiDKblaH8VP
         uU4pVCl64/jPrMWewgBFy40W+ySEMavRZ+lKhRhx4yOLH+inkzsvN9wqL2bw6U+0LCvC
         wErxW40PnFOtjM3B3LpQD3I7rf+oO6ThwYeua5UuJEMawlN9SH6SxqlPy5W/Os78A/c7
         LIoG5MHtnAG6Wg/oltU0yA2KiSC+1BUBQavW7+Zz4Bi/M82Vpvxxw2mempWFKRpH3WWt
         PRfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988249; x=1797593049;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bZxlKvQxhSMQwE2rVFsbuz8jMu/CGJuSkW3icl5HR9c=;
        b=IGoDjfbMaMc0tcLeuHSSh1DpmTUlY8ceqWdhxgt0Bw15oP7JLg/7aB+3nlr5bi3yjK
         Zw6l1OWoU+BLizxHRo0GStSf5KyUuxS2/9To1/s/kdLlPkfUIxqvZVJH13hUXEIo9Bvf
         W/dtWJI85ULseqTrDaL7/sgFm5czWAUODSeho16/g34qzFOp73/MxKGcrnWcTit4ecN2
         rEX4QzSyNAO/IVAx2Fe7huKSpgHmEw349jn/ZcAXzlReu0sU6H/I32BLMS0tjk2KQDwT
         aprZ6DAeBT4jQZ15UId2Q036A87q53opPl+UdZw33dcnJkD8VyX1NZK4U0Mid4usu9DN
         Jn1g==
X-Gm-Message-State: APuU4Z/ua7Yff/SdeXVGh0BGojk0DmCyaioIyfRIzUP+aOYhsGGO9FGC
	zog5I9lypyOSQ59gYguSg9pvHsVHQiukK5BKwYQJw95xRJ8nzLLIdqJYipM6ZEFXo+ZdwRtD8qd
	XeDSHXbnv7XdwpgW7innoJ7fxOvjMDJETK2UC8sTacYB6RS7AUgq7
X-Gm-Gg: AZFdTZc8GCqvW07FF55SY0OmEpvvdHUO/JRXaEwYJ1MkSicSvr8BUnTb5v1E1XXmyAJ
	kgNmxb2/XDiW7YZz5CPnpzm1DoGP3QGFbWU7/zxDyEelf1q/ur9mXZJLoxDNbdY42ivnOdielg4
	4m86oWgkZViB7oEOGXIsEX7vGDtyKd9rWQAW02vdMhUQcAA5vFDscDJtCIQXmdowasKJhgzJnhQ
	hTaEzAyhpEzSCENXky3zzA/UL7cJARjqaICPD2VYqmAFTWVgkM8Hn6VFaOOLkYef6vMuu1BTOqI
	OLdtE03/7BeLufmMYGHGWPb1P+APx4awA30zwvi/KipY/SW3NcA5i7djbvWcztkivO6S0yb+1tP
	0UxMsEsfdEQT/yAYjg1MmTd6U4F4fbFSRg4RKcRDapAaoohTzCoAFiRsHAeKNnOA1oKuukD6J/y
	mUpCTxNpfwtA6I1V3ueux1hL6Ch0UK6jFllsCw
X-Received: by 2002:a17:907:8e88:b0:c55:cda4:af2f with SMTP id
 a640c23a62f3a-c55d1544355mr138895866b.47.1796988248876; Fri, 11 Dec 2026
 03:24:08 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
 <20261211-pca953x-level-reenable-v3-5-5faa8dccbddb@flipper.net> <sashiko-outbox-263186@kernel.org>
In-Reply-To: <sashiko-outbox-263186@kernel.org>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 15:24:01 +0400
X-Gm-Features: Aa3M54pIpVzFf-mxXVrx97n047MEY-4D91792S8VC1IPAKaYc8kRXNAXaavR1rY
Message-ID: <CAKTNdwFADo_3y9rxNFYMKZdccyAxcWTOQ3JkeNV7capxMscmKg@mail.gmail.com>
Subject: Re: [PATCH v3 5/6] gpio: pca953x: Abort suspend for an active
 level-triggered wakeup line
To: sashiko-reviews@lists.linux.dev
Cc: linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 2:57=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] gpio: pca953x: active level wakeup lines missed outside
>   mid-loop defer path

Deliberate limitation, disregard.

> - [Medium] gpio: pca953x: pca953x_irq_suspend() races and wipes
>   irq_level_active

Valid, will fix in v4.

> - [Medium] gpio: pca953x: irq_wake_thread() races with
>   pca953x_save_context() suspend

Duplicate of the finding on patch 4, will fix there.

> - [Medium] gpio: pca953x: stale irq_level_active in
>   pca953x_irq_handler()

To be fixed in v4 by the same rearrangement as for the one two lines up.

> - [Low] gpio: pca953x: pca953x_pm_ops omits poweroff_noirq and
>   freeze_noirq callbacks

Yes, perhaps. Will switch to NOIRQ_SYSTEM_SLEEP_PM_OPS. I don't think
I can test the hibernation path on my device though, as it runs from
flash backed storage with no swap partition to use for the hibernation
image.

Best regards,
Alexey
