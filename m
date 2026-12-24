Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798105460;
	b=ywxwYTm3ktLCnHaj0ayPibUp241tSWEHf3mDQQ7z+31fuwaQxogjv/JaOhlnUDlfnpIs
	 bG3X/tX3wzYS3C93JAJcV9uiyOoeaXMPiHbsfzGtGsowb523a828YRHJkvsGAu4a6bMow
	 9jjr3PZ6Lvrsiu3YTIosX0QlGbZqV+myypeFGLHPBWrHATJj5+cLq4g9V3PhmQtHLa1m2
	 ZmERtyumaexTrSxAW3F0AO8QD8vf77O1rFs/Fwa5j/wkvaN60Af3SB6i+0KrfEK5hwukx
	 YfD0kVhELZ8F7LCWj/iffAVtOL+Het+cu/6suJzzS4hVzBYY8k/mZTiVIAXbLCW7IvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5B2v9P2YYvMQQQRKLPI0q2cx+y4U4v0r+SwglqmTgQA=;
	b=4PlY5Qc24UM7RanL6oEZHvF0GsrFkES++vhJZyOQjKDcrLLHeyk5o6UnUPVuQiZoGkOW
	 vNaAQ0nSsedpVtMGM1TRvpd+xyUUEU7MZ9FCMAJU0dki/YTJVVUfwXUxU2/SYvWPE8O9A
	 bN3Udm2h5UMaU7PGXfYEpdfc9U6hGl5eSpw4P2pkvZyj+aYFOm1Xq2kKjmfpKvFpqjSQt
	 fYxnvVAWbQNFhCNNL1obz5zXzctM9rOT1Xy0zA4PlicGEZCnjOfRRv0jxS+uLLB2eNA1P
	 5tSOgQ6oRfHmmx/B7R99uaIvgl/nvizaVLlPE+pxqFr1vn0J+RImhfJFEi1Khpt5oEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owM8nLkD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357B0606A322
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 09:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 357B0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owM8nLkD
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-92472350cfcso1245276d6.2
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 01:44:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798105459; cv=none;
        d=google.com; s=arc-20260327;
        b=Iwj1AgTpQF84Rgs20SxambEL6TKRYOlV283NeTwypdxrEsgNOKKmtFMbDZZQ9i/WV7
         3LOALUUnEXCWatYU93PXXHFCncIutT8VhGdWIFMQ4Oi6h/Roj0r69Jf9GtuNBnwfSNgW
         Xzr1AlN2lrdFEOOafCD3cWXqmuk5WY4y9ZtKxIrJft23BrkM8EmKSZ+xOtbkAm+1yG9v
         58CCsF29oacCAY6BBGowkwIJ/lRF7f9a4PnAbmy4y0VBXeksBnGvNdbhY/zhX97AnFsv
         V1K39H4PoWIL6Tl8pSR3xLkFkOMi/Kjo5+5ggqXD8WqOfQnBUXp2ZtWDCw7K3MxMecxd
         G2iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5B2v9P2YYvMQQQRKLPI0q2cx+y4U4v0r+SwglqmTgQA=;
        fh=v3ujobuk9q4Fek7A1imiaK3WTr6ZIDzcgJAutJs9qWg=;
        b=rPexia/+JhPw3KINMzuXSovuRi84QUKSBP/zIe1TdsXFv4bKggl1RwYVfzpTL8zpPO
         jzZoHzyj8snlGI5dMz0+8w2dOJuJe18gJXfpBsTeClPxraxE6iZU30I09FVHellRsEqr
         zbHbadZqmh7Xv413lyjladKqd+aPAY7sOLqwuflT91eeurQoqNptRd8mjXEg+pgQjCYY
         y2t5lthu8p/qobM9cPAkfwuldXlCblbwK3Rr+cKWNmG7tDxiFlAk4V6BiLzlioNk9XH0
         mYaSK+llS2YRzWziXIterXjrYgJ1x8KSzUly8oBUpZIJ25a5zAi0rkg9gQIEHCpOi0VP
         1khA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798105459; x=1798710259; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5B2v9P2YYvMQQQRKLPI0q2cx+y4U4v0r+SwglqmTgQA=;
        b=owM8nLkDVGX6Q3gDYRjrISmHvljB9ZckHf2JY+VTiHVyYSzNMqjCIlSuzgMdbkglo1
         hV07IhfaHXK/i6Oiq+jZJj4IMbKgdHYDCuoSVOFlwfM9So/DfLsxnJpoOL1/+TZq+mdd
         IiGZK10WarhQRwLFeDYlrVuFhKsIAQqDu1WBZ0EZTH/EUiQVFRR6N/XJqxSLNcCq3yTC
         TU1psZ8C6AkXFPhw2AVDu3GAQ3pE99LVGs+qTsT7aEh2AtPW7IsHwYJKUrhTEir6Uuoq
         Dh4XNcNI9HCKvH+IYzF5JWYDYG7MRiGsA+ev53pDeDc51Dytsf3LuUpUt53Ws50qyA5R
         OBpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798105459; x=1798710259;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5B2v9P2YYvMQQQRKLPI0q2cx+y4U4v0r+SwglqmTgQA=;
        b=BalRzYXv03fpbHD99UeliWqKFO3WQw6qEv6ZE6EcxnAU4sQS3twjEPN2OZnNQ01w28
         8rHatLt3/mRN/v92tPNIAROnhOIzpet7a3GatWKYLAhBY+0ES1bDW8oPFzGCUhUghCdT
         h9gH5COXRldRlMyNkx+nye6l7MBGywo0YQBL57NOy18mhrN5j6SGI7wkK5rZIPppbDkG
         3D9PEc5VVyUxxe/fQIMDyVw+eCsNvgR2CV2zaC4bc6wHoy67BqlaGqNEbvtwFGFZmAiI
         bn9I/bWMf4ta9+VDUE1MefOx84xeBdl41isZDV7yWLwwSWNX7jcnvm40jbC/O/A9QNgL
         pjoQ==
