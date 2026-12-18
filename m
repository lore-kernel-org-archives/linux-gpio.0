Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598225;
	b=jyczytH3NcCEboDWE5CorF/oXDuRByFy1WnvAisG19WYrZTf/55ij0S/PfQP0W9L0fd1
	 M5jrXXLfwV/YElDGUKlHemiYJDU8W4kwU3UyZqJUEFmb9aVoKiLaxzVZQ1xcDrDgTZ0JE
	 OXKrrcuWDuhGTD/8A/KlWuutcVHteO7m4C0erVP2fY1WInEg+PDO0Agz8/oFwCOVwqR7H
	 BJSY4ZcWMAv0SBgnqAzGzTh/pRJIslADcMrA7mZON7Lj1JSIVE6RJfJQmFzmPAVLuuiMV
	 DT1XT97PkSZpyy7V3rM1IK686P8ad8L9wzg/XfMqJq0twZatRVy0Zrc1fOoBBkJqE3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rwy9fF6C+QU+Qf/B94vC2DwCwkL0gcMMqTYDk0iXBpk=;
	b=VMlsS1Kn5zQIiuzPy50SBSJ0Bc2nRN6pNR1Kijgae2w3f1ejD1yP8Z6SLQJa2SWdXBgd
	 gqor+5Qtr1HZUiEcLNRsUScdWFZL4o6jdiI3grQBGYdUPOMjiHksaCGNpF6LsOTnh9N/B
	 GGwFNZGX72RM319bU0GtM4C4gBd5P3XFtarhzp0S8wawoVx4G0RK8z1DdiW5GD4vxrgUe
	 /3chNjMCz4YR2x8kwbMHa8xMND3IFzFY8/okCssaA8IrOKqjZWbyFF7PGEwdzotkzwB83
	 7lJ52ZmAtk9++wQXDiTuSmbm33UAD+XSJtNDvSxhaqxQ3KcPmnrOSj0+wZLo9TuOlXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QNppvGlQ;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEE3606A6A9
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 12:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFEE3606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QNppvGlQ
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cc751eddf25so1451925a12.3
        for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 04:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797598222; x=1798203022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rwy9fF6C+QU+Qf/B94vC2DwCwkL0gcMMqTYDk0iXBpk=;
        b=QNppvGlQhPs4M7LEWohqBaD/DFSeCKAO0FZXxSqeBwonOcjySbP0B249Yx+eOeMSr1
         HV5yubCgm4U8syf1vq1DIRPSYjrj7xvzOsgR91H8bV6JgqyWLAnbFgE6dJ368A7XMbnX
         VxKAskrHIPXbO9ZulD1cvbu/wqVuloz28yMERml2vTpockSh/ro7zaqkY5fDD84fKwC8
         eTn48leypmLYVOe3cEj2ZgBJLZyThQb+VqsD+Ed8Tt1MFCJ0NU8b4w2j0Ha7LYUQGdjw
         8bd/if9rj+bLch6jYwFp5Cm2PEdv43F5qbl450RrtHFuTu2bQfiHBUNeEDwgx0SDN+kN
         PPFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598222; x=1798203022;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rwy9fF6C+QU+Qf/B94vC2DwCwkL0gcMMqTYDk0iXBpk=;
        b=GKDVkPK4MatG7sLmXG7BcjSVuKFaJDuZNAg8TAlFP/Ig/VTYzDBN538WFEym+dLVCK
         UHIbVGChJnt4NerVfzjw9X6+MTn2ekjWuZ0DoqmOCWWs/hWx/AVGF0pKfa+DZSL7pgqL
         /SEmxiXHALYHwcWY7G8JXhOiG5ZrIyNpDX2+R1n4SfiHGYvJVSPdt+Ui9sYsaoDVPbQz
         DjzAs/OxQMuYsUy+3KKysu5GE8rcsXJZSvxGnUjUndOrRCshvyvhe+8N2iw23fv5LWZO
         0EfRg3p0L5rHsTyvV8GttBBMVuceblEKPU5+ac+1SKowjLnCqnIfjBnDdJl6wo14xB6u
         9xJA==
