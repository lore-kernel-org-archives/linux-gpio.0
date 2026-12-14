Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797263181;
	b=so4OTHgVAXIittseT12eCA1QAriUbF/gyXwRE/nh2Ou9YUncPND7SAWt/+sWf4IU69Lj
	 tRyqu/TCVFdF9yiwlm4lO11RqgK1ROh+dreVPrFRtL7hE6fIRMq/N6eU2wRU+1rLCgUyg
	 iNMUirWqc4PE00MJo2T6+cJVpu+9RFNBKrg3mieNNa/4JezJ3s0db7fCc7CFqH+2DiP3R
	 WQY/Bp+U/vsSitXTNDydLo630g0mQCWSO4Vi50CJ7KvbOv/oeRPmaZ4hsd3NGhqCEKn+h
	 h1015beqoQPjoXK7on7wR3KDVCr4HBEB3M2123YVhfHaLgL770prKD5N9sENzhu+Fsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=oO7PeGpZBjCY2DwWVGkT0SCf1tueZ178irWddqtVUVg=;
	b=bD/+CHHdVd2SnsYNKTDJkMd5eyidq7Q+ru5G3v/RXkIWrGz4gXx79hhHbCzcoIaByaWL
	 YdIw28oT5RyyBUmBcnpzngfUYARbFCUhyibIl8xC5DZnhLzBsv8CHO/EmxuyOI7F4p4NT
	 Yp69xljfZf5fciz6DwG1lXR+QwzwmCW1zTiqXw9vauuX0qNrr1acmomHTXV9jTWD3KDtx
	 wbxUv6H+xxxBPQOvBLYvc1QMJFSKsLtFyAO9s14RV+ObZ91reIEzarJ1ZxfHJyRXaIp6W
	 IKC6Was8RpWMDq1TGhMxTb7+LMOkys2cF9VzrLuFUBoy6l7xpN9XKxefr04/aVtGBMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ycLVaOZZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F53606A33B
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 15:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70F53606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ycLVaOZZ
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a2dca7d39so784117eec.0
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 07:46:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797263181; cv=none;
        d=google.com; s=arc-20260327;
        b=EVn5UFEVDe6izgzAn8KSwDC4QatU/BHMAtpuqt9etK7sJZuys6e/QZn6wZs9L495qT
         fe8Tr50PpACkLs9RD4lDLl2bfJ+fhUsiRDxmcgMXVjP4MrVC/FHdE5E/jnea4Vxmzyqn
         OwSMxq1Kd+n5coTsJdBTNZvZpciWc8IYVYuyywvN1BEw61I+RcnIX7WPZVXKQSbWjgUg
         ZBXfcphHCIweoF0wVoWCbWCV1YTivGIP61nbA1yf1l64ognXvq0dh4qBVsjEkFrcgtxm
         xLfJZNgYxo+yD0+CSEQKZ/fRg9b84kBsaRttjnfCwe93obpMWe494A9xlaoQyRCDNI+g
         JBkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=oO7PeGpZBjCY2DwWVGkT0SCf1tueZ178irWddqtVUVg=;
        fh=L9x96y/I8lYCC8z254D3YSrp4TOhF3wJTqwY+c81IsA=;
        b=k40uEgOHi04HuO1Ul3UFr899Q85EGByheD93UStYogrvm5k8nBjqDqgiQQrWhEwFeo
         lvWHuaFmPDzMmjnicPa4YXzQSFOa386lsAHznq/dbXy/dzIeF6Txl3PAnVqX1sQPk1mY
         hH98pErte7QGgfoPOTREMGcliA1TgG1fitgcK3VuSCguy+iHcvLmF8uAq0T54+bk+k0Y
         LGs/k7auniFXYokzPJMOhiXFaNZsm2MVz56bxAT+LjeYTmrBeHTO57yZ8iRG2+uU4L4m
         RZmADruM4FKlysJpRM9AmTOzFiO4Zed+SpIt2tGj2X/EP2R5ZJP1j+/snZnyCFinX4Vd
         sX9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797263181; x=1797867981; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oO7PeGpZBjCY2DwWVGkT0SCf1tueZ178irWddqtVUVg=;
        b=ycLVaOZZP3eWkSryEdmhU7WtvjRf/wO+05fRdkBF140uic2q83orSPiAuP6uHHML92
         F0AedCb86Ngn1P1NzCF1Qhy+3j/vBi+uWMLNq1R7w64Tsdkb27lKuyY4QFBtvMKgZuyT
         4XzCvdf/Bi45ik4vosLviw0UrA/K2yCbOhPrk5NakXg6ep+xrlsAjeHfOoSzjyYxOWJh
         r/utIQqmSW7dE/0x8oYGGQHoT2KkQbHW3A1SYCTUq6GY1YID4jB3TUCmQrGAcs2PJETF
         117bybNoS8N0bEUbLia718yrnksq8HIYRHABtT1FXNsTC1PjZZJNeWRUBENMDx/MXgpi
         3iTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263181; x=1797867981;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oO7PeGpZBjCY2DwWVGkT0SCf1tueZ178irWddqtVUVg=;
        b=RqtQA1rY+bSYmtntd0BrhfBwlcycf143rEjNh9OHCIF4tu+WmXP8nd/A8Xtz5iSB2D
         o9eglP0xa/V1GfST7Ua2hlURRNHTVmHV1r4PLRXDFS0cUN+wziapAHhYreiwwR7d7WKp
         Rpy1QRcseZ/ocQ20BefS4xSdb+yBtGlU+39J0TAGYyR19kMFSrcyzVe3SUpDWEz/XmoZ
         asbU8B/Vy4p7Ae/qPYIX7IcGHU4v28NE+ffiQmIfVGqyOYtn2GK5p/lh4ztab2mqoiR5
         h7FYuOm2J9yDD5Ordb4qvqrbo2+rJuMS/LAgLK9N8Fc7POmYHrKaTuseY9foETCQ0uBP
         liLw==
