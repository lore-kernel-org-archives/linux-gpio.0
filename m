Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798104544;
	b=XbZfH15JMMmM+EgAK7yLzTYFlea2OXL/Aa6G5tiCaE9xJSd18Aa4Ri12uLKdfdBPkmjM
	 8OfySO/LozOiZvseKTbcxWDPOALw2PGw+g+CCFO9438pZwm3uX+9JIWNOLa9PluE1g923
	 8encNPzmWPMMJLr9b7Bg0zOLo/6QUmw7yjZFk6qMO0VWlKzCfGVO4UMSfyw4TxFE1d9cd
	 uBUhExfO2WRUwAsj2+wA4/Uxn5qfBVVPNX+DLgCQBptNlbXvIqQ9g5ZcaaBa/tUD06HSt
	 mPWIU2T2sdpzEQ/yWhwVUKOacgbxfdCV4eMyaVndt6/wflHnBXt4BgSY4ZzbnVgBCUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=e1lz6ofIWDv54dthcO3WP9r1+sGSIgNjGTxCG0m+hqM=;
	b=p/Kn51GlO+IQSOYF72tLxv2WhsSLbyMoGSIilEfSxyVHvaIbPivwfoLvZzd6dw4scsQD
	 D+b97IzKvdGDeOEdqDaijSHGmuwOFrjksvrmSRrMuIEKjU26xNJeL82zPDE+ZsVaskzaj
	 Dtrk4P3+yEy4K5uhPbl+7NIszhWDA+bWLptY2JwQfVF3l1yp9jYny1ViucpRIj0+h4AFl
	 8wzJvGZlbr2mNP5iSi0XnoEfLym4mywy9fRBKU//JP0dcwKWkSkEc8YWxg0rvG8BaOG/W
	 lYCsrOn+7Uf/u6wF0n6nL5+VJ1HGCXM7fV1IeY5mj1VSps6mcu/bL4rCO7YoCu+QW9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C9Hx2l4Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF41606A321
	for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 09:29:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AF41606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C9Hx2l4Z
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92488ddba94so2479746d6.2
        for <linux-gpio@vger.kernel.org>; Thu, 24 Dec 2026 01:29:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798104543; cv=none;
        d=google.com; s=arc-20260327;
        b=iusGvCRY0v3QzXiX6BThURxSUDJmkPTNsK1mWYd9LMK9ei6AlbC5xSiBR8FkfXsM2m
         t5Ub9AMbyBHRGrOyOHaSQyRcQv1LEm9ttsFE7vEBdsfpsNTLdp+phUgdpYtElM9zbWyx
         0OVsKmyOJCLlKIZVS6rp9ROoh5K19oACLZknUyZHjzcV+EiYmPErTFcS7bHtF2tE6Pvg
         cM+cBLaTpdSahS2YUaI+4Ge3CXBfKZrznRGFOj+Lm3i3MGvCgfT8pKy08B8STzlxdGJF
         niiMwd5+MnMe7QwjOt+iPLzR2Y5nwPnLgMmyUFeBGJRNjfOz+MQTzxLc2LcMDDDAhoxJ
         Qe/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=e1lz6ofIWDv54dthcO3WP9r1+sGSIgNjGTxCG0m+hqM=;
        fh=D+lybKbxQq4O9J18jY0qSWSZwNdHbSZ4zJj0mMKyHIg=;
        b=koJY0lsdTuUR5Anv6fdLyPdyZpauiMyiB0N+oEkAXJATXscz7OrJk2cj/GszJI3W0k
         lxsLb2xyTYutSpm4Yn94/5DbfRiOsbkJNWHmPx8XCADGgA+5GCrLFQaIl6sNDEDrO5p0
         s8q81ukykG/Y9MKfVpjCV9pI84ZNdmMSo+ilqcngq29TIhAGjnBN/uJ3rLLH3/Jz1IwH
         y5CTSPehjQBE1o2HFibjEcPsTQIjItJhajC0dF9+nTNKtDt0LUasrh2XHmC7E7Z/zgwZ
         RfygvsifzUZ33j+yLi0tHnzNqWWLk72aUfAc/iAhm2AgwBUSHi4JJY7Lqb5GJsL4KRzV
         P4eA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104543; x=1798709343; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1lz6ofIWDv54dthcO3WP9r1+sGSIgNjGTxCG0m+hqM=;
        b=C9Hx2l4ZBPHqTDfkSLCUYmZNrU3NQwXVQbX5XeHLtpUIAMVs+J/4kpFqyEqLwq5er7
         QOry04uOmzCxdoVDlp4C+A8nAo9Jg7bDcW3+DzkLwOksAzgJzMQY56ONcT7b75SwwYy6
         wFwtEI6V737Ak4QQE6aqCNoBUm7RYpLQviKd6C0+kkANqg4qLfy029egWqLFp6HZetGD
         V1J5R03rIRuK3LqafqtAJGp/okSIGF0kVpsNil3Wgqu+F9w6fKO5+WB1tepofASqea0n
         /px0ZmQOdcovgYjLDsKJdV6+lmDrBO9Pop4+LFWFB+HTwbl0ffPy+ski5pUa0Bz9OVkS
         xtsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104543; x=1798709343;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=e1lz6ofIWDv54dthcO3WP9r1+sGSIgNjGTxCG0m+hqM=;
        b=cerF4WyM37XDwaqIld5XSEckJt8PX+pDNwt0vfrvSa3GBp9nssNHQpvrhJKAB9gQXm
         V1WYN158Q0HCNQyTjd+6xRgoPFIpplSrZdWEE2YlMOj1iD7U3T3zTVIVz9uOxRHSVk14
         l2Cm8wEYOJLzkzFW+ZWivihT+n5785jaNSo6hia5pCTKhZn46vvihpwPkTNJSy2k86Qh
         0Z/ZQEqHR9SD6XcIrKXkFQ1lgE2y3shfo5mCicxqZ/tu4s1iuEmmy/3iZLu+b4mFb1Iu
         2X7kcuYY43To9bMol6Z9GJo+CrHCFsgSXfH/XuioV0PKFqDivs43VMfVJK2fZPVxM2GT
         Hemw==
