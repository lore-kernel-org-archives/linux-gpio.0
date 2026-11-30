Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796072905;
	b=v8w+2GMlYlSseHXkhUF9cMOPnGdH3GvhE8t+78HzNjGqmgiHmwnNFJqdTzCC79clLEOt
	 NibAxYRBp79o/OVeH25ADC79XCIg3/uGJW3+NXexnPLZSuGmdQYfemAw/fp25mHczYgqa
	 7s2lH5j1WpAMfiitggrENtgsFGWPj7aG0/iekXuPJtNc941EuwxnxKTGFFHnO/AgWWumK
	 EnxebBS5ETFjGlaFfm1rXxWhWmr9pkpJ7t5W0uCSHWtkjokXfrWxUO9/jx9gtybV5aBaE
	 LiMj3//nIfl4Ciy6Lg9Q6Oy+7D/rf82jCLjuA9VQv8rgYB1vx8fZHA4wUUC16U3OLFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072905;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MaByMDG2oogxGufg6qT24za1ZlmeJbs1i8At/CrdIQI=;
	b=zuDIeCFuxP4qPdPT6OCyYVTzohdN9h0jaI8u8Hhglshw9nyTVH1sfpB2Xwq/YSQlOO0/
	 8VzWVoEOuk7nW6O7Nv77bN1UYhn1Lv5WpoV5HYEp1O4ckIzdnIDX7VKxIbhRqSFyq894i
	 +m8duqCF6Ct+QgzdvLCqMvvVig1MCoyxoUQrXUdFthvqRPuqc7+grvhnCmDw3rElMkbcI
	 SQByDR6fI1R/+I/jSQjaLe6MuKiPvpVADGSBgfewTu6ePyrbjEfTMnz8mNoRBQ7JE7zM6
	 C4qmtGrvbP5FIJ8//4ppGofPLYbKz1I0FuxykmcjijIka23AY2SRys3MaVO/kuu4uyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yx3IuaMs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29FA3606A325
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yx3IuaMs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06E281F0089F
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:08:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796072905;
	bh=MaByMDG2oogxGufg6qT24za1ZlmeJbs1i8At/CrdIQI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Yx3IuaMsNu72dBitgLJ26SMJ5gbicp5ybySgmg9G9zGsPbljyhxHqkgaQqJbcd66Q
	 IZKUgGLay/6QdoSK8aCs+u5DkwrlPVfiNnB6mkL1j7gilHmVtfSRg2SsDka49sajnn
	 tpy45xZ9VASbYVCWRz0ZsJkZ/Ng5xBE8tfHWVDNvz2AJw/Jre2I7Nh/gnBjdOVAEIP
	 S9vc2TDykpDk3lh0T53df0aDHOZLecndJvtJfubNQ4uVpKGlljO6G7y8oH89I7+T3w
	 2t7cPwDnSIeEf1xfQPOVCg9/DA8kpyVCJtWbGZLGCBGrMaCuG4L+lTZ1aBv2n7Ok5n
	 aOp/mayk2M70w==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c1c0c8d61aso7665517e87.1
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 13:08:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGs9/FP308Ll4Hzk/+nYoXgmJviS+NxqEJ0j5JqUG299CAQr1jVMInvL+XikFoK1YH0HSp1A/Eiv64X@vger.kernel.org
X-Gm-Message-State: APuU4Z8SfKVFrvnCQKKQc9kbRSNi3mkVlG0nNFwnb55ApHGht77pAbbs
	V7SYi3+3ePr7PUkFiB88D26PFBRg9a4besXVn2MRVUORVd6eNO3P9UiP9EU4lCsHIX/Am7PJuhx
	VUtrXVzKtBjyQSm1G8qXPncZZsEfn3es=
X-Received: by 2002:a05:6512:a8d:b0:5c3:5f67:8971 with SMTP id
 2adb3069b0e04-5c35f678a2emr491492e87.44.1796072903518; Mon, 30 Nov 2026
 13:08:23 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127140602.2790001-1-lee@kernel.org>
In-Reply-To: <20261127140602.2790001-1-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:08:07 +0100
X-Gmail-Original-Message-ID: <CAD++jL=54Gmiq_Tyh7qcMJXPWDVTDPWtDMqpXXTQQeEGtA-5yA@mail.gmail.com>
X-Gm-Features: Aa3M54qfiA08o3JNNf6kWjU4m8rK_5zmtgJTscydV7EifdHjeKeSMOG0b-4IiIA
Message-ID: <CAD++jL=54Gmiq_Tyh7qcMJXPWDVTDPWtDMqpXXTQQeEGtA-5yA@mail.gmail.com>
Subject: Re: [PATCH v3 00/12] pinctrl: Fix memory leaks, OOB writes, and
 resource handling bugs
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, =?UTF-8?Q?Andreas_F=C3=A4rber?= <afaerber@suse.com>, 
	Andrew Gaylard <ag@ffroot.co.za>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Andy Shevchenko <andy.shevchenko@gmail.com>, Avi Fishman <avifishman70@gmail.com>, 
	Benjamin Fair <benjaminfair@google.com>, Dan Carpenter <error27@gmail.com>, 
	Dvorkin Dmitry <dvorkin@tibbo.com>, Haojian Zhuang <haojian.zhuang@linaro.org>, 
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>, Jacky Huang <ychuang3@nuvoton.com>, 
	James Tai <james.tai@realtek.com>, jordan_hargrave@dell.com, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-realtek-soc@lists.infradead.org, 
	Maulik Shah <maulik.shah@oss.qualcomm.com>, Nancy Yuen <yuenn@google.com>, 
	openbmc@lists.ozlabs.org, Patrick Venture <venture@google.com>, 
	Shan-Chun Hung <schung@nuvoton.com>, Tali Perry <tali.perry1@gmail.com>, 
	Tomer Maimon <tmaimon77@gmail.com>, tomer.maimon@nuvoton.com, 
	Tony Lindgren <tony@atomide.com>, Tzuyi Chang <tychang@realtek.com>, Wells Lu <wellslutw@gmail.com>, 
	Yang Yingliang <yangyingliang@huawei.com>, Yu-Chun Lin <eleanor.lin@realtek.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee,

no point in holding these back because Greg has said
we must fix these and so we should, so I just applied all except one:

On Fri, Nov 27, 2026 at 3:06=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

>   pinctrl: single: Free pinconf settings array with
>     pinctrl_utils_free_map()

This one has a nontrivial merge conflict and needs rebasing
on my "devel" branch or linux-next
whatever you prefer.

Thanks for your efforts!!

Linus Walleij