X-Forwarded-Encrypted: i=1; AL+hErFKY8GEapZFbvQkm8KrqKKT5yJ/5C3EdUlqD3tyWTvX5n+IcQvLm24mq8LFddZGOOmbiIE9x2aDPLKF@vger.kernel.org
X-Gm-Message-State: AB4q+uFfh2Tienk3sV6UWrR+1bdDb4yFappWlXGrzDh9dsGXJLRjmvNs
	06Evm8Lek5+OsHpmaeG8n1B/DLkcSywtaD5rhXhxy5UiihHA7HjRBK2B9KKl8PVwO+7ZOALgG2w
	8jTnbBwArWhwaNHgPDlwZmbg7X1lEzTs=
X-Gm-Gg: AZFdTZfy7vJdJ1XDFozaw5sqVAghfm39Sh6AeQaQUrqzFlhPcM9+acGyh01m0yuzaxJ
	Q7/KOA7OxZCjJsVNb42wb3hTzWwiaeU7+8lDpwjjv4gh4PHBSsCrT0nkSxj+tiNATieqn89MCJO
	JUfdk6j78P65DQXhCScNdMPqzXF3b8Vlh9EEVKr30jFh4M5k7WDeD1GyccISNj6v9YhSamQ9995
	Dx7qhhowLDF9+jzbdvpZWYJ1RWtQ3jezXvl6ks3OmKkWUR0bEEFb2YpecAQR8TSOqxLnqDJurM0
	Fxf/qUqfUarfGbIlNA6m3OZNnA7Xygn6XlcTtjFjUWkLbvQ1g+wdvNS/cADoaqchaXJnmdsDtD2
	SejaVwA2qmrNK4O+jDoPKr8NTEeaWXuql3qfa
X-Received: by 2002:a05:7301:650c:b0:389:eacf:dc26 with SMTP id
 5a478bee46e88-389fc99a7a8mr8094131eec.36.1797263180357; Mon, 14 Dec 2026
 07:46:20 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213063656.1523948-2-oss.patchbox@gmail.com> <h3bb5squuu3r5ohcxuphyngzw2mh3e3c6xogs4msjacibilrrp@qqfjef4qceer>
In-Reply-To: <h3bb5squuu3r5ohcxuphyngzw2mh3e3c6xogs4msjacibilrrp@qqfjef4qceer>
From: Yuho Choi <oss.patchbox@gmail.com>
Date: Mon, 14 Dec 2026 10:46:08 -0500
X-Gm-Features: Aa3M54pmaTQNnU-1d-stpE8k68KojYtb7YnFLAaLi_Bd1mmzoCG6v89H_BfeFJw
Message-ID: <CAGG=RgAF0Fhwf=7383fO7YUSmAKHuBcax8r5Ju8nUAVjTyg2xA@mail.gmail.com>
Subject: Re: [PATCH] gpio: virtio: use the virtqueue passed to the event callback
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: "Enrico Weigelt, metux IT consult" <info@metux.net>, Viresh Kumar <vireshk@kernel.org>, 
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 04:21, Bartosz Golaszewski <brgl@kernel.org> wrote:
> What are these dependencies? You don't mention them at all in this
> email. They are in other subsystems. You need to make sure there's
> an immutable branch containing them I can pull or resend your patch once
> they're upstream.
>
> In general: please always describe dependencies of your patches.

Sorry, that was my bad. There are no dependencies. I made the patch
from a local branch that had unrelated fixes and git format-patch --base
listed them. This patch does not need any of them.