X-Forwarded-Encrypted: i=1; AL+hErEsTaxFf2S20HOOc2vvPRDKLGQHd9lUV8EFF0x8rutRnNKd3BMAYTG0ZMgEp2earC1RLofanGZzPWkM@vger.kernel.org
X-Gm-Message-State: AB4q+uFsR9z2A2jv7685rOwa0a1pHmrlIZOkuhlB2mrWcV+AnLjNmTW1
	sl/9cVS1lI7wzLczmXEq4kHTINFA9a4Vi1hdIVuzX/PFNy4JprOEnJl9V8yl3tf79w==
X-Gm-Gg: AZFdTZctboLLSDh20GYJ0l77mSDdLboU6/fSDScYRQDITe4zEOe+fJhH3aOztWl2Ha4
	De6MITvcKfYqW5eE9sqd+p0ozv1JZCu0o7OsOmj7oE1A8V28NtbsGI4w+/n3rkOsNqY7b0voutm
	QN7OBWT7Mi1t9/95afIcfDhgh+7NCsAg4zpVJ+MCXpeLLyu2p9ZsGfgIlNyCGpWjE0FyAh9H4P+
	vZRfXXeovYDZc/2sCibhijFh94NdfGxF9FUMf5VJwFOBLssOpyfaQIJ9a+5rsY7zffIb17NsaLE
	8Ah3QjUq+nMoj/rf3ubG4vbc7w7fx1eTZWEP1O35ahFOOToF++enc1eUEvFhErTYIfQfyljDxZe
	wdVq+Jxh9MENKtcNB6N1Tg1n4Qh6eVO7dsTtVjv3S65ko28jBCExP3lpVGKAtCW49iAcU4xuIHK
	n1T8KpbCLu91u0aDxpidWMkJGdY/K9y69m1kqKSL2XZqRaHUDjan2Uz6b9rj35q0THcuTbPFxlJ
	Cs0DnjV37BFh/umxdldoP+0xPLQVDEWB1CHtayxsgySeg48vZyAXGBlYAXY4Fp+XJqWZxIzwSNv
	rkzmUB2trpW0+PvcpzkJV77+v6Tz3NVcDeSOqy5NUwD6XFU6akM0v+gXkQF0jhQA/NAwzkqyeGW
	gSDd47maDf0d1zKt2wBbkLpIj9e7GZ/MaedfMw+WU
X-Received: by 2002:a17:90b:254d:b0:3b9:31c9:2505 with SMTP id 98e67ed59e1d1-3b98f476e00mr1880366a91.0.1797598222146;
        Fri, 18 Dec 2026 04:50:22 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2ff0sm10998290b3a.30.2026.12.18.04.50.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:50:21 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Will Deacon <will@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] gpio: shared-proxy: make the module built-in if building the onboard USB hub
Date: Fri, 18 Dec 2026 19:50:17 +0700
Message-ID: <20261218125017.1683808-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218-gpio-shared-proxy-kconfig-usb-onboard-v2-1-f0ded4d5c1dd@oss.qualcomm.com>
References: <20261218-gpio-shared-proxy-kconfig-usb-onboard-v2-1-f0ded4d5c1dd@oss.qualcomm.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 11:11:12 +0100, Bartosz Golaszewski wrote:
> Configure gpio-shared-proxy built-in if the onboard USB hub is enabled.

Hi Bart,

This deals with the problem when USB_ONBOARD_DEV=y. It doesn't change
what happens when USB_ONBOARD_DEV=m. I tested that configuration on a
BeagleY-AI and it turns out that it boots fine. This is because udev
loads modules in sysfs path order, and on this board the sysfs path of
the gpio-shared-proxy device comes before that of the onboard_usb_dev
device.

James
