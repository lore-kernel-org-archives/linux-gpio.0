Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796509131;
	b=hEoZ67j9bSCLdSwT+8Ja4iJ6jJ0MuYVOofcfYSPEYiT22v6Qk4iNCArIiGqaxeDAbIoV
	 kaD6pAQ1iJGnEb3IH3ValDRo0CYUXrMSrQLZwB3QJIamFJ0IAuB/4pDLHFpWEcmz7e5Om
	 vrnp+XHGISPfJzE7b8UxV/nA0VEIBuWo99meTR2k/+QaDQpptxh6WwxDX6VP9z6Is0t4J
	 PBK3bImvdww2/hr3jW4pCEQHrn+D5ovBIX9k/sB+79V0wY+3WR8YpkjTUBr2dEuPgf3bm
	 576u7qfC6uPPyBtk9o4VrdKMNMnLMTs4ZArM9gDvBt92y/oFLNs4zzQ2eJInT2tZQuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509131;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iZYaQZ9DWgfzoYnKn21muzRGpZEoIAG18tNWQ0k+Jak=;
	b=d1+N2XSlW8lQ6NgB4OrT2ujNJcL8TGRKfzBL1HW2bQxgN9JAemxTmO7rsknKs2uaJsGr
	 9GkVGYUotvUKNtguGjHsbDfSr1shtWQ1YNBR7/f4RyXk/gqaCvLxXW7fPFQ+ASp/zIF4D
	 dJ4NeZs5fG5d5qEeM8QqXcszzb9oCBK6+vbQcYBKGQc907kc0ZQ7OVo0vZwE8yNL1nza8
	 aGubcfmkYXdjHufww1W7dXRXYu/igoSi2a4UuO//JR6oxfxM2VA93zDofMorQQp7+c4Ty
	 49Pb+lDgYalKNomPonp9ybiWljJ+Xfzm0St2iuFc28xcNYz95q0GJoqOdqfstXccP3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dq9hLEzV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B22DA606A322
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 22:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dq9hLEzV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 883991F00A07
	for <linux-gpio@vger.kernel.org>; Sat,  5 Dec 2026 22:18:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796509131;
	bh=iZYaQZ9DWgfzoYnKn21muzRGpZEoIAG18tNWQ0k+Jak=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dq9hLEzVBw+5stIIdaR71YIKl0OEaPc66HKGJlY12nBfNMFR8/NGH0pcAkaEEN+pf
	 HRRnRBI8twwwfn/JRAdKBa+FFKQyt2XWds+4f+xYYAXhp0AXXrJK+VQ4JiCIlSEHh8
	 tNa0Q7+CUD8pbAmWrrL2AIXtxvxLdZIqj3jdwucBdsaXrwSnIYRUy7mOLURab/6Kfa
	 FHTgTtI0osX2EMEyfeK/ydcpj48stEobcpGdO9L+/h0WumSISznfLjyoFPNiJcIjqd
	 3K0e0QqV7qJXG/4pyRpvy6WHju8ouhSCerGUfZMQturpT9p+jdbG4yAQKyF9bw9e0r
	 rTbm7049rLiGQ==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c1c0c8d61aso1618164e87.1
        for <linux-gpio@vger.kernel.org>; Sat, 05 Dec 2026 14:18:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHo0LPPPm+aSN0RQ+EWxkJEGO7w/Qm6nj55PpB1Nmy1epkrw4ia2cRUV4igFLNAQhkh7DYEKH6n7W80@vger.kernel.org
X-Gm-Message-State: AB4q+uHrIyXzz/7sa4741HeYyQYaLF1BytXvFlj10EWGVBEbb+B0pO2y
	Y7wqN0izty+X+iZz7FMYhi8IaaEV9NC8jrBkb9/+nqAVfUq0kndbG58O3WVXCmmQ9xYckiwHTfi
	MPzvLNjp67Q4PZQlGczMKUX27eDs0lL4=
X-Received: by 2002:a05:6512:252a:b0:5c3:3af7:6d86 with SMTP id
 2adb3069b0e04-5c386166ab5mr1492804e87.11.1796509130352; Sat, 05 Dec 2026
 14:18:50 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127113329.390439-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261127113329.390439-1-202300460064@mail.sdu.edu.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 23:18:37 +0100
X-Gmail-Original-Message-ID: <CAD++jLkHzzQ-KrVndGNSaKHkn8hUx10UALD5Pk5PPnSm31j1Gw@mail.gmail.com>
X-Gm-Features: Aa3M54qQ57_1R8PyVChQatvyvH-YZCyEnYwgYrqQM894R1STNahir1TZEobDZPE
Message-ID: <CAD++jLkHzzQ-KrVndGNSaKHkn8hUx10UALD5Pk5PPnSm31j1Gw@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: bcm2835: Use managed GPIO chip registration
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: florian.fainelli@broadcom.com, rjui@broadcom.com, sbranden@broadcom.com, 
	nsaenz@kernel.org, bcm-kernel-feedback-list@broadcom.com, 
	linux-gpio@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 12:33=E2=80=AFPM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:

> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> Module removal releases the managed pinctrl context but leaves its
> GPIO chip registered. The chip and its IRQ callbacks can then reference
> freed storage.
>
> Manage GPIO registration so the chip is removed before its resources
> are released.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: 4434f4c50345 ("pinctrl: bcm2835: Allow building driver as a module=
")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Patch applied!

Yours,
Linus Walleij