X-Forwarded-Encrypted: i=1; AL+hErGh0MRkCG2xUxDOYFs5oZ1I6VcHVk7ROtNwZ9pT6TEd8og6vy+0WBOiCorIznsVK+pE45OAswmIxkpO@vger.kernel.org
X-Gm-Message-State: AB4q+uEIl/9BM0dYt8Lv3riJCichXW6bd1qlobvUVBpNBsxv8uQibQ4f
	7F8KbbvDL0WHNDDq0rkLn3xO7olLzunEmMUo1u9JTEgrCJrHthK80UgK67EL4rr4jorB6fz8oms
	f6hSV/JS+5dYU95+qwbRIl5KDHA/Q4GE=
X-Gm-Gg: AZFdTZce5AWsVy8S3aPSZeaIFJUP1cRe+N7UDA84E0DO3lXm08AC1H8UmLoqUA8+hep
	DvCljlfuCM70lxRjb84aCenWQCD5uyDbv9nqKVQast4NjRp/bzpmM3CwBM6fP6OxN9lTivD9iML
	nD3Tr24KBrN06g7q4DW60hbA9xyrGCWJE+lIV6NvEZY+l6zxQGizUGz9EBOW93RDqWgk4M2JbkC
	RfdWHIPHuR4kmo1X7hk4OC5up8v25MkRvmT4TYeTrC/loU4j5CqxrOpEKD3QW7j9t15pIBUSPG6
	vFEvG8yfQGeePYi/11NaCohco+UqcT0NuXNgvqQ/bMJq1DVYy0WuRklaEi/Ip7qNZO5tfMsHzyV
	0bZMGT9DpnzZFEBCyDceBPhmnMg+5jOQjuUd/7Z+W7nSfI0BcnOktryjUpA==
X-Received: by 2002:a05:6214:1313:b0:924:8a27:beb4 with SMTP id
 6a1803df08f44-9249fce3551mr202206246d6.5.1798104543125; Thu, 24 Dec 2026
 01:29:03 -0800 (PST)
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
In-Reply-To: <20261223-bazooka-mantra-61d57d5ce88e@spud>
From: Mayank Raut <msingh2127@gmail.com>
Date: Thu, 24 Dec 2026 14:58:52 +0530
X-Gm-Features: Aa3M54ou7DlafUeafgGzQsrYouYsL7xyd6-R1U0Yx_5ILqjiVD6qgBfJ48SqKKM
Message-ID: <CAEsGsFnOomk53qAh4h+Y7oBvnjXay-5hBZt3mmcQbpV6t3uVLg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: amlogic: Add SC2 peripherals
 pin controller
To: Conor Dooley <conor@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 23, 2026 at 11:10:07PM +0000, Conor Dooley wrote:
> On Tue, Dec 22, 2026 at 09:08:20AM +0000, Mayank Raut via B4 Relay wrote:
> > +#define GPIO_TEST_N 86
>
> Is this an actual pin?

Yes. TEST_N is a real pad on SC2. It is the last pin of the peripherals
pin controller and a one-pin bank of its own (pin 86), with its own mux
field (bits 3:0 of PERIPHS_PIN_MUX_F) and its own GPIO, pull and
drive-strength registers. Patch 2/2 registers it as the TEST_N bank, so
it can be used as a normal GPIO. The A4, A5 and S7 bindings describe
the same pad as a one-pin bank too.

Mayank
