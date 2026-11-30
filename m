Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796072979;
	b=O2i0rTIEui9jJBEc14HzroipJt+zV8GG4MHYKevzsvx1bid+djGyqbeo4zhleo6yUZIM
	 VkgXnaS9KIofTCl3idnJPeUM3tTrtIrDKLEIOrHr6h8gRpMpE4oN8ExqGlSzzh5WD7Mav
	 JOoGtkcaojAUURMeGQZ6QY8rvAXL6LZ5mNasSfumuxeMKpO5k8rQ0lTLVaFOF9TzzWXRg
	 qaebPxvWUN49+yjnW0ecgiEKENgvulyQRjSN1lf0YosHgneR9XVwf0Ec+Rmhv+9Qj7MnC
	 7Fx4n08hbFamDhQuG174Xnyq6T3fYyN3pzdV+sQpwfQZjm3WCCcUV2t7l7gwCiDWCyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072979;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=0XDo/y4IHKlvsfR2+bQ4x0fd21eO1wYvx60UxzLCdYM=;
	b=lK0lBbQIICCiGB1ReGOYfYQC5zQ0++s5rckef5rhNRKsEWITyDFDPUe9MMH0YF2uoJnJ
	 Q8+i/gG8U7dqGqLWLmOljcMS0SoN50Pdnh4Ly8BMa58J+hcPuy3g6ucTYevpoDerplGvq
	 +wQvtWT1Tl8w9MeOHfj4w8YYGsLZm/ZWcFqTZEO6/qVmxw2Kju5y14QpM6/372ZkYgOTo
	 t30iV0D7aUMah9ZkAgHQlwJwAeYjAnSI/WVJdHz52FhomfWdYYGya1rusZRejwBZx28D2
	 jl8Kgg/Z6iGr7UJ60aOBy91nVAGajQsO13y1ltf65uP33UCHz0JuA2NKc3Xu0dDhC1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaCU3MYT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 475F2606A325
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaCU3MYT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB6F71F0089C
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:09:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796072978;
	bh=0XDo/y4IHKlvsfR2+bQ4x0fd21eO1wYvx60UxzLCdYM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WaCU3MYToyAY6S59jJE0uRwNVprN7Vwx9uFd5OYgPYdNYsmbKkKbXW214mbF5ngZi
	 /d/B0xdOjie5bem4b/fZNfr5E266rNtM2Xhi3iyt+2FjcDyoHx8tHAjr0mQWTBKw/M
	 6Xa3uy8WLbBayrZ5CXrgptH/Pg1aNAbxrRaYLlxHNXB2zbSSydyJb4A7GKBr1F75Oq
	 YbTv+276HdoHcCldX0/lVdl0jtEwf8t1p8mmUWIUCO0Y17VkiN0RfcI5pyVF/EsU+l
	 tsB9Kb2CQ4kuiDx/5mjWOYssQ7/JObyvP97t6RJZGFd7sdqBYvzYTqaG4b0FpjEU6t
	 0ApJpaMDPiFUw==
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3ae25c846edso74796561fa.2
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 13:09:38 -0800 (PST)
X-Gm-Message-State: APuU4Z9FCJwsbX4gpoRtHbZFUYCY+3/uO/4ayIGCkjCT/EgLhSTUjc/L
	WFIgLyljp3Bmu5EElydIM0iGPvxZajmoUvE01LxvEN2fMgnkGJPghjCQP8Jw7ArVaRU2Kwxfdqc
	5HctF3xEfikWdwUquv9FoLvXfl7Szf/Q=
X-Received: by 2002:a05:6512:304a:b0:5be:4d35:c4c1 with SMTP id
 2adb3069b0e04-5c1bc844ba8mr10186884e87.12.1796072977680; Mon, 30 Nov 2026
 13:09:37 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126154529.1599568-1-alexander.sverdlin@siemens.com>
In-Reply-To: <20261126154529.1599568-1-alexander.sverdlin@siemens.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:09:24 +0100
X-Gmail-Original-Message-ID: <CAD++jLnq9=9Ft0y0ZQzMdv5-pJ6vHtagz+TjKita5NBYKmGp-A@mail.gmail.com>
X-Gm-Features: Aa3M54rEkcmqaGCcA9mglWkG2Ftt_CoI1zqwJRXLdrksiROHyiZqbjn4P822dr4
Message-ID: <CAD++jLnq9=9Ft0y0ZQzMdv5-pJ6vHtagz+TjKita5NBYKmGp-A@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] pinctrl: single: follow-up fixes from review
To: "A. Sverdlin" <alexander.sverdlin@siemens.com>
Cc: linux-gpio@vger.kernel.org, Tony Lindgren <tony@atomide.com>, 
	Haojian Zhuang <haojian.zhuang@linaro.org>, linux-arm-kernel@lists.infradead.org, 
	linux-omap@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Lee Jones <lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 4:45=E2=80=AFPM A. Sverdlin
<alexander.sverdlin@siemens.com> wrote:

> From: Alexander Sverdlin <alexander.sverdlin@siemens.com>
>
> These are follow-ups to commit ad2093840ca3 ("pinctrl: single: don't leak
> group/function tables on consumer re-probe") in pinctrl/for-next, which
> this series is based on. All three issues were found in code review
> (partly while reviewing Lee's recent pinctrl-single series [1]). None of
> them was reproduced, so the series is compile-tested only (W=3D1, ARM).

Patches applied because they look good.

Yours,
Linus Walleij
