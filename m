Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906878;
	b=bAYp1PIquLg5nzK7Qs9oHzX+WOB/T6U33wwjKSqakYDjMc9w7APWbAy+PAylsTKYBDYD
	 VJUKsbynbOf9UXnjzNispBdXeAKhrAMI7fiqvWqTPhEDGoQeRxJhlsNpkS2zY+0qimYww
	 0P7rHkm9nForp7IvPqLCpgKsBPTVpi3iKYD1pQpZxrdXfnneBQxg52b+Qh73577BYRICl
	 1GP/Pvvnks+61CUJ+S7+31qTwNJHRpAr/EI6YYJxpP+6HA7Z4KH3a9cl/sFQ6Nk4OoV2N
	 BU8Lsc3taOOs9SyDmqPjvxOkNnIa2yDC3pKQOBJSZPmyZEf84o3slwqsQ9JAOKsJh6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906878;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FBMrW8ZUl9ML8p4H59rncX5nu5+8wMs0+ly/3JIWLx0=;
	b=GWUGzgHEpa99fyCQPuQ5MoMA3CKGGwoFGodehR6PNWYsdBmFohh+WHA32EUh0JHMpOF9
	 yCyXBJM6fSRh4xOhqTX0ODDICDLiEEd+IeCtxn4M54D8NMoJxENnKJ6B0pEYp/Bn4Fv5Q
	 zERgdKEGx1f7D61Vf7WHivFT+146W0fVy0eAAj2jDt4l/uGJRaGJN+3RlMFmUyNGuNLiJ
	 m3Nf6m2doD2wtQ5qHWmJIHOGb5pNnkh/sGqlapy3mDwMXrkNOW0l+ei8MPRxoqg+jFXmX
	 dbu6GdwXsSDtj2YgmTR2/Cb3PRVj6UlJ09foaWwk30QSKb6xgfZFM42/LMSfVwUKCaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mIA8pOT4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99554606A33B
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 12:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mIA8pOT4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7E851F00A11
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 12:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906877;
	bh=FBMrW8ZUl9ML8p4H59rncX5nu5+8wMs0+ly/3JIWLx0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mIA8pOT4eLkLEV/IOLLjsmVyi0pm7gugRlAtkAl0Iy6rR0DsTjafKlw/h6R0SFS5u
	 fIC+z991zddbeRju6DTh8l01KesUjUw5+45KcmYFoQxjUFsp2tNGs/ozqOoAhr1sQX
	 gpyibORetuywMO6a4Lk13T1fMlPhy2OEF/NTJYUo8FD9Fi9scz9zWNQhOMoUWdeu3f
	 3b9poMBkMCx6Ri4mhAr1FB0HWeyZVftmSqMnWlCE1A9tELJqxvIn5+JI0VQkuNl4Vk
	 iMjmMYmVgmoECjHN9v8PrjjXXG8la4dgGCYY66xfebXUeivlPq4oG2Bvpk9bZmD/E8
	 k3SXJsFwtejiA==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so2431842e87.1
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 04:47:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGsyJMy3In/XnCfAATDrxKIlKJ784Ec/HGw0PYh9COcIAftBPMs2zUdRYc5v1UbrvJib8A3CH2W9NvC@vger.kernel.org
X-Gm-Message-State: AB4q+uHa+efqQC2d7CQto6BfeOn3TSlBH8AY0AFP62hRzbESRNjBK4Lg
	42GwfrWsfjZTshObfRNso0wNMqMUqZBSW6mdkFJCAqd96OvClM1NBaJVaZpa9AffzCKE3y4bt3t
	hBLToor6qHGPfvv/pGrKDO+YVbJj8ZNI=
X-Received: by 2002:a05:6512:31cf:b0:5c3:9936:bab2 with SMTP id
 2adb3069b0e04-5c3b4ca7eabmr1345612e87.62.1796906876708; Thu, 10 Dec 2026
 04:47:56 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204140732.31223-1-jszhang@kernel.org> <20261204140732.31223-3-jszhang@kernel.org>
In-Reply-To: <20261204140732.31223-3-jszhang@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:47:44 +0100
X-Gmail-Original-Message-ID: <CAD++jLknqmhXjSGjBRGoMGODP7vf8PE+pb-VeAV2XFBvH9Bc3g@mail.gmail.com>
X-Gm-Features: Aa3M54q0NZJtIHDXPkOvyFaJgS4zjwKgxPxev42xsR5PmjktEqIQQLIe3Zn9HGU
Message-ID: <CAD++jLknqmhXjSGjBRGoMGODP7vf8PE+pb-VeAV2XFBvH9Bc3g@mail.gmail.com>
Subject: Re: [PATCH v4 02/13] pinctrl: berlin: use u16 instead of u8 for the offset
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Lee Jones <lee@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, mfd@lists.linux.dev, 
	Richard GENOUD <richard.genoud@posteo.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:28=E2=80=AFPM Jisheng Zhang <jszhang@kernel.org> w=
rote:

> The u8 may not be enough for newer Synaptics SoCs.
>
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>

Patch applied to the pinctrl tree.

Yours,
Linus Walleij