X-Forwarded-Encrypted: i=1; AL+hErH3b1K4B1q0VARcD28DypNVvB7wxjj5+4pL92gruQZa4QAq7xa4IUQ+a+wGgjSJjVa32RyrtFAqA+WH@vger.kernel.org
X-Gm-Message-State: AB4q+uHBoMGuByiwEwywfakhgYqW1L77xsq6SOmD5xoIMYatxRSi7odU
	InF29ux6OHK9nX3QauAKHC4Kl1rIgry4dzpuRSOsHxFxeOaeXS8H2y812/K6XlCTUeVNXWwR5VP
	n5jDuxN4n8yURpf8rGQcSWPcsJf0rRCo=
X-Gm-Gg: AZFdTZfu38lKNecbh/wY+y9jhlYLX6XmsEbcRHkjLOHGoXCP5CDtYAJuaJq0qQovu4m
	oIr2nby0Bp2W+uEjEOqQHY5go7TvHhPW7de/iePb5PqYT8pPqmcEtwxz979edmMKq1bh2+cdocQ
	Yru1c+y6JRcRrrXxSkE468TiAw2SrG7KBDZMJo2Y07xfDZNXWVvi9OSep+tbhBL6fhBgnmQ+olG
	9osK+gnVOxJrA30g44dsFQO34MpKImsSdUC27l5JB/sckNGSjchp+QPdYh29FjpzdysuGYND+oD
	5b3b98rGIJH5ph70yH+rg/6q1DApiVeDQKyRW0NScrQeD/9H3Osa9ZHENuboLwd8Nhy5nwBmr3x
	z01jedBVbrv06DGfMFeAL5Lf0vZF6lZ+Tzzjyxg6q6I3UhznXMrxHYasyLQ==
X-Received: by 2002:a05:6214:860e:b0:921:de0b:11b1 with SMTP id
 6a1803df08f44-9249fb1b168mr174419396d6.0.1798105458991; Thu, 24 Dec 2026
 01:44:18 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
 <20261222-sc2-pinctrl-v2-1-1c5966113162@gmail.com> <20261223-bazooka-mantra-61d57d5ce88e@spud>
 <CAEsGsFnOomk53qAh4h+Y7oBvnjXay-5hBZt3mmcQbpV6t3uVLg@mail.gmail.com> <5516705e-6ebf-43e8-b923-c6ddad5bba39@amlogic.com>
In-Reply-To: <5516705e-6ebf-43e8-b923-c6ddad5bba39@amlogic.com>
From: Mayank Raut <msingh2127@gmail.com>
Date: Thu, 24 Dec 2026 15:14:08 +0530
X-Gm-Features: Aa3M54qzbLWvOmVdlRsC79JBEU1BfY6Rm_DBv9c2pkguVfgRhh6cP43jhdsfi0I
Message-ID: <CAEsGsFm5Ptp-f2s3D4m2G75yqF8=W7s96ia4x4m0S5dxjM+ByQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: amlogic: Add SC2 peripherals
 pin controller
To: Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: Conor Dooley <conor@kernel.org>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 24, 2026, Xianwei Zhao wrote:
> SC2 can reuse the existing pinctrl driver for the new architecture,
> pinctrl-amlogic-a4.c. You only need to provide the corresponding
> bindings and DTS changes to support it. There is no need to add a new
> driver. You can try it out locally.

Hi Xianwei,

Thanks, that is much better. The per-bank GPIO registers on SC2 are laid
out the same way as on S7, so I'll move SC2 to pinctrl-amlogic-a4.c,
test it on the board and drop the new driver in v3.

One question before I do: SC2 bank A only has GPIOA_14 and GPIOA_15.
They use bits 14 and 15 of the bank A GPIO registers and bits 31:24 of
PIN_MUX_E, but the driver maps the first pin of a bank to bit 0. Would
you rather have bank A described as 16 pins in the DTS, or a small
driver change so that a bank can start at a pin other than 0?

Mayank
